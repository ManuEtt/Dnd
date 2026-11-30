"""Tests for the optional, verified original artwork ZIP importer."""
import hashlib
import importlib.util
import json
import os
import pathlib
import stat
import sys
import tempfile
import unittest
import warnings
from unittest import mock
import zipfile

SCRIPT = pathlib.Path(__file__).resolve().parents[1] / "import_complete_fantasy_assets.py"
SPEC = importlib.util.spec_from_file_location("fantasy_import", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class FantasyImportTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = pathlib.Path(self.temp.name)
        self.archive = self.root / "approved.zip"

    def _make_archive(self, corrupt=None):
        payload = b"RIFF" + bytes([4, 0, 0, 0]) + b"WEBP"
        manifest = {}
        with zipfile.ZipFile(self.archive, "w") as z:
            for name in MODULE.ASSETS:
                path = MODULE.PREFIX + name
                filedata = payload + (b"oops" if name == corrupt else b"")
                z.writestr(path, filedata)
                manifest[path] = {
                    "sha256": hashlib.sha256(payload).hexdigest(),
                    "bytes": len(payload),
                }
            z.writestr(MODULE.MANIFEST, json.dumps(manifest))
        return payload

    def test_import_and_reimport_idempotent(self):
        payload = self._make_archive()
        first = MODULE.imported_assets(self.archive, self.root)
        self.assertEqual(len(first), 13)
        for path, data in first:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.assertEqual((self.root / MODULE.PREFIX / MODULE.ASSETS[0]).read_bytes(), payload)
        self.assertEqual(len(MODULE.imported_assets(self.archive, self.root)), 13)

    def test_modified_original_is_rejected(self):
        self._make_archive()
        destination = self.root / MODULE.PREFIX / MODULE.ASSETS[0]
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(b"do not overwrite")
        with self.assertRaises(FileExistsError):
            MODULE.imported_assets(self.archive, self.root)
        self.assertEqual(destination.read_bytes(), b"do not overwrite")

    def test_main_import_and_reimport_write_only_regular_assets(self):
        payload = self._make_archive()
        destination = self.root / "project"
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(destination)]), 0
        )
        asset = destination / MODULE.PREFIX / MODULE.ASSETS[0]
        self.assertEqual(asset.read_bytes(), payload)
        self.assertFalse(asset.is_symlink())
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(destination)]), 0
        )

    def test_directory_as_existing_asset_is_rejected_without_read_or_write(self):
        self._make_archive()
        target = self.root / "project"
        image = target / MODULE.PREFIX / MODULE.ASSETS[0]
        image.mkdir(parents=True)
        # A directory is an existing but invalid output; do not attempt to
        # read it or begin publication of any other original artwork.
        with mock.patch.object(
            pathlib.Path, "read_bytes",
            side_effect=AssertionError("non-regular target was read"),
        ):
            with self.assertRaisesRegex(ValueError, "keine regulaere Datei"):
                MODULE.imported_assets(self.archive, target)
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
            self.assertEqual(
                MODULE.main([
                    str(self.archive), "--target", str(target), "--verify-only"
                ]), 1
            )
        self.assertTrue(image.is_dir())
        self.assertEqual(list(image.iterdir()), [])
        self.assertEqual(
            [entry.name for entry in image.parent.iterdir()], [image.name]
        )

    @unittest.skipIf(not hasattr(os, "mkfifo"), "POSIX named pipes required")
    def test_fifo_as_existing_asset_is_rejected_without_blocking(self):
        self._make_archive()
        target = self.root / "project"
        image = target / MODULE.PREFIX / MODULE.ASSETS[0]
        image.parent.mkdir(parents=True)
        os.mkfifo(image)
        # Path.read_bytes() would block waiting for a FIFO writer. Fail the
        # test immediately if a regression tries to perform that read.
        with mock.patch.object(
            pathlib.Path, "read_bytes",
            side_effect=AssertionError("attempted to read a named pipe"),
        ):
            with self.assertRaisesRegex(ValueError, "keine regulaere Datei"):
                MODULE.imported_assets(self.archive, target)
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertTrue(image.exists())
        self.assertFalse(image.is_file())
        self.assertEqual(list(image.parent.glob(".*.partial")), [])

    @unittest.skipIf(not hasattr(os, "mkfifo"), "POSIX named pipes required")
    def test_fifo_created_after_zip_preflight_is_rejected_before_publication(self):
        self._make_archive()
        target = self.root / "project"
        image = target / MODULE.PREFIX / MODULE.ASSETS[0]
        original_preflight = MODULE.imported_assets

        def insert_fifo_after_preflight(*args):
            result = original_preflight(*args)
            image.parent.mkdir(parents=True, exist_ok=True)
            os.mkfifo(image)
            return result

        with (
            mock.patch.object(
                MODULE, "imported_assets", side_effect=insert_fifo_after_preflight
            ),
            mock.patch.object(
                pathlib.Path, "read_bytes",
                side_effect=AssertionError("late named pipe was read"),
            ),
        ):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertTrue(image.exists())
        self.assertFalse(image.is_file())
        self.assertEqual(list(image.parent.glob(".*.partial")), [])
        self.assertEqual(
            [entry.name for entry in image.parent.iterdir()], [image.name]
        )

    def test_symlinked_asset_directory_is_rejected_before_writing(self):
        self._make_archive()
        destination = self.root / "project"
        outside = self.root / "elsewhere"
        outside.mkdir()
        fantasy = destination / MODULE.PREFIX.rstrip("/")
        fantasy.parent.mkdir(parents=True)
        fantasy.symlink_to(outside, target_is_directory=True)

        with self.assertRaisesRegex(ValueError, "Symlink"):
            MODULE.imported_assets(self.archive, destination)
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(destination)]), 1
        )
        self.assertEqual(list(outside.iterdir()), [])

    def test_dangling_symlinked_asset_is_rejected_before_writing(self):
        self._make_archive()
        destination = self.root / "project"
        outside = self.root / "elsewhere"
        outside.mkdir()
        fantasy = destination / MODULE.PREFIX.rstrip("/")
        fantasy.mkdir(parents=True)
        escaped = outside / "escaped.webp"
        (fantasy / MODULE.ASSETS[0]).symlink_to(escaped)

        with self.assertRaisesRegex(ValueError, "Symlink"):
            MODULE.imported_assets(self.archive, destination)
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(destination)]), 1
        )
        self.assertFalse(escaped.exists())

    def test_symlinked_target_root_is_rejected(self):
        self._make_archive()
        outside = self.root / "real-project"
        outside.mkdir()
        alias = self.root / "project-alias"
        alias.symlink_to(outside, target_is_directory=True)
        with self.assertRaisesRegex(ValueError, "Symlink"):
            MODULE.imported_assets(self.archive, alias)
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(alias)]), 1
        )
        self.assertFalse((outside / MODULE.PREFIX).exists())

    @unittest.skipIf(sys.platform == "win32", "POSIX symlinks required")
    def test_symlinked_parent_of_target_root_is_rejected_before_any_write(self):
        self._make_archive()
        outside = self.root / "outside"
        outside.mkdir()
        alias = self.root / "alias"
        alias.symlink_to(outside, target_is_directory=True)
        # The target itself is not a symlink; only its parent is.
        destination = alias / "nested" / "project"
        self.assertFalse(destination.is_symlink())
        with self.assertRaisesRegex(ValueError, "Symlink"):
            MODULE.imported_assets(self.archive, destination)
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(destination)]), 1
        )
        self.assertEqual(
            MODULE.main([
                str(self.archive), "--target", str(destination), "--verify-only"
            ]), 1
        )
        self.assertEqual(list(outside.iterdir()), [])

    @unittest.skipIf(sys.platform == "win32", "POSIX symlinks required")
    def test_ancestor_swapped_to_symlink_after_zip_preflight_is_rejected(self):
        self._make_archive()
        workspace = self.root / "workspace"
        workspace.mkdir()
        destination = workspace / "project"
        archived_workspace = self.root / "moved-workspace"
        outside = self.root / "outside"
        outside.mkdir()
        original_preflight = MODULE.imported_assets

        def swap_parent_after_preflight(*args):
            validated = original_preflight(*args)
            workspace.rename(archived_workspace)
            workspace.symlink_to(outside, target_is_directory=True)
            return validated

        with mock.patch.object(
            MODULE, "imported_assets", side_effect=swap_parent_after_preflight
        ):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(destination)]), 1
            )
        self.assertEqual(list(outside.iterdir()), [])
        self.assertFalse((archived_workspace / "project").exists())

    def test_corrupt_zip_asset_is_rejected(self):
        self._make_archive(corrupt=MODULE.ASSETS[4])
        with self.assertRaises(ValueError):
            MODULE.imported_assets(self.archive, self.root)



    def test_excess_zip_entries_are_rejected_before_crc_scan(self):
        self._make_archive()
        with zipfile.ZipFile(self.archive) as archive:
            original_count = len(archive.infolist())
        with zipfile.ZipFile(self.archive, "a") as archive:
            archive.writestr("unrelated/extra.bin", b"new")
        with (mock.patch.object(MODULE, "MAX_ZIP_ENTRIES", original_count),
              mock.patch.object(zipfile.ZipFile, "testzip",
                                side_effect=AssertionError("ZIP scan started"))):
            with self.assertRaisesRegex(ValueError, "zu viele oder zu grosse"):
                MODULE.imported_assets(self.archive, self.root)

    def test_excess_total_expanded_size_is_rejected_before_crc_scan(self):
        self._make_archive()
        with zipfile.ZipFile(self.archive) as archive:
            original_bytes = sum(entry.file_size for entry in archive.infolist())
        with zipfile.ZipFile(self.archive, "a") as archive:
            archive.writestr("unrelated/extra.bin", b"more")
        with (mock.patch.object(
                MODULE, "MAX_ZIP_UNCOMPRESSED_BYTES", original_bytes + 1
              ),
              mock.patch.object(zipfile.ZipFile, "testzip",
                                side_effect=AssertionError("ZIP scan started"))):
            with self.assertRaisesRegex(ValueError, "zu viele oder zu grosse"):
                MODULE.imported_assets(self.archive, self.root)

    def test_oversized_manifest_is_rejected_before_crc_scan(self):
        self._make_archive()
        with (mock.patch.object(MODULE, "MAX_MANIFEST_BYTES", 32),
              mock.patch.object(zipfile.ZipFile, "testzip",
                                side_effect=AssertionError("ZIP scan started"))):
            with self.assertRaisesRegex(ValueError, "zu gross"):
                MODULE.imported_assets(self.archive, self.root)

    def test_oversized_artwork_declaration_is_rejected_before_crc_scan(self):
        self._make_archive()
        with (mock.patch.object(MODULE, "MAX_ASSET_BYTES", 8),
              mock.patch.object(zipfile.ZipFile, "testzip",
                                side_effect=AssertionError("ZIP scan started"))):
            with self.assertRaisesRegex(ValueError, "ausserhalb des Limits"):
                MODULE.imported_assets(self.archive, self.root)

    def test_duplicate_zip_names_are_rejected_without_importing(self):
        payload = self._make_archive()
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", UserWarning)
            with zipfile.ZipFile(self.archive, "a") as archive:
                archive.writestr(MODULE.PREFIX + MODULE.ASSETS[0], payload)
        with (mock.patch.object(zipfile.ZipFile, "testzip",
                                side_effect=AssertionError("ZIP scan started"))):
            with self.assertRaisesRegex(ValueError, "doppelte Dateinamen"):
                MODULE.imported_assets(self.archive, self.root)
        self.assertFalse((self.root / MODULE.PREFIX).exists())

    def _rewrite_archive_member_mode(self, selected: str, file_type: int) -> None:
        with zipfile.ZipFile(self.archive) as archive:
            entries = [
                (entry.filename, archive.read(entry.filename))
                for entry in archive.infolist()
            ]
        with zipfile.ZipFile(self.archive, "w") as archive:
            for name, data in entries:
                if name == selected:
                    info = zipfile.ZipInfo(name)
                    info.create_system = 3
                    info.external_attr = (file_type | 0o644) << 16
                    archive.writestr(info, data)
                else:
                    archive.writestr(name, data)

    def test_source_zip_special_file_types_are_rejected_before_crc(self):
        for selected in (MODULE.MANIFEST, MODULE.PREFIX + MODULE.ASSETS[0]):
            for kind in (stat.S_IFLNK, stat.S_IFDIR, stat.S_IFIFO):
                with self.subTest(selected=selected, kind=kind):
                    self._make_archive()
                    self._rewrite_archive_member_mode(selected, kind)
                    with mock.patch.object(
                        zipfile.ZipFile, "testzip",
                        side_effect=AssertionError("CRC read before ZIP metadata check"),
                    ):
                        with self.assertRaisesRegex(
                            ValueError, "kein Dateiinhalt|Groesse stimmt nicht"
                        ):
                            MODULE.imported_assets(self.archive, self.root)
                    self.assertFalse((self.root / MODULE.PREFIX).exists())

    def test_regular_unix_zip_member_remains_importable(self):
        payload = self._make_archive()
        self._rewrite_archive_member_mode(
            MODULE.PREFIX + MODULE.ASSETS[0], stat.S_IFREG
        )
        images = MODULE.imported_assets(self.archive, self.root)
        self.assertEqual(len(images), len(MODULE.ASSETS))
        self.assertEqual(images[0][1], payload)

    def test_non_object_manifest_is_rejected_without_importing(self):
        with zipfile.ZipFile(self.archive, "w") as archive:
            archive.writestr(MODULE.MANIFEST, '["not a manifest"]')
        with self.assertRaisesRegex(ValueError, "muss ein Objekt sein"):
            MODULE.imported_assets(self.archive, self.root)
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(self.root / "project")]),
            1,
        )
        self.assertFalse((self.root / "project").exists())



    def test_interrupted_disk_write_never_publishes_partial_image(self):
        payload = self._make_archive()
        target = self.root / "project"
        image_dir = target / MODULE.PREFIX.rstrip("/")
        with mock.patch.object(
            MODULE.os, "fsync", side_effect=OSError("simulated full disk")
        ):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertFalse((image_dir / MODULE.ASSETS[0]).exists())
        self.assertEqual(list(image_dir.glob("*.partial")), [])
        self.assertEqual(list(image_dir.glob(".*.partial")), [])

        # A failed attempt has not poisoned the next import.
        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(target)]), 0
        )
        self.assertEqual((image_dir / MODULE.ASSETS[0]).read_bytes(), payload)

    def test_late_competing_target_is_never_overwritten(self):
        self._make_archive()
        target = self.root / "project"
        image_dir = target / MODULE.PREFIX.rstrip("/")
        original_link = MODULE.os.link
        rival = b"competing writer's original artwork"

        def competing_link(source, destination):
            pathlib.Path(destination).write_bytes(rival)
            return original_link(source, destination)

        with mock.patch.object(MODULE.os, "link", side_effect=competing_link):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertEqual((image_dir / MODULE.ASSETS[0]).read_bytes(), rival)
        self.assertEqual(list(image_dir.glob(".*.partial")), [])

    def test_changed_existing_asset_after_preflight_is_rejected(self):
        self._make_archive()
        target = self.root / "project"
        image = target / MODULE.PREFIX / MODULE.ASSETS[0]
        original_preflight = MODULE.imported_assets

        def create_rival_after_preflight(*args):
            validated = original_preflight(*args)
            image.parent.mkdir(parents=True, exist_ok=True)
            image.write_bytes(b"modified after validation")
            return validated

        with mock.patch.object(
            MODULE, "imported_assets", side_effect=create_rival_after_preflight
        ):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertEqual(image.read_bytes(), b"modified after validation")
        self.assertEqual(list(image.parent.glob(".*.partial")), [])

    def test_later_publication_failure_allows_idempotent_resume(self):
        payload = self._make_archive()
        target = self.root / "project"
        image_dir = target / MODULE.PREFIX.rstrip("/")
        original_link = MODULE.os.link
        attempts = 0

        def fail_second_link(source, destination):
            nonlocal attempts
            attempts += 1
            if attempts == 2:
                raise OSError("simulated link publication failure")
            return original_link(source, destination)

        with mock.patch.object(MODULE.os, "link", side_effect=fail_second_link):
            self.assertEqual(
                MODULE.main([str(self.archive), "--target", str(target)]), 1
            )
        self.assertEqual(attempts, 2)
        self.assertEqual((image_dir / MODULE.ASSETS[0]).read_bytes(), payload)
        self.assertFalse((image_dir / MODULE.ASSETS[1]).exists())
        self.assertEqual(list(image_dir.glob(".*.partial")), [])

        self.assertEqual(
            MODULE.main([str(self.archive), "--target", str(target)]), 0
        )
        self.assertEqual(
            {file.name for file in image_dir.glob("*.webp")}, set(MODULE.ASSETS)
        )
        self.assertEqual(list(image_dir.glob(".*.partial")), [])


    def test_matching_existing_asset_is_accepted_without_rewriting(self):
        image = self.root / "existing.webp"
        payload = b"RIFF" + b"\x04\x00\x00\x00" + b"WEBP"
        image.write_bytes(payload)
        before = image.stat()
        self.assertTrue(MODULE.verify_existing_asset(image, payload))
        self.assertEqual(image.read_bytes(), payload)
        self.assertEqual(image.stat().st_ino, before.st_ino)
        self.assertFalse(MODULE.verify_existing_asset(self.root / "missing.webp", payload))

    def test_existing_asset_wrong_size_fails_before_reading_file(self):
        image = self.root / "oversized.webp"
        image.write_bytes(b"X" * 32768)
        with mock.patch.object(
            MODULE.os, "fdopen",
            side_effect=AssertionError("different-sized file must not be read"),
        ):
            with self.assertRaisesRegex(FileExistsError, "nicht ueberschreiben"):
                MODULE.verify_existing_asset(image, b"small")
        self.assertEqual(image.stat().st_size, 32768)

    def test_existing_asset_same_size_but_different_content_is_rejected(self):
        image = self.root / "different.webp"
        image.write_bytes(b"old artwork")
        with self.assertRaisesRegex(FileExistsError, "nicht ueberschreiben"):
            MODULE.verify_existing_asset(image, b"new artwork")
        self.assertEqual(image.read_bytes(), b"old artwork")

    @unittest.skipIf(
        sys.platform == "win32" or not hasattr(os, "O_NOFOLLOW"),
        "POSIX O_NOFOLLOW required",
    )
    def test_asset_swapped_to_symlink_during_open_is_not_read(self):
        image = self.root / "existing.webp"
        original = b"matching artwork"
        image.write_bytes(original)
        external = self.root / "outside-private.webp"
        external.write_bytes(b"private external image")
        open_original = MODULE.os.open

        def swap_before_open(path, flags, *args, **kwargs):
            if pathlib.Path(path) == image:
                image.unlink()
                image.symlink_to(external)
            return open_original(path, flags, *args, **kwargs)

        with mock.patch.object(MODULE.os, "open", side_effect=swap_before_open):
            with self.assertRaises(OSError):
                MODULE.verify_existing_asset(image, original)
        self.assertEqual(external.read_bytes(), b"private external image")
        self.assertTrue(image.is_symlink())

    def _replace_manifest_text(self, manifest_text):
        with zipfile.ZipFile(self.archive) as archive:
            assets = [
                (name, archive.read(name))
                for name in archive.namelist() if name != MODULE.MANIFEST
            ]
        with zipfile.ZipFile(self.archive, "w") as archive:
            for name, data in assets:
                archive.writestr(name, data)
            archive.writestr(MODULE.MANIFEST, manifest_text)

    def test_duplicate_root_manifest_asset_key_is_rejected_before_crc(self):
        self._make_archive()
        with zipfile.ZipFile(self.archive) as archive:
            manifest = json.loads(archive.read(MODULE.MANIFEST))
        duplicated_name = MODULE.PREFIX + MODULE.ASSETS[0]
        duplicate = (
            json.dumps(manifest)[:-1] + ", "
            + json.dumps(duplicated_name) + ": "
            + json.dumps(manifest[duplicated_name]) + "}"
        )
        self._replace_manifest_text(duplicate)
        with mock.patch.object(
            zipfile.ZipFile, "testzip",
            side_effect=AssertionError("CRC scan before JSON validation"),
        ):
            with self.assertRaisesRegex(ValueError, "doppelte JSON-Schluessel"):
                MODULE.imported_assets(self.archive, self.root)
        self.assertFalse((self.root / MODULE.PREFIX).exists())

    def test_duplicate_nested_manifest_bytes_key_is_rejected_before_crc(self):
        self._make_archive()
        with zipfile.ZipFile(self.archive) as archive:
            manifest = archive.read(MODULE.MANIFEST).decode("utf-8")
        payload_size = len(b"RIFF" + bytes([4, 0, 0, 0]) + b"WEBP")
        original = f'"bytes": {payload_size}'
        self.assertIn(original, manifest)
        self._replace_manifest_text(
            manifest.replace(original, original + ", " + original, 1)
        )
        with mock.patch.object(
            zipfile.ZipFile, "testzip",
            side_effect=AssertionError("CRC scan before JSON validation"),
        ):
            with self.assertRaisesRegex(ValueError, "doppelte JSON-Schluessel"):
                MODULE.imported_assets(self.archive, self.root)

    def test_nonstandard_json_numbers_are_rejected(self):
        for number in ("NaN", "Infinity", "-Infinity"):
            with self.subTest(value=number):
                with self.assertRaisesRegex(ValueError, "ungueltige JSON-Zahl"):
                    MODULE.parse_strict_manifest(
                        ('{"irrelevant": ' + number + "}").encode("utf-8")
                    )

    def test_valid_manifest_keeps_original_asset_verification(self):
        payload = self._make_archive()
        with zipfile.ZipFile(self.archive) as archive:
            original = archive.read(MODULE.MANIFEST)
        manifest = MODULE.parse_strict_manifest(original)
        self.assertEqual(
            manifest[MODULE.PREFIX + MODULE.ASSETS[0]]["sha256"],
            hashlib.sha256(payload).hexdigest(),
        )
        self.assertEqual(len(MODULE.imported_assets(self.archive, self.root)), 13)


if __name__ == "__main__":
    unittest.main()
