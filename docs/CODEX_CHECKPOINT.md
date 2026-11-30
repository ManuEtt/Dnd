## 06.11.2026 – Gespeicherte offene Anknüpfungspunkte nur mit eindeutigen IDs (PR #602)

- **Ausgangs-main:** `95c605898f1bcae26e0a23afa55c767ec5b20744`; **Branch:** `feat/chat-b/recap-open-lead-id-integrity-20261106`, [PR #602](https://github.com/ManuEtt/Dnd/pull/602) (Draft). **Fach-/Teststand:** `3cafb7a29079c0e6f47a67e0d04350b062c41941`, finalen Dokumentations-HEAD im PR nachsehen.
- **Problem:** `_summaryWithOpenLeads` fügte bisher offene Handlungsnotizen ohne Prüfung der gespeicherten ID zum bestätigten Sitzungsrückblick hinzu. Anders als `CampaignResumeReader` konnte er auch nichtkanonische Legacy-IDs und doppelte, widersprüchliche In-Memory-IDs als offen anzeigen.
- **IMPLEMENTIERT:** Nur 1–64-stellige `[A-Za-z0-9_-]`-IDs, die im vollständigen Story-Thread-Snapshot exakt einmal vorkommen, gelangen in den zusätzlichen, als bestätigt bezeichneten Open-Leads-Abschnitt. Reihenfolge, Maximalzahl drei, bestätigte Fakten und Längenlimit bleiben erhalten. Kein persistierter Rohzustand oder SRD-Wert wird verändert.
- **Dateien:** `app/lib/story/story_campaign_engine.dart`, `app/test/story_recap_open_lead_id_integrity_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Aktuelle Main-Basis, alle offenen PRs und deren Fachdateien geprüft. Vorheriger Story-PR [#598](https://github.com/ManuEtt/Dnd/pull/598) hat auf `a05e50b19572305520a62bb09a4ec0c5753e079b` eine vollständig erfolgreiche [GitHub-CI](https://github.com/ManuEtt/Dnd/actions/runs/42184643176); dies ist **kein** Nachweis für #602.
- **NICHT GETESTET:** Vier neue Flutter-Regressionen sind ergänzt, aber noch nicht lokal ausgeführt; Dart-/Flutter-SDK im Arbeitscontainer fehlt. Finale GitHub-CI, Android-APK, reales Gerät und produktive KI von #602 noch nicht abgenommen.
- **BLOCKIERT:** Vollständige CI-Abnahme von #602 und koordinierte Integration konkurrierender README-/zentraler Checkpoint-Nachträge; keine automatische Zusammenführung fremder PRs.
- **Migration:** Keine; SQLite, JSON, Regel- und Questautorität, Version sowie bestätigte Ereignisse unverändert.
- **NOCH NICHT IMPLEMENTIERT:** Vollständige fächerübergreifende Integration der offenen Story- und UI-PRs.
- **Nächster konkreter Schritt:** Finale GitHub-CI mit Flutter-Tests, Format-/Analyse-/Android-Gates auf exaktem PR-HEAD auswerten, Fehler auf demselben Branch korrigieren und dann zur konfliktfreien Integration übergeben.

- **Nachtrag zur Integration (06.11.2026):** Die bisherige CI [#42189711653](https://github.com/ManuEtt/Dnd/actions/runs/42189711653) wurde in der SQLite-Setup-Phase abgebrochen, nicht erfolgreich abgeschlossen. Der Branch wird deshalb verlustfrei mit dem aktuellen `main` (vor dem Merge-Commit: `0a813df100aa649c2204018349b0db9af09fb83f`) zusammengeführt; gemeinsam geänderte Dokumentation ist additive, die Fachdateien bleiben auf demselben Code-Stand. Vollständige CI auf dem neuen Merge-HEAD steht erneut aus.

---

### 06.11.2026 – CI-Negativfall zur abschließenden Zielidentität korrigiert

- **PR:** [#606](https://github.com/ManuEtt/Dnd/pull/606); neuer Korrekturcommit `52280992156bbb5f92c351497d6ec9e49ccb8310` nach Code-/Testcommit `a61bd446072d16d143cdf301270da6ca6c22edf7`.
- **CI-Befund:** Vollständiger [Workflow #42194379586](https://github.com/ManuEtt/Dnd/actions/runs/42194379586) auf altem Dokumentations-HEAD `06daa11473d21e34c85fc9b235edfa629066f749` scheiterte nach **364 Python-Tests mit einem fehlgeschlagenen vorhandenen Test**: Beim Austausch einer bereits validierten APK wurde wegen neuer SHA256-Prüfung eine Inhaltsdrift-Fehlermeldung ausgelöst, bevor die bisherige Zielaustausch-Fehlermeldung geprüft wurde. Alle neuen Negativ-/Positivtests waren im Lauf nicht als weitere Fehler ausgewiesen.
- **Korrektur:** Nach finaler APK-/Quell-ZIP-Prüfung zunächst Inode-/Besitzprüfungen, anschließend SHA256-Inhalt und Textmanifeste. Ohne Austausch bleibt die neue In-Place-Erkennung aktiv. Keine Tests entfernt oder Erfolg behauptet.
- **GETESTET:** GitHub-Fehlerlog und konkrete Python-Assertion ausgewertet, Korrekturcommits veröffentlicht. Die ältere grüne PR-#604-CI beweist nicht diese Änderung.
- **NICHT GETESTET/BLOCKIERT:** Vollständiger neuer GitHub-CI-Lauf für den endgültigen Branch-HEAD, Android-APKs, Release, Realgerät und Upgrade. Kein Main-Merge dieses neuen PRs.
- **NÄCHSTER SCHRITT:** Erneuten PR-#606-CI-Lauf auf dem **finalen Dokumentationscommit** vollständig abnehmen; erst bei grünem Python-/Backend-/Flutter-/Android-/Release-Ergebnis und erneuter Main-/PR-Konfliktprüfung integrieren.

---

## 06.11.2026 – In-Place-Veränderungen von Release-Artefakten vor Freigabe erkennen

- **Ausgangs-main:** `2a4fab5a56127d866dd2a8933836fd1136d772b3` nach integriertem PR #604 mit vollständiger grüner PR-CI [#42189668111](https://github.com/ManuEtt/Dnd/actions/runs/42189668111); neuer Main-Workflow separat zu verifizieren.
- **Branch:** `fix/chat-d/release-final-checksums-20261106`; **Code-/Testcommit:** `a61bd446072d16d143cdf301270da6ca6c22edf7`; **PR:** [#606](https://github.com/ManuEtt/Dnd/pull/606) (Draft bis vollständig grüner CI).
- **Ausgangsproblem:** Dateibesitz via dev/inode und ZIP-CRC verhindern keine Inhaltsänderung innerhalb einer schon geöffneten und geschriebenen Datei. Release-APK, Quell-ZIP oder Notizen konnten nach Erstellen der SHA256-Liste erneut verändert werden; auch die Textinhalte der beiden Prüfsummen-Manifeste waren nicht nochmals geprüft.
- **IMPLEMENTIERT:** SHA256 der validierten Quell-APK unter dem Versionslock festhalten; veröffentlichtes Ziel muss dazu passen. Quell-ZIP-Digest direkt vom bestehenden Paket-Exporter übernehmen. Manifest aus diesen festgehaltenen Werten und dem Notiz-Digest schreiben. Nach der abschließenden APK-/Quellarchiv-Validierung erneut alle drei Artefakt-Digests und den exakten Inhalt von `_SHA256.txt` und `_Source.zip.sha256` prüfen. Bestehende Inode-Besitzprüfungen und fremddatenschonender Rollback unverändert.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanztests:** Sechs neue Python-Fälle: verifizierbarer Positivfall inkl. beider Manifeste und identischer Quelle/Release-APK; negativ für im selben Inode veränderte, trotzdem ZIP-gültige APK und Quell-ZIP, Notizen, Release-Prüfsummenliste und Quellarchiv-Sidecar. Bei Abweichung keine erfolgreichen Artefakte, während fremde Dateien erhalten bleiben.
- **GETESTET:** Vorheriges PR #604 vollständig grün auf dem finalen `0d44f8b9aa28802a4682f6103bef41ec33a7cfc8`; neuer Branch/PR und Code-/Test-Commits veröffentlicht, Main und offene fachfremde PR-Dateipfade geprüft. **Das ist noch kein Testnachweis für den neuen PR.**
- **NICHT GETESTET:** Neue Python-Tests, vollständiger Backend-/Flutter-/Android-/ABI-APK-/Alpha-Release-Workflow auf dem abschließenden Dokumentations-HEAD, echtes Android-Gerät, Upgrade und Produktivsignierung. Im lokalen Container kein GitHub-Checkout wegen DNS-Auflösung.
- **BLOCKIERT:** Finale GitHub-Actions-Abnahme und aktualisierte Main-/PR-Konfliktprüfung. Kein absoluter Race-free-Anspruch gegen nach dem letzten Hashvergleich in fremd beschreibbarem Ausgabeordner aktive Prozesse.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge dieses neuen PRs, keine Datenmigration. JSON-/SQLite-Format, lokale Spielstände, App-Version `0.8.52+102`, Android-, UI-, Story- und Regelmodule unverändert.
- **NÄCHSTER SCHRITT:** CI von PR #606 auf exakt dem finalen HEAD vollständig prüfen; alle Python-, Backend-, Dart-/Flutter-, Debug-APK-, native Android-, drei ABI-APK- und Release-Jobs abnehmen, dann erneute konfliktfreie Main-Integration bewerten.

---

## 06.11.2026 – Besitznachweis für bereits geöffnete Alpha-Release-Ausgaben

- **Basis-main:** `95c605898f1bcae26e0a23afa55c767ec5b20744` nach vollständig erfolgreicher PR-#599-CI [#42184798098](https://github.com/ManuEtt/Dnd/actions/runs/42184798098) und regulärem Merge. Die separate Main-CI [#42188688824](https://github.com/ManuEtt/Dnd/actions/runs/42188688824) war bei Start noch aktiv.
- **Branch:** `fix/chat-d/release-target-identity-20261106`; **Code-/Testcommit:** `def20a5d406d5abc66a75543b8e097f60c4b07b1`; **PR:** [#604](https://github.com/ManuEtt/Dnd/pull/604) (Draft bis vollständige CI).
- **Problem:** Nach erfolgreichem exklusivem Anlegen konnte ein geöffneter APK-/Notiz-/Checksum-Zielpfad während des Schreibens ersetzt werden. Die bisherige Rollback-Liste hielt lediglich Dateinamen und konnte fremde Ersatzdateien nach einem Fehler entfernen. Nachträglich ersetzte APKs konnten sonst in eine spätere Prüfphase gelangen.
- **IMPLEMENTIERT:** `_published_file_identity`, `_still_owned_file` und `_require_owned_file` verifizieren offene/geschriebene Dateien per `st_dev/st_ino` und `lstat` ohne Symlink-Verfolgung. `_new_release_file` prüft nach Flush und nach Schließen und entfernt bei Fehlern nur eigene Teil-Dateien. `copy_validated_apk` liefert die Identität aus dem geöffneten Ziel-Deskriptor. `prepare_release` bewahrt Herkunft jeder erzeugten Datei im Rollback und verifiziert den Bestand vor/nach finaler ZIP-/APK-Prüfung.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** Vier neue Python-Fälle für spät ersetzte Ziel-APK nach Copy, normale ReleaseNotes nach Öffnung, verlinkte SHA256-Datei nach Öffnung und ersetzte gültige APK nach abgeschlossener ZIP-Validierung. Bestehende Positiv-/Negativ-/Rollback- und Lock-Tests bleiben aktiv; eine bestehende Testinjektion gibt jetzt die geöffnete APK-Identität zurück.
- **GETESTET:** Ausgangs-PR #599 vollständige GitHub-CI auf SHA `109e949c9a768f3fe9bacb482cfe9ef5ceb23c6f` grün; dieser ältere Erfolg gilt ausdrücklich nicht für den neuen Branch. Aktuelles Main, 22 offene fachfremde PRs, Code und Testquellen abgeglichen; eigener Branch und PR veröffentlicht.
- **NICHT GETESTET:** Neue Python-Tests sowie vollständiger Backend-/Flutter-/Android-/APK-/Release-CI-Lauf auf finalem Dokumentations-HEAD, echte Geräteinstallation, Upgrade und Signierung. Lokaler GitHub-Checkout wegen DNS-Auflösung nicht verfügbar.
- **BLOCKIERT:** Abnahme der neuen PR-CI und abschließende Main-/PR-Konfliktprüfung. Bei nicht vertrauenswürdiger, fremd beschreibbarer Release-Ausgabe ist auch eine finale Inode-Prüfung keine vollständige Race-free-Garantie gegen einen aktiven Gegner nach dem letzten Check.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge des neuen PRs und keine Datenmigration. Kein weiterer Eingriff in Backup-/JSON-/SQLite-/Story-/Rules-/Flutter-Logik; App-Version weiterhin `0.8.52+102`.
- **NÄCHSTER SCHRITT:** Finalen Android-Alpha-Workflow zu PR #604 mit Python, Backend, Dart/Flutter, Debug-APK, nativen Dateitests, drei ABI-APKs und vollständigem Release gegen exakten Commit abnehmen und bei Fehlern im selben Branch reparieren; erst anschließend Integration prüfen.

---

## 06.11.2026 – Atomare Alpha-Release-Zieldateien bei späten Kollisionen

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`; 15 zum Start offene fachfremde PRs mit sämtlichen Dateilisten geprüft.
- **Branch:** `fix/chat-d/alpha-release-exclusive-output-20261106`; **Code-/Teststand:** `e4a901a9ad5efb4c065ce7c9291bccd309d27497`; **PR:** [#599](https://github.com/ManuEtt/Dnd/pull/599) (Draft bis vollständiger CI).
- **Ausgangsproblem:** Zwischen anfänglicher Versions-Kollisionsprüfung und tatsächlichem Schreiben der APK-/ReleaseNotes-/SHA256-Ausgaben konnten neue reguläre Dateien oder Symlinks auftreten. Die bisherigen schreibenden Opens konnten diese Dateien oder externe Linkziele überschreiben; der Fehlerpfad konnte auch unbeteiligte Dateinamen löschen.
- **IMPLEMENTIERT:** `_new_release_file` nutzt exklusive Dateierstellung (`x`/`xb`) ohne Überschreiben von vorhandenen Dateien/Symlinks. Nach erfolgreichen Schritten erfasste eigene Dateien werden beim Abbruch rückwärts entfernt; partiell geschriebene APKs werden im exklusiven Writer aufgeräumt. Bestehende Quell-/APK-Validierung, Version-Lock, Dateinamen, SHA256-Format und erfolgreiche Veröffentlichung bleiben bestehen.
- **Geänderte Fachdateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`. Projekt-Nachtrag ausschließlich am README-Dateiende sowie dieser und zentraler Checkpoint.
- **GETESTET:** GitHub-Quellvergleich, Main-HEAD-Abgleich, offene PRs und deren veränderte Fachdateien geprüft; eigenständiger Branch, Code-/Testcommits und Draft-PR tatsächlich auf GitHub erstellt. **Noch kein neu bestandener Testlauf auf dem finalen PR-HEAD nachgewiesen.**
- **NICHT GETESTET:** Python-Regressionen und vollständige Python-/Backend-/Flutter-/Android-/APK-/Release-Pipeline auf endgültigem Dokumentationscommit, reale Geräte-/Upgradeprüfung. Lokaler Repository-Checkout ist wegen fehlender DNS-Auflösung zu GitHub nicht ausführbar.
- **BLOCKIERT:** Vollständige GitHub-Actions-Abnahme und abschließender kombinierter PR-/Main-Konfliktabgleich.
- **NOCH NICHT IMPLEMENTIERT:** Kein automatischer Merge, keine produktive App-Signierung und keine reale Geräteabnahme. Es werden keine zusätzlichen Funktionen behauptet.
- **Kompatibilität/Migration:** Keine Migration; SQLite-Schema 3, äußeres JSON-Format 1, Spielstanddaten und Backups unverändert. Keine Änderung der App-Version 0.8.52+102, von Story/Regeln/UI oder den Android-Build-Inputs.
- **Nächster Schritt:** Vollständigen finalen GitHub-Actions-Lauf für PR #599 einschließlich Python/Backend/Flutter, Debug- und drei ABI-APKs, Release-Prüfung abnehmen; bei Fehlern denselben Branch korrigieren, vor eventuellem Merge Main/PRs erneut abgleichen.

---

## 06.11.2026 – Checkpoint-Dateinamen nach zentraler Quell-ZIP-Policy validieren

- **Basis-main:** `84c6259b38c5f742198276ae3d3d0f80d0c4f51e` (PR #584 integriert; Main-CI auf diesem Commit separat abnehmen).
- **Eigener Branch:** `fix/chat-d/checkpoint-portable-filenames-20261106`; **Code-/Testcommit:** `3fc10f558b165b39f5ac2f28e568d911391738da`; **PR:** [#587](https://github.com/ManuEtt/Dnd/pull/587) (Draft bis CI).
- **Problem:** `scripts/create_checkpoint.py.safe_name` lehnte Traversal und unsichtbare Unicode-Zeichen ab, aber nicht Windows-reservierte Namen, abschließende Punkte/Leerzeichen oder übrige Windows-illegale Zeichen. Historische Checksum-Einträge und Quellmanifest-/Patch-/ZIP-Prüfungen nutzten dadurch eine schwächere Policy als der bereits abgesicherte Quell-ZIP-Exporter.
- **Implementiert:** Wiederverwendung von `WINDOWS_INVALID_CHARACTERS` und `WINDOWS_RESERVED_STEMS` aus `scripts/package_project.py`, und plattformportable Prüfung jeder Pfadkomponente vor Datei-/Archivlektüre. Gültige Unicode- und Satzzeichen bleiben zulässig.
- **Regressionstests:** Vier neue Methoden in `scripts/tests/test_create_checkpoint.py`: ungültige/Gegenbeispiel-Namen, unportable Quelldateien stoppen die Anlage von Checkpoints vor Veröffentlichung, unportable ZIP-Mitglieder werden vor Archivdatenlesung verworfen, bereits veröffentlichte `Wuerfelraunen_LATEST_Vollprojekt.zip` und `SHA256SUMS.txt` bleiben bei ungültigen historischen Artefakten unverändert.
- **Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Main-HEAD, sieben offene PRs und ihre Fachdateien auf Konflikte geprüft, Code- und Testcommits und PR auf GitHub gesichert; vollständige CI für PR #584 auf Vor-Integrations-HEAD erfolgreich. **Kein Testnachweis für den neuen finalen PR-Head.**
- **NICHT GETESTET:** lokale vollständige Suite wegen fehlendem vollständigen Checkout, GitHub-CI des finalen Branch-HEADs, reales Android-Gerät, Altdatenupgrade und Store-Signierung.
- **BLOCKIERT:** Vollständige CI-Abnahme dieses PRs; kein automatischer Hintergrundlauf.
- **Migrationen:** keine; SQLite 3, JSON 1, Spielstände, Backups, Regeln, App-/Android-Versionen unverändert.
- **Nächster Schritt:** finale Python-/Backend-/Flutter-/Android-/ABI-/Release-CI auf exaktem Commit abnehmen, bei Bedarf denselben Branch korrigieren, danach aktuellen Main/PR-Konfliktstand erneut prüfen und kontrolliert integrieren.

---

## 05.11.2026 – ZIP-Pfadportabilität für APK und Gradle-Wrapper vereinheitlicht

- **Basis-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`; **Branch:** `fix/chat-d/archive-windows-invalid-chars-20261105`; **Code-/Testcommit:** `ec826fa27e7d4bd23935a91f81b7830577677ceb`; **PR:** [#584](https://github.com/ManuEtt/Dnd/pull/584) (Draft).
- **Problem:** Der Quellarchiv-Validator verwendet bereits `WINDOWS_INVALID_CHARACTERS` sowie `WINDOWS_RESERVED_STEMS`. Die Alpha-APK-Prüfung kontrollierte bisher diese Sonderzeichen nicht; die Gradle-Wrapper-JAR-Prüfung weder Sonderzeichen noch reservierte Gerätebasen. Das erlaubt auf Windows-kompatiblen Extraktionszielen mehrdeutige ZIP-Namen.
- **IMPLEMENTIERT:** In `scripts/prepare_alpha_release.py` und `scripts/verify_project.py` diese zentralen Policies bereits vor ZIP-CRC-`testzip()` anwenden, für alle Datei- und Verzeichniskomponenten. Keine Verdoppelung der Policy-Konstanten.
- **Regressionen:** Sechs neue Testmethoden in `scripts/tests/test_prepare_alpha_release.py` und `scripts/tests/test_verify_project.py`: je 21 ungültige Zeichenpfade, zusätzlich elf Windows-Gerätenamen im Wrapper, je ein Positivfall für zulässige Interpunktion/Unicode sowie Abbruch ohne Release und unveränderte Wrapper-Quelldatei.
- **Dateien:** `scripts/prepare_alpha_release.py`, `scripts/verify_project.py`, `scripts/tests/test_prepare_alpha_release.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktprüfung:** Zu Beginn aktuelle `main`-SHA und offene PRs #579–#583 samt Fachdateien kontrolliert. Kein anderer offener PR verändert die vier technischen Dateien; README-Nachtrag streng append-only, neutraler Titel ohne redaktionelle Chat-Kennung.
- **GETESTET:** Code, Regressionstests und Draft-PR über GitHub auf Branch gesichert; bestehende Main-CI für `0e4474c` vollständig erfolgreich. **Keine neuen Tests auf dem finalen PR-HEAD als bestanden behauptet.**
- **NICHT GETESTET:** Vollständige Python-/Backend-/Flutter-/Android-/Release-CI auf endgültigem Branch-HEAD, lokaler Checkout/Test, reales Android-Gerät und bestehende Datenmigration.
- **BLOCKIERT:** Für die Abnahme CI des finalen PR-HEADs prüfen; lokaler Repository-Checkout war in der Umgebung zuvor durch GitHub-DNS eingeschränkt.
- **Migrationen:** keine. SQLite 3, JSON 1, Spielstände, Backups, SRD-Regeln, App-Version und Buildnummer unverändert.
- **Nächster Schritt:** Vollständigen CI-Lauf des PR #584 bis einschließlich ABI-/Alpha-Release-Jobs abnehmen, bei Fehlern im selben Branch korrigieren; erst dann neue Konfliktprüfung und Integration.

---

## Chat D – GitHub-Script-Cleanup mit Node.js 24 (05.11.2026)

- **Ausgangs-main:** `7d7bb421261af0f690fd0af9012996e45b95ff95`; App-Version `0.8.51+101`.
- **Branch:** `fix/chat-d/github-script-node24-20261105`; **Pull Request:** [#571](https://github.com/ManuEtt/Dnd/pull/571) (Draft). **Code-/Teststand vor Dokumentation:** `c9244ae9e6350005907226cd033da44ace54485c`.
- **Problem:** `actions/github-script@v7` im aktiven Branch-Cleanup meldet angesichts der Node.js-24-Umstellung eine veraltete Action-Laufzeit. Die aktuell unterstützte Version ist `@v8` (Runner >= 2.327.1; GitHub-gehostetes `ubuntu-latest`).
- **IMPLEMENTIERT:** Einzige aktive Cleanup-Action auf `@v8` aktualisiert; 3 Regressionstests für Node-24-Action-Referenz, v7-/fehlende-/doppelte Einträge und ignorierte Kommentarstellen erstellt. Unverändert: nur erfolgreiches aktuelles Main-CI-Ereignis, Schutz aktiver/geprüfter Branches, Archivierung und SHA-Kontrolle.
- **GETESTET:** Alle aktuell offenen 18 PR-Dateilisten auf Konflikte mit den beiden Fachdateien geprüft (keine); GitHub-Code-/Testcommits auf eigenem Branch gesichert. Die vorherige Main-CI `42056520768` war erfolgreich, ist **kein Test des neuen Branches**.
- **NICHT GETESTET:** Neue lokale Python-Suite, vollständige GitHub-PR-CI des finalen Dokumentations-HEADs, erneute produktive automatische Archivbereinigung und reales Android-Gerät.
- **BLOCKIERT:** Freigabe erst nach vollständiger grüner CI auf genau dem finalen PR-HEAD und frischem Main-/PR-/Dateivergleich.
- **Geänderte Dateien:** `.github/workflows/cleanup-merged-safe-20261027.yml`, `scripts/tests/test_cleanup_github_script_runtime.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`. Keine SQLite-/JSON-/Daten-/App-Versionsmigration.
- **Nächster konkreter Schritt:** PR #571 mit finalem Head vollständig auf grüne Python-/Backend-/Flutter-/Android-CI prüfen; nur bei vollständigem Erfolg nach erneuter Konfliktkontrolle eine reguläre Main-Integration erwägen.

---

## Chat D – APK-ZIP-Komponenten mit abschließendem Punkt/Leerzeichen sperren (05.11.2026)

- **Basis-main:** `f11701efd46d0fee058f5f8e80b57f38ed4f7af4` (Main-CI [42053653539](https://github.com/ManuEtt/Dnd/actions/runs/42053653539): erfolgreich, unabhängig vom neuen Patch).
- **Branch:** `fix/chat-d/apk-portable-trailing-paths-20261105`; **Fach-/Testcommit:** `cbc9f90d0d28c99097c3551d9c553f0ee84f4fc2`; **PR:** [#563](https://github.com/ManuEtt/Dnd/pull/563) (Draft).
- **Problem:** Der Alpha-APK-Validator erkannte Unicode-/Casefold- und Datei-/Verzeichnis-Kollisionen, ließ aber vor ZIP-CRC Pfadteile wie `assets.` oder `map.json ` zu. Windows-kompatible Verarbeitung kann diese Namen mit anderen gleichsetzen.
- **Lösung:** `validate_arm64_apk` lehnt jeden Pfadbestandteil mit abschließendem Punkt oder Leerzeichen ab. Unveränderte positive/negative Pfadregeln bleiben bestehen.
- **Tests ergänzt:** sechs negative Mitgliedsnamen in Datei- und Verzeichniskomponenten, positiver Name mit innerem Punkt/Leerzeichen, Abbruch ohne Release-Artefakte.
- **Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Alle 11 bei Paketbeginn offenen PRs inklusive Dateilisten und GitHub-main-HEAD auf Überschneidungen geprüft; Quellcode und Tests in eigenen GitHub-Commits abgelegt; bestehende Main-CI erfolgreich. **Keine lokale Python-Suite und kein Flutter-/Android-Test auf dem neuen PR-HEAD als bestanden behauptet.**
- **NICHT GETESTET:** Python-Projektsuite und vollständige Backend-/Flutter-/Android-CI des endgültigen PR-HEADs; reale APK-Installation.
- **Kompatibilität:** Kein SQLite-, JSON-, Spielstands-, Export-, Backup- oder Android-Versionseingriff; reguläre APK-Elementnamen unverändert.
- **Nächster Schritt:** Actions des endgültigen PR-HEADs auf alle Gates prüfen, bei Fehlschlag ursächlich im selben Branch korrigieren; erst danach Review-/Integrationsentscheidung treffen.

---

## Chat D – TOCTOU-Abwehr beim Kopieren geprüfter ARM64-Release-APKs (05.11.2026)

- **Ausgangs-main:** `d9fc2396dc44b9e03fc9a86d9dcc9c456c5a80a9` (vollständig grüne Main-CI [41998020622](https://github.com/ManuEtt/Dnd/actions/runs/41998020622)).
- **Branch:** `fix/chat-d/alpha-apk-source-identity-20261105`.
- **Fach-/Testcommit:** `333d00776672a4f36b8b50a6b93bcc454e4e6cd2`.
- **PR:** [#552](https://github.com/ManuEtt/Dnd/pull/552), bis zur finalen Actions-Abnahme Draft.
- **Ausgangsproblem:** Eine validierte APK wurde nach möglicherweise aufwendiger Quellarchiverstellung nur über den Pfad per `shutil.copy2` kopiert. Nach dem letzten Pfadlink-Check ließ sich die Quelle gegen eine andere reguläre APK oder einen Link austauschen.
- **IMPLEMENTIERT:** Vor der Inhaltsvalidierung Quellstatistik aufnehmen und nachher abgleichen. Beim Kopieren auf POSIX jede Elternkomponente und die APK selbst mit `openat`-/`O_NOFOLLOW`-Deskriptoren pinnen; geöffnete Datei muss regulär sein und die ursprüngliche Identität behalten. Auch nach dem Kopieren Quell-Datei und -Pfad nochmals abgleichen. Plattformen ohne diese Flags verwenden Best-Effort-Checks, keine garantierte Linkfreiheit bei zeitgleichem Swap.
- **Regressionen:** `scripts/tests/test_prepare_alpha_release.py` ergänzt drei Negativfälle: nach Validierung spät eingesetzter symbolischer APK-Link, nachträgliche Änderung der regulären Quelldatei und spät ausgewechselter verlinkter Elternordner. Alte Positivfälle bleiben bestehen.
- **GETESTET:** GitHub-Code-/Testcommit und isolierter PR angelegt; das Ausgangs-main hat vollständig grüne CI. Kein lokaler Python-/Flutter-Projekttest für diesen neuen Head als bestanden ausgegeben.
- **NICHT GETESTET:** vollständiger Python-Projektunittestlauf, Release-/Backend-/Flutter-/Android-CI auf finalem PR-Head, realer Geräteeinsatz und Altspielstandmigration.
- **Kompatibilität:** keine Schema-, JSON-/SQLite-/Spielstand-, Backup- oder App-Versionsänderung. Nur Alpha-APK-Veröffentlichungsgrenze.
- **Konfliktkontrolle:** Offene A/B/C-PRs und vorheriger Chat-D-PR #547 bearbeiten nicht `scripts/prepare_alpha_release.py` oder `scripts/tests/test_prepare_alpha_release.py`. Gemeinsame Dokumentation additiv erhalten.
- **Nächster Schritt:** volle CI auf finalem PR-Head prüfen; mögliche Fehler korrigieren; vor Merge aktuellen Main, Commit-SHA und Konflikte erneut vergleichen.

---

## Chat D – Kommentar-Backslashes dürfen keine Gradle-Properties verstecken (05.11.2026)

- **Basis-main:** `d9fc2396dc44b9e03fc9a86d9dcc9c456c5a80a9`.
- **Branch:** `fix/chat-d/gradle-comments-continuation-20261105`.
- **Fach-/Test-HEAD vor Dokumentation:** `9a88f16448b2baa42fa8e75773bd370cfca29987`.
- **PR:** [#547](https://github.com/ManuEtt/Dnd/pull/547), bis zur grünen vollständigen CI als Draft.
- **Fehler:** `_gradle_logical_lines` verband `#`-/`!`-Kommentare mit abschließendem Backslash mit der nächsten physischen Zeile, obwohl Java `Properties.load` Kommentare nicht fortsetzt. Dadurch wurde ein folgender echter, eventuell manipulierter URL-/SHA-Doppelwert übersehen.
- **IMPLEMENTIERT:** Eigenständige physische Kommentarzeilen werden vor der Fortsetzungsprüfung erkannt; nur nicht kommentierte Eigenschaftszeilen dürfen weiterhin logisch fortgesetzt werden. `distributionUrl` und `distributionSha256Sum` werden unverändert streng als eindeutige Werte geprüft.
- **Tests ergänzt:** vier Regressionstestmethoden in `scripts/tests/test_verify_project.py`: 6 gültige Kommentar-Vorlagen (LF/CR/CRLF, #/!), 12 schädliche Duplikatfälle, 3 echte gültige Fortsetzungen, 2 Kommentarzeichen innerhalb einer fortgesetzten ungültigen Property = 23 Varianten.
- **GETESTET:** Java 21 `Properties.load(StringReader)` bestätigt, dass ein späterer URL-Eintrag nach backslashterminiertem Kommentar unter LF/CR/CRLF tatsächlich wirksam wird; Branch, Fach-/Testcode und PR erfolgreich gesichert.
- **NICHT GETESTET:** vollständiger `scripts/tests`-Pythonlauf, Backend-/Flutter-/Android-CI auf finalem Dokumentations-HEAD und Gerätetest. Diese bis zum nachweislichen erfolgreichen Workflow nicht als grün behaupten.
- **Abgrenzung:** Keine Änderung an Android-/Flutter-Anwendungsquellen, Backend, SRD-Regeln, SQLite-/JSON-Schemas, Backupformaten oder App-Version. Aktuelle Chat-A-/B-PRs #543/#545/#546 ändern nicht die beiden Python-Fachdateien.
- **Geänderte Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Nächster Schritt:** Volle CI auf dem finalen PR-HEAD prüfen, Fehler im eigenen Branch korrigieren und danach Konflikte/Main-CI vor einem Merge neu abgleichen.

---

## Chat D – Exklusive Checkpoint-Namensprüfung nach Lock-Übernahme (05.11.2026)

- **Basis-main:** `74548d3d5243485c05fa7cb26bf1cea945e6ce9b`.
- **Eigener Branch:** `fix/chat-d/checkpoint-name-race-20261105`.
- **Fach-/Testcommit:** `0216724630759ce853c722c05e904c39aad59289`.
- **Pull Request:** [#544](https://github.com/ManuEtt/Dnd/pull/544), Draft.
- **Problem:** `create_checkpoint()` prüfte Kollisionen nur vor `file_manifest()` und vor dem exklusiven Lock. Ein konkurrierender Lauf konnte den gleichen Version-/Zeitstempel-/Label-Namen zwischen Vorprüfung und `os.replace()` erfolgreich veröffentlichen; das zweite Programm hätte ihn überschrieben. `exists()` übersieht zudem hängende Symlinks.
- **IMPLEMENTIERT:** Die schnelle Prüfung erkennt auch Symlinks; die verbindliche zweite Kollisionsprüfung erfolgt innerhalb von `exclusive_checkpoint_output()`, vor Erzeugung/Veröffentlichung der vier versionierten Checkpoint-Artefakte. Bei Konflikt werden bisheriges LATEST-ZIP und `SHA256SUMS.txt` nicht verändert und die Sperre freigegeben.
- **Regressionen:** `scripts/tests/test_create_checkpoint.py` enthält (1) eine spät angelegte konkurrierende ZIP-Datei und (2) einen nach der frühen Prüfung angelegten hängenden Manifest-Symlink; beide müssen Abbruch, Unverändertheit der Bestandsartefakte und Lock-Freigabe nachweisen.
- **GETESTET:** Quell-/Testcode und Dateiabgrenzung auf aktuellem main geprüft; GitHub-Branch, Commit und PR erstellt. Kein vollständiger Testdurchlauf behauptet.
- **NICHT GETESTET:** Tatsächlicher `scripts/tests`-Python-Unittest-Lauf, Backend-/Flutter-/Android-CI auf finalem Dokumentations-HEAD, reales Android-Gerät.
- **Kompatibilität:** Keine JSON-/SQLite-Schemaänderung, kein Backup-/Spielstand-Upgrade, kein Versionswechsel, keine Änderung an bestehenden erfolgreichen Checkpoint-Ausgaben.
- **Konflikte:** Der inzwischen offene PR #543 betrifft `app/lib/domain/spellcasting_rules.dart` und seinen Dart-Test; keine Überschneidung mit den beiden Python-Fachdateien. Dokumentation wird additiv konsolidiert.
- **Nächster Schritt:** Finale GitHub-Actions-CI des PR-HEAD vollständig auswerten; bei Fehlern auf diesem Branch korrigieren; erst nach grüner CI und erneuter Main-Prüfung regulär integrieren.

---

## Integrationscheckpoint 04.11.2026 – Chats A–D

Ausgangs-main: `c8f25132a82bcf55368a79100e0c2ea5595140b6`. Integrationsbranch: `fix/chat-d/branch-migration-actions-20261104`. Die fünf Quell-HEADs aus PR #535 bis #539 werden mit echten Git-Commit-Eltern historienwahrend zusammengeführt; Fachcode und Tests bleiben unverändert. Die kombinierte CI sowie alle drei getrennten ABI-Builds und das Quell-Bundle sind bis zur GitHub-Abnahme **noch nicht als bestanden nachgewiesen**. Danach erst Integrationsmerge und Archivierung alter Branches. Keine SQLite-/JSON-Migration. [Vollständiger Bericht](parallel/INTEGRATION_20261104.md).

---

<!-- Historischer Zusatz aus PR #535 -->
## Chat C – Bestätigten EP-Fortschritt im Kampagnen-Dashboard ansagen (04.11.2026)

Branch `feat/chat-c/campaign-xp-progress-semantics-20261104`, Ausgangs-main
`17378018a6fc971aa723f0bfe817d040553fa020` ([Draft-PR #535](https://github.com/ManuEtt/Dnd/pull/535)).
`FantasyActiveHeroCard` beschriftet den existierenden, schreibgeschützten
EP-Fortschrittsbalken jetzt mit „Erfahrungsfortschritt: N Prozent“ und
unterdrückt seine doppelte technische Semantik. Unbestätigte EP liefern
weiterhin weder Balken noch erfundene Prozentzahl.
Drei neue Widgettests bei 320/360 dp, 200 % Schrift und 220 dp simulierter
Android-Tastatur prüfen korrekte Screenreaderansage, aktive Aktionen,
negativen EP-Fall und unveränderte Helden-JSON-Daten.
Fachdateien: `app/lib/ui/fantasy_campaign_dashboard.dart`,
`app/test/fantasy_campaign_xp_accessibility_test.dart`.
Gezielte Widget-CI [#41776172261](https://github.com/ManuEtt/Dnd/actions/runs/41776172261): 11 Tests grün, 2 Dart-Dateien formatiert. Neue volle GitHub-CI und echte Android-/TalkBack-/IME-Abnahme zunächst
**ausstehend**; keine automatische Mergefreigabe. Keine Regel-,
Persistenz-, Schema-, Asset-, Backend- oder Versionsmigration.
Chat D muss gemeinsame Dokumentation bei Integration additiv erhalten.

---

---

<!-- Historischer Zusatz aus PR #536 -->
---

## 04.11.2026 – Chat B: widersprüchliche StoryThread-IDs im Wiederaufnahmerückblick (PR #536)

- **Projekt:** Würfelraunen, Appversion gemäß aktuellem `app/pubspec.yaml` unverändert.
- **Ausgangs-main:** `c8f25132a82bcf55368a79100e0c2ea5595140b6`.
- **Branch:** `feat/chat-b/resume-lead-id-integrity-20261104`.
- **Pull Request:** [#536](https://github.com/ManuEtt/Dnd/pull/536), Draft.
- **Korrigierter Codecommit:** `0c9243b3d5f8cc1232372081403a963dcf864c09`; **korrigierter Testcommit:** `d8d12b3ee2aae27e1b415190fd0353ce73969284`. Formatfix `351f5a5c97af2387e3b9704b169ca90011a18487`, diagnostischer Workflow wieder entfernt. Finalen Branch-HEAD nach Dokumentation prüfen.
- **IMPLEMENTIERT:** `app/lib/story/campaign_resume_context.dart` zeigt offene StoryThreads nur bei eindeutiger, sicherer ID `[a-zA-Z0-9_-]{1,64}` an. Dubletten mit widersprüchlichen Stati werden in der reinen In-Memory-Leseansicht vollständig ausgeblendet; die vorhandene JSON-Importvalidierung weist doppelte Story-IDs bereits zurück. Der gültige Spielstand bleibt unverändert.
- **Regressionen:** Neuer `app/test/campaign_resume_lead_id_integrity_test.dart` mit vier Tests: contradiktorisch offene/geschlossene Dubletten, identische doppelte offene/unsichere IDs, richtige Reihenfolge/Limit eindeutiger Spuren sowie Ablehnung doppelter IDs beim JSON-Import und SQLite-Neustart mit eindeutigem offenen Strang.
- **GETESTET:** Repository/Masterprompt/Story-Architektur/PR-Pfade geprüft. CI [#41783012878](https://github.com/ManuEtt/Dnd/actions/runs/41783012878): Python, Backend, Dart-Format/Flutter-Analyse und gezielte Dialogtests grün, 3095 Flutter-Tests bestanden; zwei neue Tests scheiterten an falschen Erwartungen (unbestätigte Szene bleibt sichtbar, duplizierte JSON-IDs werden bereits abgewiesen). Beide im Commit `d8d12b3` korrigiert; vollständige CI des neuen HEAD noch ausstehend. [Vorgänger #531](https://github.com/ManuEtt/Dnd/pull/531) ist mit grüner finaler CI gemergt. Dieser grüne Vorgängerlauf ist **kein** Testnachweis für #536.
- **NICHT GETESTET:** Lokale Flutter-/Dart-Ausführung mangels installiertem SDK; vollständige Python-/Backend-/Dart-/Flutter-/Android-CI auf endgültigem PR-HEAD noch nicht abschließend nachgewiesen. Kein Realgerät-, Anbieter- oder Upgrade-Test.
- **BLOCKIERT:** Finale CI/Review, konfliktfreie README-/Checkpoint-Integration durch Chat D. Anderer offener PR #535 bearbeitet Chat-C-Dashboard statt Story-Fachcode.
- **MIGRATION:** Keine; JSON-/SQLite-Schema, Helden-TP, XP, Quests, Events und App-Version unverändert. Keine KI-Kosten.
- **NÄCHSTER SCHRITT:** CI auf dem finalen PR-HEAD vollständig kontrollieren, eigene Fehler im Branch korrigieren und Integrationsfreigabe bei Chat D vorbereiten.

---

<!-- Historischer Zusatz aus PR #537 -->
## Chat D – Gradle-Properties-Whitespace gegen Fehlannahmen absichern (04.11.2026)

- **Ausgangs-main:** `c8f25132a82bcf55368a79100e0c2ea5595140b6`.
- **Branch:** `fix/chat-d/gradle-properties-value-whitespace-20261104`.
- **Fach- und Testcommit:** `15304e04861aec5913a55ce312448f2a4cd80a8b`.
- **PR:** [#537](https://github.com/ManuEtt/Dnd/pull/537), Draft bis zur vollständigen CI.
- **Problem:** `unique_gradle_property` entfernte mit `strip()` echten Wertinhalt: Trailing-Whitespace und führende Unicode-Leerzeichen blieben in `java.util.Properties` erhalten, wurden vom Python-Prüfer aber ignoriert.
- **IMPLEMENTIERT:** Führende ASCII-Leerzeichen, Tabs und Form Feeds werden Java-konform ignoriert; der übrige unveränderte Wert muss den bestehenden strikten HTTPS-/SHA256-Regeln entsprechen.
- **Regressionen:** `scripts/tests/test_verify_project.py` mit drei Testmethoden und 22 Parametervarianten (10 fehlerhafte trailing-Zeichen, vier führende Unicode-Leerzeichen, acht positive Java-konforme führende ASCII-Leerzeichen).
- **GETESTET:** OpenJDK 21 `Properties.load(StringReader)` bestätigt in realer Java-Ausführung das Verhalten für ASCII-Space, Tab, FF, NBSP und Em-Space jeweils am Anfang/Ende.
- **NICHT GETESTET:** Tatsächliche Python-Projektunittests, vollständige GitHub Actions auf finalem HEAD, Flutter-/Backend-/Android-Gesamtabnahme und reales Android-Gerät. Keine davon als bestanden ausgeben, bis CI dies nachweist.
- **Betroffene Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Kompatibilität:** Kein Schema- oder Exportformatwechsel; keine SQLite-/JSON-/Spielstand-/Migrationsänderung; alte Wrapper-Konfiguration bleibt unverändert.
- **Abgrenzung:** Die zuvor offene Chat-C-PR #535 betrifft Flutter-UI, nicht die beiden Python-Dateien; gemeinsame Dokumente wurden additiv aktualisiert.
- **Nächster Schritt:** Finalen PR-HEAD mit allen GitHub-Actions-Gates prüfen und nur bei erfolgreicher Abnahme regulär integrieren.

---

---

<!-- Historischer Zusatz aus PR #538 -->
## 04.11.2026 – CHAT A: Waldläufer „Unermüdlich“ gegen ungültige Klassenprofile absichern (PR #538)

- **Ausgangs-main:** `c8f25132a82bcf55368a79100e0c2ea5595140b6`; **Arbeitsbranch:** `feat/chat-a/ranger-tireless-class-preflight-20261104`; **Fach-/Test-HEAD:** `58fa652fef01cb25d7fdae553364b31947cbd06a`.
- **Ausgangsproblem:** Direkt an `SrdRangerTirelessRules` übergebene Klassen-Snapshots wurden ohne Prüfung von Haupt-/Nebenklasse, Alias-Dopplung oder inkonsistenten Stufen ausgewertet; dadurch konnten die SRD-5.2.1-Waldläufermerkmale *Tireless* / Unermüdlich ab Stufe 10 zu Unrecht verfügbar erscheinen.
- **Implementiert:** `app/lib/domain/srd_ranger_tireless_rules.dart` prüft die Klassenprofile vor temporären TP, Magieaktion/W8 und automatischer Erschöpfungsreduktion. Bei ungültigen Profilen nur neutrale lesende Ergebnisse; ausdrücklich bestätigte Magieaktion wird vor Zufall und Ressourcenverbrauch abgelehnt. Gültige Aliase und gemischte Kämpfer-/Waldläuferklassen bleiben gültig.
- **Neue Regressionen:** `app/test/srd_ranger_tireless_class_preflight_test.dart`, sieben negative Profile (u. a. unbekannte Klasse, Doppel-Ranger, verwaiste Zweitklasse, unzulässige Stufen), positive gültige Einzel-/Mehrklasse, unverändertes Ausgangs-JSON und keine RNG-Verwendung bei Ablehnung.
- **Daten-/Schnittstellenschutz:** Keine Änderung an `models.dart`, `game_engine.dart`, `services/`, `data/`, Story/UI/Backend, SQLite3/JSON1; keine Migration. Register `CLASS-WALDL-UFER-10-BASE-TIRELESS-0` bleibt `partial`.
- **Tests/CI:** Quell- und Git-Diff geprüft; GitHub Actions, `flutter analyze`, `flutter test` und APK auf dem finalen dokumentierten PR-HEAD getrennt zu kontrollieren; vor Abschluss keine grüne CI behauptet.
- **Regelquelle:** <https://www.dndbeyond.com/srd>, SRD v5.2.1, Classes / Ranger 10 / Tireless; CC BY 4.0.
- **PR:** <https://github.com/ManuEtt/Dnd/pull/538> (Draft), Integration durch CHAT D nach bestandener finaler CI und konfliktfreiem Main-Abgleich.
- **Nächster konkreter Schritt:** Klassen-/Quellenvalidierung einer anderen spezialisierten SRD-Regelfunktion nur nach erneuter Prüfung offener PRs und ihrer Dateilisten.


---

---

<!-- Historischer Zusatz aus PR #539 -->
## Chat A – 04.11.2026: Hexenmeister-Klassenprofilprüfung vor Magischer List (PR #539)

- **Branch/PR:** `feat/chat-a/warlock-magical-cunning-class-preflight-20261104` / https://github.com/ManuEtt/Dnd/pull/539 (Draft). **Main-Basis:** `c8f25132a82bcf55368a79100e0c2ea5595140b6`. **Fach-/Testcommit:** `86c83b5c93610285866e1717e65ac0a1d8e582b5`.
- **Ausgangsproblem:** Die Levelprüfung in `SrdWarlockMagicalCunningRules` übernahm aus `SpellcastingRules.pactClassLevel` Stufen aus nicht validierten Klasse-/Alias-Kombinationen. Unplausible Legacy-Objekte konnten das bestätigte 1-Minuten-Ritual für Paktplatzregeneration auslösen.
- **Implementiert:** nullable, ausschließlich lokale Klassenprofilprüfung; ungültige Profile erlauben weder `maximumUses` noch `maximumRecoveredSlots`; mutierender Ritualzugriff scheitert vor Verbrauch mit `FormatException`. Gültige Klasse Stufe 1 bleibt mit `StateError` gesperrt; SRD-Aliase/Mehrklasse und Eldritch Master Stufe 20 bleiben funktionsfähig.
- **Dateien:** `app/lib/domain/srd_warlock_magical_cunning_rules.dart`, neue `app/test/srd_warlock_magical_cunning_class_preflight_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **Tests:** 12 neue deterministische Fälle (9 ungültige Profile, 3 positive/negative Schwellen/Multiclass), unveränderter Eingabezustand und unberührte Paktplätze bei Ablehnung. Lokales Dart/Flutter nicht vorhanden. **CI auf finalem PR-HEAD noch nicht als bestanden bestätigt**; Python/Backend/Flutter/Debug-APK durch PR-Actions prüfen; keine Tests deaktiviert.
- **Kompatibilität:** Keine neuen Modelle, Feldeinträge, Schema- oder Versionsänderungen, keine Migration; SQLite 3 / JSON 1 unverändert. Allgemeine Paktmagievalidierung in `SpellcastingRules` ist ausdrücklich nicht Teil dieses PRs.
- **Quelle:** SRD 5.2.1, *Warlock Level 2 Magical Cunning / Level 20 Eldritch Master*, Wizards of the Coast LLC, CC BY 4.0, https://www.dndbeyond.com/srd; `CLASS-HEXENMEISTER-2-BASE-MAGICAL-CUNNING-0` bleibt `partial`: Ritualdauer, Unterbrechungen und Geräterevision nicht neu implementiert.
- **Konflikte/Blocker:** PRs #535–#538 (C/B/D/A) ändern keine der beiden Fachdateien; README und zentraler Checkpoint werden bei Chat D additiv konsolidiert. CI-Endnachweis, D-Review, Gerätetest offen.
- **Nächster Schritt:** Nur nach konfliktfreier aktueller PR-/Main-Prüfung die Klassenprofilgrenze der **gewöhnlichen Paktmagie** in `SpellcastingRules.pactClassLevel` separat untersuchen; Akzeptanz: keine unverdienten Paktplätze bei doppelten/ungültigen Klasse-Aliassen, gültige Altcharaktere und Casts unverändert, keine stillschweigende Speicherung, eigene Regressionen und vollständige CI.

---

---

## Chat D – Gradle-Properties-Parser: Unicode-Scheinzeilen verhindern (03.11.2026)

- **Main-Basis:** `7be2135f5046c4139a7340cc2bfa876a7d311c93`.
- **Eigener Branch:** `fix/chat-d/gradle-properties-physical-lines-20261103`.
- **Code- und Testcommit:** `ab0a8c8827dbfc092d53ca048be24e13c1b23a64` (Dokumentations-HEAD in PR #528 prüfen).
- **Pull Request:** [#528](https://github.com/ManuEtt/Dnd/pull/528), Draft.
- **Problem:** Python-`str.splitlines()` trennt zusätzlich an U+0085, VT, U+2028/U+2029. Java Properties sieht dort keine physischen Zeilenenden. Ein Kommentar konnte nach dem Unicode-Zeichen einen scheinbar aktiven Wrapper-URL-/Checksum-Eintrag enthalten.
- **IMPLEMENTIERT:** `scripts/verify_project.py` verwendet `re.split(r'\r\n|\r|\n', text)` für nur CR, LF und CRLF; übriges Java-Properties-Key-/Continuation-Verhalten unverändert.
- **Regressionen:** `scripts/tests/test_verify_project.py`: (1) falsche Pflichtwerte aus Kommentaren abweisen, (2) gültige kommentierte Unicode-Sequenzen ohne fälschliche Duplikate akzeptieren, (3) CR-/LF-/CRLF-Eingaben weiter akzeptieren.
- **GETESTET:** GitHub-Actions [Run 41713843451](https://github.com/ManuEtt/Dnd/actions/runs/41713843451) auf ursprünglichem PR-HEAD `1e04364c63bf1890c716adae2fe7b76dad356f6a` vollständig erfolgreich: Python-/Domain-/SRD-Skripte, Backend, Flutter, Android-Debug-/Alpha-APK, native Backuptests und Quellcode-Checkpoint. Eine neue gemeinsame CI für den Integrations-HEAD ist gesondert erforderlich.
- **NICHT GETESTET:** Finale kombinierte CI des Integrationscommits, reales Android-Gerät und Altspielstand-Upgrade.
- **BLOCKIERT:** Kein GitHub-Clone per lokalem Netz-DNS; kein Flutter-/Dart-SDK in dieser Ausführungsumgebung. CI muss den finalen Commit prüfen.
- **Auswirkungen:** Vorhandene SQLite-/JSON-Spielstände, Android-Backupformat, Rule-/Storymodule, App-Version und Migrationen unberührt.
- **Betroffene Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktabgrenzung:** Keine der beim Arbeitsbeginn offenen A/B/C/D-PRs ändert die beiden Python-Fachdateien; Dokumentationskonsolidierung beim späteren Merge ausschließlich additiv.
- **NOCH NICHT IMPLEMENTIERT:** CI-Abnahme und reguläre Integration dieses Draft-PRs. Keine Branchbereinigung.
- **Nächster Schritt (DoD):** Den *finalen* PR-HEAD von #528 in GitHub Actions mit erfolgreicher Python-/Backend-/Flutter-/Android-CI belegen; bei Fehlern auf diesem Branch korrigieren und erneut testen.


---

## Chat D – UTF-8-Bytegrenze beim JSON-Import (02.11.2026)

- **Basis-main:** `84437e4e92d735e179bb2585427b46a10451951d`.
- **Branch:** `fix/chat-d/utf8-import-size-limit-20261102`.
- **Code-/Test-HEAD vor Dokumentation:** `f3359b826f65027979b6e9af09640ff304a1188f`.
- **Pull Request:** [#502](https://github.com/ManuEtt/Dnd/pull/502).
- **Problem:** Importgrenze von 10 MiB prüfte UTF-16-Codeeinheiten statt
  tatsächlicher UTF-8-Bytes; große Unicode-JSONs konnten durchrutschen.
- **Änderung:** Begrenzung auf maximal 10 MiB UTF-8 vor JSON-Parsing;
  schneller `String.length`-Vorfilter erhalten, identische Fehlermeldung.
- **Regressionen:** `app/test/storage_repository_test.dart` schützt
  oversized Unicode + erhaltene alte Kampagne/Revision sowie erlaubte
  Unicode-Importe einschließlich Emoji.
- **Betroffen:** `app/lib/data/sqlite_campaign_repository.dart`,
  `app/test/storage_repository_test.dart` und diese drei Dokumentationen.
- **GETESTET:** GitHub-Dateiupdates/PR-Erstellung bestätigt;
  keine lokale Flutter-Ausführung, keine CI für den finalen Stand behauptet.
- **NICHT GETESTET:** gezielte Flutter-SQLite-Tests, vollständige
  Flutter-/Backend-/Python-/Android-CI und Realgerät.
- **Kompatibilität:** SQLite 3, JSON 1, alte Spielstände, Exportformat und
  Versionsnummer unverändert; keine Migration.
- **Koordination:** weitere offene A/B/C/D-PRs ändern andere Fachdateien;
  README-/Checkpoint-Änderungen beim Merge additiv konsolidieren.
- **Nächster Schritt:** vollständige PR-CI auf finalem HEAD auswerten und
  ausschließlich nach erfolgreichem Lauf den Integrationsreview beginnen.

---

# Chat A – SRD Metamagie: versionierte Wahl und Ersatzregeln (02.11.2026)

**Basis-main:** `885580202caeafc9787538b6dc1c833b3190a529`.
**Branch:** `feat/chat-a/metamagic-choice-proof-20261102`.
**Offizielle Quelle:** SRD 5.2.1, Sorcerer /
Metamagic Options, CC BY 4.0.

**IMPLEMENTIERT:** standalone
`SrdMetamagicChoiceRecord` JSON1 mit
streng bestätigten Rohklassenetiketten,
eigenem Sorcererklassenlevel, amtlicher
Optionsliste und exakter SRD-Anzahl
2/4/6 bei 2/10/17. Klassenlevelaufstieg
erlaubt genau zwei neue Optionen an
10/17 sowie optional höchstens eine
Ersetzung. Andere Klassenaufstiege
grantieren keine neue Metamagieoption.
Falsche Klassen-/Level-, Options- und
Schema-Behauptungen werden abgewiesen.

**TESTS:** zwölf neue deterministische
Domain-/JSON-/SQLite-/Revisionsgruppen
in `app/test/srd_metamagic_choice_record_test.dart`,
inclusive Alt-JSON, Level-Boundaries,
duplizierte/fingierte Namen, Multiclass,
stale Identität, Restart, Retry, Konflikt.
CI- und Android-Ergebnis nur mit finalem
Workflowbeleg ausweisen.

**GRENZEN:** Keine Kopplung an das
bestehende `HeroCharacter`-Modell,
kein automatisch persistierter
Metamagiebeleg, kein bestätigtes
Ereignis und keine echte Casting-
oder Sorcery-Point-Buchung.
Das eigenständige JSON ist kein
manipulationssicherer Besitzbeleg.
PR #463 und #478 bleiben unberührt;
Schema SQLite3/JSON1 unverändert.
Gemeinsame Checkpoints und README
bei Integration durch Chat D additiv
zusammenführen.
[SRD-Fachbeleg](SRD_METAMAGIC_CHOICE_RECORD_20261102.md).

**NÄCHSTER SCHRITT:** bestätigte
Metamagiewahl nach koordiniertem
Merge in das persistente Heldenmodell
integrieren und mit Distant Spell
nur im revisionsgeschützten gemeinsamen
Casting-Commit verwenden.

---

# Codex-Checkpoint – Gesamtintegration zu Issue #425

## Chat C – 02.11.2026: Mehrgegner-Initiative mit großer Schrift und IME

- **Ausgangs-main:** `885580202caeafc9787538b6dc1c833b3190a529`.
- **Branch:** `feat/chat-c/tracked-initiative-ime-20261102`.
- **Pull Request:** [#488](https://github.com/ManuEtt/Dnd/pull/488) (Draft).
- **Code-/Testcommit:** `4fc35cbb35f43142b98e700e52656b22f40fcd0c`.
- **Implementiert:** `TrackedCreatureInitiativeDialog` mit einem
  AlertDialog-Scrollbereich, kompakten Insets, größeren Dropdowns,
  visuellen Kurztexten bei 200 % ohne Verlust der TalkBack-Langtexte
  und zugänglicher Validierungsfehlermeldung.
- **Tests hinzugefügt:** fünf Widgetfälle in
  `app/test/tracked_creature_initiative_ime_test.dart`
  (320/360 dp, 200 %, 220 dp IME; Abbruch, Erfolg, Fehler und
  unveränderte Kampagnen-JSON-Snapshots).
- **Teststand:** Flutter/Dart lokal nicht installiert; CI am finalen
  Commit zum Zeitpunkt der Eintragung noch nicht belegt. Echte
  Android-/TalkBack-/IME-/Upgrade-Tests sind noch offen.
- **Kompatibilität:** Keine Änderungen an Regeln, GameController,
  Kampfzustand, SQLite, JSON, Version oder gespeicherten Spielständen.
- **Parallelität:** PR-Pfadüberschneidungen ausgeschlossen, gemeinsame
  README-/Checkpoint-Ergänzungen durch Chat D beim Merge konsolidieren.
- **Nächster Schritt:** Echten Touch-/TalkBack-Test der
  Mehrgegner-Initiative auf einem schmalen Android-Gerät mit Tastatur
  und 200 % Schrift durchführen.

---

Stand: 31.10.2026, UTC. Produkt **Würfelraunen – Der lebendige Spielleiter**,
Alpha **0.8.49+99**. Dieser neue Live-Status ersetzt widersprüchliche historische
Momentaufnahmen; die vollständige additive Vereinigung ist bytegenau unter
`docs/history/migration_20261030/` archiviert, samt Manifest.

- **Auftrag:** alle vorhandenen Entwicklungsbranches fachlich geprüft migrieren,
  Integrationsfehler beheben, anschließend gesichert bereinigen und #425 lösen.
  Die ausdrückliche Nutzerweisung erweitert den bisherigen Chat-A-Bereich.
- **Basis-main:** `6465a4b2fc8d42ae7aab596ac26e85d61d2b8f49`.
- **Abschlussbranch:** `docs/migration-issue425-acceptance-20261031`.
- **Produkt-Main:** `47ab002872b7d46daeae03bb558258cf2ea73e4a`,
  regulärer Historiennachtrag #444 nach Gesamtmerge #440 (`72ba9d2e`).
  Alle offenen Ursprungs-PRs dadurch automatisch als übernommen geschlossen.
- **Kombinierter Fachstand:** `b0a4211c` (vollständig über Git auflösen).
  Gesamt-PR #440 ist mit finalem HEAD `ea4561f4` regulär integriert;
  beide vollständigen Main-CIs auf `72ba9d2e` und `47ab0028` sind erfolgreich.
- **Inventar:** anfangs 46 Remote-Referenzen mit Main / 41 offene PRs; zusätzlich
  während der Prüfung #437 mit eigener gesicherter Referenz aufgenommen.
  Alle 47 dokumentierten Heads sind Vorfahren des kombinierten Fachstands.
  Quelle: `docs/parallel/MIGRATION_BRANCHES_20261030.json`.

## IMPLEMENTIERT

Alle Regel-, Story-, UI- und Infrastrukturpakete regulär mit Historie vereinigt.
Nur Dokumentationskonflikte, plus ein reiner Kommentarunterschied der beiden
Casting-Time-Versionen. Technische Quellen erhalten; zwei zusätzliche geprüfte
Konzentrationskorrekturen und ein NPC-Identitätsfix mit roten Gegenproben ergänzt.
Details und ursprüngliche PR-Zuordnung: `docs/parallel/ALL_BRANCHES_MIGRATION_20261030.md`
und die vier Fachberichte `CHAT_{A,B,C,D}_*MIGRATION*20261030.md`.

Shared-Modelle und JSON-/SQLite-Schemas bleiben kompatibel: SQLite **3**, äußeres
JSON **1**. Keine Migration und keine stille Neuberechnung älterer Charaktere.
Story-/KI-Ausgaben dürfen weiterhin keine bestätigten Regelzustände verändern.
SRD-Lizenzhinweise bleiben erhalten, keine externen KI-Kosten ausgelöst.

## GETESTET

Vier getrennte Gruppen: 171 neue/angepasste Regeltests plus 125 bestehende
Regelregressionen; 89 Story-/Persistenztests, 55 UI-Tests, 11 Outbox-/SQLite-Tests;
258 Pythonfälle und je nach Teilgruppe 73/75 Backendfälle. Analyse/Format und
Modulgrenzen bestanden. Dies sind Teilpaketnachweise, keine Gesamtabnahme.

**Vollständige Main-CI [41180122526](https://github.com/ManuEtt/Dnd/actions/runs/41180122526)**
auf `72ba9d2e06e7121f955832b4ad22223f64f7c343`: **completed/success**.
Tatsächliche Logs: **2.710 Flutter / 258 Python / 76 Backend**, 20 zusätzliche
gezielte UI-Fälle, Format 576 Dateien ohne Änderungen, Analyse ohne Befund,
Backend-Typecheck/Build und lokaler Protokollsmoke, Debug-APK, native Gradle-Tests,
drei optimierte ABI-APKs sowie Source-/Alpha-Pakete bestanden.
Der lokale vollständige Flutter-Lauf endete durch Sitzungsunterbrechung bei
1.154 erfolgreichen Fällen; kein Vollpass und keine Hintergrundfortsetzung.
**Vollständige Main-CI [41183481979](https://github.com/ManuEtt/Dnd/actions/runs/41183481979)**
auf `47ab002872b7d46daeae03bb558258cf2ea73e4a`: **completed/success**.
Tatsächliche Logs: **2.710 Flutter / 262 Python / 76 Backend**, 20 zusätzliche
UI-Fälle, Format 576 unverändert, Analyse/Backend-Build/Protokollsmoke sowie
Debug-/native-/drei ABI-/Source-/Alpha-Schritte erfolgreich.
Auch lokal 262 Pythonfälle mit vollständiger Git-Ancestry, Projekt-/Importgrenzen-
und SRD-Prüfer bestanden. Kein Test deaktiviert.

[Cleanup 41184619156](https://github.com/ManuEtt/Dnd/actions/runs/41184619156):
**completed/success**. Frischer unabhängiger Check vom 31.10.2026, 08:27 UTC:
**53/53 Altbranch-Heads sind Main-Vorfahren, remote abwesend und exakt archiviert**.
Maschinenlesbarer Nachweis: `docs/parallel/MIGRATION_ACCEPTANCE_20261031.json`.
53 = 46 erfasste Entwicklungsheads einschließlich #437, Gesamtbranch #440 und
sechs später angelegte Integrationsbranches einschließlich #444.
PRs #446–#448 wurden erst anschließend als neue Arbeit begonnen und bleiben
aktiv geschützt. Keine globale Behauptung, dass nur Main oder keine PRs existieren.

## NICHT GETESTET

Reales Android-Gerät, TalkBack, tatsächliches Altversionsupgrade, produktive
Release-Signierung und echter externer KI-/Sprachbetrieb. Eine gebaute APK
ersetzt diese Abnahmen nicht.

## BLOCKIERT

Die fachliche Migration und Bereinigung aller 53 erfassten Altbranches ist
abgenommen. Kein Code-/SDK-/GitHub-Zugriffsblocker; kein Android-Testgerät.
Abschluss-PR #445 enthält ausschließlich dokumentierte Endergebnisse und den
Branch-/Archivnachweis. Seine statischen Prüfungen und reine Baumgleichheit
von `app/`, `backend/`, `scripts/` und `.github/` gegenüber Produkt-Main `47ab0028`
sind gesondert zu prüfen. Eigene Abschlussbranch erst nach erfolgreicher
Abnahme und unverändertem Head archivieren/löschen; Issue #425 anschließend
mit den tatsächlichen Belegen schließen. Neue aktive PRs #446–#448 schützen.

## NOCH NICHT IMPLEMENTIERT

Sechs neue SRD-APIs sind weiterhin Standalone-Domänenbausteine ohne komplette
UI-/Controller-/Persistenzanbindung: Mehrziel-Geschoss, TP-Vorschau,
Zauber-Aktionsökonomie, Materialwerte und zwei Konzentrationshelfer.
Vollständiger Charakterassistent und vollständiges SRD-Regelwerk bleiben offen.
1.419 Prüfaufträge und neun Inventurlücken erlauben keine globale Abschlussquote.

## Sicherung und Wiederaufnahme

Ausgangs-Main-ZIP und Bundle sämtlicher ursprünglichen Remote-Heads liegen unter
`/workspace/artifacts/migration-issue425-20261030/ausgang/`. Jede während der
Bestandsaufnahme erfasste Spitze ist remote über
`archive/pre-migration-20261030/<Branch>-<SHA12>` erhalten. Endartefakte und
Öffentliche geprüfte Produktartefakte aus Main-CI `41183481979`:
[Source-ZIP/Patch/Manifest/History-Bundle](https://github.com/ManuEtt/Dnd/actions/runs/41183481979/artifacts/13036032830) und
[ARM64-Alpha/Quellen](https://github.com/ManuEtt/Dnd/actions/runs/41183481979/artifacts/13036442277).
CI-Patchbasis: `72ba9d2e06e7121f955832b4ad22223f64f7c343`. Bereits integriertes
Main nicht erneut patchen. Der folgende Dokumentationsabschluss ist kein
neuer fachlicher Appstand; finale Artefakte über den jeweiligen echten CI-Lauf prüfen.

1. Main, alle offenen PRs, Branches und jüngste CI erneut live prüfen.
2. Gesamtintegrations-PR und Report lesen; bereits übernommene Features nicht
   neu entwickeln oder alte Patches erneut auf Main anwenden.
3. Prüfungen: `bash scripts/check.sh`, Debug-Build, native Gradle-Tests und finale
   PR-/Main-CI; aktuelle Fehler zuerst beheben.
4. Die 53 alten Branches sind bereits nachgewiesen bereinigt. Keine entfernten
   Entwicklungsbranches als neue Arbeit rekonstruieren; aktive neue PRs gesondert prüfen.
5. Keine Hintergrundausführung oder automatische Wiederaufnahme behaupten.

**Genau ein nächstes Entwicklungspaket nach Integrationsabschluss:** normale
Mehrklassen-Zauberplätze für bestätigte SRD-Klassenaliasnamen kanonisieren.
Akzeptanz: `Wizard`/`Magier` und andere erlaubte Caster-Aliase ergeben identische
Slots; Pact Magic bleibt separat; unbekannte Namen werden nicht geraten;
Domain-/Speicher-/Retry-Regression und finale CI. Zuvor neue Parallel-PRs abgleichen.

## Chat B – verzögerte KI-Antwort nach SQLite-Neustart (31.10.2026)

Ein neuer Flutter-Regressionstest schützt vor einer Story-Provider-Antwort, die erst nach einer parallelen, bereits bestätigten SQLite-Änderung ankommt. Der positive Gegenfall bestätigt genau einen narrativen Spielzug; der Konfliktfall bewahrt Journal, NPC-Notizen, Story-Fäden, Heldenzustand und rekonstruierte Kampagne. Branch `feat/chat-b/delayed-story-response-restart-20261031` von `47ab002872b7`; CI-Ausführung dieses Pakets steht bei Erstellung noch aus. Kein Schemawechsel, keine neuen API-Kosten.

> **Paralleler CHAT-C-Entwicklungsbranch (31.10.2026):**
> [Draft-PR #447](https://github.com/ManuEtt/Dnd/pull/447) schützt die
> Flutter-Kampfchronik vor der Anzeige unbestätigter Treffer-/Schadensdetails
> bei einer offenen Schildreaktion. Neue Widgettests für 320/360 dp,
> 200 % und Semantics hinzugefügt, aber bis zur erfolgreichen GitHub-CI nicht
> als bestanden melden. Code-HEAD `5f951e9b06b08956e9d86fa084b53699964f06c7`;
> eigenes Detailprotokoll in `docs/parallel/CHAT_C_CHECKPOINT.md`.
> PR #445 bearbeitet ebenfalls zentrale Dokumentation: vor Merge
> konfliktfrei konsolidieren, bestehende Integrationseinträge erhalten.

## 31.10.2026 – Chat A: Zauber-Preflight + Kampfaktion kombiniert (Staging)

- **Aktueller Ausgangs-main:** `47ab002872b7d46daeae03bb558258cf2ea73e4a`; **eigener Branch:** `feat/chat-a/spell-turn-atomic-staging-20261031`.
- **Vorheriger beobachteter Zustand:** PR #432 war nach vollständiger GitHub-CI #41123342877 erfolgreich integriert; vor Arbeitsbeginn keine offenen Pull Requests. GitHub-`main`-CI für #425 auf `47ab0028` war bei letzter Sichtung noch `in_progress`; Issue #425 blieb offen. Unbestätigte Abschlussangaben nicht aus diesem Checkpoint ableiten.
- **IMPLEMENTIERT:** `app/lib/domain/srd_spell_turn_transaction_rules.dart`, ausschließlich explizite `prepare`/`stageConfirmed`-Schnittstelle. Kombiniert die vorhandenen, zuvor unabhängigen Zauber- und Action/Bonus-Action-Nachweise. Nach der erneuten Snapshotvalidierung entsteht ein gemeinsamer **nicht persistierter** Held-/Encounter-Vorschlag mit genau einem verbrauchten Slot und dem zutreffenden Aktionsflag, unveränderte Ursprungsobjekte. Keine Story-/KI-Vertrauensannahmen.
- **TESTS ERSTELLT:** `app/test/srd_spell_turn_transaction_rules_test.dart`, neun deterministische Gruppen: Magic/Bonus, Turn-Slot-Limit, Cantrip, Action Surge, Ablehnung ohne bestätigte Wirkung, stale Hero-/Encounter/JSON/Retry, unbekannter oder geänderter Nicht-Kampfstatus, keine Trigger-/Langzeitzauber, unveränderte Ausgangskonzentration.
- **GETESTET:** Aktuellen Repository-/PR-/Issue-/CI-Zustand und relevante Regelmodule geprüft. **NICHT GETESTET:** Dartformat, Flutteranalyse, gesamte Testsuite, Android-APK und Realgerät des neuen finalen Commits bei Erstellung; CI folgt im eigenen Draft-PR.
- **KEINE MIGRATION:** `models.dart`, `game_engine.dart`, Controller, SQLite/JSON/Events, Backend, UI/Story und Version unverändert. Quelle: SRD 5.2.1, Playing the Game und Spells / Casting Time, CC BY 4.0, Status `partial`. Details: `docs/SRD_SPELL_TURN_TRANSACTION_STAGING.md`.
- **NICHT IMPLEMENTIERT:** Persistenter atomarer Commit unter gesperrter Kampagnenrevision und integrierter Legacy-/Controller-Aufruf. Dies muss mit Chat D und positiven/negativen SQLite-/Neustarttests erfolgen.
- **NÄCHSTER SCHRITT:** Nach erfolgreicher GitHub-CI und Review das gestagte Ergebnis in die bestehende Event-/SQLite-Transaktion überführen; Issue #425 separat durch den Integrationsverantwortlichen abschließen.

## 31.10.2026 – CHAT D: native Unicode-Zeilentrenner für Backup-Dateinamen sperren

- **Basis-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`; **Branch:** `fix/chat-d/backup-unicode-separators-20261031`; **PR:** [#449](https://github.com/ManuEtt/Dnd/pull/449) (Draft).
- **Implementierungs-Commits:** `147b86ad80ed32b1bdcddd940dbc492312db7909`, `3a32be9c74d79a141602f4461db4714d38902a0c`.
- **IMPLEMENTIERT:** Der native `JsonBackupIo.isSafeName`-Code erkennt Unicode-Zeilentrenner/Absatztrenner (Zl/Zp) zusätzlich zu vorherigen ISO-/FORMAT-/Surrogat-Sperren. Regressionen testen U+2028, U+2029, U+0085 und sichtbare, weiterhin gültige Unicode-Dateinamen.
- **GETESTET:** Implementierungs-/Testdateien auf Branch gesichert. Noch keine erfolgreich abgeschlossene CI auf dem finalen Dokumentations-Commit bestätigt.
- **NICHT GETESTET:** finale Python-, Backend-, Flutter-, native Gradle-/JUnit-, APK-Gesamtsuite sowie realer Android-SAF-Dateidialog.
- **BLOCKIERT:** kein lokaler GitHub-Checkout über DNS und kein lokales Flutter-SDK. Remote-CI ist der Abnahmeweg.
- **Migrationen:** keine Änderungen an Datenbank, JSON, Spielständen, Import-/Export-Schema, Version, Berechtigungen oder Rule-/Story-Grenzen.
- **Nächster Schritt:** endgültigen Actions-Lauf auf PR #449 prüfen, bei Erfolg nach konfliktfreiem main-Abgleich Review; ohne final-grüne CI keine Integration.

---

## 31.10.2026 – Chat D: ZIP-Pfadschutz, PR #451

- Ausgangs-main: `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- Branch: `fix/chat-d/archive-unicode-controls-20261031`; technischer Commit:
  `59757423be3bbd47be9a39a1a187a1cb3baee71e`.
- PR: https://github.com/ManuEtt/Dnd/pull/451 (Draft, noch kein Merge).
- IMPLEMENTIERT: Windows-portable Source-ZIP-Komponenten verweigern neben den
  bisherigen ungültigen Zeichen nun Unicode-Kategorien Cc/Cf/Cs/Zl/Zp.
  Vier neue Python-Testmethoden prüfen Negativ-/Positivfälle sowie
  unveränderte Prüfsummen/ZIPs bei abgelehnter Veröffentlichung.
- GETESTET: noch kein vollständiger Projekt- oder CI-Lauf auf finalem PR-HEAD
  belegt; Testcode ist nicht gleich bestandenem Test.
- NICHT GETESTET: Python-Gesamtsuite, Flutter/Android, Backend, APK, reales Gerät
  (vorliegende CI-Läufe anderer Commits sind kein Freigabenachweis).
- BLOCKIERT: lokale GitHub-Klonung durch DNS nicht möglich; Flutter/Dart fehlen.
  Andere A/B/C/D-PRs #446–#449 bleiben unverändert. Gemeinsame Dokumentation
  bei Integration verlustfrei zusammenführen.
- Keine Spielstand-, Datenbankschema-, JSON-, Regel- oder UI-Migration.
- Nächster Schritt: PR #451 auf finalem HEAD vollständig in GitHub Actions
  prüfen und gegen die anderen offenen PRs auf Dateikonflikte nachkontrollieren.


---

## 01.11.2026 – Chat D: sichere APK-ZIP-Mitgliedsnamen (PR #460)

- **Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Branch:** `fix/chat-d/apk-unicode-entry-names-20261101`.
- **Technische Commits:** `1b5928ded1bd14fbe204b0bd82b725dc40b08a93`,
  `14431b670ae4a6cd0c8b87d6d98d2d6be7d8ce88`.
- **Implementiert:** `scripts/prepare_alpha_release.py` verwirft Unicode-
  Steuer-, Format-, Surrogat- und Unicode-Zeilen-/Absatztrennzeichen in
  APK-ZIP-Einträgen vor CRC-Validierung und Release-Publikation.
- **Regressionstests geschrieben:** fünf positive/negative Methoden in
  `scripts/tests/test_prepare_alpha_release.py`, einschließlich unversehrter
  vorheriger Releases und sichtbarer Unicode-Dateinamen.
- **GETESTET:** CI auf finalem PR-HEAD zum Zeitpunkt der Dokumentation
  noch nicht bestätigt. In dieser Sitzung lokaler GitHub-Checkout wegen
  DNS-Fehler nicht möglich; Flutter/Dart nicht vorhanden.
- **NICHT GETESTET:** Python-Gesamtsuite, Backend/Flutter, native Android-
  Prüfungen, APK-Erstellung und Realgerät auf **diesem** Commit.
- **BLOCKIERT:** definitive GitHub-Actions-Abnahme und spätere additive
  Dokumentationsintegration mit aktiven A/B/C/D-PRs.
- **Migration:** keine. SQLite-/Spielstand-/Exportformate, SRD-Regeln,
  Backend und Android-Berechtigungen bleiben unverändert.
- **Nächster konkreter Schritt:** finale CI für PR #460 verifizieren,
  bei Defekt im selben Branch korrigieren; kein ungeprüfter Merge.


---

## 01.11.2026 – Chat D: Unicode-sichere Gradle-Wrapper-JAR (PR #462)

- **Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Arbeitsbranch:** `fix/chat-d/gradle-wrapper-unicode-entries-20261101`.
- **Code-Commit:** `2616c50fff45e64f9d577b3d3bf93d0dab5ad9ca`.
- **Test-Commit:** `5188d18ec791803ff79b21e91c00da230c344cc6`.
- **PR:** https://github.com/ManuEtt/Dnd/pull/462 (Draft).
- **IMPLEMENTIERT:** `scripts/verify_project.py` validiert zusätzliche Unicode-
  Kategorien `Cc/Cf/Cs/Zl/Zp` in JAR-ZIP-Mitgliedsnamen vor CRC und
  Gradle-Startklassenprüfung. Keine bestehende Schutzprüfung entfernt.
- **REGRESSIONEN:** Vier Python-Testmethoden in
  `scripts/tests/test_verify_project.py` einschließlich negativer
  Metadatenfälle und gültiger internationaler Ressourcennamen.
- **GETESTET:** PR-CI auf endgültigem Dokumentationscommit noch ausstehend.
  Geschriebene Tests sind kein Beleg für ausgeführte Tests.
- **NICHT GETESTET:** endgültige Python-/Backend-/Flutter-/Android-CI,
  APK-Build und echtes Android-Gerät auf diesem HEAD.
- **BLOCKIERT:** CI-Nachweis und koordinierte spätere Integration;
  in dieser Laufzeit kein lokal nutzbarer GitHub-DNS-Zugriff, kein Flutter/Dart.
- **Keine Migration:** unveränderte SQLite-/JSON-/Spielstand- und
  Gradle-Buildversion; kein geändertes Android-Berechtigungsmodell.
- **Parallelität:** Alle zum Branchstart offenen PRs #446–#461
  fachdateibezogen abgeglichen, keine Überschneidung mit diesen beiden
  Python-Dateien. README-/Checkpoint-Inhalte vor Merge additiv konsolidieren.
- **Genau nächster Schritt:** CI auf finalem PR #462 überprüfen,
  bei Defekt im eigenen Branch korrigieren und nicht ungeprüft mergen.

---

## 01.11.2026 – Chat D: koordinierte Integration der Unicode-ZIP-Schutzpakete

- **Basis-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Branch:** `chore/chat-d/integrate-unicode-zip-guards-20261101`.
- **Quell-PRs/Final-HEADs:**
  - #451 Source-ZIP `33463cc1c8719bbfb5aa0139497ca3a0a45c1cd0`;
    GitHub Actions #41244456398 `completed/success`.
  - #460 Alpha-APK `d9fe14ac21d6f1ad2944ab77c7b35a8ec2d0bfeb`;
    GitHub Actions #41282041207 `completed/success`.
  - #462 Gradle-Wrapper-JAR `afe9853e14eb49b7e997a2c6400608361f99c210`;
    GitHub Actions #41312267140 `completed/success`.
- **IMPLEMENTIERT:** Alle sechs Python-Code-/Test-Blobs aus den
  Quellen unverändert in einem Git-Tree zusammengeführt. Die drei
  Quell-README-, zentralen und Chat-D-Checkpoint-Anhänge vollständig
  additiv an aktuellen Main-Inhalt angefügt; historische Statusmeldungen
  unter ihren ursprünglichen Abschnittsüberschriften belassen.
- **GETESTET:** Alle drei Einzelpakete auf jeweiligen finalen HEADs
  vollständig mit Python, Backend, Flutter, nativen Android-Tests und
  Alpha-Build geprüft.
- **NICHT GETESTET:** die kombinierte Integration auf dem finalen
  Integrations-HEAD; CI muss neu durchlaufen. Echte Geräte-/SAF-Abnahme
  ebenfalls nicht durchgeführt.
- **BLOCKIERT:** definitive CI-Freigabe der Kombination und Koordination
  mit #454 (andere disjunkte Fachdateien, identische README/Checkpoints).
- **Migration:** keine. Keine Änderung an SQLite-Schema, Save-/JSON-Format,
  Android-Berechtigungen oder Versionsnummer.
- **Nächster Schritt:** Kombinations-CI prüfen und vor jedem Merge
  Main, offene PRs und verlustfreie Dokumentationsintegration neu prüfen.
  Nicht ungeprüft mergen oder fremde Branches löschen.

---

## 02.11.2026 – Chat D: geprüfte A–D- und ZIP-Integrationen zusammenführen

- **Main-Basis:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Arbeitsbranch:** `chore/chat-d/integrate-verified-ad-and-zip-guards-20261102`.
- **Quellen:** PR #454 mit vier fachlichen Quellpaketen
  #446/#447/#448/#449, finaler Head
  `6e55749aebdc5dbf8324ef6865d07973f5d5d52e` und CI
  https://github.com/ManuEtt/Dnd/actions/runs/41244568578
  `completed/success`; PR #466 mit #451/#460/#462, finaler Head
  `1698fb37fac0696a5bde572959dd6f7ff3c3dd14` und CI
  https://github.com/ManuEtt/Dnd/actions/runs/41323233143
  `completed/success`.
- **IMPLEMENTIERT:** Alle aus beiden Integrationen übernommenen 18
  nicht gemeinsamen Fach-, Test- und eigenen Checkpoint-Dateien behalten
  die Quell-Blob-SHAs. Die drei gemeinsamen Dokumentationen README,
  CODEX_CHECKPOINT und CHAT_D_CHECKPOINT enthalten alle vollständigen
  additiven Originaländerungen beider Quellen.
- **GETESTET:** beide selbstständigen Integrationspakete am exakten
  finalen Head mit vollständiger GitHub-CI erfolgreich.
- **NICHT GETESTET:** übergreifende Kombination auf endgültigem
  neuen Head, reales Android-/SAF-/TalkBack-Gerät.
- **BLOCKIERT:** Neu durchlaufende gemeinsame CI und abschließende
  Konkurrenz-/Main-/Dokumentationsprüfung vor einem späteren Merge.
- **Migrationen:** Keine neuen SQLite-/JSON-/Saveformat- oder
  App-Version-/Berechtigungsänderungen.
- **Koordination:** Alle aktuell offenen PRs, einschließlich
  A #467/#468, B #464, C #465, auf Pfade geprüft: keine fachliche
  Überschneidung; README und zentraler Checkpoint bleiben aktive
  Dokumentations-Hotspots. Frühere historische Teststatus bleiben
  erhalten, aktueller Nachweis steht in diesem Abschnitt.
- **Nächster konkreter Schritt:** vollständige GitHub-CI des neuen
  Integrations-HEAD abschließen, Konflikte nochmals prüfen; kein
  ungeprüfter Merge und keine ungeprüfte Altbranch-Bereinigung.

---

## 02.11.2026 – Chat D: Unix-ZIP-Dateitypen im Gradle-Wrapper-JAR

- **Ausgangs-main:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`.
- **Branch:** `fix/chat-d/wrapper-jar-member-types-20261102`.
- **Code-Commit:** `778873d148e5170482b721a3f93b11ce93bcb41c`.
- **Test-Commit:** `b150cbb701912a616c3db497c128981768dd5e51`.
- **IMPLEMENTIERT:** `scripts/verify_project.py` prüft für Unix-ZIP-
  Mitglieder `S_IFMT` vor Dekomprimierung. Nur nicht spezifizierte
  Typen, reguläre Dateien und Verzeichnisse sind zulässig; Typ und
  abschließendes `/` müssen zueinander passen. Bestehender
  Symlink-/Unicode-/Pfad-/CRC-/Größenschutz unverändert.
- **REGRESSIONEN:** Vier Tests in
  `scripts/tests/test_verify_project.py`, davon drei negative
  Metadatenfälle mit explizitem Verbot einer vorzeitigen CRC-
  Dekomprimierung und ein positiver Unix-Datei-/Verzeichnisfall.
- **GETESTET:** Die zuvor integrierte main-CI
  https://github.com/ManuEtt/Dnd/actions/runs/41395163971
  war auf dem Ausgangs-main vollständig erfolgreich.
- **NICHT GETESTET:** neuer Branch/PR auf finalem HEAD bis zur
  neuen GitHub-CI, reales Android-/SAF-/TalkBack-Gerät.
- **BLOCKIERT:** volle PR-CI und finale Prüfung neuer PRs
  auf Dateikonflikte; kein ungeprüfter Merge.
- **Parallele Arbeit:** Alle 19 zum Paketbeginn offenen PRs
  geprüft; keiner ändert die beiden Python-Zieldateien.
  README/zentralen Checkpoint beim späteren Merge mit A/B/C
  verlustfrei konsolidieren.
- **Migrationen:** Keine, unveränderte Gradle-JAR-Binärdatei,
  unveränderte SQLite-/JSON-/Saveformate, Android-Berechtigungen,
  App-Version und regeltechnische Module.
- **Nächster konkreter Schritt:** Vollständige PR-CI auf
  finalem HEAD prüfen, dann konfliktfrei Review freigeben.


---

## 02.11.2026 – Chat D: APK-ZIP-Pfadkollisionen vermeiden

- **Ausgangs-main:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`.
- **Bestätigte Main-CI:** #41395163971 und #41396647217,
  beide `completed/success` auf obigem SHA.
- **Branch:** `fix/chat-d/apk-unicode-path-collisions-20261102`.
- **PR:** https://github.com/ManuEtt/Dnd/pull/476 (Draft bis vollständiger CI).
- **Code-Commit:** `dc2055bfb4cad572b822672dd4f6dadd6bc3b3b3`.
- **Test-Commit:** `9de29379de5114cf6c1519e41123d60001853ab8`.
- **IMPLEMENTIERT:** APK-ZIP-Metadaten verweigern
  kollidierende Pfade bei Casefold und kanonischer NFC-Unicode-Normalisierung
  einschließlich indirekt betroffener Unterverzeichnisse,
  vor CRC/Entpacken und Release-Veröffentlichung.
- **Tests:** fünf neue Python-Regressionen für Casefold/NFC/
  Verzeichniskollisionen, zulässige internationale Namen und
  Bestandsschutz vorheriger Release-Artefakte.
- **GETESTET:** erfolgreiche Baseline-Main-CI auf Ausgangs-Commit.
  Neue PR-Python-/Flutter-/Android-Gesamt-CI noch offen.
- **NICHT GETESTET:** finale CI auf diesem Branch sowie reale Android-Geräteabnahme.
- **Parallelität:** alle bei Arbeitsbeginn 19 offenen PRs auf die
  beiden Python-Zieldateien geprüft; keine technische Überschneidung.
  README und CODEX_CHECKPOINT bleiben gemeinsame Dokumentations-Hotspots.
- **Migration:** keine (SQLite, JSON, Save-Schema, Version,
  Berechtigungen, Story- oder Regelwerk unverändert).
- **BLOCKIERT:** Abschluss der CI auf finalem Branch-HEAD.
- **Nächster Schritt:** eigenen vollständigen GitHub-Actions-Lauf
  abnehmen; bei Fehlern den eigenen PR korrigieren und ohne
  erfolgreiche Gesamtabnahme nicht mergen.

---

## 02.11.2026 – Chat D: gemeinsame APK-/Gradle-JAR-Archivprüfung

- **Basis-main:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`;
  Main-CI #41395163971 und #41396647217 erfolgreich.
- **Neuer Integrationsbranch:** `chore/chat-d/integrate-apk-wrapper-guards-20261102`.
- **Quell-PR #475:** `3c8bc937358c4a95e4fd75094c0e038b5638c379`;
  `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`
  schützen den Gradle-Wrapper vor inkonsistenten Unix-ZIP-Dateitypen.
- **Quell-PR #476:** `cf12727bcaf493f5fb03775b67dbd423bd56618c`;
  `scripts/prepare_alpha_release.py`,
  `scripts/tests/test_prepare_alpha_release.py` schützen APKs vor
  Unicode-NFC-/Casefold-Pfadpräfixkollisionen.
- **IMPLEMENTIERT:** Die vier technischen Dateien werden mit
  unveränderten Quell-Blob-SHAs übernommen. README, zentraler und
  Chat-D-Checkpoint erhalten **beide vollständigen Anhänge**.
- **GETESTET:** beide Quell-PRs haben bereits die Python-Paket-/
  Strukturtests, Backend-Tests, Flutter-Analyse und gezielte Dialogtests
  in GitHub Actions bestanden.
- **NICHT GETESTET:** vollständige Einzel-CI der beiden finalen Heads
  und neue kombinierte GitHub-CI auf finalem Integrations-HEAD;
  reale Android-/SAF-/TalkBack-Geräteabnahme.
- **BLOCKIERT:** erfolgreiche Einzel- und kombinierte Gesamttests,
  dann erneute Main-/PR-Konfliktkontrolle vor jedem Merge.
- **Parallelität:** Fachdateien aus #475 und #476 sind disjunkt;
  andere offene PRs arbeiten an anderen Fachmodulen. README/CODEX
  müssen bei späteren Integrationen weiterer Chats erhalten bleiben.
- **Migration:** keine neuen SQLite-/JSON-/Spielstand- oder
  Android-App-Versions-/Berechtigungsänderungen.
- **Nächster Schritt:** Final-HEAD-CI auf beiden Quell-PRs und der
  Integration kontrollieren, bei Fehlern gesondert korrigieren.
  Keine automatische Main-Integration und kein Branchlöschen.

---

## 02.11.2026 – Chat A: ungültige Bewegung bei 0 TP blockieren (PR #487)

- **Ausgangs-main:** `885580202caeafc9787538b6dc1c833b3190a529`; **Branch:** `fix/chat-a/zero-hp-prone-movement-20261102`; **PR:** https://github.com/ManuEtt/Dnd/pull/487.
- **Problem:** Der historisch nicht immer gespeicherte Zustand `bewusstlos` konnte dazu führen, dass Helden mit 0 TP dennoch aufstehen oder kriechen, obwohl SRD 5.2.1 *Dropping to 0 Hit Points* (S. 17, CC BY 4.0) Bewusstlosigkeit vorgibt.
- **Implementiert:** Fail-closed-Prüfung auf bekannte positive TP und nicht toten Helden in `app/lib/domain/prone_movement_rules.dart` und `app/lib/domain/crawling_movement_rules.dart`; ohne Zustands-, Modell-, Schema- oder Controlleränderung.
- **Tests ergänzt:** Je ein negativer Legacy-0-TP-/JSON-/Unverändertheitsfall und positiver Heilungs-/Bewegungsfall in `app/test/prone_standing_rules_test.dart` bzw. `app/test/prone_crawling_rules_test.dart`.
- **Getestet:** GitHub-Lesezugriff, Main-/PR-Dateilisten, offizielle SRD-Quelle; nicht als Flutter-Ausführung auszugeben.
- **Nicht getestet:** lokale Dart-/Flutter-Suite, Python-/Backend-Volltests, APK und finales GitHub-Actions-Ergebnis (SDK und Repository-Netz-Zugriff lokal nicht verfügbar). Keine Migration, Auto-Merge oder Branchlöschung.
- **Nächster Schritt:** CI auf finalem Branch-HEAD abnehmen und bei Fehlern denselben Branch korrigieren; danach fachlich geprüften PR durch Chat D integrieren.


## Chat B – NPC-Beziehungsauswahl für bestätigte Wiederaufnahme (02.11.2026)

- **Ausgangs-main:** `885580202caeafc9787538b6dc1c833b3190a529`;
  **Branch:** `feat/chat-b/confirmed-npc-resume-selection-20261102`;
  **Draft-PR:** [#489](https://github.com/ManuEtt/Dnd/pull/489).
- **Problem:** Bisherige Reader decken einzelne NPCs ab, aber keinen
  sicher sortierten, begrenzten Kampagnen-Wiederaufnahmekontext über
  bestätigte Beziehungen mehrerer NPCs.
- **IMPLEMENTIERT:** `ConfirmedNpcResumeSelector.read` in neuer
  `app/lib/story/confirmed_npc_resume_selection.dart`; sortiert
  lokal bestätigte Notizen nach UTC-Zeit, gespeichertem Eintragsindex
  und ID. Ignoriert unbestätigte Narration, ungültige/doppelte IDs,
  verwaiste Notizen. Max. drei NPCs, drei Notizen/NPC und 2.400
  UTF-16-Codeunits; Unicode-sichere Vorschau mit sichtbaren NPC-IDs,
  unveränderliche Ergebnislisten, Revisions-/Sitzungs- und
  volltextbasierte Same-Revision-Revalidierung.
- **TESTS ERSTELLT:** `app/test/confirmed_npc_resume_selection_test.dart`:
  sieben Gruppen für Sortierung, getrennte Identitäten, unsichere
  Legacy-IDs, Unicode-/Emoji-Grenzen, stale Revision/gleichrevidierte
  Änderungen, alten JSON und echten SQLite-Neustart samt
  unveränderter Hero-/Revisionskontinuität.
- **Fachdateien:** ausschließlich die zwei neuen Story-/Testdateien;
  additiv auch `README.md`, `docs/CODEX_CHECKPOINT.md` und
  `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Main-SHA, offener PR-Bestand und Fachdateilisten,
  aktuelle Architektur und vorhandene Reader/Tests geprüft;
  offizieller Dart-3.9.2-Formatter angewandt und temporären
  Formatterworkflow wieder entfernt.
- **NICHT GETESTET:** finale vollständige GitHub-CI von #489, reales
  Android-Gerät/TalkBack/produktiver KI-Provider.
  **BLOCKIERT:** keine GitHub-Codeblockade; lokale Flutter-/Dart-Tools
  fehlen, Actions als Abnahmepfad. **Migration:** keine; SQLite 3,
  äußeres JSON 1, Version unverändert.
- **Koordination:** #452/#456/#459/#464/#470/#477/#486 betreffen
  andere Storydateien; README/Checkpoints nur durch Chat D additiv
  mit weiteren PRs konsolidieren. Kein Auto-Merge.
- **NÄCHSTER SCHRITT:** vollständige CI des finalen PR-HEAD prüfen,
  bei Fehlern nur eigenen Branch korrigieren; nach Grün
  koordinierte Review-/Integration durch Chat D.


---

## 02.11.2026 – Chat D: Gradle-JAR-Namenskollisionen vor Dekomprimierung abweisen

- **Basis-main:** `885580202caeafc9787538b6dc1c833b3190a529`, zuvor
  geprüfte Integration #480 von #475 und #476.
- **Main-CI:** #41401319969 beim Beginn dieses Pakets noch in Arbeit;
  nicht als grün ausgeben, solange `completed/success` fehlt.
- **Branch:** `fix/chat-d/wrapper-jar-unicode-collisions-20261102`.
- **Code-Commit:** `4b3a75daf3c6f2191f9776e98ffdbc2a880b0280`.
- **Test-Commit:** `e86ce230f57d42ffa4c857dfb9842a5a5a5004b7`.
- **IMPLEMENTIERT:** `verify_project.py` führt für jeden Wrapper-JAR-Eintrag
  komponentenweise ein NFC-/Casefold-Register mit allen übergeordneten
  Verzeichnispräfixen. Abweichende Schreibweisen mit gleichem
  kanonischen Ziel sind unzulässig, vor CRC-Test/Startklassenlesung.
- **REGRESSIONEN:** Fünf neue `test_verify_project.py`-Tests:
  ASCII- und `ß`-Casefold, NFC-Dateien,
  implizite Casefold-/NFC-Verzeichnisse sowie gültige Unicode-Pfade.
  Alle Negativfälle sperren CRC mit einem Mock.
- **GETESTET:** beide Quell-PRs #475/#476 und ihre Kombination #480 waren
  vollständig CI-grün auf den exakt geprüften Heads.
  Die neue Implementierung hat vor dem finalen Branch-CI noch keinen
  nachgewiesenen Python-/Flutter-/Android-Vollpass.
- **NICHT GETESTET:** abschließende CI auf finalem Branch-HEAD,
  echte Android-/SAF-/TalkBack-Geräteabnahme.
- **Parallelität:** 22 offene Fach-PRs A/B/C bei Paketbeginn geprüft;
  keiner bearbeitete die zwei technischen Python-Zieldateien.
  README/CODEX bleiben gemeinsame Dokumentations-Hotspots.
- **Migration:** keine SQLite-, JSON-, Spielstands-, Appversions- oder
  Berechtigungsänderung; das JAR selbst bleibt unverändert.
- **BLOCKIERT:** erfolgreiche volle CI, erneuter Main-/PR-Abgleich.
- **Nächster Schritt:** finalen CI-HEAD vollständig prüfen, Fehler
  auf demselben Branch korrigieren und keinen ungeprüften Merge durchführen.


---

## 02.11.2026 – Chat D: ZIP-Dateien dürfen keine Verzeichnispräfixe sein

- **Ausgangs-main:** `982cc1f548a309f8eb54cdb2ea37697267813389` (Integration #482 erfolgreich gemergt).
- **Basis-Main-CI:** #41408485671 bei Implementierung noch in Arbeit,
  deshalb noch nicht als erfolgreich bewertet; die vollständige PR-CI
  von #482 war zuvor erfolgreich.
- **Branch:** `fix/chat-d/zip-file-directory-conflicts-20261102`.
- **IMPLEMENTIERT:** `scripts/prepare_alpha_release.py` und
  `scripts/verify_project.py` registrieren kanonische Datei- und
  Verzeichnispräfixe für APK-/Gradle-JAR-ZIP-Einträge. Bei Schnittmenge
  (Datei wird zugleich als Ordner vorausgesetzt) wird das Archiv
  **vor `testzip()` und Entpacken** verweigert.
- **REGRESSIONEN:** vier APK- und drei Wrapper-JAR-Tests in
  `scripts/tests/test_prepare_alpha_release.py` und
  `scripts/tests/test_verify_project.py`: beide Eintragsreihenfolgen,
  Datei gegen implizites Elternverzeichnis, Datei gegen expliziten
  Verzeichniseintrag, erlaubte explizite Verzeichnisse/Unterdateien,
  unveränderte früher veröffentlichte Releases bei Ablehnung.
- **GETESTET:** vollständige ursprüngliche CI von #482 am finalen
  Head `b42b71f5f8835ab200c0892c0b6c9653e91aba9f` grün.
  Neue Tests und kombinierter Branch zu diesem Zeitpunkt noch nicht
  durch GitHub Actions vollständig abgenommen.
- **NICHT GETESTET:** finale Python-/Flutter-/Android-CI auf dem neuen
  Branch-HEAD; echte Android-/SAF-/TalkBack-Geräteabnahme.
- **Parallelität:** 28 andere offene PRs bei Beginn geprüft;
  keine technischen Änderungen an den vier Python-Zieldateien.
  README/CODEX/Chat-D-Checkpoint nur additiv ändern und später mergen.
- **Migration:** keine; Gradle-JAR-Binärdatei, Android-App-Code,
  App-Version, SQLite-/JSON-/Spielstände, Berechtigungen unverändert.
- **BLOCKIERT:** vollständige GitHub-PR-CI und finale Revalidierung von
  Main/PRs vor Review/Merge.
- **Nächster Schritt:** eigenen PR anlegen, CI auf finalem Commit prüfen,
  bei Fehlern auf eigenem Branch korrigieren; keinen fremden Branch löschen.

---

## 02.11.2026 – Chat D: Vorbereitete Integration von vier CI-grünen A/B/C-PRs

- **Main-Basis:** `c33448780dfe8b453f7f1db9d28c1396822901a7` nach #490,
  neue Main-CI #41424171660 bei Vorbereitungsbeginn noch laufend.
- **Arbeitsbranch:** `chore/chat-d/integrate-verified-abc-features-20261102`.
- **Quell-PR #485:** finaler Head `62e25c89eaa820f32f9b28cbf639245704850ae4`, vollständige CI #41402170368 grün.
- **Quell-PR #487:** finaler Head `964b0b07aab5b43bf5d90616dea483cbdc428d1a`, vollständige CI #41405378184 grün.
- **Quell-PR #488:** finaler Head `e89cc6250fd4e26467d411e68f8a05850ffb5df0`, vollständige CI #41405839209 grün.
- **Quell-PR #489:** finaler Head `b98ebb7d3310a5b5a3391e9b37266565ec29422b`, vollständige CI #41404718886 grün.
- **IMPLEMENTIERT:** zehn unabhängige technische App-Code-/Testdateien aus den Quellbranches
  werden 1:1 übernommen; alle additiven Quelländerungen in README,
  CODEX, CHAT_A, CHAT_B und CHAT_C sowie das neue Metamagie-Fachdokument erhalten.
- **GETESTET:** sämtliche vier Quell-HEADs jeweils vollständige GitHub-CI `completed/success` (36 Schritte).
- **NICHT GETESTET:** endgültige kombinierte CI, reale Android-/SAF-/TalkBack-Abnahme.
- **BLOCKIERT:** Main-Postmerge-CI auf `c3344878` und vollständige neue
  Integrations-CI auf finalem HEAD; vor Merge erneut alle offenen PR-Dateien kontrollieren.
- **Parallele Arbeit:** #481 und #483 überschneiden sich in
  `manual_turn_queue_dialog.dart`; beide bleiben außerhalb dieser Integration.
  Andere offene Fach-PRs und Branches nicht überschreiben oder löschen.
- **Migration:** keine durch die Zusammenführung selbst; alle Quell-PR-Semantiken
  und Warnungen zu noch nicht persistierten Metamagie-Auswahlbelegen bleiben bestehen.

---

## 02.11.2026 – Chat D: Vier weitere CI-grüne Fachpakete als Draft kombiniert

- **Basis-main:** `01259cbc93810a159c9a0d79d6055572f0bde3f1` nach #493; Main-Postmerge-CI noch ausstehend.
- **Integration:** `chore/chat-d/integrate-validated-story-rules-ui-20261102` mit den finalen Quellpaketen #478, #479, #486, #491.
- **CI der Quell-PRs:** #478: #41398490052 / #41398483892, #479: #41398989518, #486: #41402073724, #491: #41426189797 / #41426180554; alle auf jeweiligen finalen Source-Heads erfolgreich.
- **Technische Dateien:** 8 Fachcode-/Testdateien originalgetreu übernehmen; SRD-Distant-Touch-Fachdokument aus #478 unverändert.
- **Dokumentation:** Sämtliche reinen Einfügungen der vier Quell-Diffs in README, CODEX und den Chat-A/B/C-Checkpoints unter Quell-PR-Nennung nachtragen; vorherige Main-Dokumentation unverändert erhalten.
- **GETESTET:** Einzel-CIs. **NICHT GETESTET:** kombinierte CI am künftigen Integrations-HEAD sowie reale Android-Geräte-/SAF-/TalkBack-Abnahme.
- **BLOCKIERT:** vollständige neue GitHub-CI, Main-CI und letzter PR-/Main-Konfliktabgleich. Der Metamagie-Beleg aus #485 bleibt aktuell ohne Helden-/SQLite-Persistenz; daraus keine automatische Cast-Autorisierung ableiten.
- **Parallelität:** 23 andere offene PRs auf die 8 Fachpfade geprüft: keine Überschneidung. #481/#483 behalten ihren separaten manuellen Zugfolgedialog-Konflikt; keine fremden Branches löschen.

---

### Übernommener Originalnachtrag aus PR #478

# Chat A – Distant Spell Touch: 30 Fuß mit einem Zaubereipunkt (02.11.2026, eigener PR)

Basis-main `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`;
Branch `feat/chat-a/distant-touch-metamagic-20261102`.
SRD 5.2.1, Sorcerer / Metamagic / Distant Spell, CC BY 4.0.

**IMPLEMENTIERT:** Neues isoliertes
`SrdDistantTouchMetamagicRules.preview`
mit wirklichem 30-Fuß-Grenzwert
für Touch-Zauber und Pflichtprüfung
der bestätigten Sorcerer-Klassenstufe 2+,
Metamagie-Freischaltung, einer verfügbaren
Klassenressource `sorceryPoints`,
eines tatsächlich vorbereiteten
SRD-Zaubers der korrekten eigenen Klasse
und der vollständig bestätigten
blockerfreien Rastergeometrie.
Ausdrückliche Spieler-/Options-/Zielwahl
getrennt. Snapshotgebundene Vorschau,
Punktkosten nur als Kopie vorgemerkt.

**TESTS:** zehn neue positive/negative
Regressionsgruppen für 0/30/35 Fuß,
Metamagie-/Klassen-/Spell-Quellen,
Mehrklassenlevel, Slot- und Punkte-
Trennung, Status und Hindernisse,
alternde Vorschauen, JSON,
SQLite-Restart, Retry und stale Revision.
CI/Analyse/Debug-/ABI-Builds nur nach
tatsächlichem finalem Workflow-Abschluss
als grün melden.

**BLOCKIERT/GEPLANT:** Keine
dauerhaft versionierte Metamagiewahl
im Helden. Der aktuelle Boolwert ist
kein manipulationssicherer Nachweis,
keine Live-Casting-Engine-Integration
und keine atomare Zauberplatz-/Effekt-/
Punktausgabe. Deshalb **kein** impliziter
automatischer Fern-Touch-Cast. Unberührt:
PR #461/#463/#472, gemeinsam genutzte
Domainmodelle, Controller, SQLite3,
JSON1 und App-Version.

**NÄCHSTER SCHRITT:** nach
koordiniertem Merge Metamagiewahl als
versionierten Quellbeleg speichern,
mit dem Grid- und Spell-Preflight
verbinden und vollständige
Casting-Kosten in einem revisions-
geschützten Persistenzschritt testen.
[Technischer Fachbeleg](SRD_DISTANT_TOUCH_METAMAGIC_20261102.md).

---


---

### Übernommener Originalnachtrag aus PR #479

## 02.11.2026 – Chat C: Zauberwirkungsdialog bei 200 % Text und IME (PR #479)

[PR #479](https://github.com/ManuEtt/Dnd/pull/479) auf `feat/chat-c/confirmed-spell-effect-ime-20261102` von `main` `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`: Der `ConfirmedSpellEffectDialog` verwendet `AlertDialog(scrollable:true)`, kompakte Insets und Screenreader-Live-Region für Validierungsfehler; lange Laufzeitoptionen besitzen Ellipsis. Vier neue Flutter-Widgettests bei 320/360 dp, 200 % Schrift und 220 dp simuliertem Tastatur-Inset prüfen Fehler/Abbruch, gültige Quellbestätigung und das gezielte Beenden nur einer von zwei Quellen, jeweils ohne Mutation des Helden. **Finaler CI-Nachweis für #479 steht aus (Draft).** Keine Regel-, Controller-, Domain-, Speicher-, Datenformat-, Versions- oder Migrationsänderung. Echte TalkBack-/Android-Gerätetests weiterhin offen.


---

### Übernommener Originalnachtrag aus PR #486


## Chat B – kurze, bestätigte NPC-Historie sicher begrenzen (02.11.2026)

- **Ausgangs-main:** `885580202caeafc9787538b6dc1c833b3190a529`;
  **Branch:** `feat/chat-b/bounded-confirmed-npc-excerpt-v2-20261102`;
  **Draft-PR:** [#486](https://github.com/ManuEtt/Dnd/pull/486).
  Ein älterer, nicht gemergter eigener Draft #484 auf altem Main wurde
  zugunsten dieser neuen Basis geschlossen; seine Branchdaten bleiben.
- **Problem:** bestehende bestätigte NPC-Historie hat keine kontrollierte
  Kürzung für kleine Rückblicke, besonders bei sehr langen Legacy-Feldern.
- **Implementiert:** neues `app/lib/story/confirmed_npc_continuity_excerpt.dart`
  mit maximal 1.800 UTF-16-Einheiten, höchstens drei bestätigt
  gespeicherten Beziehungsnotizen, sicherer sichtbarer NPC-ID,
  Unicode-/Bidi-Bereinigung und rune-sicherer Kürzung. Read-only:
  keine Bestätigung aus freier KI-Prosa, keine Zustandsänderung.
- **Testdatei:** `app/test/confirmed_npc_continuity_excerpt_test.dart`:
  sechs positive/negative Gruppen (Faktenisolation, lange Emoji-Texte,
  Zeilen-/Bidi-Injektion, ungültige IDs/Grenzen, Alt-JSON ohne Notizen,
  echter SQLite-Neustart und unveränderter Held/Revision).
- **Andere Dateien:** additive README, zentraler und Chat-B-Checkpoint;
  `npc_continuity_reader.dart` aus PR #477 **nicht** geändert.
- **Getestet:** aktuellen main, offene PR-Fachdateien und zugehörige
  Architektur/Tests geprüft; offiziellen Dart-3.9.2-Formatter ausgeführt,
  temporäre Workflowdatei vor PR entfernt.
  **Nicht getestet:** finale volle PR-CI, Android-Echthardware/TalkBack,
  echte KI-Provider-Anbindung. **Blockiert:** lokales Dart-/Flutter-SDK;
  Actions als vollständige CI verfügbar.
  **Migration:** keine; SQLite 3, äußeres JSON 1 und Version unverändert.
  **Koordination:** README/Checkpoints mit Chat D additiv konsolidieren.
- **Nächster Schritt:** vollständige CI auf finalem PR-HEAD abnehmen,
  Fehler nur auf diesem Branch korrigieren, danach Integration/Review
  ohne automatischen Merge.


---

### Übernommener Originalnachtrag aus PR #491


---

## 02.11.2026 – Chat B: U+200C/U+200D im unbestätigten KI-Storyparser sperren

- **Ausgangs-main:** `c33448780dfe8b453f7f1db9d28c1396822901a7`.
- **Branch:** `feat/chat-b/ai-provider-zero-width-guard-20261102`; **PR:** [#491](https://github.com/ManuEtt/Dnd/pull/491) (Draft).
- **Commitnachweise:** Parser `bfcedd60ea018d0c5964afaf571cf9554736b365`, Regressionen `4295681ff0fb9b0660140640c23c50d0412c02dd`.
- **IMPLEMENTIERT:** `app/lib/story/ai_story.dart` lehnt in neuen `AiStoryPlan`-/`AiStoryStep`-Textfeldern unsichtbare Joiner U+200C/U+200D zusammen mit den bisher gesperrten U+200B/U+200E/U+200F ab. Reguläre Erzählabsätze bleiben erlaubt. `app/test/ai_story_zero_width_validation_test.dart` prüft positive und negative Feldvarianten und unveränderten Kampagnenzustand.
- **GETESTET:** GitHub-Quellvergleich, Main-SHA, sämtliche offenen PR-Dateipfade und eigenständige Fachpfade geprüft; Branch/Commits/PR angelegt.
- **NICHT GETESTET:** Neue Flutter-Tests, gesamte CI auf finalem PR-HEAD, echte Android-Geräte/produktiver KI-Dienst. Kein lokales Flutter/Dart, kein lokaler Checkout.
- **MIGRATION:** keine. Kein SQLite-/JSON-/Regel-/Held-/Questwechsel. Keine Änderung an alten Spielständen.
- **NÄCHSTER SCHRITT:** finale GitHub-CI abnehmen, Fehler gegebenenfalls im eigenen Branch korrigieren. README/CODEX/CHAT_B bei Integration mit anderen laufenden PRs verlustfrei additiv zusammenführen.

---

## 02.11.2026 – Chat C: Materialinventar bei großer Schrift/IME (PR #474)

[PR #474](https://github.com/ManuEtt/Dnd/pull/474) auf Branch `feat/chat-c/material-inventory-ime-main-20261102` basiert auf aktualisiertem Main `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`. `SrdMaterialInventoryDialog` ist als Ganzes scrollbar (`AlertDialog(scrollable: true)`) mit kompakten Insets; Rezept- und Validierungsfehler sind Screenreader-Live-Regionen. Fünf Widgetfälle auf 320/360 dp, 200 % Schrift und 220 dp Fake-IME prüfen fehlendes Rezept, negative Bestätigung, read-only Auswahl zweier bestätigter Materialstapel ohne Inventar-/Zauberveränderung und die Astral-Projection-Zieleingabe. **Neuer PR-HEAD muss noch vollständig in GitHub Actions geprüft werden; Draft bis CI grün.** Kein Domain-, SQLite-, JSON-, Version- oder Regelwechsel; keine Migration. Main-Merge während Arbeitsbeginn erkannt und Code neu auf frischer Main-Basis erstellt; geteilte Doku additiv integrieren.

---

## 02.11.2026 – Chat C: Kreaturen-Erfassungsdialog bei 200 % Schrift/IME (PR #469)

[PR #469](https://github.com/ManuEtt/Dnd/pull/469) auf Branch `feat/chat-c/area-creature-ime-20261102` gegen `main` `5a88834c98f5aca40395088c20c7e1dc5b587868` ersetzt den verschachtelten vertikalen Inhalt von `AreaCreatureRegistrationDialog` durch ein gesamthaft scrollbares `AlertDialog(scrollable: true)`. Fehler erhalten `Semantics(liveRegion:true)`. Vier neue Widgettests für 320/360 dp, 200 % Schrift, 220 dp IME prüfen fehlende Bestätigung, neutrale Abbruchaktion, gültige Registrierung sowie Null-TP und nachfolgende Korrektur. **Noch keine grüne finale PR-CI behaupten; Draft bis vollständiger CI-Abnahme.** Keine SRD-/Domain-, Speicher-, Datenformat- oder Versionsänderungen; echte Android-Gerätetests/TalkBack offen. Vorpaket [PR #465](https://github.com/ManuEtt/Dnd/pull/465) ist auf `3cd78d0881e3b0093eefb96342f7fb9b165292db` vollständig grün und bereit zur Review, nicht gemergt.

**Nachweis Chat-D-Integration (02.11.2026):** Die zuvor als ausstehend beschriebenen vollständigen Einzel-CIs sind auf den finalen Heads abgeschlossen und erfolgreich: [#474 / 41396373761](https://github.com/ManuEtt/Dnd/actions/runs/41396373761) und [#469 / 41393278139](https://github.com/ManuEtt/Dnd/actions/runs/41393278139). Kombination mit #495 erfordert eine eigene CI.

---

## 01.11.2026 – Chat C: Zustandsquellen-Dialog mit IME/Großschrift (PR #465)

Im Flutter-Dialog `app/lib/ui/condition_effect_dialog.dart` wird der verschachtelte Scrollbereich durch `AlertDialog(scrollable: true)` mit schmalen Insets ersetzt. Lange Dropdown-Beschriftungen werden mit Ellipsis begrenzt und Validierungsfehler als Screenreader-Live-Region angekündigt. Vier Widgettests in `app/test/condition_effect_dialog_ime_test.dart` prüfen 320/360 dp, 200 % Schrift, 220 dp simulierte Tastatur, Abbruch, explizite Bestätigung und Auswahl nur einer existierenden Zustandsquelle ohne Heldenmutation. Ausgangs-main `5a88834c98f5aca40395088c20c7e1dc5b587868`, Branch `feat/chat-c/condition-effect-dialog-ime-20261101`, [PR #465](https://github.com/ManuEtt/Dnd/pull/465) (Draft). **Neue CI bis finalem HEAD nicht als bestanden behaupten.** Keine Regel-/Controller-/Speicher-/Schema-/Versionsänderung. Additive Paralleldokumentation beim Merge konsolidieren.

---

## 01.11.2026 – Chat C: Mehrklassen-Dialog bei 200 % Schrift/IME (PR #458)

Der bisher verschachtelt scrollende `MulticlassSelectionDialog` wird mit `AlertDialog(scrollable: true)` und kompakteren Insets dargestellt. Erfahrung und Meilenstein sind auf kleinen Displays horizontal scrollbar. Vier neue Widgettests bei 320/360 dp, 200 % Schrift und simuliertem 220-dp-Tastatur-Inset prüfen EP-Sperrung, Abbruch, bestätigten Meilenstein und Fertigkeitsvoraussetzung einer Barden-Zweitklasse. Ausgangs-main `5a88834c98f5aca40395088c20c7e1dc5b587868`, Branch `feat/chat-c/multiclass-dialog-large-text-ime-20261101`, [PR #458](https://github.com/ManuEtt/Dnd/pull/458) (Draft bis zur finalen CI). **Neue Flutter-/Android-/Backend-CI noch nicht als bestanden behaupten.** Keine Domänen-, JSON-, SQLite-, Ressourcen-, Lizenz- oder Versionsänderung. Parallele README-/Checkpoint-Änderungen beim Merge additiv konsolidieren.

---

## 31.10.2026 – Chat C: Magieinitiierter-Dialog (PR #457, Draft)

Im Flutter-Dialog `app/lib/ui/srd_magic_initiate_dialog.dart` wird der verschachtelte Scrollbereich durch `AlertDialog(scrollable: true)` mit schmalem Außenabstand ersetzt. Vier neue Widgetfälle in `app/test/srd_magic_initiate_ime_test.dart` decken 320/360 dp, 200 % Schrift, simuliertes 220-dp-IME-Inset, Abbruch, nichtbestätigbare doppelte Zaubertricks und vier ausdrücklich bestätigte Pflichtwerte ab. Ausgangs-main `5a88834c98f5aca40395088c20c7e1dc5b587868`; Branch `feat/chat-c/magic-initiate-ime-scroll-20261031`, [PR #457](https://github.com/ManuEtt/Dnd/pull/457). **Neue Flutter-/Android-CI noch ausstehend; nicht als abgenommen ausgeben.** Keine Regel-, Datenmodell-, Controller-, Speicher-/Schema-, Versions- oder Lizenzänderung; keine Migration. Parallele Dokumentationsänderungen beim Merge additiv konsolidieren.

---

## 31.10.2026 – Chat C: Hintergrundpaket bei großer Schrift und Tastatur (PR #455, Draft)

Dialog `app/lib/ui/srd_background_package_dialog.dart` nutzt `AlertDialog(scrollable: true)`, kompakte Außenränder und expandierte Auswahlfelder für Spielset und Heiliges Symbol. Neue Widgettests `app/test/srd_background_package_ime_test.dart` prüfen Soldat und Akolyth bei 320/360 dp/200 % Schrift mit simuliertem 220-dp-Tastatur-Inset, einschließlich gesperrter Bestätigung, Abbruch und gültiger expliziter Auswahl. Base-main `5a88834c98f5aca40395088c20c7e1dc5b587868`, [PR #455](https://github.com/ManuEtt/Dnd/pull/455) auf `feat/chat-c/background-package-large-text-ime-20261031`. **Bis zum finalen PR-CI-Lauf nicht als getestet oder APK-fertig darstellen.** Keine Regel-, Controller-, JSON-, SQLite- oder Versionsänderung; keine Migration. README/zentralen Checkpoint bei parallelen PRs additiv konsolidieren.

**Integrations-CI-Nachweis (02.11.2026):** Vollständige Quellprüfungen waren jeweils auf dem finalen Head erfolgreich: [#465](https://github.com/ManuEtt/Dnd/actions/runs/41323668152), [#458](https://github.com/ManuEtt/Dnd/actions/runs/41282153192), [#457](https://github.com/ManuEtt/Dnd/actions/runs/41248140576) und [#455](https://github.com/ManuEtt/Dnd/actions/runs/41246044715). Historische Angaben „CI ausstehend“ beziehen sich auf den damaligen Veröffentlichungszeitpunkt. Kombinierte neue CI bleibt verpflichtend.

---

# Chat A – 5-Fuß-Raster Berührungszauber begrenzen (02.11.2026, eigener PR)

Ausgangs-main `5a88834c98f5aca40395088c20c7e1dc5b587868`.
Branch `fix/chat-a/grid-touch-range-20261102`.
SRD 5.2.1, *Spells / Range / Touch*, CC BY 4.0.

**Implementiert:** `SrdSpellGridTargetRules.factsFor`
verweigert bei bekannten Rasterentfernungen von
über 5 Fuß die `Touch`-Freigabe, selbst bei
`withinTouchReachConfirmed=true`. Eigenes
Feld und acht angrenzende Zellen erfordern
weiterhin ausdrücklich bestätigte Berührung,
überprüfte Karte und fehlende Hindernisse.
Keine Auswirkungen auf Reichweite `Self`
und Fernzauber. Für offiziell nicht auf
5 Fuß festgelegte Spezialreichweiten
muss später ein eigener belegter
Mechanismus eingebaut werden; kein
willkürliches Auto-Gewähren.

**Neue Tests:** positive/negative
5-Fuß-Grenzen, Klerikerzauber-Preflight
ohne Ressourcenverlust, Legacy-JSON,
SQLite-Neustart, idempotenter Retry und
stale Revision. Vollständige CI und
APK-Ergebnisse auf endgültiger Branch-SHA
nach Veröffentlichung im PR nachweisen;
keine ungeprüfte grüne CI behaupten.
Keine Migration (SQLite3, äußeresJSON1).
Andere offene PRs/Branches unberührt.

**Nächster Schritt:** Spezialreichweiten
für Berührungszauber mit nachgewiesener
Spielregelquelle (statt nur Bool) begrenzen
und als separaten, testbaren Eingabevertrag
mit Persistenz-/Revisionsfällen modellieren.
[Fachnachweis](SRD_GRID_TOUCH_REACH_20261102.md).

---

---

# Chat A – Auslöser und Anzahl des Zaubervorbereitungstauschs (01.11.2026, separater PR)

**Basis-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
**Branch:** `feat/chat-a/prepared-spell-exchange-triggers-20261101`.
**Quelle:** SRD 5.2.1, S.104, *Spell Preparation by Class*, CC BY 4.0.

**IMPLEMENTIERT:** Eine neue isolierte lesende Regelprüfung
`SrdSpellPreparationExchangeRules.preview` erlaubt
bei bestätigter langer Rast je einen Austausch für
Paladin/Waldläufer oder beliebig viele für
Kleriker/Druide/Magier; beim Klassenstufenaufstieg genau
einen für Barde/Zauberer/Hexenmeister. Eigene Klassenlevels
werden getrennt von der Gesamtstufe geprüft. Keine
unbestätigten Cantrips, Fremdklassen, Dubletten, Zaubergrade
oder Zauberbuch-Einträge. Der reine Plan bindet
Vorher-/Nachher-Charakter über JSON-Snapshots und schreibt
keine Helden-/Rast-/Spielstandänderung.

**Tests angelegt:** elf positive/negative Gruppen,
einschließlich acht Klassen, Englisch/Deutsch-Aliase,
erlaubter/gesperrter Anzahl, Mehrklassen-Stufenanstieg,
Absage/Unveränderlichkeit, SQLite-Restart und stale
Revision. CI-Status auf dem finalen PR-SHA nachmessen
und gesondert dokumentieren, nicht vorab als grün behaupten.

**Kompatibilität:** keine Modelle, Controller,
Story, UI, Repository, Migration oder Engine geändert;
SQLite3/JSON1/App-Version unverändert. PR #461 und
#463 besitzen weiterhin ihre eigenständigen Preflight-
und Persistenzimplementierungen. Keine unkontrollierte
Dokumentationsüberschreibung bei Integration durch Chat D.

**NÄCHSTER SCHRITT:** nach koordiniertem Integrationsreview
die freigegebene Klasse und Wechselgrenzen atomar an
bestätigte Rast-/Klassen-Aufstiegsaktionen anbinden,
mit SQLite- und Rollback-Fällen.
[Fachbeleg](SRD_SPELL_PREPARATION_EXCHANGE_20261101.md).

---

---

# Branch-Ergänzung 31.10.2026 – Chat A: bestätigte Klassenaliase

**Noch nicht in main integriert.** Basis-main
`5a88834c98f5aca40395088c20c7e1dc5b587868`,
Branch `feat/chat-a/multiclass-slot-aliases-20261031`.

Die reine Leseberechnung der normalen Zauberplätze in
`app/lib/domain/multiclass_rules.dart` löst jetzt bestätigte Klassen
mit dem bestehenden `findSrdClass`-Resolver auf. Deutsch/Englisch/
feminine Aliase ergeben dieselbe Zauberstufe; Paladin und Waldläufer
zählen gemäß SRD 5.2.1 jeweils halb aufgerundet, Hexenmeister-Paktmagie
bleibt getrennt und unbekannte Klassen erhalten keine erfundenen Slots.
Die gespeicherten Klassenlabels ändern sich nicht.

`app/test/multiclass_spell_slot_alias_test.dart` ergänzt sieben
positive/negative Prüfgruppen einschließlich Alt-JSON, SQLite-Neustart,
idempotentem Save-Retry und stale Revision. Keine Migration (SQLite 3,
JSON 1), keine neue API, kein KI-/Story-/UI-Eingriff. Bei Start offene
PRs #446–#449, davon #448 anderer Chat-A-Regelbaustein; keine
Überschneidung der neuen Fachdateien. README und Checkpoints müssen
bei parallelen PRs additiv integriert werden.

**Teststatus zum Dokumentationscommit:** Quell-/Vertragsprüfung
durchgeführt, neue Flutter-/Dart-/SQLite-Tests mangels lokalem SDK
nicht ausgeführt; neue CI ist abzuwarten und nur auf dem finalen
PR-HEAD zu beurteilen. Die zuvor erfolgreiche Main-CI
[41184883579](https://github.com/ManuEtt/Dnd/actions/runs/41184883579)
belegt nicht die neuen Änderungen. Reales Android-Gerät, Upgrade,
TalkBack und produktive Signierung sind weiter offen.

**Nächster unabhängiger Chat-A-Schritt:** vorbereitete Zauber pro
Mehrklassen-Stufe vor Wirken anhand ausdrücklich bestätigter
Regelmetadaten abgleichen; positive/negative Domain-, JSON- und
SQLite-Retrytests, keine angenommene Zaubervorbereitung oder
implizite Storyregeln. Detaillierter Fachstand:
[Chat-A-Checkpoint](parallel/CHAT_A_CHECKPOINT.md).

---

---

# Chat-A-Branchnachtrag – mehrdeutige Mehrklassen-Zaubervorbereitung (01.11.2026)

**Noch nicht in main** · Basis `5a88834c98f5aca40395088c20c7e1dc5b587868`,
Branch `feat/chat-a/multiclass-prepared-source-20261101`.
SRD 5.2.1, S. 25, *Multiclassing / Spells Prepared*, CC BY 4.0.

`SrdSpellPreflightRules.preflight` verlangt jetzt eine ausdrückliche
`preparedForCastingClassConfirmed`-Bestätigung, wenn beide eigenen
Zauberklassen denselben Zauber jeweils nach ihrer individuellen
Klassenstufe vorbereiten könnten. Die alte globale
`HeroCharacter.spells`-Liste wird dabei **nicht** stillschweigend
als klassenbezogener Nachweis interpretiert; nur eine eindeutige
vorhandene Klasse bleibt ohne zusätzliche Bestätigung zulässig.
Die bestehende getrennte Ressourcen-/Ziel-/Materialprüfung und
Snapshot-Revalidierung bleiben erhalten.

Neue Fachdateien bzw. Änderungen:
`app/lib/domain/srd_spell_preflight_rules.dart`,
`app/test/srd_multiclass_prepared_source_test.dart`,
`docs/SRD_MULTICLASS_PREPARED_SOURCE_20261101.md` sowie
die beiden Chat-/Zentral-Checkpoints und README.
Keine Migration (SQLite 3, JSON 1), keine Klassen-/Zauber-
Rekonstruktion aus KI-Antworten oder unbestätigten Altspielständen.
Acht neue deterministische Testfälle einschließlich JSON/SQLite;
**CI auf finalem PR-HEAD ist zunächst ausstehend**.
Frühere erfolgreiche Prüfungen anderer Commits sind kein Nachweis.

Koordination: Die offenen PRs #446–#458 wurden geprüft;
keiner verändert diese Fach-/Testdateien. Chat D soll gemeinsame
Dokumentation additiv konsolidieren. Keine Änderung an main,
fremden Branches oder bestehender Spielstandmigration.

**Genau nächster Schritt:** Einen ausdrücklich bestätigten,
rückwärtskompatiblen per-Klasse-Vorbereitungsnachweis entwerfen
und mit Alt-JSON-, Revisions-, Speicherkonflikt- und
Stufengrenzentests absichern; globale Liste nicht umdeuten.
Fachdetails im [Chat-A-Checkpoint](parallel/CHAT_A_CHECKPOINT.md).

---

---

## 31.10.2026 – Chat C: barrierearme Schildreaktion (PR #450, Draft)

UI-only: `app/lib/ui/hero_shield_reaction_dialog.dart` nutzt jetzt `AlertDialog(scrollable: true)`, kleinere Insets und expandierte Auswahlfelder. Neue Regressionstests in `app/test/hero_shield_reaction_dialog_large_text_ime_test.dart` für 320/360 dp, 200 % Schrift, simulierte Tastatur, Abbruch, V/S-Freigabe und gesperrten Bestätigungspfad ohne vorbereiteten Zauber. Basierend auf main `5a88834c98f5aca40395088c20c7e1dc5b587868`; Branch `feat/chat-c/hero-shield-dialog-large-text-ime-20261031`, PR [#450](https://github.com/ManuEtt/Dnd/pull/450). **Kein Flutter/Dart lokal vorhanden; Tests noch nicht ausgeführt, GitHub-CI auf finalem PR-HEAD offen.** Unveränderte Regeln, Speicherformate und Version; kein Merge, keine Migration. Gemeinsame Dokumentation beim Merge mit parallel offenen PRs additiv konsolidieren.

**Integrationsstatus Chat D (02.11.2026):** Erfolgreiche Einzel-PR-CIs auf finalen Quellheads: [#472](https://github.com/ManuEtt/Dnd/actions/runs/41393551106), [#467](https://github.com/ManuEtt/Dnd/actions/runs/41323611885), [#453](https://github.com/ManuEtt/Dnd/actions/runs/41244807154), [#461](https://github.com/ManuEtt/Dnd/actions/runs/41282290565) und [#450](https://github.com/ManuEtt/Dnd/actions/runs/41244483591). Neue kombinierte Integrations-CI ist noch auszuwerten; historische „CI ausstehend“-Texte sind keine aktuellen Messergebnisse.

---

## Chat A – Zauberwirkzeit: unsichtbare Trigger-Steuerzeichen abweisen (02.11.2026)

**Ausgangs-main:** `84437e4e92d735e179bb2585427b46a10451951d`. **Eigener Branch:** `feat/chat-a/casting-time-trigger-control-20261102`. **Implementierungs-Commit:** `2f8804aca425e55053a81facd2982e3e936b8bd8`. **Pull Request:** [#500](https://github.com/ManuEtt/Dnd/pull/500) (Draft, keine Integration). **App-Version:** `0.8.49+99` unverändert.

**Problem:** Die ausgelösten Wirkzeit-Angaben für Reaktionen/Bonusaktionen akzeptierten nach dem festen Prefix auch die bislang ungefilterten Unicode-Steuerzeichen U+206A–U+206F (veraltete Bidi-Steuerzeichen) und U+FFF9–U+FFFB (Interlinear-Anmerkungen). So konnte der öffentliche `SrdSpellDefinition`-Konstruktor optisch irreführende Trigger klassifizieren lassen. Die vorhandene Ein-Zug-Regelfreigabe blockierte solche Trigger bereits; die Metadatenvalidierung selbst war unvollständig.

**IMPLEMENTIERT:** `app/lib/domain/srd_spell_casting_time_rules.dart` erweitert die vorhandene strenge Zeichenprüfung um genau diese neun Formatcodes. Neue Datei `app/test/srd_spell_casting_time_control_guard_test.dart`: acht gültige Trigger aus dem tatsächlichen Katalog, reguläres `Magic Missile`, neun negative Steuerzeichen-Varianten pro Trigger einschließlich beider öffentlichen Prüfpfade. Keine Umdeutung eines Auslösers; keinerlei automatische Zauberwirkung.

**GETESTET:** Die neue Testdatei und der Regex wurden überprüfbar in GitHub gesichert; **keine tatsächlich erfolgreich ausgeführten Dart-/Flutter-Tests** in dieser Sitzung. Die lokal verfügbare Umgebung besitzt kein Dart/Flutter-SDK.

**NICHT GETESTET:** `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`, `flutter build apk --debug`, vollständiger GitHub-Workflow auf finalem PR-HEAD, reales Android-Gerät. Python-/Backend-Tests ebenfalls lokal nicht ausführbar ohne Repository-Checkout (kein GitHub-DNS in der Containerumgebung). Aktuelle CI muss anhand von #500 geprüft werden; andere grüne Läufe zählen nicht als Abnahme.

**BLOCKIERT:** Lokaler GitHub-Clone/Dart-SDK. Keine bestätigte CI- oder Gerätetestsperre; PR bleibt bis zum nachgewiesenen vollständigen Testlauf Draft.

**NOCH NICHT IMPLEMENTIERT:** Einzelfallbasierte Prüfung, ob ein Triggertext zum amtlichen Zauber gehört, und die tatsächlich ausgelöste Reaktions-/Bonusaktionsbuchung. Die Metadatenklassifikation ist keine Autorisierung und erteilt keine Kosten-/Aktionsfreigabe.

**Dateien/Kompatibilität:** Fachmodul, neuer Test, README, zentraler Checkpoint, Chat-A-Checkpoint und Fachnachweis. SQLite 3, bestehendes Kampagnen-JSON 1, Heldendaten und App-Version unverändert; **keine Migration**, kein bestehender Spielstand verändert. Quellregel SRD 5.2.1 „Spells / Casting Time / Reaction and Bonus Action Triggers“, Wizards of the Coast LLC, CC BY 4.0, https://www.dndbeyond.com/srd. Bestehende Lizenzhinweise unverändert.

**NÄCHSTER SCHRITT (genau ein eigenständiges Paket):** Die **Dauer-Metadatenprüfung** in `srd_spell_duration_rules.dart` separat gegen unsichtbare Formatzeichen innerhalb bestätigter Zeitangaben prüfen; nur bei reproduzierbarem Befund minimale Abwehr und positive/negative Katalog-Regressionen, ansonsten keinen Code ändern. Zunächst #500 CI abnehmen und vor einem neuen Branch die offenen PRs neu vergleichen.

---

---

# Chat B – NPC-Wiederaufnahme: verdeckte Historienänderung erkannt (02.11.2026)

**Status:** Implementierung im [Draft-PR #501](https://github.com/ManuEtt/Dnd/pull/501), Branch `feat/chat-b/npc-hidden-history-staleness-20261102`, ursprüngliches Main `55d33945872e251ec53b6860addcb05152a80c3a`, konfliktfrei aktualisiert auf Main `84437e4e92d735e179bb2585427b46a10451951d`, Code-/Testcommit `1f05dceea033c32094dad9b748898c203299b60c`.

**IMPLEMENTIERT:** Private vollständige NPC-Historien-Quellbindung in `NpcIdentityMemory` verhindert dieselbe-Revisions-Wiederverwendung eines Lesekontexts nach Änderungen an per `maxNotes` verdeckten Notizen. Unabhängige NPC-Verläufe und bestehendes öffentliches Story-Kontextformat bleiben erhalten.

**GETESTET:** GitHub-PR/Datei-Konfliktprüfung; neues Testdesign in `app/test/npc_identity_memory_test.dart` (zwei deterministische Fälle). **NICHT GETESTET:** Dart/Flutter, vollständige CI, Android/APK und Realgerät auf dem finalen Branch-HEAD; keine SDKs für lokale Abnahme. **BLOCKIERT:** lokales Dart/Flutter/DNS; Gesamt-CI-Mergegate offen. **NOCH NICHT IMPLEMENTIERT:** weitere Identitätsvalidierung und Live-Provider-Abnahme. **Datenmigration:** keine, SQLite 3/JSON 1 unverändert; keine autoritative Regel-/Spielstandsänderung.

**Nächster unabhängiger Schritt:** Kollisionen älterer bestätigter Notiz-IDs in der schreibgeschützten NPC-Abfrage behandeln, mit Altspielstand-/JSON-/SQLite-Regressionsnachweis und kompletter CI.

---

---


## 02.11.2026 – Chat C: manueller Zusatzkreaturen-Angriff bei großer Schrift/IME (PR #492)

- **Ausgangs-main:** `c33448780dfe8b453f7f1db9d28c1396822901a7`.
- **Branch:** `feat/chat-c/manual-extra-attack-ime-20261102`; **PR:** [#492](https://github.com/ManuEtt/Dnd/pull/492) (Draft).
- **Code-/Test-HEAD vor Dokumentation:** `88dfb25b21065f51baad4031a7340d919696126c`; finalen HEAD dem PR entnehmen.
- **Ausgangsproblem:** Im umfangreichen Dialog für einen ausdrücklich bestätigten Zusatzkreaturen-Angriff erschwerten der innere Scrollbereich, lange Checkboxtexte und nicht expandierte Dropdowns die Bedienung auf 320/360 dp bei 200 % Schrift mit 220 dp IME.
- **Implementiert:** `AlertDialog(scrollable: true)` und kompakte Insets statt innerem `SingleChildScrollView`; kompakte visuelle Checkboxbeschriftungen ab 180 % mit vollständigem `Text.semanticsLabel`; drei expandierte Dropdowns, ellipsierte lange Kreaturennamen, lebende Fehler-Semantik. Keine Regel-/Controller-/Persistenzänderung.
- **Geänderte Fachdateien:** `app/lib/ui/manual_extra_creature_attack_dialog.dart`, neue `app/test/manual_extra_creature_attack_ime_test.dart`. Daneben additive README-/Checkpoint-Nachträge auf eigenem Branch.
- **Neue Regressionen:** Abbruch auf 320/360 dp mit 200 %/IME ohne Mutation, unvollständige Angriffsbestätigung ohne Mutation und positiver bestätigter Angriffs-DTO-Weg mit sieben Pflichtbestätigungen. Bestehende `manual_extra_creature_attack_dialog_test.dart` bleibt unverändert.
- **GETESTET:** Live-GitHub-main, 29 vor Start offene PRs inklusive geänderter Fachdateien und Quell-/Testfixtures geprüft; Branch/Commits und Draft-PR erstellt. Keine erfolgreichen ausführbaren Flutter-Tests behauptet.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse/Tests, Debug-APK, native Android-Tests, Python-/Backend-Gates auf finalem PR-HEAD, reales Android/TalkBack/IME und Altgeräteupgrade bis CI-/Geräteabnahme.
- **BLOCKIERT:** Lokales Flutter/Dart-SDK nicht vorhanden; CI auf finalem Commit nach Dokumentation neu bewerten. README-/zentrale Checkpoint-Integration wegen paralleler PRs durch Chat D.
- **Spielstandkompatibilität:** Keine Migration; unveränderte Domainregeln, JSON-/SQLite-Schemata, Ereignisse und App-Version.
- **Nächster unabhängiger Schritt:** `app/lib/ui/srd_class_level_up_dialog.dart` separat auf 320 dp/200 % und schmale Auswahlfelder prüfen; nur bei nachweisbarer UI-Regression testen und korrigieren, nicht parallel zu künftig kollidierenden PRs.

---

---

## Chat C – 02.11.2026: Sending-Dialog mit IME und großer Schrift

- **Branch:** `feat/chat-c/sending-dialog-ime-20261102`, Basis-Main `55d33945872e251ec53b6860addcb05152a80c3a`.
- **Implementiert:** Ein scrollbarer `AlertDialog` statt separatem Inhalts-Scrollbereich; kompakte visuelle Bestätigungen ab 180 % Schrift mit vollständigem TalkBack-Label und kurze Abschlussaktion.
- **Widgettests ergänzt:** `app/test/sending_attempt_ime_test.dart`; 320/360 dp, 200 % Schrift, 220 dp IME, Abbruch/Bestätigung, Re-Consent nach Textänderung und unverändertes Helden-JSON. Beim ersten vollständigen CI-Lauf #41452067597 bestanden 2.789 Fluttertests; der positive neue Touchfall scheiterte am nur abwärts scrollenden Testhelfer, der anschließend in beide Scrollrichtungen korrigiert wurde. Finale Wiederholungs-CI noch offen.
- **Grenzen:** Nur Flutter-UI und Widgettests, keine Regeln/Controller/SQLite/JSON/Version. CI am finalen SHA sowie reale Android-/TalkBack-Tests bis zur tatsächlichen Abnahme nicht als bestanden ausweisen.
- **Parallelität:** Offene Chat-C-/Integrations-PRs bearbeiten andere UI-Module; gemeinsame README-/Checkpoint-Ergänzungen bei Integration verlustfrei durch Chat D konsolidieren.

---

---

### Chat D: Checkpoint-Archivnamen ohne versteckte Unicode-Steuerzeichen (02.11.2026)

Ausgangs-main `516bc14e06cb02e7035a6adfb8e2d21e54253184`, Branch `fix/chat-d/checkpoint-unicode-ledger-20261102`. `scripts/create_checkpoint.py:safe_name` verbietet jetzt Unicode-Kategorien `Cc/Cf/Cs/Zl/Zp`, damit archivierte Checkpointnamen keine visuell täuschenden Einträge in `SHA256SUMS.txt` bilden; sichtbare Umlaute, Emoji und kombinierende Unicodezeichen bleiben erlaubt. Zwei positive/negative Regressionstests in `scripts/tests/test_create_checkpoint.py` schützen den bisherigen SHA-256-Verlauf und die unveränderten `LATEST`-Aliases bei ungültigen Namen. Vollständige Remote-CI ist auf dem finalen PR-HEAD noch zu bestätigen, keine Spielstands-/Schema-/API-Migration. Gemeinsame Dokumentation nicht überschreiben.

---

## Chat B – Orts-Wiederaufnahme (02.11.2026)

PR #505: bestätigte gespeicherte Ortsauswahl mit ID, Unicode-Schutz, Revision, sechs Tests; CI offen. Siehe docs/parallel/CHAT_B_CHECKPOINT.md.

---

## 02.11.2026 – Chat C: Wilder-Angreifer-Auswahl bei großer Schrift und IME

- **Main-Basis:** `516bc14e06cb02e7035a6adfb8e2d21e54253184`. **Branch:** `feat/chat-c/savage-attacker-ime-20261102`. **PR:** [#506](https://github.com/ManuEtt/Dnd/pull/506).
- **UI:** Ein vollständig scrollbarer `AlertDialog` statt eigener Inhalts-Scrollfläche; beide bereits geprüften Waffenwürfe zeigen expliziten `Semantics.selected`-Status. Keine direkte Schadens- oder Talentbuchung.
- **Tests:** Vier zusätzliche Widgetfälle bei 320/360 dp, 200 % Schrift und 220 dp Android-IME. Abbruch/ungültige Quelle gesperrt, Wahl eines auch niedrigeren Wurfs, kritischer Treffer und unverändertes Kampagnen-JSON.
- **Geprüft:** Zielgerichtete GitHub-Actions-Prüfung [#41478500514](https://github.com/ManuEtt/Dnd/actions/runs/41478500514) erfolgreich mit insgesamt 10 Widgettests. Offizielle Formatkorrekturen übernommen; temporärer Workflow entfernt.
- **Noch offen:** Vollständige CI auf finalem PR-Head und reales Android/TalkBack/IME/Upgrade. Nur `app/lib/ui/savage_attacker_selection_dialog.dart` und `app/test/savage_attacker_selection_dialog_test.dart` sowie additive Dokumentation geändert; keine Modell-/Speichermigration. Chat D konsolidiert zentrale Docs beim Merge.

---

---

## 02.11.2026 – Chat C: Sanfter Fall – erneute Zustimmung bei editiertem Schaden

- **Main-Basis:** `516bc14e06cb02e7035a6adfb8e2d21e54253184`, **Branch:** `feat/chat-c/slow-fall-ime-consent-20261102`; **PR:** [#509](https://github.com/ManuEtt/Dnd/pull/509) (Draft).
- `MonkSlowFallDialog` nutzt `AlertDialog.scrollable` und schmale Insets für Android-200-%-Schrift/IME.
- Editieren des Schadens widerruft die beiden vorherigen Checkbox-Zustimmungen. Der Dialog gibt weiterhin nur `ConfirmedSlowFallChoice` zurück, ohne selbst HP/Reaktion zu ändern.
- Vier Widgettests ergänzt (320/360 dp, 200 %, 220 dp IME, Abbruch, Reaktionssperre, Neuprüfung, keine Heldenmutation).
- Zielgerichtete und vollständige GitHub-CI noch zu belegen; physisches Android/TalkBack/Upgrade nicht getestet. Keine Domain-, Datenbank-, Export- oder Versionsmigration. Gemeinsame Docs bei Chat-D-Integration additiv konsolidieren.

---

---

## 02.11.2026 – Chat C: Manuelle Zugfolge bei 200 % Schrift/IME (PR #481)

[PR #481](https://github.com/ManuEtt/Dnd/pull/481) auf Branch `feat/chat-c/manual-turn-queue-ime-rebased-20261102` von Main `885580202caeafc9787538b6dc1c833b3190a529`: `ManualTurnQueueDialog` verwendet `AlertDialog(scrollable:true)` und schmale Insets; Validierungsfehler erhalten `Semantics(liveRegion:true)`. Fünf neue Widgetfälle bei 320/360 dp, 200 % Schrift und simuliertem 220-dp-IME prüfen nicht bestätigte Initiative, neutralen Abbruch, gültige rein deklarative Zugfolgen, erneute explizite Gleichstandsbestätigung nach Sortierung und read-only Fortschrittswahl; Campagne/Initiative wird nicht mutiert. **Finale CI für #481 noch offen und Draft.** Keine Domain-, SRD-, SQLite-/JSON-, Schema-/Versions- oder Migrationsänderungen. Main wurde nach parallel laufender Integration auf `885580202caeafc9787538b6dc1c833b3190a529` als sauberer PR-Ausgangspunkt aktualisiert.

---

## 02.11.2026 – Chat C: manuelle Kampf-Zugfolge bei IME/200 % Schrift (PR #483)

[PR #483](https://github.com/ManuEtt/Dnd/pull/483) auf `feat/chat-c/manual-turn-queue-ime-20261102` basiert auf Main `885580202caeafc9787538b6dc1c833b3190a529`. `ManualTurnQueueDialog` verwendet `AlertDialog(scrollable:true)` mit kompakten Insets, eindeutige akteursspezifische Pfeil-Tooltips und `Semantics(liveRegion:true)` für Validierungsfehler. Fünf neue Widgettests bei 320/360 dp, 200 % Schrift und 220 dp Fake-IME prüfen negatives Bestätigen/Abbrechen, positive explizite Initiative/Gleichstandsbestätigung, nur unverbindliches Vorrücken eines gespeicherten Markers und deaktivierte Aktion bei fehlender Kreaturen-Initiative. Kampagnendaten müssen unverändert bleiben. **Finale CI noch ausstehend, Draft bis Grün.** Keine Domain-/JSON-/SQLite-/Versionsänderung, keine Migration, echtes Gerät/TalkBack/Release-Signatur offen.

---

---

## Chat B – KI-Erzähltext gegen ältere Unsichtbarzeichen absichern (02.11.2026)

**Branch:** `fix/chat-b/story-provider-invisible-unicode-20261102`.
**Pull Request:** [#513](https://github.com/ManuEtt/Dnd/pull/513) (Draft).
**Ausgangs-main:** `a2f22eaceb344aaced12d0ad548b813aa44d544f`.
**Problem:** Die vorhandene Provider-Validierung blockierte viele C0/C1-
und Bidi-Zeichen, akzeptierte aber U+00AD, U+034F, U+180E und U+206A–U+206F.
**Implementiert:** Gleichartige zusätzliche Ablehnung in
`app/lib/story/ai_story.dart` und `backend/src/story.ts`.
**Tests neu:** `app/test/ai_story_invisible_unicode_test.dart`,
`backend/test/story-legacy-format-guard.test.ts`; positive legitime
Unicode-/Emoji-/Zeilenumbruchfälle und negative Plan-/Turn-/Angebotsfelder.
**GETESTET:** Repository, PR-Dateipfade und vorhandene Quellcodeprüfung;
zuvor wurde PR #505 auf exaktem Head erfolgreich vollständig CI-geprüft,
dies ist aber kein Nachweis für das neue Paket.
**NICHT GETESTET:** Endgültige GitHub-CI/Dart/Flutter/Android-Tests und Gerät
bis zur gesonderten Prüfung. Keine Migration von SQLite/JSON oder App-Version.
**Nächster Schritt:** neuen Draft-PR vollständig CI-prüfen und bei
Fehlschlägen denselben Branch reparieren; kein automatischer Merge.

---

### Chat D: APK-Quellpfad bei Alpha-Paketierung gegen Symlinks sperren (02.11.2026)

Ausgangs-main `a2f22eaceb344aaced12d0ad548b813aa44d544f`; Branch `fix/chat-d/alpha-apk-source-symlink-20261102`. `scripts/prepare_alpha_release.py` verwirft symbolisch verlinkte Quelldateien und über verlinkte Eltern erreichbare APKs vor der ZIP-Validierung; erneute Kontrolle nach Quellarchiverzeugung und vor dem Kopieren verhindert die Freigabe eines zwischenzeitlich verlinkten Quellpfads. Neue `scripts/tests/test_prepare_alpha_release.py`-Regressionen für direkte/indirekte Symlinks, Austausch nach Staging und zulässige unverlinkte APK. Keine Änderungen an Android-/SQLite-/JSON-/Spielstandsformaten oder Versionsangaben. Vollständige GitHub-CI auf finalem Branch-HEAD ausstehend; reine lokale statische Prüfungen nicht als CI-Erfolg zählen.

---

## 03.11.2026 – Chat A: PR #515 CI-Testfehler korrigieren

**03.11.2026 – PR #515, gezielte CI-Korrektur:** Die vollständigen Android-Workflows [#41532714674](https://github.com/ManuEtt/Dnd/actions/runs/41532714674) und [#41532722057](https://github.com/ManuEtt/Dnd/actions/runs/41532722057) auf Commit `7ae3aaf5a73e` waren **rot: 2.854 Flutter-Tests bestanden, drei neue fehlgeschlagen**. Ausschließlich die drei Testannahmen waren falsch: Ein ungültiger, manipuliert konstruierter Held kann kein gültiges `rules.blocked`-Event erzeugen; `GameEngine._commit` ruft `Campaign.fromJson` auf und weist den nicht serialisierbaren Zustand mit `FormatException` zurück. **IMPLEMENTIERT** auf Code-Commit `49745fc6232f7f8d3ddd711bbffd4aa1eaea52c0`: Testfälle erwarten `FormatException`, prüfen unverändertes ursprüngliches Helden-JSON, kein gespeichertes Event, und keine RNG-Nutzung. Die zwei gültigen Kurzrastfälle bleiben unverändert. Produktionscode und Persistenzschema wurden bei dieser Korrektur nicht geändert. **GETESTET:** Der ursprüngliche 2854/3-CI-Befund ist belegt; zwei Zusatz-Workflows (Mönch/Eldritch) zum Vorgängercommit grün. **NICHT GETESTET:** vollständige Flutter-/Android-CI auf dem korrigierten finalen PR-HEAD, Android-Gerät, Altversionsupgrade. **BLOCKIERT:** PR bis vollständiger grüner finaler CI als Draft belassen. **NOCH NICHT IMPLEMENTIERT:** vollständiger World-Time-Nachweis für Dauer/Unterbrechung der Rast. **Nächster Schritt:** End-HEAD von PR #515 anhand der vollständigen GitHub-CI prüfen und erst dann zur Integration an Chat D übergeben; kein ungeprüfter Merge.

---

## Chat A – Kurzrast ohne Trefferwürfel: Ressourcen vor Recovery prüfen (02.11.2026)

**Main beim Branchstart:** `a2f22eaceb344aaced12d0ad548b813aa44d544f`. **Branch:** `fix/chat-a/short-rest-zero-dice-preflight-20261102`. **Implementierungs-Commit:** `fe80087dde1ac9b336b3cc1378c67ad73d977d3d`. **PR:** [#515](https://github.com/ManuEtt/Dnd/pull/515) (Draft). **App:** 0.8.49+99, unverändert.

**Ausgangsproblem:** Die bereits geprüfte Kurzrast mit echten Trefferwürfelwürfen validierte die ursprünglichen ausgegebenen Klassen-, Pakt- und Hit-Dice-Ressourcen. Zwei `GameEngine`-Sonderpfade für *null* ausgegebene Trefferwürfel führten dagegen `SpellcastingRules.afterShortRest` direkt aus. Bei beispielsweise einem Kämpfer ohne Hexenmeisterstufe und fingierten `spentPactSlots=1` wurde der Wert auf null zurückgesetzt, bevor ein Paktpoolcheck ihn abweisen konnte. Auch auf volle TP bzw. aufgebrauchte Trefferwürfel darf eine Rast keine manipulierten Quellressourcen still reparieren.

**IMPLEMENTIERT:** `RestRules.validateShortRestResources(hero)` prüft einen unveränderten originalen Helden auf Rastfähigkeit, `ClassFeatureResources.validate`, `ClassResourceRules.validate`, `SpellcastingRules.availablePactSlots` und `availableHitDice`. Der bestehende `RestRules.shortRest`-Würfelpfad nutzt denselben Gate. `GameEngine.act` ruft ihn am Beginn jeder erkannten kurzen Rast vor den bisherigen Sonderpfaden auf. Keine Klassen-, Kosten- oder Erholungsformeln verändert; ein ungültiger Wert wird mit vorhandenem `rules.blocked`-Ergebnis abgewiesen, ohne TP/Ressourcen oder Wurf zu ändern.

**Regressionen:** `app/test/short_rest_zero_hit_dice_resource_preflight_test.dart` umfasst fünf deterministische Tests: Kämpfer mit ungültigem Paktverbrauch bei vollen TP; denselben bei aufgebrauchten Trefferwürfeln; fingierte Klassenressource; gültige Second-Wind-Regeneration bei vollen TP; gültige Paktregeneration des verwundeten Hexenmeisters mit aufgebrauchten Trefferwürfeln. Alle Fälle prüfen keine RNG-Nutzung; bei Ablehnung unverändertes Held-JSON, bei Erfolg Ressourcen-/Hit-Dice-Daten und die JSON-Wiederaufnahme.

**GETESTET:** GitHub-Branch und PR sind erfolgreich angelegt, technische Code- und Testdateien vorhanden. **Noch kein tatsächlich erfolgreicher aktueller Dart-/Flutter-/Python-/Backend-Testlauf behauptet.** Die finale CI steht bis zum tatsächlichen Workflowabschluss aus; ältere grüne Testläufe anderer Commits sind keine Abnahme.

**NICHT GETESTET:** `python3 scripts/verify_project.py`, `python3 scripts/check_domain_boundaries.py`, `python3 scripts/srd_coverage.py --json`, `python3 -m unittest discover -s scripts/tests -v`, `cd backend && npm ci && npm run typecheck && npm run build && npm test`, `cd app && flutter pub get && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test && flutter build apk --debug` auf finalem Commit. Realgerät, TalkBack, Versionsupgrade und Produktivsignierung nicht geprüft.

**BLOCKIERT:** Die GitHub-CI/Format-/Analyse- und App-Tests müssen noch auf diesem finalen Stand bestätigt werden. Kein Merge und keine automatische Branchlöschung; UI und Datenmodelle anderer Chats bleiben unverändert.

**NOCH NICHT IMPLEMENTIERT:** Genaue Dauer und Unterbrechung einer Rast durch eine versionierte Weltzeit, Gerätetest, umfassende SRD-Abdeckung. Die Null-HD-Regeneration war bereits vorhanden; dieses Paket verhindert nur eine Validierungsumgehung.

**Dateien:** `app/lib/domain/rest_rules.dart`, `app/lib/domain/game_engine.dart`, `app/test/short_rest_zero_hit_dice_resource_preflight_test.dart`, `docs/SRD_SHORT_REST_ZERO_DICE_PREFLIGHT_20261102.md` sowie additive README-/Checkpoint-Einträge. SQLite 3, Kampagnen-JSON 1, bestehende Spielstände und `app/pubspec.yaml` bleiben unverändert; keine Migration. Quelle: amtliches D&D SRD 5.2.1, „Rules Glossary / Short Rest“ und „Warlock / Pact Magic“, Wizards of the Coast LLC, CC BY 4.0, https://www.dndbeyond.com/srd.

**NÄCHSTER SCHRITT (genau ein unabhängiges Paket):** Den Kurzrast-Null-HD-Übergang über den vorhandenen Controller samt SQLite-Neustart und idempotentem Retry für einen *gültigen* Hexenmeister separat prüfen. Abnahme: ein gespeicherter bestätigter Rast-Event, keine zweite Paktregeneration bei Request-ID-Wiederholung, veraltete Revision wird abgewiesen, keinerlei Reparatur ungültiger Herkunftsdaten; vor Beginn offenen PR-Dateiabgleich wiederholen.

---

---

## Chat B – unsichtbare NPC-Namenszeichen sicher behandeln (01.11.2026)

- **main-Basis:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
  **Branch:** `fix/chat-b/npc-zero-width-name-ambiguity-20261101`.
  **PR:** [#464](https://github.com/ManuEtt/Dnd/pull/464), Draft.
- **IMPLEMENTIERT:** `NpcNarratorMemory.merge` stuft durch Zero-Width-
  Spaces/Joiner/Word-Joiner/BOM scheinbar unterscheidbare NPC-Namen als
  mehrdeutig ein, wenn sie ohne unsichtbare Zeichen gleich aussehen.
  Ausgehende NPC-Namen und Notiztexte werden sicher ausgegeben; keine
  Regel-/Story-/Inventar-/HP-Mutation.
- **Dateien:** `app/lib/story/npc_narrator_memory.dart`,
  `app/test/npc_zero_width_identity_memory_test.dart`, README und
  zentrale/persönliche Checkpoints.
- **GETESTET:** tatsächlicher Main-SHA, vollständiger Masterprompt,
  offener PR-Dateibestand, Modul-/Testquellen; alte CI nur zur
  Ausgangsorientierung. **NEUE CI:** GitHub-Actions-Abnahme des finalen
  PR-HEAD noch offen; keine Behauptung vollständiger Testerfolge.
- **NICHT GETESTET:** komplette neue Dart-/Flutter-/Backend-/Android-CI
  und physisches Gerät/TalkBack/Produktiv-KI.
  **BLOCKIERT:** kein lokales Flutter/Dart-SDK; Testabnahme über GitHub.
  **Migration:** keine, SQLite 3 / äußeres JSON 1 unverändert.
- **NOCH NICHT IMPLEMENTIERT:** explizite UI-Auswahl mehrdeutiger Namen
  im Wiederaufnahme-Kontext; das ist nicht Teil dieses Pakets.
- **NÄCHSTER SCHRITT:** finale GitHub-CI für #464 vollständig abnehmen;
  gegebenenfalls nur eigenen Branch korrigieren und alle Tests neu ausführen;
  anschließend Review und additive Dokumentations-Konsolidierung durch Chat D.

---

## Chat B – strukturierte NPC-Identität: Zero-Width-Schutz (02.11.2026)

- **Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
  **Branch:** `fix/chat-b/structured-npc-zero-width-20261102`.
  **Draft-PR:** [#470](https://github.com/ManuEtt/Dnd/pull/470).
- **Problem/IMPLEMENTIERT:** `NpcIdentityStoryPayload.prepare` fasste
  optisch gleiche Namen bei U+200B–U+200D/U+2060/U+FEFF zuvor nicht
  gleich; unstrukturierte Spielerprosa konnte daher eine falsche
  Identitätszuordnung nahelegen. `_fold` beseitigt nur für den Vergleich
  diese Zeichen, `_validText` verwirft sie dagegen im strukturierten
  Kontext. Gespeicherte NPCs/Notizen werden nicht heimlich geändert.
- **Dateien:** `app/lib/story/npc_identity_story_payload.dart`,
  `app/test/npc_identity_story_zero_width_payload_test.dart`,
  `README.md`, `docs/CODEX_CHECKPOINT.md`,
  `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **Positive und negative Tests:** fünf Unicode-Marker, mehrdeutige Namen
  vs. ausdrücklich gewählte sichere NPC-ID, schädliche Formatzeichen in
  Namen, Beziehungen/Notizen, Legacy-JSON ohne Notizen, SQLite-Neustart und
  Rekonstruktionsabgleich, Revisions- und Heldenschutz.
- **GETESTET:** Quellen, aktueller Main-HEAD und alle offenen PR-Dateipfade
  geprüft; Dart-3.9.2-Formatter separat auf beide Code-/Testdateien
  angewandt, Diagnoseworkflow entfernt. **PR #464** (getrennte unstrukturierte
  NPC-Erinnerungs-API) bereits grün:
  [CI #41323322514](https://github.com/ManuEtt/Dnd/actions/runs/41323322514).
  Dies ist **kein** Erfolgsgarant für #470.
- **NICHT GETESTET:** finale vollständige CI von #470 (noch offen),
  physisches Android-Gerät/TalkBack, produktive KI. **BLOCKIERT:** lokale
  Flutter-/Dart-Tools fehlen; GitHub Actions verfügbar.
- **Migration:** keine, SQLite 3/äußeres JSON 1 unverändert.
  **Noch nicht implementiert:** produktiver ID-basierter Backend-Vertrag.
- **Nächster Schritt:** #470-CI auf finalem HEAD auswerten, nötige
  Korrekturen im eigenen Branch wiederholt testen, Chat D zur
  kontrollierten additiven Integration übergeben. Kein Auto-Merge.

---

## Chat B – bestätigte NPC-Rückblicke: Zero-Width-Namensschutz (02.11.2026)

- **Ausgangs-main:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`;
  **Branch:** `fix/chat-b/npc-continuity-zero-width-20261102`;
  **Pull Request:** [#477](https://github.com/ManuEtt/Dnd/pull/477), Draft.
- **Problem:** `NpcContinuityReader._npcNameKey` entfernte Bidi-Marken,
  aber nicht U+200B–U+200D, U+2060 oder U+FEFF. Zwei sichtbar gleiche
  NPC-Namen konnten ohne notwendige ID in bestätigten Rückblicken
  erscheinen; Rückblicktext enthielt zusätzliche unsichtbare Zeichen.
- **IMPLEMENTIERT:** `_visibleName` entfernt Formatzeichen nur in der
  Darstellung/Vergleichsprojektion, die sichere gespeicherte NPC-ID
  disambiguiert Dubletten. `_singleLine` bereinigt auch gespeicherte
  Beziehungstexte und Notizen auf der Anzeigeoberfläche. Keine Änderung
  an bestätigtem Kampagnen-/Regelzustand.
- **Dateien:** `app/lib/story/npc_continuity_reader.dart`,
  `app/test/npc_continuity_zero_width_test.dart`, README, zentraler
  und eigener Chat-B-Checkpoint. Fünf positive/negative Testgruppen:
  sechs Unicode-Marker, Einzel-NPC, unsichere/doppelte ID, Legacy-JSON,
  SQLite-Neustart und Replay, unveränderte Heldenwerte und bestätigte
  Notizen.
- **GETESTET:** GitHub Main/alle offenen PR-Dateipfade/Fachquellen
  geprüft. **NICHT GETESTET:** vollständige finale Actions-CI,
  reales Android-Gerät/TalkBack, produktiver KI-Anbieter.
  **BLOCKIERT:** kein lokales Flutter-/Dart-SDK, Actions verfügbar.
  **Migrationen:** keine; SQLite 3, äußeres JSON 1 unverändert.
- **Koordination:** #452/#456/#459/#464/#470 ändern getrennte
  Storymodule. Gemeinsame README-/Checkpoint-Zusätze bei Integration
  durch Chat D additiv zusammenführen. Keine direkten Main-Commits.
- **NÄCHSTER SCHRITT:** vollständige finale CI inkl. neuer Regressionen
  abnehmen und Fehler im eigenen Branch korrigieren; danach Review
  durch Chat D, kein automatischer Merge.


---


---

## Chat B – NPC-Wiederaufnahmerückblick gegen ältere unsichtbare Unicode-Zeichen (03.11.2026)

- **Basis-main:** `a786ad61c508da1a9ec1a24f85100a4a994182c8`.
- **Branch:** `feat/chat-b/npc-resume-invisible-marks-20261103`.
- **PR:** [#519](https://github.com/ManuEtt/Dnd/pull/519), Draft.
- **Problem:** Soft Hyphen (U+00AD), Combining Grapheme Joiner (U+034F), Mongolian Vowel Separator (U+180E) sowie ältere Bidi-Formatzeichen (U+206A–U+206F) blieben in der bestätigten NPC-Rückblickansicht versteckt erhalten.
- **Implementierung:** Nur `app/lib/story/confirmed_npc_resume_selection.dart` erweitert den vorhandenen `_formatMarks`-Filter; derselbe revisionsgebundene Auswahlvertrag, keine Änderung am gespeicherten Text.
- **Regression:** Neue `app/test/confirmed_npc_resume_invisible_marks_test.dart` mit drei positiven/negativen Tests für sämtliche neun Zeichen, legitime Unicode-Textformen, Quellenbindung, 2.400-Zeichen-Grenze, unveränderten JSON-Roundtrip und gleichrevisionierte Rohdatendifferenz.
- **Fach-/Testcommits:** `651d9f0f490a1beafe417a83371dd92b0b0f792c`, `1e6e8ba6bff323789821101e9fe7d5d08c0c1634`, Formatlabel `0ea9af27610aa92c244065448840fe32de37dd40`. Finalen PR-HEAD gesondert prüfen.
- **Tests:** Nur Code-/Teststruktur statisch geprüft. Lokales Flutter/Dart fehlt, vollständige GitHub-CI und Android-Realgerät nicht als bestanden ausgewiesen.
- **Abgrenzung:** Keine fremden Story-Fachdateien, keine Regel-, Modell-, Controller-, SQLite- oder Backendänderung; keine Migration, kein Provider-Aufruf, keine Versionsänderung. README/zentraler Checkpoint müssen beim Merge additiv koordiniert werden.
- **Nächster Schritt:** Finalen CI-Run auf dem dokumentierten PR-HEAD vollständig prüfen und bei roten Schritten den eigenen Branch korrigieren.


---

## Chat A – Unicode-Schutz für SRD-Materialbindungen (03.11.2026)

- **Basis-main:** `a786ad61c508da1a9ec1a24f85100a4a994182c8`.
- **Branch:** `fix/chat-a/spell-material-id-invisible-20261103`.
- **PR:** [#520](https://github.com/ManuEtt/Dnd/pull/520) (Draft).
- **Implementierungs-HEAD vor Dokumentation:** `79a6a0509d393b0681f662e67427f8a951575f90`.
- **IMPLEMENTIERT:** `SrdSpellInventoryIdRules.isSafe` verbietet jetzt
  zusätzlich U+206A–U+206F und U+FFF9–U+FFFB in Inventarstapel-IDs;
  bestehende erlaubte internationale Zeichen bleiben zulässig.
- **REGRESSIONEN ERGÄNZT:**
  `app/test/srd_spell_inventory_id_legacy_format_test.dart` mit direkten
  positiven/negativen ID-Fällen, auditiertem Mehrmaterial, nicht erfolgender
  Cast-/Ressourcenbuchung bei manipulierten IDs und gültiger Buchung.
- **GETESTET:** Quellcode und Dateipfade auf GitHub gelesen; Branch-/PR-
  Anlage und Commit-Speicherung bestätigt. Keine Flutter-Ausführung behauptet.
- **NICHT GETESTET:** vollständige Python-/Backend-/Flutter-/APK-CI für den
  endgültigen PR-HEAD; reales Android-Gerät und Altversions-Upgrade.
- **BLOCKIERT:** Lokale Netzwerkauflösung von github.com und Dart-/Flutter-
  SDK fehlen; GitHub-PR-CI ist das maßgebliche ausführbare Test-Gate.
- **KOMPATIBILITÄT:** keine Änderung an SQLite 3, JSON 1, vorhandenen
  Spielständen, Regeln für Materialwerte, Slots oder App-Version 0.8.49+99.
- **REGELQUELLE:** SRD 5.2.1 *Spells / Components*, CC BY 4.0;
  Unicode-Prüfung ist eine technische Integritätsabsicherung, keine neue
  Zaubermechanik. Bestehende Drittlizenzhinweise bleiben erhalten.
- **NÄCHSTER SCHRITT:** Auf finalem PR-HEAD gezielten ID-Test und vollständige
  CI auswerten; erst danach unabhängige, noch ungetestete Zaubervorbereitung
  auf der aktuellen Main-Basis untersuchen.

---


---

## Chat C – Gelegenheitsbewegung barrierefrei bei 200 % / IME (03.11.2026)

[Draft-PR #521](https://github.com/ManuEtt/Dnd/pull/521) auf Basis-main
`a786ad61c508da1a9ec1a24f85100a4a994182c8`, Branch
`feat/chat-c/opportunity-movement-ime-accessibility-20261103`.
Code-/Testcommits `9674fbc4` / `5e1bab84`. Der UI-Dialog nutzt jetzt
`AlertDialog(scrollable: true)` ohne verschachtelten Scrollbereich,
verkürzt die sichtbare ausdrückliche Bestätigung bei sehr großer Schrift
mit ungekürztem TalkBack-Label und kennzeichnet Validierungsfehler als
Live-Region. Vier neue positive/negative Widgettests prüfen 320/360 dp,
200 % Schrift, 220 dp IME, Scrollstruktur, Abbruch, bestätigten Trigger
und Widerruf nach Änderung. Domain, Spielstände, SQLite/JSON, Story
und App-Version unverändert. Lokale Flutter-/Android-Ausführung mangels
SDK nicht möglich; vollständige CI auf finalem HEAD und Gerätetest
noch **nicht** als erfolgreich nachgewiesen. Additive Integration der
gemeinsamen Dokumentation durch Chat D.

---


---

## Chat A – Unsichtbare SRD-Materialzeichen abwehren (03.11.2026)

- **Basis-main:** `bd423f4586e355ef888fe8ede1a0cd13fdc48dd4`.
- **Branch:** `fix/chat-a/spell-component-format-20261103`.
- **PR:** [#523](https://github.com/ManuEtt/Dnd/pull/523) (Draft).
- **Code-/Test-Commit vor Dokumentation:** `48cc73d1b466080fd4703413e20a5ed909591942`.
- **IMPLEMENTIERT:** `SrdSpellDefinition.validateComponentMetadata` blockiert
  unsichtbare C0/C1- und Unicode-Formatsteuerzeichen in Materialtexten,
  bevor `SrdSpellComponentRules` Preis oder Verbrauch ermittelt.
- **TESTS ERGÄNZT:**
  `app/test/srd_spell_component_invisible_format_test.dart` prüft den
  bestehenden Katalog, zulässige internationale Komponenten, neun versteckte
  Steuerzeichen innerhalb von Preis-/Verbrauchsangaben, direkten Konstruktor,
  JSON-Import und verweigerte Slot-/Materialvorprüfung ohne Heldenmutation.
- **GETESTET:** Quell- und Testblobs auf GitHub angelegt, zwei Fachpfade
  auf eigenem Branch mit Main und offenen PRs verglichen. Ein unabhängiges
  JavaScript-Reproduktionsbeispiel bestätigte, dass ein Steuerzeichen das
  Wort `consumes` für den bisherigen regulären Ausdruck zerlegen kann.
- **NICHT GETESTET:** `flutter test`, `flutter analyze`, Dart-Formatierung,
  vollständige Python-/Backend-/Android-CI auf finalem Commit und Realgerät.
  GitHub-Actions-Ergebnisse werden separat auf dem finalen SHA geprüft.
- **BLOCKIERT:** Kein lokaler Flutter-SDK-/Repository-Checkout für eine
  reproduzierbare lokale Flutter-Vollsuite. Vor Merge vollständige CI
  und neuen Main-/PR-Abgleich verlangen.
- **KOMPATIBILITÄT:** Keine Modell-/JSON-/SQLite-Migration, keine Änderung
  der App-Version `0.8.49+99`, keine Anpassung an Controller, Story oder
  KI-Provider, keine eigenmächtigen Spielzustandsänderungen.
- **SRD-Bezug:** D&D SRD 5.2.1 *Spells / Components*, CC BY 4.0;
  Technik zur Integritätssicherung, keine neu behauptete Zauberwirkung.
- **NÄCHSTER SCHRITT:** finalen PR-HEAD durch vollständige CI abnehmen;
  danach getrennt den offenen klassenbezogenen Vorbereitungspfad
  nach Integration von #463 auf aktuellem `main` prüfen.

---


---


## 31.10.2026 – Chat B: allgemeiner Rückblick auf bestätigte Kampagnenfakten

**Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
**Branch:** `feat/chat-b/natural-recap-requests-20261031`.
**PR:** [#452](https://github.com/ManuEtt/Dnd/pull/452) (Draft).
**IMPLEMENTIERT:** Eng begrenzte Erkennung natürlicher Rückblickfragen und
Trennung allgemeiner Rückblicke von thematischem Faktenabruf, ohne freie
Spielzüge oder NPC-Dialoge umzudeuten. Story-Gedächtnis-Modul und
`story_recall_intent_test.dart` geändert; positive/negative und
GameEngine-Ende-zu-Ende-Fälle. **GETESTET:** Main-Baseline
[41184883579](https://github.com/ManuEtt/Dnd/actions/runs/41184883579)
war auf `5a88834c` erfolgreich, ist aber **kein Nachweis für #452**.
**NICHT GETESTET:** Flutter/Android-CI des neuen endgültigen PR-Commits,
Realgerät und produktiver KI-Anbieter; lokal kein Flutter/Dart-SDK.
**BLOCKIERT:** lokale Dart-Ausführung ohne SDK; die PR-CI dient als Abnahme.
**MIGRATION:** keine (SQLite 3, JSON 1, API, Regeln und Buildnummer unverändert).
**KOORDINATION:** #446 testet separate verspätete SQLite-KI-Antworten;
geteilte README-/Checkpoint-Ergänzungen vor Merge additiv vereinigen.
**NÄCHSTER SCHRITT:** finale PR-CI und insbesondere die Story-Regressionen
prüfen, rote Gates auf demselben Branch korrigieren und erst nach vollständigem
Grün zur Integration an Chat D geben.


---

## Chat B – gespeicherte offene Handlungsnotizen im Sitzungsrückblick (31.10.2026)

- **Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
  **Branch:** `feat/chat-b/confirmed-resume-leads-20261031`.
  **PR:** [#456](https://github.com/ManuEtt/Dnd/pull/456), Draft.
- **IMPLEMENTIERT:** `StoryCampaignEngine.saveSessionRecap` ergänzt bis zu
  drei bestätigte offene Handlungsnotizen, neuere zuerst. Abgeschlossene,
  aufgegebene und leere Einträge ausgeschlossen, bestehende Fakten niemals
  für Zusatztexte gekürzt. Nur lesende Storydaten, keine Erfindung aus
  Szene/Dialog oder Regelwirkung.
- **Dateien:** `app/lib/story/story_campaign_engine.dart`,
  `app/test/story_resume_recap_test.dart`, README sowie persönlicher und
  zentraler Checkpoint. SQLite/JSON (3/1), APIs, App-Version unverändert.
- **GETESTET:** Live-Main, offene PR-Dateien und Ausgangs-CI nachgewiesen.
  **NICHT GETESTET:** neue Dart-/Flutter-/Android-Gates auf finalem PR-HEAD
  beim Erstellen, Realgerät, produktiver externer KI-Dienst.
  **BLOCKIERT:** kein lokales Flutter-/Dart-SDK, CI-Abnahme über GitHub.
- **NOCH NICHT IMPLEMENTIERT:** automatische Wiederaufnahme-UI beim
  Öffnen einer Kampagne; dieses Paket verbessert den vorhandenen expliziten
  dauerhaft gespeicherten Rückblick.
- **NÄCHSTER SCHRITT:** finale CI von #456 inklusive SQLite-Neustart-/Format-
  Regressionen abnehmen; bei Rot nur eigenen Branch korrigieren, anschließend
  mit Chat D die additiven README-/Checkpoint-Konflikte abstimmen. Keine
  automatische Zusammenführung.


---

## Chat B – schreibgeschützter Wiederaufnahmekontext (01.11.2026, CET)

- **Ausgangs-main:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
  **Branch:** `feat/chat-b/read-only-resume-context-20261101`.
  **PR:** [#459](https://github.com/ManuEtt/Dnd/pull/459) (Draft).
- **IMPLEMENTIERT:** eigene `CampaignResumeReader`-Projektion mit ausdrücklich
  getrennten Quellen: nicht bestätigte Szene, historischer gespeicherter
  Rückblick, aktuelle Fakten, aktuell offene Handlungsnotizen.
  Begrenzt und zeilensicher, nur Lesezugriff; niemals Regeln, Eventjournal,
  Datenbank oder `storyBible.secret` verändern/übernehmen.
- **Geändert:** `app/lib/story/campaign_resume_context.dart` (neu),
  `app/lib/story/story_api.dart` (öffentlicher Export),
  `app/test/campaign_resume_context_test.dart` (neu), README und
  Chat-B-/zentraler Checkpoint.
- **GETESTET:** aktueller main-SHA und PR-Dateipfade geprüft; voriges
  Chat-B-Paket #456 hat vollständig grüne CI
  [41246230660](https://github.com/ManuEtt/Dnd/actions/runs/41246230660).
  Das ist **kein** Nachweis für die neue #459-Änderung.
- **NICHT GETESTET:** neue Flutter-/Backend-/Python-/Android-GitHub-CI auf dem
  finalen #459-HEAD, Realgerät/TalkBack, Produktion/KI.
- **BLOCKIERT:** kein lokales Dart-/Flutter-SDK; Abnahme über GitHub Actions.
  **NOCH NICHT IMPLEMENTIERT:** UI-Nutzung und KI-Übergabe dieser Projektion.
  **Migration:** keine (SQLite 3 / äußeres JSON 1).
- **Nächster konkreter Schritt:** #459-CI vollständig auswerten, rote
  Prüfungen auf eigenem Branch korrigieren; nur nach Grün für Chat-D-Review
  freigeben, README-/Checkpoint-Konflikte additiv vereinigen. Kein Auto-Merge.


---

# Chat A – Versionierte Zaubervorbereitung pro Klasse (01.11.2026, eigener PR-Branch)

Basis-main `5a88834c98f5aca40395088c20c7e1dc5b587868`.
Branch `feat/chat-a/class-prepared-spell-record-20261101`.
SRD 5.2.1 *Multiclassing / Spells Prepared*, S.25, CC BY 4.0.

Neues optionales, unveränderliches `preparedSpellRecord` in
`HeroCharacter` (interne Nachweisversion 1, unverändertes
Charakter-/Kampagnen-Schema 1 und SQLite 3), mit explizit
bestätigter Zuordnung je eigener Zauberklasse. Doppelte,
unbekannte, nicht gelistete oder für die individuelle
Klassenstufe zu hohe Zauber werden abgelehnt. Klassen-/
Stufen-/Listenänderungen invalidieren den Nachweis,
Ressourcenverbuchung behält ihn. Historische Daten ohne
Nachweis werden **nicht umgedeutet**; alter JSON-Roundtrip
bleibt identisch. Neue Domain-/JSON-/SQLite-/Revisions-
Regressionen im eigenen PR-Branch, tatsächliche CI
bei dessen Abnahme dokumentieren.

Der bestehende Preflight aus dem offenen PR #461 wird
**nicht** überschrieben; die direkte Verknüpfung ist ein
separater Integrationsschritt. Vollständige Präparationsanzahl,
Feat-/Subclass-Effekte und Android-Editor bleiben offen.
Kein Merge nach Main, keine Migration; andere PRs/Branches
unberührt. [Fachnachweis](SRD_CLASS_PREPARED_SPELL_RECORD_20261101.md).
Gemeinsame Dokumentationszeilen bei Review additiv
durch Chat D konsolidieren.

**NÄCHSTER SCHRITT:** gespeicherten Klassennachweis nach
PR-#461-Integration als optionalen preflight input prüfen,
mit negativem Altspielstand-, SQLite-/Replay- und Stufentest.

---


---

# Aktiver Checkpoint – 01.11.2026, UTC, Chat A

## 01.11.2026 – Chat A: Klassenprüfung vor Konzentrationswürfen

Entwicklungsstand **0.8.50+100**, Branch
`fix/chat-a/concentration-class-preflight-20261101`, Code/Test
`37604994828745ac44e48d8e2f628024f2f355e2`, Basis-Main `5a88834c`.
Die vorhandene Klassen-/Stufen-/Rettungswurf-Übungsprüfung wird jetzt auch vor
dem tatsächlichen Konzentrationswurf und vor einer separaten W20-Auflösung
verwendet. Unbekannte oder widersprüchliche Klassen gewähren keinen Mönchsbonus.
Der deutsche Schadensdialog zeigt den Fehler ohne Teiländerung; nach expliziter
Klassenkorrektur bleibt der normale Ablauf ausführbar. Alte Profile bleiben
lesbar, keine SQLite-/JSON-Migration. SG 10–30 war bereits zuvor umgesetzt.

**GETESTET:** 68 neue Tests (58 Domain, 8 Engine/SQLite, 2 echte UI-Flows) und
42 bestehende Regressionen: **110 gezielte Tests bestanden**, Analyzer sauber.
Die neuen Domänentests auf unverändertem Main: 25 bestanden / 33 fehlgeschlagen;
mit Fix alle 58 bestanden. **Vollständig lokal bestanden:** 2.778 Flutter-,
262 Python- und 76 Backend-Tests, 579 Dart-Dateien ohne Formatänderung,
Analyse/Backend-Typecheck/Build/Protokollsmoke. Zusätzlich ARM64-Debug-APK und
**13 native JUnit-Tests** ohne Fehler oder Skip. Zwei Android-Vorläufe scheiterten
am vollen Datenträger; nach Bereinigung ausschließlich erzeugter Caches bestand
die Wiederholung. Quellen, Spielstände und frühere Artefakte blieben erhalten.
[PR #468](https://github.com/ManuEtt/Dnd/pull/468) ist gesichert; vollständige finale
GitHub-CI auf seinem aktuellen Head separat abwarten. Kein Main-Merge behauptet.
**NICHT GETESTET:** echtes Androidgerät/TalkBack, installiertes Upgrade,
produktive Signierung. **NOCH NICHT IMPLEMENTIERT:** vollständige Konzentrations-
automation und Klassenprüfung aller allgemeinen Wiederholungswürfe.
[Fachbericht und Grenzen](parallel/CHAT_A_CONCENTRATION_CLASS_PREFLIGHT_20261101.md).

Nächster Schritt nach Abnahme: allgemeine Klassen-Wiederholungen vor Würfel und
Ressourcenverbrauch auf dieselbe konsistente Klassenherkunft prüfen. Vorher
aktuelle PRs abgleichen; offene #453/#461/#463/#448 nicht erneut implementieren.
Die nachfolgenden früheren Entwicklungsstände sind historische Momentaufnahmen.

---

**Letzte vollständige Main-Abnahme:**
[41184883579](https://github.com/ManuEtt/Dnd/actions/runs/41184883579),
`5a88834c98f5aca40395088c20c7e1dc5b587868`, erfolgreich: 2.710 Flutter,
262 Python, 76 Backend, Debug/native/drei optimierte ABI-APKs und Quellpakete.
Diese Baseline beweist nicht die finale CI des neuen Branches.

**BLOCKIERT:** kein Code-/SDK-/GitHub-Blocker; Integration mit parallelen
README-/Checkpoint-Änderungen durch Chat D. Kein angeschlossenes Testgerät.
**Sicherung:** vorhandene `scripts/create_checkpoint.py` und History-Bundle
mit exakter Patchbasis `5a88834c98f5aca40395088c20c7e1dc5b587868` verwenden.
Lokaler Paketpfad `/workspace/artifacts/concentration-class-preflight-20261101/`.
Beim Wiederaufnehmen tatsächlichen Main, PR-Head und CI erneut prüfen.

Die Migration zu Issue #425 ist abgeschlossen: 54 abgeschlossene Branches
archiviert/entfernt, Issue geschlossen. Nicht erneut als offene Migration starten.
Aktuell laufen neue unabhängige Entwicklungs-PRs. Historischer Übergabestand folgt.

---


---

## 02.11.2026 – Main2e9 integriert, kombinierte lokale Prüfungen bestanden

Main `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1` aus #471 ist regulär
in denselben Entwicklungsbranch integriert; ursprüngliche Basis war `5a88834c`.
Der abschließende Mergecommit ist über [PR #473](https://github.com/ManuEtt/Dnd/pull/473)
ermittelbar. Keine Quellkonflikte; einziger Markdown-Konflikt im Chat-A-Checkpoint
additiv gelöst, alle Main-Beiträge erhalten. Die eigenen 51 Guardzeilen und ihr
Dateihash bleiben unverändert. SQLite3/JSON1 unverändert, keine Migration.

**GETESTET auf dem kombinierten Stand:** **182 gezielte Flutter-Regressionen**
mit den eigenen UI-/SQLite-Fällen und den neuen Main-Paketen; **275 Pythonfälle**,
Projekt-/Importgrenzen-/SRD-Prüfung, **582 Dartdateien ohne Formatänderung** und
saubere Analyse. Neuer **ARM64-Debug-Build und 14 native JUnit-Tests** ohne
Fehler, Error oder Skip bestanden. Die vollständige lokale frühere Suite
**2.782 Flutter /262 Python /76 Backend** gehört ausdrücklich zum Vorgänger8dd
auf Basis5a; sie ist kein behaupteter neuer kombinierter Vollpass.

**OFFEN:** vollständige CI des aktuellen abschließenden Merge-Heads, optimierte
Alpha und reale Geräte-/TalkBack-/Upgrade-/Produktivsignierungsabnahme.
[PR-Checks](https://github.com/ManuEtt/Dnd/pull/473/checks) abwarten; PR bleibt
bis zur tatsächlichen CI-/Artefaktabnahme Draft. Kein Code-/SDK-Blocker bekannt.
Der aktuelle Quellencheckpoint/Patch wird gegen **Main2e9** erstellt; frühere
8dd-/5a-Archive bleiben unverändert erhalten. Main nicht direkt verändert.
Allgemeiner initialer manueller Rettungswurf bleibt das nächste getrennte Paket;
beide Klassen-Requirements weiterhin partial, Gesamt-SRD/Charakterassistent offen.

**Nachfolgend historische Prüf- und Checkpointstände vor Main2e9:**

## 02.11.2026 – lokale Vollabnahme des Chat-A-Pakets bestanden

**0.8.51+101**, Basis-Main `5a88834c98f5aca40395088c20c7e1dc5b587868`,
Branch `fix/chat-a/saving-throw-class-preflight-20261102`. Laufzeit-/Testcommit
`de8cef1bf9cd4cd67cfa7eb1916eec1b6b60f038`, früher Dokumentationscheckpoint
`d5cf52f1c27ecdb0f01f0ce461788cde12449310`. Nur Dokumentation folgt danach;
Laufzeit-/Testcode unverändert. [PR #473](https://github.com/ManuEtt/Dnd/pull/473)
ist Draft; die **[Checks des finalen aktuellen PR-Heads](https://github.com/ManuEtt/Dnd/pull/473/checks)**
sind separat abzunehmen. Kein Main-Merge und keine erfolgreiche neue CI behauptet.

**GETESTET:** `bash scripts/check.sh` vollständig mit Exit 0 bestanden:
**2.782 Flutter / 262 Python / 76 Backend**, 579 Dartdateien ohne Formatänderung,
Analyse sauber, Backend-Typecheck/Build und tatsächlicher lokaler Protokollsmoke.
Abschlussmarker `08:15 +2782: All tests passed!`; 72 neue Fälle und 159 gezielte
Regressionen sind darin keine zusätzliche globale SRD-Abnahme. Lokaler ARM64-
Debug-Build und **13 native JUnit-Tests** ohne Fehler, Error oder Skip bestanden.
Der frühzeitige Quellencheckpoint auf d5cf52f1 ist unabhängig geprüft: **1.369
Dateien**, CRC/Hashes/Größen/Modi, echte Patchanwendung auf Basis5a und isolierte
Git-Bundle-Wiederherstellung/fsck bestanden. Endcheckpoint und finale CI folgen.

**Koordination:** Vor PR erneut **27 fremde PRs** geprüft: ursprüngliche 23 Heads
unverändert, neue #469–#472 ohne Überschneidung der Fachdateien; deren CI lief beim
Audit noch. #468 teilt das Requirement-Register, bearbeitet andere IDs. Bei späterer
Konsolidierung die neue Version101 gegenüber100 und alle geprüften Belege erhalten.

**OFFEN:** aktuelle finale PR-CI, optimierte Alpha und reale Geräte-/TalkBack-/
Upgrade-/Produktivsignierungsabnahme. Allgemeiner initialer manueller Rettungswurf
bleibt das nächste gesonderte Paket; vorher frische PR-/Quellenprüfung. SQLite3/
JSON1 ohne Migration; beide Klassen-Requirements bleiben partial. Weitere Details
im Fachbericht `docs/parallel/CHAT_A_SAVING_THROW_CLASS_PREFLIGHT_20261102.md`.

**Historischer Frühcheckpoint vor der vollständigen lokalen Abnahme:**

## 02.11.2026 – Chat A: Klassenprüfung vor Rettungswurf-Wiederholungen, 0.8.51+101

**Vorläufiger Quellen-Checkpoint, keine vollständige Abnahme.** Basis-Main
`5a88834c98f5aca40395088c20c7e1dc5b587868`, Branch
`fix/chat-a/saving-throw-class-preflight-20261102`. Code-/Testcommit
`de8cef1bf9cd4cd67cfa7eb1916eec1b6b60f038` ist gesichert. Pull Request und finale CI
folgen nach den erforderlichen Prüfungen. Main bleibt
unverändert; Issue #425 und alte Branchmigration sind abgeschlossen.

**IMPLEMENTIERT:** Genau 51 zusätzliche Zeilen im bestehenden
`app/lib/domain/saving_throw_class_actions.dart`: bekannte SRD-Klassen und
kanonische Aliase, Gesamt-/eigene Klassenstufen, zulässiger Zweitklassensplit und
eindeutige Rettungswurfübungen vor Klassenbonus, Ressourcenverbrauch und neuem
W20 prüfen. Die lesende Verfügbarkeitsabfrage liefert für solche ungültigen
Profile `false`. Berechnungen, Ressourcenregeln und übriger vorhandener Code
bleiben unverändert. In der bestehenden Engine-Kette erzeugt ein abgewiesener
Textversuch absichtlich `rules.blocked` und eine Revision; Helden-/Ressourcenwerte
und RNG ändern sich nicht. Historische Profile werden beim Öffnen nicht repariert.

**GETESTET:** 62 neue Domain-, acht Engine-/SQLite- und zwei tatsächliche App-UI-
Tests bestanden, zusammen **72 neue Fälle**. **159 gezielte neue und bestehende
Regressionen** bestanden (157 Domain-/Flowfälle plus zwei UI-Fälle). Lokaler
ARM64-Debug-APK-Build bestanden. Positivfälle
für alle zwölf Klassen, gültige Aliase, tatsächliche Kämpfer-Klassenstufe,
Übung/Erschöpfung einmal sowie negative Klassen-/Stufen-/Übungsdaten. Speicherfälle
prüfen Ablehnung, einmalige Ressourcenbuchung, Replay, stale Zweitcontroller,
Neustart, Export/Import und späten SQLite-Rollback. Ein vorher legitimer W20 wird
bei spätem SQL-Fehler nicht als rückrollbar behauptet.

**NICHT ABGESCHLOSSEN / NICHT GETESTET:** Vollständiges `scripts/check.sh` und
native Android-Tests laufen zum Frühcheckpoint noch; kein Vollpass behauptet.
Optimierte Alpha und aktuelle GitHub-CI stehen aus. Geräte-/TalkBack-/Upgrade-
und produktive Signierungsabnahme fehlen. Kein Legacy-Profil-Korrektur-UI-Flow
wird behauptet.

**BLOCKIERT:** Kein bekannter fachlicher oder GitHub-Zugriffsblocker; reparierte
UI-Fixtures haben 2/2 bestanden, vollständige Abnahme läuft. Nur begrenzter
lokaler Speicherplatz: frühes Quellen-ZIP, Patch und Bundle außerhalb des
Projekts priorisieren. Keine Quellen, Spielstände, WIP oder alten Artefakte löschen.

**NOCH NICHT IMPLEMENTIERT:** Allgemeiner initialer manueller Rettungswurf ist
in diesem Paket unverändert. Weitere Rettungswurfquellen, situative Modifikatoren,
kompletter Charakterassistent und Gesamt-SRD bleiben offen. SQLite **3** / äußeres
JSON **1**, keine Migration. `CLASS-K-MPFER-9-BASE-INDOMITABLE-0` und
`CLASS-M-NCH-14-BASE-DISCIPLINED-SURVIVOR-0` nur **partial**; keine globale Abschlussquote.

Vor Beginn 23 offene PRs anhand ihrer Dateilisten geprüft. PR #468 bleibt getrennt
und auf seinem eigenen Head CI-grün; seine Konzentrationsdateien werden nicht
verändert. Andere Chat-A-/B-/C-/D-Pakete nicht erneut implementieren oder mergen.
Gemeinsame README-/Checkpoint-Zusätze konsolidiert Chat D später additiv.

**Genau nächstes unabhängiges Paket:** Allgemeinen initialen manuellen Rettungswurf vor automatisch abgeleiteten Klassenboni und W20 validieren; schreibfreie Charakterbogen-Vorschauen unverändert lassen. Zuerst frische Main-/PR-Dateilisten prüfen. Akzeptanz: unbekannte/inkonsistente Klassen vor Bonus/RNG ablehnen, gültige Aliase und Mehrklassen behalten dieselben Boni, Domain-, SQLite-/Retry- und tatsächliche UI-Regressionen bestehen.

Fachnachweis: `docs/parallel/CHAT_A_SAVING_THROW_CLASS_PREFLIGHT_20261102.md`.
Die darunter bewahrten Berichte gelten jeweils für ihren damaligen Stand.

---


---



---

## Chat B – versteckte NPC-Notizkollisionen fail-closed (03.11.2026)

- **Basis-main:** `a2f22eaceb344aaced12d0ad548b813aa44d544f`.
- **Branch:** `feat/chat-b/confirmed-npc-note-id-integrity-20261103`.
- **Pull Request:** [#516](https://github.com/ManuEtt/Dnd/pull/516) (Draft).
- **Ausgangsproblem:** `NpcIdentityMemory.read` akzeptierte in gespeicherten Altverläufen doppelte und ungültige Notiz-IDs; `maxNotes` konnte den älteren konflikthaften Eintrag aus der Vorschau verbergen.
- **Implementiert:** Gesamte Historie **nur des ausgewählten NPCs** auf gültige IDs mit `^[a-zA-Z0-9_-]{1,64}$` und Dubletten prüfen, bevor ein bestätigter Kontext erzeugt wird. Unabhängige NPC-Chroniken werden nicht durch eine fremde Unstimmigkeit blockiert. `requireCurrent` prüft bei unveränderter Revision ebenfalls neu einfügte verdeckte Duplikate.
- **Fachdateien:** `app/lib/story/npc_identity_memory.dart`, `app/test/npc_identity_note_id_integrity_test.dart`.
- **Regressionen:** 6 Tests inklusive alter JSON-Snapshots, SQLite-Neustart, ungültiger/unsichtbarer IDs, gleicher Revision, anderer NPCs und unverändertem Heldenzustand.
- **Bisher GETESTET:** Vorhandene Fachtests, persistente Modelle und sämtliche offenen PR-Fachpfade im aktuellen Repository gesichtet; Code und Tests committet. Die vorangehende [Story-Unicode-PR #513](https://github.com/ManuEtt/Dnd/pull/513) hat zwei vollständige erfolgreiche CIs auf `775bb246`, dies ist kein Testbeleg für PR #516.
- **NICHT GETESTET:** vollständiger finaler CI-Lauf, Android-APK/-Native, reales Gerät, Altversion-Upgrade und produktiver KI-Provider für PR #516 bis zum jeweiligen Nachweis.
- **Kompatibilität:** Keine Datenmigration, keine Schreibpfade oder Regelveränderung. JSON 1, SQLite 3, App-Version, Backend-Wire-Vertrag unverändert.
- **Nächster Schritt:** vollständige CI auf finalem PR-HEAD prüfen, etwaige Fehler im eigenen Branch beheben, anschließend Chat D für koordinierte Integration bereitstellen.


---

## Chat B – sicher begrenzte NPC-Kurzfassung (02.11.2026)

- **Basis-main:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`.
  **Branch:** `feat/chat-b/bounded-confirmed-npc-excerpt-20261102`.
  **PR:** Draft gegen main (Nummer in PR-Beschreibung).
- **Problem:** `NpcContinuityReader.confirmedContext` kann aus
  importierten, beliebig langen NPC-Namen und Notizen sehr große Texte
  erzeugen. Eine begrenzte Story-Kurzfassung fehlte.
- **IMPLEMENTIERT:** neues reines Storymodul
  `app/lib/story/confirmed_npc_continuity_excerpt.dart` mit
  `ConfirmedNpcContinuityExcerpt.read`: genau gespeicherte NPC-ID
  (ASCII 1–64) in der Überschrift, maximal drei neueste bestätigte
  Notizen, Grenzen je Feld und insgesamt 1.800 UTF-16-Einheiten,
  Steuerzeichen-Bereinigung, rune-sicheres Abschneiden von Emoji.
  Keine KI-Antwort als Fakt und keine Schreiboperation.
- **Regressionen:** `app/test/confirmed_npc_continuity_excerpt_test.dart`
  mit sechs Gruppen: Quellen-/NPC-Trennung, Überlänge und Unicode,
  Zeilen-/Bidi-Spoofing, doppelte/unsichere IDs und Grenzwerte,
  alte JSON ohne Notizen und echte SQLite-Neuöffnung/Rekonstruktion.
- **Geänderte Dateien:** beide neuen Fachdateien sowie additive
  `README.md`, `docs/CODEX_CHECKPOINT.md` und
  `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** tatsächlicher Main-SHA, alle offenen PRs/Fachdateien
  und verbindliche Architektur/Tests geprüft.
  **NICHT GETESTET:** finale vollständige CI derzeit offen; reales
  Android-Gerät, TalkBack, produktiver KI-Dienst.
  **BLOCKIERT:** lokales Flutter-/Dart-SDK fehlt, GitHub Actions nutzbar.
  **Migration:** keine, SQLite 3 / äußeres JSON 1 unverändert.
  **Koordination:** #477 verändert bestehenden Reader, daher neue
  separate Datei statt Paralleländerung; README/Checkpoints von Chat D
  bei Integration additiv konsolidieren. Keine Branch-/Main-Änderungen
  außerhalb dieser Arbeit.
- **NÄCHSTER SCHRITT:** vollständige CI des eigenen finalen PR-HEAD
  abnehmen und Fehler auf eigenem Branch korrigieren; danach Integration
  durch Chat D prüfen, ohne automatischen Merge.


---

## Chat C – Porträt-Aktionen bei 200 % Schrift/IME (03.11.2026)

[Draft-PR #529](https://github.com/ManuEtt/Dnd/pull/529),
Basis-main `7be2135f5046c4139a7340cc2bfa876a7d311c93`, Branch
`feat/chat-c/portrait-picker-large-text-actions-20261103`.
`CharacterPortraitPicker` ordnet ab 180 % Android-Schrift oder unter 320 dp
die Aktionen „Abbrechen“ und „Übernehmen“ vertikal und vollbreit an;
bei normaler Breite/Schrift bleibt die bisherige horizontale Fußleiste.
Vier neue Widgettests erfassen positive/negative Auswahl-/Abbruch- und
TalkBack-Semantikfälle bei 320/360 dp, 200 % Text, simulierter 220-dp-IME
sowie die gewohnte horizontale Kontrollansicht. Keine Domain-, Controller-,
Story-, JSON-/SQLite-, Berechtigungs- oder Versionsänderung; keine Migration.
Lokales Flutter-SDK fehlt; GitHub-CI und echte Android-TalkBack-/IME-
Abnahme sind bis zum gesonderten Abschluss ausdrücklich offen. Die
gemeinsame Dokumentation bei Integration durch Chat D additiv erhalten.

---


---

## CHAT A · 03.11.2026 · Konzentrationsschadensquellen-IDs

- **PR:** [#530](https://github.com/ManuEtt/Dnd/pull/530) (Draft), **Branch:** `fix/chat-a/concentration-damage-source-id-unicode-20261103`, **Basis-main:** `7be2135f5046c4139a7340cc2bfa876a7d311c93`.
- **Fach-/Testcommit vor Dokumentation:** `f9bdb9b687c2144bb45c3f8227900048fd2a0249`.
- **Problem:** In `SrdConcentrationDamageRules.resolve` konnten U+206A–U+206F und U+FFF9–U+FFFB in auditierbaren Schadensquellen-IDs unbemerkt unterschiedliche Schlüssel für optisch gleiche Quellen bilden.
- **Umsetzung:** Neun weitere unsichtbare Legacy-Formatzeichen in der bestehenden Fail-Closed-Validierung gesperrt; zwei deterministische Testgruppen prüfen verworfene Einzelschlüssel, fingierte Zweitquelle nach gescheitertem Rettungswurf, die automatische Beendigung ohne Wurf sowie weiterhin zulässige internationale IDs. Keine Änderungen an Modellen, Spielständen oder Aktionsökonomie.
- **Tests:** `app/test/srd_concentration_damage_rules_test.dart` erweitert; Flutter/Dart nicht im ausführenden Container installiert, GitHub-Actions-Lauf auf finalem PR-HEAD gesondert prüfen. Keine lokale Testausführung oder grüne CI behauptet.
- **Quelle:** D&D SRD 5.2.1, Concentration / Taking Damage, CC BY 4.0: https://www.dndbeyond.com/srd.
- **Nächster unabhängiger Schritt:** Einen weiteren spezialisierten Quellen-/ID-Validator ausschließlich nach erneuter PR-Dateiprüfung auf bestätigte externe Dateneingaben testen.


---


---

## Chat B – Bestätigte NPC-Kurzchronik gegen ältere Formatmarken (03.11.2026, Europe/Berlin)

- **Ausgangs-main:** `7be2135f5046c4139a7340cc2bfa876a7d311c93`; **Branch:** `feat/chat-b/npc-continuity-legacy-marks-20261103`; **PR:** [#531](https://github.com/ManuEtt/Dnd/pull/531), Draft. Vor jedem Merge finalen HEAD und Main neu prüfen.
- **Projekt:** Würfelraunen 0.8.49+99 (unverändert).
- **IMPLEMENTIERT:** `app/lib/story/confirmed_npc_continuity_excerpt.dart` filtert neun zuvor übersehene, alte Unicode-Formatzeichen im rein lesenden NPC-Auszug. Die gespeicherte NPC-ID und die begrenzte, quellengebundene Ausgabe bleiben erhalten.
- **Tests ergänzt:** `app/test/confirmed_npc_continuity_legacy_marks_test.dart` mit drei Flutter-Regressionen für alle neun Unicode-Zeichen in NPC-Anzeigenamen, aktueller Beziehung, Notizbeziehung/-text, positive de-DE- und Emoji-Variation-Texte sowie SQLite-Schließen/Neuöffnen und identisches JSON.
- **Quell-/Testcommits:** `86caf50c4f1bc5a98c5c914ad796cfd58667937b`, `d6842a309ab1a0ee54d2de102064250de0f3bbaa`, `ae548ef951ef2bbc48a1d35cd6044f1dd772f3fb`; finalen Dokumentations-HEAD neu ermitteln.
- **GETESTET:** Repository, PR-Dateipfade, bestehende Fachtests, Architektur- und Story-/Regelgrenzen über GitHub inspiziert; Code/Testcommits gesichert. Frühere [#519-CI](https://github.com/ManuEtt/Dnd/actions/runs/41594258320) erfolgreich, ausdrücklich **nicht** der Nachweis dieses neuen Pakets.
- **NICHT GETESTET:** Neue vollständige Python-, Backend-, Dart-/Flutter- und Android-/APK-CI auf finalem Head zum Zeitpunkt dieses Eintrags noch offen; lokales Dart/Flutter nicht installiert. Realgerät, produktive KI, Upgrade und TalkBack nicht geprüft.
- **BLOCKIERT:** Endgültige GitHub-CI/Review; Integration der gestapelten Chat-D-PRs vor dieser eigenen Freigabe.
- **Dateien:** Excerpt-Storymodul, neuer Regressionstest, additiv README und beide Checkpoints. Keine JSON-/SQLite-Migration, Modell-, Controller-, Backend-, Rule- oder Versionänderung. Keine kostenpflichtigen KI-Aufrufe.
- **Nächster Schritt:** Finalen GitHub-Workflow dieses PRs prüfen, Fehler auf demselben Branch korrigieren und nur bei grünen Tests konfliktfreie Übernahme durch Chat D vorbereiten.

---

## 03.11.2026 – Chat D: Integrations-PR #533 (vier unabhängig CI-geprüfte Fixes)

- **Main-Basis:** `fad366d778de1ab69984dfcae1c139d72f976e77`.
- **Branch:** `chore/chat-d/integrate-nov03-regression-batch-20261103`.
- **PR:** [#533](https://github.com/ManuEtt/Dnd/pull/533) (Draft bis zur kombinierten CI).
- **Technischer Integrationscommit vor diesem Dokumentationsnachtrag:** `9b759cd3f8ae66055e527cc4002ec2d6e3e18648`.
- **Quellen:** #528 Python-Gradle-Properties-Verifikation, #529 Porträt-Android-Accessibility, #530 Konzentrationsschaden-Unicode, #531 bestätigte NPC-Kurzchronik-Unicode. Alle vier Quellheads auf vollständiger GitHub-CI erfolgreich; eigene vollständige kombinierte CI auf finalem Branch gesondert abzunehmen.
- **Inhalt:** acht unveränderte technische Quell-/Test-Git-Blobs, sechs gemeinsame Dokumentationsdateien additiv vereinigt, alle vier Quellheads als zusätzliche Commit-Eltern. Originalquellbranches bis zur erfolgreichen Main-CI geschützt.
- **OFFEN:** Finale kombinierte CI, Main-/PR-Konfliktprüfung, regulärer Merge, grüne Main-CI, dann sichere Archivierung/Bereinigung. Reales Androidgerät/TalkBack/Update nicht geprüft.
- **Kompatibilität:** SQLite3, äußeres JSON1, alte Spielstände und App-Version unverändert.


---

## Chat D – Verschachtelte Symlink-Quellverweise in Story/Regeln abweisen (03.11.2026)

- **Basis-main:** `fad366d778de1ab69984dfcae1c139d72f976e77`.
- **Branch:** `fix/chat-d/domain-symlink-source-guard-20261103`.
- **Problem:** `check_repository` prüfte nur die zwei Modulwurzeln auf Symlinks; `rglob('*.dart')` kann symbolisch verlinkte Dart-Dateien außerhalb des Repositories lesen, während Unterordnerlinks still übergangen werden.
- **IMPLEMENTIERT:** jeden Eintrag unter beiden Modulen rekursiv untersuchen, Links als Fehler melden und nie als Dart-Datei öffnen. Gewöhnliche Dateien werden wie zuvor auf unerlaubte Importe geprüft.
- **Regressionen:** symbolischer Dart-Dateilink, symbolischer verschachtelter Ordner, Nicht-Dart-Link. Positive vorhandene Module bleiben zulässig.
- **GETESTET:** lokaler Python-3.13-Pathlib-Minimalversuch zeigt die tatsächliche Symlink-Sichtbarkeit von `rglob`; GitHub-Commit/PR nach Erstellung.
- **NICHT GETESTET:** gesamter Python-Unittest-Lauf, Backend/Flutter/Android und finaler GitHub-Actions-Head.
- **Datenkompatibilität:** kein Datenbank-/JSON-/Spielstand-/App-Versionswechsel; keine Migration.
- **Konfliktkontrolle:** offene Fach-PRs bearbeiten nicht `scripts/check_domain_boundaries.py` oder `scripts/tests/test_nested_domain_boundaries.py`. README-/Checkpoint-Ergänzungen beim Merge additiv erhalten.
- **Nächster Schritt:** finale vollständige CI dieses Branches und anschließende konfliktfreie Integration abnehmen.

---

---

## Chat B – 05.11.2026: Provider-Abenteuerangebot-Formatvalidierung (PR #550)

- **Basis-main:** `d9fc2396dc44b9e03fc9a86d9dcc9c456c5a80a9`. **Branch:** `feat/chat-b/ai-offer-untrusted-format-20261105`. **Draft-PR:** [#550](https://github.com/ManuEtt/Dnd/pull/550).
- **IMPLEMENTIERT:** `app/lib/story/ai_story.dart` prüft nach `AdventureOffer.fromJson` alle vier KI-generierten Angebots-/Questtextfelder mit der bereits vorhandenen `_text`-Provider-Policy. Verhindert versteckte Bidi-/Formatmarken in bestätigungsbedürftigen Angeboten, ohne gespeicherte Altdaten abzulehnen.
- **Regression:** `app/test/ai_story_adventure_offer_format_guard_test.dart`, vier Gruppen mit positiven Angeboten, 20 negativen Feld-/Marken-Kombinationen, Unicode/Emoji/Zeilenumbruch und weiterhin ignorierten Angeboten bei bestehendem Vorschlag. Kampagne, Held, Revision und Quests unverändert.
- **Fachcommits:** `034796935dbd08083108fa09a5a59a137baca20d`, `bdba116f07fcef44421df941bd1d3e2d7984a03a`, `e6b05ddc1cee096fb985273bba9a93a897a8508e`; finalen Dokumentations-HEAD neu prüfen.
- **GETESTET:** aktueller Main, offene PRs und deren Fachpfade, vorhandene Provider-/Domänenvalidierung geprüft. **NICHT GETESTET:** vollständige GitHub-CI auf finalem HEAD zum Dokumentationszeitpunkt, reales Android-Gerät, produktive KI, Upgrade-Test. Lokal kein Flutter/Dart-SDK.
- **Migration:** Keine. Bestehende gespeicherte AdventureOffer-Daten bleiben unangetastet; keine Schema-, Quest-, Regel-, XP-, HP-, Provider- oder Versionsänderung.
- **Konfliktkontrolle:** Offene #545 (Kampagnenrückblick) und #546 (Ortsgedächtnis) ändern andere Storyfachdateien; #543/#548 Regeln, #547 Qualität, #549 UI. README/zentraler Checkpoint bei Integration additiv durch Chat D konsolidieren.
- **Nächster Schritt:** CI auf finalem HEAD einschließlich Flutter-Tests/Android/Alpha prüfen und Fehler im eigenen Branch beheben; danach an Chat D übergeben.

---

## Chat B – 05.11.2026: veraltete Unicode-Formatmarken im bestätigten Ortsrückblick (PR #555)

- **Basis-main:** `36ced64cd6b6b13888bee34f5dd33103edf04dcb`; **Branch:** `feat/chat-b/place-resume-legacy-format-marks-20261105`; **Draft-PR:** [#555](https://github.com/ManuEtt/Dnd/pull/555).
- **Problem:** `ConfirmedPlaceResumeSelector._oneLine` normalisierte bereits verschiedene Bidi-/Unicode-Markierungen, aber weder U+00AD noch die sechs älteren U+206A–U+206F. Diese blieben in einer als bestätigt gezeigten Ortsansicht unsichtbar erhalten.
- **IMPLEMENTIERT:** `app/lib/story/confirmed_place_resume_selection.dart` erweitert nur das vorhandene RegExp um diese sieben Zeichen. Für den Namen werden unsichtbare Zeichen entfernt, für Beschreibungstext zu einem Wortabstand. Die quellgebundene Auswahl mit ID, Grenzwerten und `requireCurrent` bleibt unverändert. Keine schreibende Funktion, keine Regel-/Datenbankänderung.
- **Neue Regressionen:** `app/test/confirmed_place_resume_legacy_format_marks_test.dart` mit drei deterministischen Flutter-Gruppen (sieben fehlende Zeichen in Namen und Beschreibungen, zwei gleichnamige Ortsdatensätze mit unterschiedlicher ID plus Same-Revision-Änderung, Legacy-JSON und vollständiger SQLite-Schließen/Neustart mit Bestands-/Journalabgleich). Helden-TP und gespeicherte Rohdaten bleiben erhalten.
- **Fachcommits:** `085a003aa529c4016b5e179827f279ab42564342`, `7328f0722c4f1c5ef7fbcf053acd869a06f377fb`, `185059e4d0a9d7ce82f6d0576df7f35c91e149da`. Endgültigen HEAD nach Dokumentation neu prüfen.
- **GETESTET:** GitHub-Main vor Branchstart und vor PR, offene PRs samt Fachdateien auf Überschneidung geprüft. Vorheriger Chat-B-PR #550 auf genauem HEAD `4eb53f347f1ac4dd2dc5fa06d63ba2926e42cb0f` in [Actions #42000537289](https://github.com/ManuEtt/Dnd/actions/runs/42000537289) vollständig erfolgreich; das ist **kein** Testnachweis für #555.
- **NICHT GETESTET:** Finale vollständige GitHub-CI für #555 (Python, Backend, Formatter, Flutter, Android), Realgerät, Altversions-Upgrade und Produktiv-KI; lokales Flutter/Dart nicht vorhanden.
- **BLOCKIERT:** Abschließende unabhängige CI/Review und Chat-D-Integration.
- **MIGRATION:** Keine; JSON, SQLite, World/Quest/HP/XP/Regeln, App-Version und Provider bleiben unverändert. Herkunftsstempel prüft weiterhin alle ungekürzten gespeicherten Orte.
- **Konfliktkontrolle:** Chat-B-PR #545 (Kampagnenrückblick), #546 (Langzeit-Ortsgedächtnis) und #550 (generierte Abenteuerangebote) berühren andere Fachdateien. Andere aktive PRs aus A, C, D ebenfalls abgeglichen; gemeinsame README/Checkpoints nur additiv bei Integration konsolidieren.
- **Nächster Schritt:** Vollständige CI auf finalem PR-HEAD prüfen; Format-/Testfehler im selben Branch beheben; grünen PR zur kontrollierten Integration an Chat D übergeben.

## 05.11.2026 – geprüfte 21-PR-Migration im Integrationsbranch (noch nicht nach main übernommen)

Quellstand: `main` `7b76d34e42f9f536993035876f8789d3405d70f9`. Integrationsbranch: `integration/open-prs-20261105-reviewed`.
21 historische PR-Heads und drei ersetzte Diagnose-/Vorgängerbranches sind über Merge-Vorfahren gesichert. Fachänderungen, bestehende Regressionstests und neue Testdateien wurden aus den Quell-PRs zusammengeführt, ohne andere `main`-Dateiversionen pauschal durch ältere Branch-Snapshots zu ersetzen.
Der kombinierte SRD-Regelebene-Audit enthält beide getrennten Ergänzungen aus PR #557 und #576 und wurde als JSON validiert. Die README-Projektbeschreibung wurde unverändert belassen; ein neutraler Nachtrag befindet sich ausschließlich am Dateiende.
Umfang: Paktmagie, vorbereitete Zauber, Klassenressourcen und -profile, Rettungswürfe, Rast, Erzähl-/NPC-/Ortsgedächtnis, Android-Dialoge und Barrierefreiheit, Gradle-/ZIP-Validatoren sowie Node-24-Action-Updates.
Einzel-PR-CI wurde geprüft, aber **die gemeinsame CI des Integrationsstands ist noch ausstehend**. Keine Aussage über erfolgreichen `main`-Merge, Branchlöschungen, Geräteabnahme oder Signierung.
Vollständiger Herkunftsbericht mit allen PR-Nummern/HEADs, Überschneidungen und Cleanup-Sicherheitsregeln: `docs/parallel/ALL_BRANCHES_MIGRATION_20261105.md`.



## 2026-11-05 – Unbezwingbare Stärke: Klassenprofil-Vorprüfung

Basis-main `4b5d63bc91cf43d3709d7ee84bab623712f4f466`, Branch `feat/chat-a/indomitable-might-class-preflight-20261105`. SRD 5.2.1 Barbarian 18 / Indomitable Might (CC BY 4.0). Eine reine Domänenänderung sperrt manipulierte Klassenkombinationen, Aliasdoppelungen, unbekannte Klassen und Stufen außerhalb 1–20 vor der Anwendung des Stärke-Mindestwerts. Gültige Einzel-/Mehrklassen erhalten den Effekt. Neuer Test `app/test/srd_indomitable_might_class_preflight_test.dart` mit Negativ-, Positiv-, Grenz- und Immutabilitätsfällen. Kein Datenmodell, JSON/SQLite, Story, UI oder GameEngine geändert. Lokal kein Dart/Flutter-SDK; CI-Status am PR-HEAD prüfen. Nächster Schritt: vollständige Actions-Abnahme und Integrationsreview durch Chat D.


## 2026-11-06 – Android-SDK-Pfad vor wiederholter CI-Bereinigung kanonisieren (PR #613)

- **Main-Basis:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Arbeitsbranch:** `fix/chat-d/android-sdk-root-canonical-20261106`; **Fach-/Testcommits:** `e363c7c04c71ccf497bfd124ae86fcb14ec4cdfc`, `3508f83cae8e7a5bfb2297ab980cfa467ab10ca2`; **PR:** [#613](https://github.com/ManuEtt/Dnd/pull/613), Draft bis vollständiger CI.
- **IMPLEMENTIERT:** SDK-Installer löst `ANDROID_SDK_ROOT`/`ANDROID_HOME` vor potenziell löschender Retry-Bereinigung physisch auf und verweigert Root-Aliasse (`/.`, `/..`, Symlink auf `/`) sowie nicht existente Verzeichnisse. Unverändert: Retry-Zahl, Paketliste, Schutz bereits installierter NDKs.
- **Geänderte Fachdateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`; zusätzlich README und persönliche/zentrale Checkpoint-Nachträge, ohne vorhandene Abschnitte zu ersetzen.
- **GETESTET:** `bash -n` und isolierte Mock-Shell-Ausführungen mit vier negativen und einem positiven Pfadfall im lokalen Container erfolgreich. Herkunft: manuell rekonstruierter identischer Installationsskript-Ausschnitt, kein vollständiger Repository-Test. GitHub-Code/PR-Dateien anderer offener Arbeiten geprüft, keine Fachdateiüberschneidung.
- **NICHT GETESTET:** Neu hinzugefügte Python-Unittest-Suite im vollständigen Repository, Gesamt-Python-/Backend-/Dart-/Flutter-Tests, Android-APK, GitHub-Actions-Ergebnis auf finalem PR-HEAD, Realgerät und Upgrade.
- **BLOCKIERT:** GitHub-Checkout im Container durch DNS-Auflösung, Flutter und Dart dort nicht installiert; finale CI-Abnahme sowie additiver Integrationsabgleich gemeinsamer Statusdateien aus den parallel offenen PRs erforderlich.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge und keine SQLite-/JSON-Migration; App-Buildversion, Spielstandformate, Spielregeln, Story und UI unverändert.
- **NÄCHSTER SCHRITT:** PR #613 auf finalem Commit in GitHub Actions vollständig prüfen (Python, Backend, Flutter, Debug-/ABI-APKs und Release); bei Fehler gezielt im selben Branch korrigieren und vor jedem Merge alle offenen PR-Dateilisten erneut abgleichen.


## 2026-11-07 – Android-HOME-Cache sicher und getrennt von SDK bereinigen (PR #624)

- **Zeit/Basis:** 07.11.2026, Europe/Berlin; Ausgangs-main `f580d4c40f6a29df0098f656094844bfca1ed573` nach regulärem Merge des vollständig geprüften [PR #613](https://github.com/ManuEtt/Dnd/pull/613). Main-CI [#42361647524](https://github.com/ManuEtt/Dnd/actions/runs/42361647524) bei Arbeitsbeginn noch laufend. Letzte nachgewiesene vollständige PR-CI: [#42287506256](https://github.com/ManuEtt/Dnd/actions/runs/42287506256), `9d1a4102b825ef77fcdcc1e2bbdd505738085fa7`, alle sechs Jobs erfolgreich.
- **Branch/PR:** `fix/chat-d/android-home-cache-safe-20261107`, [#624](https://github.com/ManuEtt/Dnd/pull/624) (Draft). Codecommit `205a8b8daa6152efda67eef5d5c8b29b5b48e72e`, Testcommit `34757df4d025a757ea7c08b8c093e93075ce3cd6`; Dokumentationscommit ist anschließender PR-HEAD.
- **IMPLEMENTIERT:** Optionales rekursives Löschen von `$HOME/.android/cache` nur noch bei absolutem, vorhandenem, physisch aufgelöstem HOME ungleich `/`; Symlinks in `.android` und `cache` werden übersprungen. Das schützt fremde Daten bei HOME-Root-Aliassen, relativen Werten und verlinkten Caches. Der SDK-Retry bleibt von der Warnung unabhängig. Positiv-/Negativ-Regressionen ergänzen die bisherigen SDK- und NDK-Prüfungen.
- **Geänderte Dateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`, `README.md`, `docs/CODEX_CHECKPOINT.md` und `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Isoliert im lokalen Container `bash -n` sowie sieben sichere Shell-Mock- und Sentinel-Proben (vier unsichere HOME-Werte, zwei Symlink-Varianten, ein erlaubter Alias) bestanden; identisch zur auf GitHub veröffentlichten Skriptlogik rekonstruiert. Keine tatsächliche vollständige lokale Repo-Prüfung behauptet.
- **NICHT GETESTET:** Die veröffentlichten Python-Unittest-Methoden als Teil des vollständigen Repositories, Projekt-/SRD-/Grenzprüfungen, Backend, Dart-Format/Flutter-Analyse/Tests, Debug-/ABI-APKs, Alpha-Release auf finalem PR-HEAD; echtes Android-Gerät und Updates.
- **BLOCKIERT:** GitHub-DNS im lokalen Container verhindert vollständigen Checkout; die finale GitHub-Actions-Abnahme sowie bei Integration die verlustfreie Zusammenführung paralleler README-/Checkpoint-Nachträge stehen noch aus.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #624. App-Version `0.8.52+102`, SQLite-/JSON-Formate und Spielstände unverändert; keine Migration, kein Eingriff in Regeln/Story/UI.
- **NÄCHSTER SCHRITT:** Exakte CI aller Jobs für den abschließenden PR-#624-HEAD prüfen; bei Fehler im selben Branch reparieren. Danach aktuellen Main und offene PR-Fachdateien erneut vergleichen, erst bei vollständigem Erfolg eine Integration bewerten.


## 2026-11-07 – NDK-Elternlinks bei Android-SDK-Retry nicht rekursiv verfolgen (PR #626)

- **Zeit/Basis:** 07.11.2026 (Europe/Berlin); Main-Ausgangs-SHA `1816115990cc7420ecfb2d1ba7c6babb557f76da`, regulärer Merge von PR #624 nach vollständig bestandener [CI #42361998502](https://github.com/ManuEtt/Dnd/actions/runs/42361998502) auf Quell-SHA `1e8be09c2ac8d96dd2970d1bf9bb51eb7f56597e`. Die nachfolgende Main-CI ist getrennt nachzuweisen.
- **Branch/PR:** `fix/chat-d/ndk-parent-symlink-20261107`; [#626](https://github.com/ManuEtt/Dnd/pull/626), Draft. Fachcommit `20d4e4fc390853e036dc4b3ee0a641ea49e82581`; Testcommit `b707e215754c761139106dbf5c12ea93fe63d307`; Dokumentationscommits schließen an.
- **IMPLEMENTIERT:** `scripts/install_android_sdk_packages.sh` prüft vor `rm -rf` eines unvollständigen NDK, ob `$sdk_root/ndk` ein symbolischer Link ist. In diesem Fall wird ausschließlich diese Löschung abgelehnt und eine Warnung ausgegeben. Ordentliche SDK-/HOME-/NDK-Cleanup- und Retry-Abläufe bleiben erhalten.
- **Tests ergänzt:** `scripts/tests/test_install_android_sdk_packages.py` mit negativem Schutz bei übergeordnetem NDK-Link für transienten und persistenten Fehler, Sentinel-Datenerhalt, weiterhin funktionierenden SDK-Retry-/Cache-Mechanismen und einem positiven Sonderfall der finalen NDK-Versionsverknüpfung.
- **GETESTET:** Ausgangs-Fehler in isoliertem temporärem Dateibaum reproduziert (`rm -rf` traversiert über den übergeordneten Link). Main- und offene PR-Fachdateien geprüft; keine andere offene PR ändert die beiden betroffenen Fachdateien. Frühere vollständige PR-#624-CI erfolgreich, nicht mit neuer Arbeit gleichsetzen.
- **NICHT GETESTET:** Neue Python-Tests, vollständige Projektstruktur-/SRD-/Grenzprüfungen, Backend-, Dart-/Flutter-, Debug-/ABI-APK- und Release-Workflow auf endgültigem #626-HEAD; echter Gerätetest, Android-Upgrade und Produktivsignierung.
- **BLOCKIERT:** Ein vollständiger lokaler GitHub-Checkout scheitert an DNS-Auflösung; CI der finalen PR-Version und verlustfreie Integration paralleler README-/Checkpoint-Nachträge stehen aus. Keine race-freie Garantie gegen aktive Fremdmanipulation zwischen Dateiprüfung und Löschvorgang.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge dieses PRs; keine Datenmigration, keine Änderungen an App-Version `0.8.52+102`, SQLite-/JSON-Format, Spielständen, Spielregeln, Story oder Benutzeroberfläche.
- **NÄCHSTER SCHRITT:** Sämtliche GitHub-Actions-Jobs von PR #626 auf dem endgültigen Commit verifizieren und bei Fehlern im eigenen Branch korrigieren; danach neue Main- und PR-Dateipfade vor einer koordinierten Integration erneut abgleichen.


## 2026-11-07 – Grafikimport-ZIP vor CRC-Dekompression begrenzen (PR #629)

- **Basis-main:** `5766d64880fee8e35d15ac39fc14dc7ef965ccba` nach regulärem Merge von [PR #626](https://github.com/ManuEtt/Dnd/pull/626). Vorgänger-PR #626 bestand alle sechs CI-Jobs am finalen HEAD `a5ab732f3a67a275a51ebdd616ce8b934930896a`.
- **Branch/PR:** `fix/chat-d/fantasy-import-zip-limits-20261107`, [PR #629](https://github.com/ManuEtt/Dnd/pull/629) (Draft); Fachcommit `f13a72634099eadfa79a845c22c5d7290321d91b`, Testcommit `3854288ad951132706c074ef50b038688c4dec1d`.
- **IMPLEMENTIERT:** `scripts/import_complete_fantasy_assets.py` begrenzt Anzahl der ZIP-Einträge (256), Summe angegebener entpackter Daten (64 MiB), Manifestspeicher (512 KiB) und einzelne WebPs (8 MiB); doppelte ZIP-Namen und nicht-objektförmige Manifeste abgewiesen. Erst nach diesen Grenzen erfolgt `testzip()`; danach ausschließlich begrenzte Datei-Lesezugriffe. Vorhandene SHA256-/WEBP-/Zielsymlink-/Nichtüberschreibungsprüfungen unverändert.
- **TESTS ERGÄNZT:** `scripts/tests/test_import_complete_fantasy_assets.py`: sechs neue Regressionen gegen ZIP-Metadaten, kumulative Dekompressionsgröße, Manifest-/Asset-Limits, Namensduplikate und ungültiges JSON-Wurzelelement. Negative Fälle sperren die CRC-Prüfung gezielt mittels Mock. Vorhandene Idempotenz-/Symlink-/Korruptions- und Hashprüfungen werden weiter ausgeführt.
- **GETESTET:** Aktueller GitHub-Main, PR-Arbeitsbereiche und unveränderte andere Fachdateien geprüft. Eine erfolgreiche Ausführung der finalen Unittest-Suite wird bis zum tatsächlichen GitHub-Actions-Abschluss ausdrücklich nicht behauptet.
- **NICHT GETESTET:** Neuer Code mit vollständiger lokaler Repository-Suite, finale Python-/Backend-/Flutter-/Dart-Tests, Android-Debug-/ABI-APK-/Release-Artefakte, echtes Gerät/Upgrade/Produktivsignierung.
- **BLOCKIERT:** Fehlender vollständiger lokaler Checkout und die endgültige GitHub-Actions-Abnahme auf dem Dokumentations-HEAD; gemeinsame README-/Checkpoint-Nachträge müssen bei späterer Integration verlustfrei erhalten bleiben.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge von PR #629; keine Spielstand-, Datenbank- oder Versionsänderung.
- **NÄCHSTER SCHRITT:** Die neu gestartete finale CI vollständig kontrollieren, gegebenenfalls Test-/Formatfehler im eigenen Branch korrigieren, dann aktuellen Main und offene PR-Dateien vergleichen. Keine ungeprüfte Integration.


## 2026-11-07 – Per-Datei-atomare Veröffentlichung verifizierter Originalgrafiken (PR #631)

- **Main-Basis:** `bbe6ee0901f1873af67647bf54462e4a44821762`; darin ist [PR #629](https://github.com/ManuEtt/Dnd/pull/629) nach vollständig erfolgreichem Actions-Lauf [#42398305255](https://github.com/ManuEtt/Dnd/actions/runs/42398305255) (alle sechs Jobs) integriert. Separate neue Main-CI später prüfen.
- **Branch/PR:** `fix/chat-d/fantasy-import-atomic-publication-20261107`, [PR #631](https://github.com/ManuEtt/Dnd/pull/631) (Draft); Code `bce63cd0c146d06b7f0045abae7961cb7a048622`, `e3b4c39b019c3733ccff2669a3c00eb06db0709f`; Tests `aeeb26bad86c76554b6c03df4a599d906195f893`, `b7d36d4e0fbc1b4fb32213bf04ca452840404d4a`.
- **IMPLEMENTIERT:** Neue `publish_verified_asset`-Grenze in `scripts/import_complete_fantasy_assets.py`: Ziel und Symlinks erneut prüfen, zufällige Staging-Datei im Zielverzeichnis vollständig schreiben und fsyncen, dann per exklusivem `os.link` publizieren. Vorhandene Bilder unmittelbar vor Überspringen erneut inhaltlich vergleichen; andere Inhalte ablehnen. Im Fehlerfall Staging-Datei entfernen.
- **TESTS ERGÄNZT:** Vier neue deterministische Python-Regressionsfälle in `scripts/tests/test_import_complete_fantasy_assets.py`: I/O-Ausfall vor Veröffentlichung, konkurrierender finaler Name, Inhalt zwischen Validierung und Publikation geändert, Fehler bei zweitem Bild mit sauberer Fortsetzung. Vorhandene ZIP-Limit-/WebP-/SHA256-/Linkschutztests bleiben bestehen.
- **GETESTET:** Tatsächliche GitHub-Quelltexte und offene PR-Arbeitsbereiche geprüft; vollständige CI des vorigen Pakets #629 grün auf dessen finalem HEAD. Dieser Nachweis gilt nicht für #631.
- **NICHT GETESTET:** Neuer Python-Code in vollständiger Repository-Unittest-Suite, Backend, Dart-Format/Analyse, Flutter-Tests, Android-Debug-/ABI-/Alpha-Release am finalen PR-Commit; echtes Android-Gerät, Upgrade und Produktivsignierung.
- **BLOCKIERT:** Vollständiger lokaler GitHub-Checkout im verfügbaren Container bisher nicht möglich; finale GitHub-Actions-Abnahme, neue Main-CI und dokumentationsbezogener Konfliktabgleich vor Integration. README nur hinten additiv ergänzt.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #631; keine Sammlungstransaktion für 13 Bilder. Teilweise erfolgreich veröffentlichte vollständige Einzelbilder dürfen beim nächsten Import unverändert weiterverwendet werden. Keine Änderungen an App-Version, SQLite, JSON, Story, Regeln oder UI.
- **NÄCHSTER SCHRITT:** CI exakt auf dem abschließenden #631-HEAD kontrollieren; eventuelle Fehler nur im eigenen Branch korrigieren. Vor Merge Main-/PR-Dateiüberschneidung neu prüfen; nur bei vollständig erfolgreicher CI und Konfliktfreiheit integrieren.


## 2026-11-07 – Windows-Gerätenamen mit Hochziffern in Quell-ZIP und Gradle-JAR sperren (PR #637)

- **Basis und Parallelstand:** Eigener Branch `fix/chat-d/windows-device-superscript-20261107` ursprünglich von Main `bbe6ee0901f1873af67647bf54462e4a44821762`. Zwischenzeitlich PR #631 nach sechs grünen Jobs ([Actions #42410645141](https://github.com/ManuEtt/Dnd/actions/runs/42410645141)) regulär auf Main `6623e4d61b664a066352068500959cf2988133fb` integriert. Dessen README-/Checkpoint-Nachträge vor dem eigenen Nachtrag vollständig auf den Branch übernommen; spätere Integration gegen aktuellen Main erneut prüfen.
- **Branch/PR:** `fix/chat-d/windows-device-superscript-20261107`, [#637](https://github.com/ManuEtt/Dnd/pull/637) (Draft). Codecommit `db7cb684ab0ff7af90dad28bf53a209559602ff0`, Regressionen `163c4ea0d05b40761775b543eeb875251e147aa3`, `f99e061d40e1e12e700888dfd1b6e73622271b45` und `b0b9c7dad58c6dc4ca9ddccabe300072ebe39f00`.
- **IMPLEMENTIERT:** `scripts/package_project.py`: zentrale Menge `WINDOWS_RESERVED_STEMS` um die sechs von Windows reservierten Namen `COM¹/²/³` und `LPT¹/²/³` erweitert (Microsoft-Dokumentation). Erfasst bereits verwendete Portabilitätsgrenzen für Quellarchive und über `verify_project.py` das ZIP-basierte Gradle-Wrapper-JAR, ohne deren sonstiges Verhalten zu verändern.
- **TESTS ERGÄNZT:** Zwei Methoden in `scripts/tests/test_package_project.py`: alle sechs Sondernamen als reine Pfadprüfung und reguläre Dateinamen unter POSIX, Erhalt eines bereits publizierten ZIP-/Hash-Paars und positiver nichtreservierter Name. Zwei Methoden in `scripts/tests/test_verify_project.py`: unzulässige JAR-Datei-/Ordnernamen vor `testzip()` abweisen und nichtreservierte ähnlich benannte Klasse erlauben.
- **GETESTET:** Isolierte lokale Vergleichsprobe bestätigte das vorherige Fehlen und die neue Aufnahme aller sechs Namen; die vollständige GitHub-Python-Teststufe einer frühen PR-Fassung war erfolgreich. Endgültiger Dokumentations-HEAD verlangt erneute vollständige Actions-Abnahme; kein Ergebnis anderer PRs darauf übertragen.
- **NICHT GETESTET:** Endgültige Python-/Backend-/Dart-/Flutter-/Android-Debug-/ABI-/Alpha-Release-CI nach allen Commits; tatsächliches Windows-Dateisystem, Realgerät und Upgrade.
- **BLOCKIERT:** Vollständiger GitHub-Checkout im lokalen Container bleibt DNS-bedingt nicht möglich. Ein PR-Branch aus dem vorigen Main enthält jetzt die additive Dokumentations-Historie des integrierten #631; vor Merge GitHub-Mergefähigkeit und alle Parallel-PRs erneut prüfen, bei Konflikt koordinierte Branch-Neuerstellung auf neuem Main statt Überschreiben.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #637; keine Migration, Spielstand- oder Versionsänderung. Die Zeitstempel älterer Checkpoints sind unveränderte historische Momentaufnahmen.
- **NÄCHSTER SCHRITT:** Finalen PR-CI-Lauf vollständig abnehmen und mögliche Fehler im Branch korrigieren. Dokumentationsmerge gegen neuesten Main und offene Arbeiten prüfen; bei sechs grünen Jobs konfliktfrei integrieren, danach neue Main-CI abnehmen.


## 2026-11-07 – Doppelte JSON-Schlüssel in Originalgrafik-Manifesten ablehnen (PR #638)

- **Main-Basis/Historie:** Vorherige Basis `6623e4d61b664a066352068500959cf2988133fb`; PR #637 wurde nach sechs grünen Jobs von [Actions #42412398499](https://github.com/ManuEtt/Dnd/actions/runs/42412398499) auf `main` `1efb5e219dc0b00965e3be2dfb4b2b52d621d362` regulär integriert. Alle dort hinzugefügten README-/Checkpoint-Nachträge sind unverändert erhalten und stehen vor diesem neuen Abschnitt.
- **Branch/PR:** `fix/chat-d/fantasy-manifest-unique-json-20261107`, [PR #638](https://github.com/ManuEtt/Dnd/pull/638) (Draft); Code `42871dbea42d81fbc4d5abc81339f32e83762784`, Tests `9b025bbd6931f41840183b3aab52626110a33b94`.
- **IMPLEMENTIERT:** `parse_strict_manifest` in `scripts/import_complete_fantasy_assets.py` nutzt `object_pairs_hook` gegen doppelte Schlüssel auf Top-Level und in geschachtelten Asset-Objekten, `parse_constant` gegen `NaN`, `Infinity`, `-Infinity`; unverändert eine verpflichtende JSON-Objektwurzel. Prüfung vor `ZipFile.testzip()` und vor allen Zieldateiänderungen. Zip-Limits, SHA256/WebP-Nachweis und atomare Einzelbildveröffentlichung beibehalten.
- **TESTS ERGÄNZT:** Vier Python-Regressionen in `scripts/tests/test_import_complete_fantasy_assets.py`: zwei ZIP-Integrationstests für doppelte Schlüssel mit gesperrtem CRC-Lauf, ein Test gegen drei unzulässige Zahlenkonstanten, ein positiver Test für alle 13 Originalgrafiken.
- **GETESTET:** Code und neue Tests auf GitHub gesichert; die GitHub-Python-Paket-/Strukturstufe der vorläufigen Testfassung war erfolgreich. Das ist **kein** Vollnachweis der endgültigen CI; Lauf [#42413732528](https://github.com/ManuEtt/Dnd/actions/runs/42413732528) gehört zum Stand vor Dokumentations-/Mergecommit.
- **NICHT GETESTET:** Vollständige Python-/Backend-/Dart-/Flutter-/Android-Debug-/drei-ABI-/Alpha-Release-CI auf finalem dokumentierten PR-HEAD; Realgerät, Windows-Realtest, Updates/Produktivsignierung.
- **BLOCKIERT:** GitHub-DNS verhindert weiterhin vollständigen lokalen Checkout. Finale Actions-Abnahme, freier Mergeability-Status und verlustfreie Synchronisierung parallel hinzugekommener Dokumentation vor Main-Merge ausstehend.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #638, keine neuen Spielregeln, Datenbankschemata oder Spielstandsformate, keine App-Versionsänderung.
- **NÄCHSTER SCHRITT:** Finalen GitHub-CI-Lauf am echten zusammengeführten Commit vollständig auswerten, eventuelle Fehler im eigenen Branch korrigieren, frischen Main-/PR-Check durchführen und nur bei durchgehend grünen sechs Jobs integrieren.


## 2026-11-08 – Symlink-Vorfahren des Grafikimportziels vor dem Schreiben sperren (PR #640)

- **Ausgangsstand:** Main `0ce0ad86e9eddf8302e495561d12a889008de49a`; PR #638 mit strengem JSON-Grafikmanifest war zuvor nach sechs erfolgreichen GitHub-Actions-Jobs ([#42414029366](https://github.com/ManuEtt/Dnd/actions/runs/42414029366)) regulär integriert. Dokumentationshistorie davor unverändert beibehalten.
- **Branch/PR:** `fix/chat-d/fantasy-target-ancestor-symlink-20261108`, [PR #640](https://github.com/ManuEtt/Dnd/pull/640) (Draft). **Code:** `9a0f3bf5bed866371bdf380fadc0455995c6a8f2`; **Tests:** `45806225eb87563e70c7d907802618221f50da89`.
- **IMPLEMENTIERT:** `scripts/import_complete_fantasy_assets.py` ergänzt in `ensure_safe_destination()` die Symlinkprüfung für jeden Vorfahren von `--target`, zusätzlich zu `--target` selbst und den geschachtelten Asset-Pfaden. Ablehnung vor ZIP-Veröffentlichung und erneut vor Dateimutation.
- **TESTS ERGÄNZT:** Zwei POSIX-Unittests in `scripts/tests/test_import_complete_fantasy_assets.py`: symlinkter Elternpfad für fehlenden Zielordner stoppt vor jedem externen Schreibzugriff, ebenso `--verify-only`; Austausch des Elternverzeichnisses in einen Symlink nach Preflight wird vor dem ersten Schreiben erkannt. Bestehende gültige Import-/Reimport- sowie Fehler-/ZIP-Limit-/SHA256-Regressionen bleiben.
- **GETESTET:** GitHub-Quelltexte und offenen PR-Fachumfang auf Konflikte geprüft, Branch und eigene Fachänderungen gesichert; erfolgreiche sechsfach-CI des Vorgänger-PR #638 auf dessen finalem Head. Dieser Nachweis ist nicht als Test für #640 zu werten.
- **NICHT GETESTET:** Vollständige neue Python-/Backend-/Dart-/Flutter-/Android-/Release-CI für finalen #640-Commit, Realgerät, Windows-Umgebung und parallele Verzeichnistausche auf OS-Ebene.
- **BLOCKIERT:** Lokaler vollständiger GitHub-Checkout in dieser Arbeitsumgebung nicht verfügbar; finale GitHub-CI, erneuter Mergeability-Check und ggf. Main-Dokumentationsnachträge vor Integration ausstehend.
- **NOCH NICHT IMPLEMENTIERT:** Keine POSIX-Descriptor-basierte, durchgehende Race-Freiheit bei Verzeichnisänderungen während des Schreibens; kein Main-Merge von #640, keine Spielstands-/Datenbankschema-/Versionsänderung.
- **NÄCHSTER SCHRITT:** Endgültige #640-CI auf tatsächlichem PR-Head in allen sechs Jobs erfolgreich abschließen, Main und offene PRs erneut prüfen und nur bei Konfliktfreiheit integrieren; danach neue Main-CI kontrollieren.



---

## 2026-11-07 – Magieinitiierten-Dialog: Quellenwechsel verliert keine Bestätigungsgrenze

- **Ausgangs-main:** `bbe6ee0901f1873af67647bf54462e4a44821762`, **Branch:** `feat/chat-c/magic-initiate-background-swap-20261107`. Flutter-UI, keine konkurrierenden Fachdateien anderer offener PRs.
- **IMPLEMENTIERT:** In `app/lib/ui/srd_magic_initiate_dialog.dart` leeren `didUpdateWidget` und nach Hintergrund gekeyte Dropdown-Subtrees bei einem laufenden Wechsel zwischen Akolyth/Weiser alle bisherigen, noch nicht bestätigten Zauber- und Attributsauswahlen. Nicht unterstützte Hintergründe werden nicht als Magierliste bezeichnet. Bestehende öffentliche Feld-Keys bleiben stabil.
- **REGRESSIONEN:** `app/test/srd_magic_initiate_background_swap_test.dart`: 360 dp und 200 % Text mit IME, gültige Magierwahl nach Quellenwechsel; 320 dp und 200 % Text mit IME, geteilte Zauberwerte werden bei Wechsel nicht erneut anerkannt und Abbruch ändert nichts; nicht unterstützter Hintergrund bleibt deaktiviert.
- **GETESTET:** Live-Repository/PR-Änderungslisten, Fachcode und bestehende SRD-UI-Tests geprüft; Dateien in GitHub committed. Keine vollständig ausgeführte CI für dieses Paket zum Dokumentationszeitpunkt.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse und Widgetsuite auf dem neuen Branch-HEAD, Python-/Backend-/Android-CI, Realgerät/TalkBack.
- **BLOCKIERT:** Flutter-/Dart-SDK lokal nicht verfügbar; GitHub-Actions-Gesamtprüfung erforderlich.
- **KOMPATIBILITÄT:** SRD-/Story-/Domain-/Persistenz-/SQLite-/JSON-Verträge und App-Version `0.8.52+102` unverändert. Kein automatisches Speichern oder Slotverbrauch.
- **NÄCHSTER SCHRITT:** Eigenen Draft-PR erstellen, CI auf finalem Commit auswerten, Abweichungen korrigieren und bei vollständigem Erfolg zur Review freigeben, ohne nach main zu mergen.



---

## 2026-11-08 – Charaktereffekt-Auswahl nach Typwechsel erneut bestätigen

- **Ausgangs-main:** `0ce0ad86e9eddf8302e495561d12a889008de49a`, **Branch:** `feat/chat-c/character-effect-kind-consent-reset-20261108` (Chat-C-UI, keine Überschneidung der Fachdateien mit anderen aktiven PRs).
- **IMPLEMENTIERT:** `app/lib/ui/character_effect_dialog.dart` verwirft beim Wechsel zwischen Schaden/Heilung/temporären TP alle bisher als bestätigt markierten nur artbezogenen Checkboxen (Resistenz, Anfälligkeit, Immunität, kritisch und TP-Ersetzen) sowie die letzte Schadensart. Unverändertes Verhalten ohne Typwechsel.
- **REGRESSIONSTESTS:** `app/test/character_effect_kind_consent_reset_test.dart` prüft Schadensfreigaben, Feuer → Energie, Rückkehr zum ursprünglichen Typ ohne alte Zustimmung, TP-Ersetzfreigabe und Abbruch ohne Heldenmutation auf 320/360 dp mit 200 % Text/IME.
- **GETESTET:** Testkonventionen und Fachcode im GitHub-Main abgeglichen, Code-/Testcommits gespeichert. Ausführung aller Tests auf diesem Stand steht noch aus.
- **NICHT GETESTET:** Flutter-Format/Analyse/Widgettests, Python/Backend/Gradle/Android-Pakete und Android-TalkBack-Gerät.
- **KOMPATIBILITÄT:** Kein Eingriff in Regeln, Persistenz, SQLite-/JSON-Datenmodell oder App-Version `0.8.52+102`; bestätigte Spielstände unverändert.
- **BLOCKIERT:** Vollständige GitHub-Actions-Abnahme auf endgültigem Commit; keine ungetestete Review-Freigabe.
- **NÄCHSTER SCHRITT:** Draft-PR erstellen, CI inkl. positivem und negativem Weg prüfen und bei Bedarf denselben Branch reparieren; kein Main-Merge.


## 2026-11-08 – Geprüfte UI-Dialogkorrekturen zusammenführen

- **Arbeitszweig:** `integration/reviewed-ui-resets-20261108`, Basis `main` `8bfaa22cded60e7731f5a3dc95684949bad49276`.
- **Quellen:** PR #634 `eebaecf173ccb613ab9f10f68ab45245d2ad579f` und PR #642 `322889b5ecbbc901c0732a03989bad2d912640db` als zusätzliche unveränderte Commit-Vorfahren. Getrennte UI-/Testdateien übernommen; gemeinsame README-/Checkpoint-Nachträge append-only zusammengeführt.
- **Einzel-CI:** #42457887639 und #42458556507 `completed/success` auf den genannten Quell-Heads; `main`-CI #42514079690 `completed/success` auf Ausgangs-HEAD.
- **Kombinierte CI:** auf dem Integrations-HEAD noch nicht ausgeführt; erst nach grünem Ergebnis für Review und nach frischem Main-/PR-Abgleich für Merge freigeben.
- **Kompatibilität:** Keine Änderung an Schema, Spielständen, App-Version, Regeln oder KI-Erzählung. Echte Android-/TalkBack-Gerätetests nicht durchgeführt.
- **Nächster Schritt:** neuen Integrations-PR erstellen und vollständige Android-/Flutter-/Python-/Backend-CI auf finalem HEAD prüfen.

## 2026-11-08 – Raw-URI-Literale in den Story-/Regelmodulgrenzen erkennen

- **Ausgangs-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276`; nachgewiesene Main-CI [#42514079690](https://github.com/ManuEtt/Dnd/actions/runs/42514079690): erfolgreich auf genau dieser Basis.
- **Branch/PR:** `fix/chat-d/raw-dart-uri-boundary-20261108`, [PR #649](https://github.com/ManuEtt/Dnd/pull/649) (Draft, nicht in `main`); Fachcommit `ed09317a6fadaa04ecc6f9e3fa2b917d733ab248`, Testcommit `ca860df1e97775fbae5155623ca05c0c77815944`.
- **IMPLEMENTIERT:** Der Modulgrenzen-Prüfer akzeptiert optionalen Dart-Raw-String-Präfix bei direktem `import`, `export`, `part`, `part of` sowie bei bedingten URI-Zweigen. Verbotene Story-Provider/Regel-Abhängigkeiten werden dadurch auch für solche Direktiven erkannt; keine fachliche App-Änderung.
- **TESTS ERGÄNZT:** `scripts/tests/test_domain_boundaries.py` hat drei neue Python-Testmethoden mit sieben unmittelbaren Negativfällen, drei konditionalen Negativfällen und zulässigen Positivfällen einschließlich kommentierter und mehrzeiliger Stringbeispiele.
- **GETESTET:** GitHub-Zustand mit 56 zum Arbeitsstart offenen PRs samt Fachdateilisten auf Überschneidungen geprüft; Quellcode und Tests auf eigenem Branch gesichert. Die oben genannte Main-CI ist ausdrücklich kein Test der neuen Änderung.
- **NICHT GETESTET:** vollständige neue Python-/Backend-/Flutter-/Android-/Release-CI auf finalem PR-HEAD; kein lokaler Checkout wegen GitHub-DNS-Ausfall, weder Dart- noch Flutter-SDK vorhanden; Realgerät und Altdatenupgrade nicht geprüft.
- **BLOCKIERT:** Vollständiger finaler CI-Nachweis und frische Integrationskontrolle stehen aus.
- **KOMPATIBILITÄT:** SQLite/JSON/Backup-Format, Spielstände, App-/Build-Version, Regel- und Storyzustand unverändert; keine Migration.
- **NÄCHSTER SCHRITT:** Python-Regressionen und alle sechs GitHub-CI-Jobs für [PR #649](https://github.com/ManuEtt/Dnd/pull/649) am tatsächlichen finalen Commit prüfen, danach erst über reguläre Main-Integration entscheiden.


## 2026-11-08 – Dateirechte beim Quell-ZIP-Export auf gewöhnliche rwx-Bits beschränken

- **Basis-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276`; dort [Android-Main-CI 42514079690](https://github.com/ManuEtt/Dnd/actions/runs/42514079690) erfolgreich.
- **Branch/PR:** `fix/chat-d/source-zip-safe-modes-20261108`, [#650](https://github.com/ManuEtt/Dnd/pull/650) als Draft; Code `4d7bb9a0a9c8ff208b3b799cafeb7f42af811470`, Test `3ea18bde7fd75794e7f6f15c8d797e3d211e56e6`, Testfixture `48342a3033990a0833351cddcc7bac5a4a7badf1`.
- **IMPLEMENTIERT:** `scripts/package_project.py` verwendet für ZIP-External-Attributes statt aller `S_IMODE`-Bits nur `stat.S_IFREG | (stat.S_IMODE(before.st_mode) & 0o777)`. Dadurch werden Setuid/Setgid/Sticky nicht weitergereicht, normale Ausführbarkeit, unveränderte Inhalte und Archivintegrität bleiben erhalten.
- **Regressionen:** `scripts/tests/test_package_project.py` enthält einen neuen POSIX-Unittest mit drei Fällen (4755, 2750, 1755) für Statusbits, rwx, Dateityp und Inhalt; bestehende positive Archive-/Checksum-Tests nicht entfernt.
- **Konflikte:** Vor Beginn 57 offene PRs (einschließlich unabhängigem #649) und fachliche Dateilisten geprüft; kein fremder PR berührt Exporter oder zugehörigen Test. Gemeinsame Dokumentation ausschließlich angehängt, bei Merge verlustfrei konsolidieren.
- **GETESTET:** GitHub-Fachcode und Tests committed; Ausgangs-Main-CI nachgewiesen. Dieser ältere Erfolg ist **keine** neue CI-Abnahme.
- **NICHT GETESTET:** Python-Unittests, allgemeine Projektprüfungen, Backend/Flutter/Android-Debug/ABI-/Release-CI auf dem abschließenden PR-HEAD; echtes Geräteupgrade. GitHub-DNS verhindert lokalen vollständigen Repository-Checkout.
- **BLOCKIERT:** Vollständige CI-Abnahme und danach frische Main-/PR-Konfliktprüfung; PR Draft, nicht gemerged.
- **Kompatibilität:** keine Änderung an Spielstands-/Backupformat, SQLite 3, äußerem JSON 1, App-Version oder D&D-Spielmechanik; keine Migration.
- **Nächster Schritt:** Finalen PR-#650-GitHub-Actions-Lauf einschließlich Python-/Backend-/Flutter-/Android-/Release-Gates auswerten und nur nach grünem, konfliktfreiem Nachweis integrieren.

## 2026-11-08 – Zwei einzeln geprüfte Qualitätskorrekturen verlustfrei in Integrations-PR #652 kombiniert

- **Ausgangs-main:** `404e9a5fc9b7d1c231b7bdd52c61319d4eb57752`, [Main-CI #42518852945](https://github.com/ManuEtt/Dnd/actions/runs/42518852945) erfolgreich.
- **Integrationsbranch:** `fix/chat-d/integrate-reviewed-quality-20261108`; **Draft-PR:** [#652](https://github.com/ManuEtt/Dnd/pull/652). Integrationscommit `c9cda978ea5cc5dc3d6526d436b909769dc593f1` mit Main und beiden geprüften Quell-HEADs als drei Git-Eltern.
- **Herkunft:** [#649](https://github.com/ManuEtt/Dnd/pull/649) `5c8b670ef2f8af881b8a257895a943089af9af49` und [#650](https://github.com/ManuEtt/Dnd/pull/650) `e729ff0f570ca1a438a59bbb8ef0742e4aba5f63`, beide vollständig sechsfach grüne CI auf diesen Heads.
- **IMPLEMENTIERT:** Vier Fachcode-/Testblobs unverändert aus den beiden Quell-PRs, gemeinsame README-/Checkpoint-Nachträge ausschließlich nach dem vollständigen aktuellen Main-Präfix angehängt; [Integrationsbericht](parallel/INTEGRATION_20261108_QUALITY.md) enthält Dateiabgleich. Acht betroffene Dateien vor diesem PR-Nachtrag.
- **GETESTET:** Einzel-CIs je sechs Jobs erfolgreich, Hauptbranch-CI erfolgreich, drei Git-Eltern und historische Dokumentationspräfixe geprüft. Nicht als gemeinsame Integrations-CI ausgegeben.
- **NICHT GETESTET/BLOCKIERT:** Vollständige kombinierte GitHub Actions (Python, Backend, Flutter, Android-Debug, drei ABI-APKs, Release) auf dem abschließenden Dokumentationscommit; kein Main-Merge ohne diese Abnahme.
- **Kompatibilität:** keine Änderungen an SQLite/JSON, persönlichen Daten/Backups, App-/Build-Version oder regel-/storybezogenen Produktmodulen; keine Migration.
- **NÄCHSTER SCHRITT:** Sechs CI-Jobs auf finalem Integrations-HEAD abnehmen, bei Fehlern denselben Branch korrigieren und erst nach erneutem Main-/PR-Vergleich regulär mergen.


## 06.11.2026 – Versionsgebundene Quell-ZIP-Ausgabe exklusiv veröffentlichen

- **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f` nach erfolgreich integriertem PR #606; dessen vollständiger CI-Lauf [#42194724285](https://github.com/ManuEtt/Dnd/actions/runs/42194724285) war auf `693dee5540ac4d8b2024dda307e5e8ee2b7c7aaf` vollständig grün.
- **Branch:** `fix/chat-d/release-source-exclusive-publish-20261106`; **Code-/Testcommit:** `4f74335d7126c83ec9cdfc888b97335cef1cda5c`; **PR:** [#608](https://github.com/ManuEtt/Dnd/pull/608) (Draft).
- **Befund:** Während der allgemeine Projekt-Exporter `package_project.create_archive` Bestands-ZIPs absichtlich per `os.replace` ersetzen darf, musste die versionierte Alpha-Release-Veröffentlichung auch späte fremde Quell-ZIP-/Sidecar-Kollisionen ohne Überschreiben behandeln. Die vorab geprüften public Output-Pfade genügten nicht als Schutz.
- **IMPLEMENTIERT:** Privates `TemporaryDirectory` unter dem Release-Ausgabeordner, Erstellung von ZIP und Sidecar in diesem Staging mit unverändertem Paket-Exporter, öffentliche Freigabe per exklusivem `os.link` (gleicher Datenträger, scheitert an jedem bestehenden Pfadeintrag), `FileExistsError` als klare Release-Zieldateikollision, Rollback auf Basis der gemessenen Inodes der privaten Staging-Dateien und abschließende Eigentums- und Hashprüfungen der veröffentlichten Artefakte.
- **Geänderte Fachdateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`; dazu README am **absoluten Ende** und additive `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`. Paket-Exporter und sein allgemeines Overwrite-Verhalten unverändert.
- **Akzeptanztests (neu, fünf):** Veröffentlichung exakt der fünf erwarteten Dateien ohne Stage-/Lock-Reste und korrektes Sidecar; spät aufgetauchte reguläre Source-ZIP; spät aufgetauchter Source-ZIP-Symlink und unverändertes externes Ziel; Sidecar erst nach Verlinkung der Source-ZIP durch Konkurrenzprozess belegt; Source-ZIP direkt nach Verlinkung durch fremde Datei ersetzt. Im Fehlerfall fremde Dateien/Links erhalten und eigene Dateien bereinigt.
- **GETESTET:** Fachcode und Regressionen auf separatem Branch committed; aktuelles Main und offene PRs abgeglichen, kein fremder PR überschneidet sich mit den Fachdateien. Ausschließlich der vorherige PR #606 besitzt einen vollständig grünen CI-Nachweis.
- **NICHT GETESTET:** Neuer Python-Testumfang und vollständiger GitHub-Actions-Workflow des aktuellen PRs, Backend-/Flutter-/Android-Debug-/drei ABI-/Release-Ergebnis, echte Android-Geräteinstallation, Upgrade und produktive Signierung. Kein lokaler Checkout wegen eingeschränkter GitHub-DNS-Auflösung.
- **BLOCKIERT:** Vollständig grüne CI auf finalem Dokumentations-HEAD, aktuelle Main-/PR-Konfliktprüfung, danach Merge-Entscheidung. Keine Aussage über absolute Racefreiheit gegen Manipulation nach dem letzten Verifikationstakt.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge von PR #608, keine Änderung an Datenbank/JSON/Spielständen/Backups/UI/Story/Regeln/App-Version, keine Migration.
- **NÄCHSTER SCHRITT:** Finalen PR-#608-CI-Commit vollständig abnehmen, alle Python-/Backend-/Flutter-/Android-/Release-Jobs verifizieren und eventuell auftretende Regressionen im selben Branch reparieren. Anschließend nur bei konfliktfreiem aktuellem Main kontrolliert integrieren.

---


## 06.11.2026 – Historische Checkpoint-Dateinamen kollisionsfrei archivieren

- **Basis-main:** `9a0fa855374a67805e531ad8574e048d99b33745`; Merge von PR #587, finale PR-CI [#42162161178](https://github.com/ManuEtt/Dnd/actions/runs/42162161178) erfolgreich. Main-CI für den Merge separat prüfen.
- **Branch:** `fix/chat-d/checkpoint-history-normalized-name-collisions-20261106`; **Code-/Testcommit:** `c80950bc7ad5d7576d7717aea4c2535d9aa3f240`; **PR:** [#592](https://github.com/ManuEtt/Dnd/pull/592), Draft bis finale CI.
- **Problem:** Einzelne historische Checkpoint-Dateinamen waren bereits Windows-portabel, aber unterschiedliche gleichwertige Schreibweisen (`Case`/`case`, `Café`/`Cafe\u0301`) konnten gemeinsam im SHA256-Ledger erscheinen. Neue Checkpoints mit gleichem Timestamp/Label in anderer Großschreibung sowie Aliase der beiden stabilen Dateien konnten auf Windows/macOS Dateien überschreiben oder verwechseln.
- **Implementiert:** In `scripts/create_checkpoint.py` werden historische Dateinamen mit normalisiertem NFC-/Casefold-Schlüssel verglichen; bei Konflikt bricht die Liste vor dem Hashen ab. Unter dem exklusiven Publikationslock werden neue versionierte Namen und alle anders geschriebenen `Wuerfelraunen_LATEST_Vollprojekt.zip`- und `SHA256SUMS.txt`-Aliase vor dem Staging zurückgewiesen.
- **Regressionen:** Vier neue Tests in `scripts/tests/test_create_checkpoint.py`: historische Groß-/Kleinschreibungszwillinge, historisch Unicode-äquivalente Namen (Linux), gleich datierte Versionen mit unterschiedlich geschriebenem Label und Varianten beider Aliasnamen. Jede Ablehnung bewahrt die vorherigen ZIP-/SHA256SUMS-Bytes und löst den exklusiven Lock.
- **Geänderte Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Main-HEAD, offene PRs und deren Fachdateien abgeglichen; Code, Regressionen und PR committed. Volle PR-CI des Vorgängerpakets #587 erfolgreich. **Keine neue CI als erfolgreich ausgegeben.**
- **NICHT GETESTET:** GitHub Actions auf finalem Dokumentations-HEAD, reale Android-Geräte, Upgrade eines Altspielstands, lokale vollständige Projekt-/Flutter-Suite (kein zuverlässiger Checkout).
- **BLOCKIERT:** Vollständige CI des PR #592 und erneute Konfliktkontrolle vor Integration.
- **Migrationen:** keine, ältere Sicherungen werden weder verändert noch gelöscht. SQLite 3, JSON 1, Backups, SRD-Regeln, App-/Buildversion unverändert.
- **Nächster Schritt:** finale Actions-CI vollständig abnehmen (Python, Backend, Flutter, Android, alle ABI-APKs, Release), Fehler auf eigenem Branch korrigieren und erst nach grünem Lauf kontrolliert integrieren.



## 2026-11-08 – Koordinierte Wiederaufnahme von PR #592 auf aktuellem Main

- **Basis-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276` nach erfolgreichem PR #640. Der historische PR #592 wurde von der alten Commit-Linie `8600c9b65ce5f851c030b6a099e65e1b0f8ad579` mit dem aktuellen Main über einen zweiparentigen Merge-Commit `1f685bca92b7a55abeb857f5d88a52d5b11c683d` vereinigt; kein Force-Push, keine fremden Fachdateien überschrieben.
- **IMPLEMENTIERT:** Der normalisierte Unicode-NFC-/Casefold-Dateinamenschlüssel schützt historische Quellcode-Checkpoints gegen mehrdeutige Dateien und prüft neue versionierte Dateinamen samt stabiler `LATEST`- und `SHA256SUMS.txt`-Aliase vor Veröffentlichung.
- **Regressionen:** Vier vorhandene Python-Tests aus dem historischen PR bewahrt; der alte Fachpatch wurde bytegenau mit dem aktuellen Main verglichen und erwies sich als rein additiv.
- **GETESTET:** Historischer Fachpatch/Tests gegen aktuellen Main abgeglichen, Ausgangsdateien und offenen PR-Umfang überprüft; neuer Merge-Branch gesichert. Finale Actions-CI auf Dokumentations-HEAD ist ausstehend, daher kein Integrationsnachweis.
- **NICHT GETESTET:** Finale Python-/Backend-/Flutter-/Android- und Alpha-Matrix, reale Windows/macOS-Dateisysteme, Android-Realgerät und Bestandsmigrationen.
- **BLOCKIERT:** Abschließende neue sechsfach grüne CI und frischer Main-/Konfliktcheck.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge dieses PRs in Main, keine Schema-, Spielstand- oder App-Versionsänderungen.
- **NÄCHSTER SCHRITT:** CI auf dem finalen PR-HEAD prüfen; bei Erfolg konfliktfrei mit den offenen parallelen Arbeiten integrieren und neuen Main abnehmen.


## 2026-11-08 – Grafikimport darf bestehende FIFOs und Sonderdateien nicht lesen (PR #645)

- **Basis:** Main `8bfaa22cded60e7731f5a3dc95684949bad49276` nach Merge von PR #640 mit sechs erfolgreichen Jobs im finalen [Actions-Lauf #42457990745](https://github.com/ManuEtt/Dnd/actions/runs/42457990745). Dessen Main-CI ist separat zu betrachten. Frühere Dokumentationshistorie unverändert.
- **Branch/PR:** `fix/chat-d/fantasy-import-nonregular-targets-20261108`, [PR #645](https://github.com/ManuEtt/Dnd/pull/645) (Draft, nicht integriert). Code `aeb143ea2a41474e6a871d94b4f90a375a0bc862`, Tests `9c3ae1b9ec54ace10579f1665428727e38486b6e`.
- **IMPLEMENTIERT:** Zentraler Helfer `verify_existing_asset()` in `scripts/import_complete_fantasy_assets.py`: nicht existierendes Ziel zulässig, vorhandene reguläre Datei gegen verifizierten Byteinhalt prüfen, sonst `ValueError` vor möglichem FIFO-/Geräte-Lesezugriff. In `imported_assets()` und `publish_verified_asset()` identisch verwendet. Divergierende existierende Originalbilder bleiben mit `FileExistsError` geschützt; Gleichheit bleibt idempotent.
- **TESTS ERGÄNZT:** Drei Methoden in `scripts/tests/test_import_complete_fantasy_assets.py`: vorhandenes Verzeichnis wird in Normal- und `--verify-only`-Modus abgelehnt, vorhandene POSIX-Named-Pipe wird vor `read_bytes` abgelehnt, nach dem ZIP-Preflight erzeugte FIFO wird auch in der Veröffentlichungsphase vor `read_bytes` abgelehnt, jeweils ohne unvollständige Zielgrafik oder `.partial`-Rest. Frühere positive Import-/Reimportfälle unverändert.
- **GETESTET:** GitHub-Code, bestehende Regressionen, aktuelle offene PRs und veränderte Fachdateien geprüft. Commits auf eigenem Branch und Draft-PR gesichert. Vollständige sechsfach grüne CI des Vorgänger-PR #640 gilt **nicht** als Abnahme dieses PR.
- **NICHT GETESTET:** Finale Python-, Backend-, Dart-/Flutter-, Android-Debug-, ABI- und Alpha-Release-CI auf dem endgültigen Dokumentations-HEAD. Tatsächliche FIFO-/Gerätesonderfälle unter Windows und Android, concurrent races im Dateisystem.
- **BLOCKIERT:** Vollständiger lokaler GitHub-Checkout steht in dieser Laufzeitumgebung nicht zur Verfügung. Vor dem Main-Merge sind vollständige Actions-Prüfung am finalen HEAD und erneuter Konfliktcheck erforderlich.
- **NOCH NICHT IMPLEMENTIERT:** Keine descriptorbasierte Garantie gegen gleichzeitigen Wechsel zu Symlink/Sonderdatei nach letzter Prüfung, kein Merge von PR #645, keine Änderung an gespeicherten Spielständen, Datenbankschema, App-Version oder Spielmechanik.
- **NÄCHSTER SCHRITT:** Finalen CI-Lauf abnehmen, eventuelle Fehler im eigenen Branch korrigieren und bei sechs erfolgreichen Jobs plus frischem Main-/PR-Abgleich regulär integrieren; danach Main-CI prüfen.

## 2026-11-09 – Kontrollierte Integration der geprüften Speicher-/Archiv-Qualitätskorrekturen

- **Main-Basis:** `1cb332437624b9440cf21d338da45aa680578d53`; **Branch:** `fix/chat-d/integrate-storage-safety-20261109`.
- **Quellpakete:** [#608](https://github.com/ManuEtt/Dnd/pull/608) `3f3f66948bd656156b636158997cb13622557a55` (exklusive Alpha-Quell-ZIP-/Sidecar-Veröffentlichung; sechs grüne CI-Jobs); [#592](https://github.com/ManuEtt/Dnd/pull/592) `5fae563fbc795adc84e9278c20ad4223d6b45654` (kollisionssichere Checkpoint-Historie; sechs grüne CI-Jobs); [#645](https://github.com/ManuEtt/Dnd/pull/645) `03169d4bcf229392d4b6e46de883253a4913b4a9` (Grafik-Zielregularität; sechs grüne CI-Jobs).
- **IMPLEMENTIERT:** Sechs originale, unveränderte Python-Code- und Testblobs auf aktueller Main-Basis integriert. Alle sechs waren zwischen jeweiligem Quell-Basiscommit und aktuellem Main blobidentisch. Dokumentationsabschnitte der drei Quellen vollständig angefügt; der historisch vorangestellte Bericht aus #608 wurde *ans Dateiende* verlegt, um bestehende Dokumentation nicht zu überschreiben.
- **GETESTET:** Original-Quell-CIs je sechs erfolgreich; aktueller Main-Kombinations-HEAD #652 gemerged; 51 weitere offene PRs ohne Überschneidung in diesen sechs Fachdateien; vollständiger Präfix der aktuellen README und Checkpoints erhalten.
- **NICHT GETESTET:** vollständige kombinierte CI auf dem finalen Integrationscommit; reale Android-Geräte und Update-Installation.
- **BLOCKIERT:** vor Merge vollständige finale GitHub-CI, frischer Main-Vergleich und Konfliktprüfung. Keine Migration an SQLite, JSON, Spielständen, Backups, App-Version, UI oder Story.
- **NÄCHSTER SCHRITT:** gemeinsamen Workflow (Python, Backend, Flutter, Android-Debug, ABI-APKs und Release) vollständig erfolgreich abnehmen; nur dann regulär integrieren und Main-CI kontrollieren.


## 2026-11-09 – Gemeinsamer Review-PR #655 für drei unabhängige Python-Schutzmaßnahmen

- **PR/Branch:** [#655](https://github.com/ManuEtt/Dnd/pull/655), `fix/chat-d/integrate-storage-safety-20261109` (Draft).
- **Code-Integrationscommit:** `cede85fd9006b0869cd72187529c58fc13e14a7a`; Eltern: Main `1cb332437624b9440cf21d338da45aa680578d53`, #608 `3f3f66948bd656156b636158997cb13622557a55`, #592 `5fae563fbc795adc84e9278c20ad4223d6b45654`, #645 `03169d4bcf229392d4b6e46de883253a4913b4a9`.
- **IMPLEMENTIERT:** Sechs byteidentische Fachcode- und Testblobs der einzeln geprüften PRs; volle Main-README und beide Checkpoints als unveränderte Präfixe bewahrt, historische #608-Präambel ans Dateiende umgeordnet.
- **GETESTET:** Je sechs erfolgreiche Jobs auf allen drei Quell-HEADs; GitHub-Vergleich: genau zehn erwartete Pfade, Dokumentation +35/+68/+72 bei jeweils **null Löschungen**.
- **NICHT GETESTET/BLOCKIERT:** Vollständige kombinierte CI auf finalem Dokumentationscommit; neue Main-CI des bereits gemergten #652 war bei Veröffentlichung noch in Arbeit. Keine Freigabe ohne grüne CI und frischen Konfliktabgleich.
- **Migration:** Keine Änderung an Spielständen, SQLite/JSON, Backupformat, Produkt-App-/Backend-/Regel-/Storymodulen oder Versionen.
- **NÄCHSTER SCHRITT:** Finale GitHub-Actions-CI nach letztem Append-only-Commit sechsmal erfolgreich abnehmen, danach Main-/Mergefähigkeit prüfen.


## 07.11.2026 – SRD-Ritualberechtigung gegen gefälschte Zaubermetadaten

- **Bereich:** Regelwerk A. **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f`. **Branch:** `feat/chat-a/ritual-catalog-identity-20261107`. **Fachcommit:** `8b98068173f4932d1349f29ca8464034bcfb71a5`. **PR:** [#622](https://github.com/ManuEtt/Dnd/pull/622) (Draft bis vollständiger CI).
- **Problem:** `SrdRitualCastingRules.preflight` akzeptierte formell gültige, von außen gefälschte Ritualkennzeichen/Wirkzeiten und konnte einem Nicht-Ritualzauber wie `Magic Missile` einen **kostenlosen Ritualplan** ausstellen. Vorbereitung und Zauberklassenprüfung allein binden die Ritualberechtigung nicht an den konkreten SRD-Zauber.
- **Implementiert:** 29 im aktuellen Arbeitsindex als Ritual markierte Zauber exakt an *Name, ID, Grad, Wirkzeit und geordnete vollständige Klassenliste* gebunden. Unbekannte bzw. gefälschte Ritualidentitäten werden `FormatException`; unbekannte Grammatik der Ritualwirkzeit bleibt `UnsupportedError`. Bestehende +10-Minuten-Logik, Klassen-/Vorbereitungs-/Komponentenprüfungen bleiben unangetastet. Es wird kein Effekt ausgeführt und kein Slot verbraucht.
- **Geänderte Fachdateien:** `app/lib/domain/srd_ritual_casting_rules.dart`, neuer `app/test/srd_ritual_catalog_identity_test.dart`; nur datierte additive Nachträge in `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **Neue Regressionen:** Alle 29 bestehenden Ritual-Metadatentupel gegen die gesamte 339er-Indexdatei statisch validiert; positive Lesetests aller 29, negative Nicht-Ritual-Fälschungen, falsche IDs/Namen/Level/Wirkzeiten/Klassenlisten, unveränderte Slot- und JSON-Zustände, stale plan. Vorhandener `srd_ritual_casting_rules_test.dart` bleibt aktiv. **Keine** vollständige SRD-Metadaten-Reconciliation behauptet.
- **Fachregel:** Wizards of the Coast LLC, *SRD v5.2.1*, *Spells / Casting without Slots / Rituals; Longer Casting Times*, CC BY 4.0, https://www.dndbeyond.com/srd. Nicht alle Zaubereffekte/Ziele/Materialverbräuche/Zeituhr umgesetzt.
- **Parallelität:** Alle zum Auswahlzeitpunkt 38 offenen PRs auf dieselben Fachdateien geprüft, keine Überschneidung. Gemeinsame README-/Checkpoint-Nachträge nur am Dateiende, Integrationsbereich D konsolidiert.
- **Getestet:** 29/29 Katalogmetadaten geprüft, positive/negative Unitfälle implementiert. Kein Dart-/Flutter-SDK lokal; GitHub-CI finaler HEAD derzeit noch nicht erfolgreich nachgewiesen.
- **Nicht getestet:** Finale Python-/Backend-/Dart-Format-/Flutter-Analyse/Flutter-Tests/Android-Debug-/native/ABI-APKs auf PR-HEAD; reales Android-Gerät, kombinierter Merge mit parallelen PRs.
- **Kompatibilität/Migration:** Keine Änderungen an `models.dart`, `game_engine.dart`, JSON, SQLite, API, Story/UI/Backend, Android-Build-Version, keine Migration. Gültige bisherige Index-Rituale bleiben zulässig.
- **Nächster Schritt:** GitHub-Actions-Lauf am letzten PR-HEAD auswerten, konkreten Format-/Testfehler falls nötig im selben Branch beheben und erst bei vollständigem CI-Erfolg zur Review freigeben.


## 07.11.2026 – Explizite NPC-Besuche im Rabenwacht-Epilog (PR #628)

- **Main-Basis:** `1816115990cc7420ecfb2d1ba7c6babb557f76da`; **Branch:** `fix/chat-b/epilogue-explicit-npc-visit-20261107`; **PR:** [#628](https://github.com/ManuEtt/Dnd/pull/628), initial Draft.
- **IMPLEMENTIERT:** `FourteenthVoiceEpilogue.advance` legt NPC-Besuche nur bei expliziter Spielerhandlung fest, nicht mehr durch beliebige Teilwortnennungen von Elda/Tarek/Liora, Brief, Brunnen, Zeichnung oder Teller. Rückkehr zum Dorfplatz benötigt gleichfalls ein eindeutiges Kommando. Eine bloße Erörterung setzt keine `voice:epilogue:<npc>`-Fakten und zählt nicht zur Mindestzahl bestätigter Zeugen.
- **Code/Tests:** `app/lib/story/fourteenth_voice_epilogue.dart` und neuer `app/test/rabenwacht_epilogue_explicit_visit_test.dart` (fünf positive/negative Gruppen: bloße Erwähnungen, acht reale Besuchsaktionen, explizite Rückkehr, JSON-Wiederaufnahme, SQLite-Reopen mit Journalrekonstruktion). Read-only Negativfälle, unveränderte ursprüngliche Spielstände, Helden-/Questdaten und Revision.
- **Dokumentation:** `README.md` ausschließlich am absoluten Dateiende ergänzt, zentraler und Chat-B-Checkpoint additiv aktualisiert. Bereits bestehende Abschnitte erhalten.
- **GETESTET:** Live-Masterprompt und Projektunterlagen gelesen, Main/CI überprüft, 42 offene PRs anhand Fachdateien auf Überschneidungen geprüft, eigener Branch erstellt, Code und Tests committed. Der vorige PR #623 hat grüne CI, das ist kein Nachweis für #628.
- **NICHT GETESTET/BLOCKIERT:** Finaler CI-Lauf mit Dart-Format, Flutter-Analyse/-Gesamttests, Android-Debug/ABI-Builds und Alpha-Release bei Erstellung dieser Notiz noch offen. Keine Realgerät-, Produktiv-KI- oder Upgrade-Abnahme.
- **Kompatibilität:** Keine Migration und keine Änderung an SQLite-/JSON-Schema, Regelengine, Heldenwerten, NPC-Speichermodell, Questlogik oder App-Version. Nur die bewusste Story-Navigation wird enger validiert.
- **NÄCHSTER SCHRITT:** Final-HEAD-CI vollständig abnehmen; bei Problemen Code-/Testursachen auf eigenem Branch korrigieren; erst bei grünem Gesamtworkflow PR zur Review freigeben. Chat D integriert README-/Checkpoint-Konflikte verlustfrei, kein automatischer Merge.

## 08.11.2026 – Heilzauber-Dialog aktualisiert Live-Helden-Snapshots (PR #651)

- **Basis-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276`; während Entwicklung Hauptstand `404e9a5fc9b7d1c231b7bdd52c61319d4eb57752` aus geprüfter #648-Integration aufgenommen. **Arbeitsbranch:** `feat/chat-c/healing-spell-live-hero-refresh-20261108`; [PR #651](https://github.com/ManuEtt/Dnd/pull/651) (Draft); Fachcommit `3f21b9bf0d2d6dd994795faa22c07b73c376b0cd`, Test `a1bbd11dead44b819114da3e0f69d9aa6ff84bbc`, Main-Merge `ba16c4f36a684900d148f263a024ab5bafef52fa`. Endgültigen Branch-HEAD nach Doku über GitHub prüfen.
- **IMPLEMENTIERT:** `app/lib/ui/healing_spell_dialog.dart` ermittelt die vorbereiteten Heilzauber, zulässige Klassen und freie reguläre/Pakt-Plätze erneut, sobald der geöffnete Dialog einen anderen Hero-Snapshot erhält. Alte Komponentenfreigaben, Wahl-/Fehlerzustände und interne Dropdown-Werte werden invalidiert; identischer Snapshot bei einfachem Rebuild bleibt erhalten. Bewusste Wahl bleibt Aufgabe des Benutzers, Regelausführung des Controllers.
- **Fachtest:** `app/test/healing_spell_live_snapshot_test.dart` mit sechs positiven/negativen Widgettests, einschließlich 320/360 dp, 200 % Android-Schrift und 220 dp simulierter Tastatur; Live-Klassen-, Zauber-, Ressourcen- und Fehlersnapshot-Änderungen sowie Spielstands-JSON-Unverändertheit. Die bereits vorhandene Heilzauber-Dialogsuite bleibt unangetastet.
- **GETESTET:** Quellcode, Masterprompt, erforderliche Projektdokumente, 58 offene PRs mit Fachdateipfaden und aktuellen Main-Merge geprüft; eigener Branch/PR erstellt. Erfolgreiche Vorgänger-Main-CI [#42515726252](https://github.com/ManuEtt/Dnd/actions/runs/42515726252) belegt nur #648-Integrationsstand, nicht dieses neue Arbeitspaket.
- **NICHT GETESTET:** Neue Flutter-/Dart-/Python-/Backend-/Android-GitHub-CI auf finalem Branch-HEAD sowie physischer Android-/TalkBack-Test; lokale SDKs fehlen.
- **BLOCKIERT:** Vor vollständiger CI-/Review-Abnahme und erneutem Main-/PR-Dateivergleich kein Merge. README sowie persönliche und zentrale Checkpoints auf diesem Branch ausschließlich append-only.
- **NOCH NICHT IMPLEMENTIERT:** Reale Android-/TalkBack-/IME-Abnahme, keine Änderung an Regelengine, KI, Spielständen, Berechtigungen, `0.8.52+102` oder SQLite-/JSON-Formaten.
- **NÄCHSTER SCHRITT:** Physische Android-Geräteprüfung der Live-Heilzauber-Auswahl mit TalkBack bei 320 dp/200 % Text und geöffneter Tastatur; Altbestätigungen nach Helden-/Ressourcenwechsel dürfen nicht mehr auswählbar sein.


## 09.11.2026 – Fachlich unabhängige Integrationsvorbereitung (Ritual, Epilog, Heilzauber)

- **Main-Basis:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`.
- **Originale PR-HEADs:** #622 `62e05784e5d392e121dd349d34d90356525b8daf`, #628 `64c88176c74308c3ea3127aac14529563caba283`, #651 `59b8c5fd323785d885acc6224f6948db99293ee2`.
- **Geprüft:** Alle drei Original-CIs auf den exakten jeweiligen PR-Heads vollständig erfolgreich, jeweils sechs Jobs. GitHub-Fachdateien und Tests unverändert gegenüber den Quell-PRs; die produktiven Fachdateien wurden seit ihren Merge-Bases in `main` nicht verändert. Kein anderer offener PR bearbeitet die sechs Ziel-Fach-/Testpfade.
- **Koordination:** Separater Integrationsbranch mit drei Quell-Heads als Git-Eltern, append-only Historie von README, zentralem und individuellen Checkpoints, Integrationsreport. Keine Änderungen an Spielständen, SQLite/JSON, Versionsnummer oder Backups.
- **Nicht getestet:** Kombinierter Commit noch nicht durch CI abgenommen; Android-Gerätetests nicht durchgeführt.
- **Freigabegate:** Nur nach vollständig erfolgreicher Integrations-CI, unverändertem PR-Head, Prüfung des neuesten `main` und erfolgreicher Main-CI integrieren. Danach bereits enthaltene Original-PRs schließen und Archivierungs-/Cleanup-Actions nachweisen.

## 2026-11-09 – Kodierte Dart-URI-Literale in technischen Modulgrenzen konservativ abweisen

- **Ausgangs-main:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`, vorausgegangener Main-Merge #655; [neue Main-CI #42594333535](https://github.com/ManuEtt/Dnd/actions/runs/42594333535) zu Beginn noch nicht erfolgreich abgenommen.
- **Branch:** `fix/chat-d/encoded-dart-uri-boundary-20261109`; **Code-Commit:** `2fbfd9e3034292f9fe8c35b8d5ceeacd7bd8cf71`; **Test-Commit:** `8ca581fc47d8b14d02010f3778e0919cb7883426`.
- **Befund:** Die bisherige Python-Importprüfung erkennt direkte und Raw-Dart-URIs, prüft ihre Pfadkomponenten aber lexikalisch. Normale Dart-String-Escapes und Prozentkodierungen könnten bei einer tatsächlichen URI-Auflösung zu einem verbotenen Domain-/Story-Pfad führen, ohne dass der lexikalische Vergleich dies erkennt.
- **IMPLEMENTIERT:** Unverifizierbare Dart-URI-Literale mit Backslash/Prozentkodierung in `app/lib/story/` und `app/lib/domain/` explizit als Verletzung melden. Die Prüfung greift für `import`, `export`, `part`, `part of` und jede erkannte bedingte Alternative; unveränderte URI-Literale und bestehende Positivregeln bleiben erhalten.
- **Geänderte Fachdateien:** `scripts/check_domain_boundaries.py`, `scripts/tests/test_domain_boundaries.py`. Vier Regressionstestmethoden prüfen maskierte Unicode- und Hex-Escapes, kodierte Package-URIs, bedingte Alternativen, Story-Blockierung sowie Kommentare und positive einfache Imports.
- **Konflikte:** Alle 53 offenen PRs auf die zwei Python-Fachdateien geprüft; keine Überschneidung. Gemeinsame Dokumentation wird append-only fortgeschrieben.
- **GETESTET:** Github-Quellcommit mit Code und Tests gesichert; manuelle Kontrolle der Parserzweige/Testquellen. Main-CI auf früherem Head ist kein Ersatz für die neue CI.
- **NICHT GETESTET:** neue Python-Projekt-Testsuite, Flutter-/Backend-/Android-Debug-/dreifach-ABI-/Release-CI auf dem finalen PR-SHA, reales Android-Gerät.
- **BLOCKIERT:** neuer finaler CI-Lauf und frische Main-Konfliktprüfung; keine direkten Main-Commits.
- **Migration:** Keine SQLite-/JSON-/Spielstands-/Backupänderung; keine UI-, Story-, Regel-/Versionsänderung.
- **Nächster Schritt:** Draft-PR öffnen, finale CI sechsmal grün abnehmen, danach erst kontrolliert integrieren.

- **Pull Request:** [#657](https://github.com/ManuEtt/Dnd/pull/657) (Draft). Finale sechsfach grüne CI und Main-Konfliktabgleich stehen noch aus.

## 2026-11-09 – Mehrdeutige Gradle-Wrapper-ZIP-Verzeichnisse ablehnen

- **Ausgangs-Main:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`.
- **Branch:** `fix/chat-d/wrapper-directory-separators-20261109`.
- **Problem:** `rstrip('/')` normalisierte mehrere abschließende ZIP-Verzeichnistrenner zu einem scheinbar regulären Pfad.
- **Implementiert:** Wrapper-JAR-Prüfung weist Einträge mit doppeltem abschließendem Slash zurück; Regressionstest prüft Ablehnung vor `testzip()`.
- **Tests:** Lokale Repo-Tests hier nicht ausführbar (kein Repository-Checkout/kein Flutter-SDK); GitHub Actions ausstehend.
- **Kompatibilität:** Nur zusätzliche Validierung für Gradle-Wrapper-JAR-Upload; keine Spielstand-/Datenbank-/JSON-/Backupmigration.
- **PR/CI:** Wird nach Branch-Veröffentlichung ergänzt; kein Merge bis vollständige CI grün.

## PR- und CI-Nachweis

- **Pull Request:** [#662](https://github.com/ManuEtt/Dnd/pull/662) (Draft).
- **Finaler Code-HEAD:** `f25c9bdbc371974fb8c9f2ea6283204df4845080`.
- **GitHub Actions:** nach Veröffentlichung gestartet; vollständige CI und Mergefähigkeit noch nicht bestätigt.
- **README-Nachtrag:** PR-Link ergänzt; kein Merge behauptet.


## 2026-11-09 – Aktualisierung des Wilden-Angreifer-Dialogs auf aktuelle Main-Basis

- PR [#647](https://github.com/ManuEtt/Dnd/pull/647), Branch `feat/chat-c/savage-attacker-live-offer-reset-20261108`; ursprünglicher UI-/Test-HEAD `69dd94292a1c2f4b0580fbf51378a0017446c449`.
- Main-Basis beim Abgleich: `f848cedef7787e2e89df7b63d93d04dfb06ed8ed`. Die beiden fachlichen Dateien des PRs wurden auf dem aktuellen Main-Baum erhalten; README und Checkpoints wurden aus dem aktuellen Main übernommen und append-only ergänzt.
- Der ursprüngliche HEAD hatte sechs erfolgreiche CI-Jobs in [#42515186537](https://github.com/ManuEtt/Dnd/actions/runs/42515186537). Der neue Merge-HEAD ist noch nicht getestet; erneute vollständige GitHub-CI ist Freigabegate.
- Keine Regel-, Controller-, Persistenz-, SQLite-/JSON-, Appversions- oder Spielstandänderung. Physisches Android-Gerät/TalkBack/IME nicht geprüft.

### 2026-11-10 – Importgrenzen gegen verlinkte Quellwurzel absichern

- **Problem:** Der Story/Rules-Scanner wies verlinkte Modulverzeichnisse zurück, aber ein symbolischer Link auf `app/` oder `app/lib/` konnte beide Module unbemerkt außerhalb des Checkouts verlagern.
- **Lösung:** `scripts/check_domain_boundaries.py` verweigert die Prüfung vor dem Lesen bei verlinkten übergeordneten Quellverzeichnissen; zwei neue Negativtests sichern beide Varianten ab. Unverlinkte Modulverzeichnisse bleiben unverändert erlaubt.
- **Branch:** `fix/chat-d/domain-boundary-ancestor-symlink-20261110`. **Tests:** Neue Python-Unittests ergänzt; GitHub-CI nach Veröffentlichung ausstehend. Keine Änderung an Spielständen, JSON, SQLite, Regeln oder Android-Laufzeit.


### 2026-11-10 – Chat B: Rabenwacht-Rückreise, konfliktfreier Neuansatz

- Ausgangspunkt: `main` `73f377ece91cb14a5074ddba16fbbc57b153026e`; vorheriger PR #666 bestand 6/6 CI-Jobs, war aber wegen divergierter gemeinsamer Dokumentation nicht mergebar.
- Eigener neuer Branch `fix/chat-b/rabenwacht-negated-revisit-rebased-20261110` überträgt nur die Negationsprüfung und drei positive/negative Regressionstests auf den aktuellen `main`.
- Keine Änderungen an Domänenmodellen, Speicherung, Regelwerk oder Spielstandformat. GitHub-CI des neuen Branches ist gesondert zu prüfen; alte grüne CI ist kein Freigabenachweis für neue Commits.

### 2026-11-10 – Wiederherstellungsversuche gegen Datenverlust absichern

- Zwei SQLite-Regressionstests prüfen den wiederholten Import einer älteren Sicherung nach App-Neustart und mehrere fehlerhafte JSON-Formate. Erwartet werden Konflikt- bzw. Validierungsfehler ohne Überschreiben bestätigter Kampagnen, ohne angelegte Teilkampagnen und ohne zusätzliche Revisionsstände.
- **Branch:** `test/chat-d/backup-import-retry-integrity-20261110`. Tests sind hinzugefügt, CI-Abnahme nach PR-Erstellung ausstehend. Keine Änderung an Datenbankschema, Importformat, App-Version oder produktivem Speicherverhalten.

### 2026-11-10 – Verlinkte Repositorywurzel beim Upload-Check zurückweisen

- Der Quellübertragungs-Validator `scripts/verify_project.py` lehnt nun eine symbolisch verlinkte Repositorywurzel vor Datei- und ZIP-Zugriffen ab. Ein Regressionstest stellt sicher, dass die externe Projektstruktur nicht gelesen oder ihr Pfad in der Fehlermeldung ausgegeben wird.
- **Branch:** `fix/chat-d/verify-project-root-symlink-20261110`. CI-Prüfung nach PR-Erstellung ausstehend; keine Änderungen an Spielständen, Datenbankschema, App-Laufzeit oder Buildversion.

### 2026-11-11 – Heilige-Flamme-Live-Snapshot: Bestätigungen nicht wiederverwenden

- Ausgangs-main: `8700a044772e7a9078947b970365f72543ee8d37`; Branch: `feat/chat-c/sacred-flame-live-snapshot-20261111`; Code/Test: `adf150def1cfd8fce51e4ff709eeda035030a3d0`.
- **IMPLEMENTIERT:** In `SacredFlameDialog.didUpdateWidget` werden bei Helden-/Gegnerwechsel manuell eingetragener Gegner-Rettungswurfbonus, alle situativen Checkboxen und Validierungsfehler verworfen. Bei identischen Snapshots bleibt der Entwurf bestehen.
- **GETESTET:** Quellcode und vorhandene Sacred-Flame-Tests analysiert; drei neue Widget-Regressionen versioniert. Ausführung der neuen Tests steht aus.
- **NICHT GETESTET:** Finaler Dart-Formatcheck, Flutter-Analyse und -Tests, Android-Debug/Release-APKs und Gerät/IME/TalkBack.
- **BLOCKIERT:** Keine lokale Flutter/Dart-Ausführungsumgebung. Github-Actions-Ergebnisse auf dem finalen Commit sind nach PR-Öffnung gesondert zu prüfen.
- **NOCH NICHT IMPLEMENTIERT:** Physische Android-Geräteabnahme sowie andere Kampfdialoge mit Live-Snapshotwechsel (jeweils eigene Pakete).
- **Kompatibilität:** Kein Eingriff in Regeln, Controller, Domänenmodelle, SQLite/JSON, App-Version; keine Migration.
- **Nächster Schritt:** CI des neuen PR-HEAD prüfen; bei rot gezielt den betroffenen UI-Test oder Formatter korrigieren, keine Integration vor grüner CI.


### 2026-11-11 – Nebenhandangriff: alte Zustimmung bei Live-Snapshotwechsel verwerfen

- Start-`main`: `8700a044772e7a9078947b970365f72543ee8d37`; Branch: `feat/chat-c/offhand-live-snapshot-reset-20261111`; Code- und Testcommit: `a50470cd6128a11c9cfe9b38ba925118a8b156aa`.
- **IMPLEMENTIERT:** `OffhandAttackDialog.didUpdateWidget` setzt Waffen-ID, Attribut, Übung, gehaltene Waffen und Zustimmung zurück, wenn der Heldensnapshot oder Zielname wechselt. Ein neuer FormField-Schlüssel verhindert veraltete Dropdown-Auswahl; identische Eingaben bleiben bei gewöhnlichem Rebuild bestehen.
- **GETESTET:** Quellcode und bestehende Widget-Regressionen am Repositorystand geprüft; neue positive und negative Testfälle versioniert. Kein Flutter-Lauf ausgeführt.
- **NICHT GETESTET:** `flutter test test/offhand_attack_live_snapshot_test.dart test/offhand_attack_dialog_test.dart`, `flutter analyze`, kompletter Flutter-/Android-CI-Lauf, echte TalkBack-/IME-Geräteabnahme. Kein Flutter/Dart SDK in dieser Sitzung.
- **BLOCKIERT:** Mergefreigabe bis zum Ergebnis des finalen GitHub-CI-Laufs und zur konfliktfreien Zusammenführung der gemeinsamen Dokumentationsnachträge.
- **NOCH NICHT IMPLEMENTIERT:** Keine zusätzlichen fachlichen Regeländerungen; mögliche Überprüfung weiterer Live-Snapshot-Dialoge bleibt separat.
- **Kompatibilität:** Keine Anpassung an SRD-Regeln, Controller, Domänenmodelle, JSON/SQLite oder App-Version.
- **Nächster Schritt:** Finale CI aller sechs Android-/Flutter-Jobs auf dem PR-HEAD auswerten; bei Fehlern ausschließlich den Nebenhanddialog und die drei Regressionen nachbessern.




## 2026-11-05 – Sanfter Fall: Mönchs-Klassenprofil vor bestätigter Reaktion

- **Basis-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. **Branch:** `feat/chat-a/monk-slow-fall-class-preflight-20261105`. **Pull Request:** [#579](https://github.com/ManuEtt/Dnd/pull/579); Code/Test-Commit `50155e3ab83a427b16d8afb5098e7908982effc0`, finaler Branch-HEAD in PR/Actions nachsehen.
- **Ausgangsproblem:** Die `SrdMonkSlowFallRules.maximumReduction`-Vorschau vertraute unvalidierten Klassenlevels, auch bei unbekannter Zweitklasse, doppeltem kanonischem Mönch-Alias oder unmöglicher Stufenverteilung.
- **Implementiert:** Kanonische SRD-Klassenprüfung als fail-closed Voraussetzung vor Sturzschadensreduktion. Lesend `null` bei widersprüchlichem Profil; eine angeforderte bestätigte Reaktion liefert dann eine `FormatException`, bevor eine Wirkung ausgegeben wird. Keine Würfe, keine HP-, Reaktions-, Ressourcen- oder Ereignisänderung.
- **Tests ergänzt:** `app/test/srd_monk_slow_fall_class_preflight_test.dart` mit elf Negativprofilen, gültigen deutschen/englischen Einzel- und Mehrklassen, Stufen-3-/4-Grenze, bestätigtem Schaden, JSON-Roundtrip und Unveränderlichkeit. Bestehende Fachtests unverändert.
- **Quelle:** SRD 5.2.1 / Classes / Monk Level 4 Slow Fall (Wizards of the Coast LLC, CC BY 4.0); Requirement `CLASS-M-NCH-4-BASE-SLOW-FALL-1` weiterhin `partial`.
- **Status:** Quellcode/Test geschrieben und auf GitHub gesichert; lokale Flutter-/Dart-Tests ohne SDK nicht durchführbar. GitHub Actions auf finalem PR-Commit vor Integration prüfen. Keine Datenmigration, keine Veränderung von `models.dart`, `game_engine.dart`, `services/`, SQLite, Story, UI oder Backend.
- **Nächster konkreter Schritt:** vollständige PR-#579-CI auf dem endgültigen HEAD auswerten, Fehler bei Bedarf im selben Branch beheben; anschließend Integrationskontrolle.




## 2026-11-05 – Wilde Sinne: Waldläufer-Klassenprofil vor Blindsicht

- **Ausgangs-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. **Branch:** `feat/chat-a/ranger-feral-senses-class-preflight-20261105`. Fach-/Teststand `c4e555733f16b07b2f5ca49d68975fe9bfa94fc3`; finalen HEAD und PR nach Veröffentlichung abgleichen.
- **Problem:** `SrdRangerFeralSensesRules.blindsightRangeFeet` konnte aus widersprüchlichen, direkt konstruierten oder historischen Klassenkombinationen 30 Fuß Blindsicht berechnen, weil `ClassResourceRules.level` allein keine Klassenidentitäten validiert.
- **Korrektur:** Lesende SRD-Klassenprofilprüfung vor Freischaltung (1–20, gültige kanonische Haupt-/Zweitklasse, keine Doppelaliase, positive primäre/ggf. sekundäre Stufe und keine verwaiste Nebenstufe). Bei ungültigen Profilen `null` für Reichweite und Distanzbeurteilung. Gültige Aliase und Multiclassing bleiben, keine implizite Kreaturenerkennung.
- **Regression:** `app/test/srd_ranger_feral_senses_class_preflight_test.dart` (12 ungültige Profile, 5 gültige Profile, 17/18-Levelgrenze, bestätigte Entfernung, unveränderte JSONs und Altspielstand-Roundtrip). Bestehende Regel-/Widgettests unverändert.
- **Quelle/Lizenz:** SRD 5.2.1, Classes / Ranger Level 18 Feral Senses, Wizards of the Coast LLC, CC BY 4.0, <https://www.dndbeyond.com/srd>. Anforderung `CLASS-WALDL-UFER-18-BASE-FERAL-SENSES-0` weiterhin `partial`.
- **GETESTET:** aktueller main-/PR-Stand, Code- und Fachtest-Schnittstellen geprüft; Quellcode/Test auf separatem Branch geschrieben. **NICHT GETESTET:** Dart-Format, Flutter-Analyse, Flutter-Test, APK/Android-Gerät auf finalem PR-Commit (lokal kein Flutter-/Dart-SDK). GitHub-Actions-Ergebnis gesondert prüfen.
- **Kompatibilität:** Keine Änderungen an Modellen, GameEngine, UI, Storage, Controller, SQLite, JSON oder App-Version; keine Migration. PR #579 betrifft ausschließlich Sanften Fall und eigene Tests, gemeinsam genutzte README-/Checkpoint-Nachträge bei Integration additiv konsolidieren.
- **Nächster Schritt:** vollständige CI des finalen Fach-PR auswerten, Format-/Analyse-/Testfehler gezielt korrigieren, anschließend durch Integration abnehmen.




## 2026-11-05 – Zusatzkreaturen-Angriff: vollständige Deckung relativ zum Angreifer

- **Ausgangs-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`, **Branch:** `fix/chat-a/extra-creature-relative-total-cover-20261105`, **Fach-/Testcommit:** `760dcf924ec5b11c3227a49d3174add05560b07d`. PR und finalen Branch-HEAD über GitHub prüfen.
- **Fehler:** Ein manueller Einzelangriff gegen eine bestätigte Zusatzkreatur scheiterte bisher an `CoverLevel.total`, selbst wenn `coverOppositeAttacker = false` bestätigt war. Die SRD regelt jedoch alle Deckungsgrade nur relativ zur Angriffsrichtung.
- **Implementiert:** `SrdExtraCreatureAttackRules.resolve` sperrt Totaldeckung nur bei ausdrücklich gegenüberliegendem Angreifer, vor jeder RNG-Nutzung; bei derselben Seite wird die Deckungsangabe wie bisher bei Halb-/Dreivierteldeckung wirkungslos. Kein Geometrie- oder Zielnachweis aus KI-Text.
- **Regressionen:** `app/test/srd_extra_creature_attack_test.dart` prüft Vorabablehnung ohne Wurf, positiven W20/Waffenschaden bei derselben Hindernisseite, bestätigte manuelle Angriffsaktion, HP-/Event-/JSON-Roundtrip, Einmalnutzung und unveränderte Ausgangskampagne. Ursprünglicher Totaldeckung-Negativfall ist explizit auf die gegenüberliegende Seite begrenzt.
- **Quellennachweis:** Wizards of the Coast LLC, SRD v5.2.1, Playing the Game / Combat / Cover, CC BY 4.0, <https://www.dndbeyond.com/srd>. Anforderung `RULE-COMBAT-COVER` bleibt `unverified`; weitere Deckungsregeln nicht als vollständig ausgegeben.
- **GETESTET:** Aktueller Main-SHA, offene PRs #579/#580 und nicht überlappende Fachdateien, Quell- und bestehende Regel-/Engine-Tests geprüft; Testcode auf eigenem Branch veröffentlicht. **NICHT GETESTET:** Lokale Dart-Formatierung, Flutter-Analyse, Dart-/Widgettests, Android-APK und Hardware (kein Flutter-/Dart-SDK im lokalen Container). Finale GitHub-Actions-CI offen und separat nachzuweisen.
- **Migration:** Keine Änderungen am Datenmodell, `game_engine.dart`, Controller, SQLite-Schema, JSON- und Eventformat, UI oder App-Version. Die bestehenden Aktionen bleiben revisionsgeschützt. Gemeinsame README-/Checkpoint-Anhänge von PR #579/#580 müssen bei Integration erhalten bleiben.
- **Nächster Schritt:** finale GitHub-Actions-CI auswerten und konkrete Fehler im selben Branch beheben; anschließend verlustfreie Dokumentationskonsolidierung bei Integration.



## JSON-Export bei 200 % Schrift und langen JSON-Spielständen (05.11.2026)

- **Zuständigkeit:** CHAT C – reine Flutter-Oberfläche/Widgettests; **Ausgangs-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`.
- **Branch:** `feat/chat-c/backup-export-large-text-20261105`; **PR:** [#583](https://github.com/ManuEtt/Dnd/pull/583), Draft.
- **IMPLEMENTIERT:** `app/lib/ui/backup_dialogs.dart` verwendet für den Export nun `AlertDialog(scrollable: true)` statt eigenem Content-Scrollbereich; kompakte Außenränder. Keine Änderung am Importdialog, JSON-Text, Aktionen oder Busy-/Fehler-/Navigationslogik.
- **TESTS HINZUGEFÜGT:** `app/test/backup_export_large_text_accessibility_test.dart` mit 320/360-dp-Tests bei 200 % Schrift und 220-dp-IME: unverändertes vollständiges Datei- und Zwischenablage-JSON, Bedienbarkeit und Schließen, asynchrone Busy-Sperre, Dateiabbruch und Live-Fehlermeldung ohne private Pfade.
- **GETESTET:** GitHub-main, offen gebliebene #579/#580/#581 einschließlich Dateipfade, vorhandene Import- und Exportintegration sowie neue Code- und Widgettestdatei auf Branch geprüft.
- **NICHT GETESTET:** Flutter-/Dart-Formatter, Analyse, echte Widget-/Gesamttests, Android-/Native-/ABI-Build auf finalem Branch, reales Android/TalkBack/IME; korrekte CI-Ergebnisse nach Lauf nachtragen.
- **BLOCKIERT:** Kein lokales Dart-/Flutter-SDK; GitHub-Actions-Prüfung und Review vor Merge nötig. Gemeinsame README-/Checkpoint-Abschnitte bei parallelen PRs additiv konsolidieren.
- **Migration:** Nicht erforderlich; BackupFiles-/Controller-/Speicherformate, Spielregeln und Android-Berechtigungen unverändert.
- **NÄCHSTER SCHRITT:** Finalen PR-HEAD samt Flutter-/Android-CI auswerten und erforderliche Korrekturen durch erneute Tests absichern.

---




## 05.11.2026 – Quelle der Inspiration: Klassenprofil vor Platzverbrauch

**Basis-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. **Branch:** `fix/chat-a/bard-font-class-profile-20261105`. **Code-/Test-Commit:** `89a97c89cf1fb3408c7b7cf27f4d3fc697f443bf`; späteren Branch-HEAD und PR in GitHub nachsehen. **SRD:** Wizards of the Coast LLC, SRD 5.2.1, Classes / Bard Level 5 / Font of Inspiration, CC BY 4.0, <https://www.dndbeyond.com/srd>. Requirement `CLASS-BARDE-5-BASE-FONT-OF-INSPIRATION-0` bleibt `partial`.

**Ursache:** `ClassResourceRules.level` prüft nur den angeforderten Klassenanteil. Ohne Profilprüfung konnten direkt erzeugte/Legacy-Helden mit unbekannter Klasse, kanonisch identischer Doppel-Bardenklasse, unerlaubter Stufe und verwaistem Nebenlevel bei `SrdBardFontOfInspirationRules.propose` in einen echten Ressourcen-/Zauberplatztausch gelangen.

**Implementiert:** `app/lib/domain/srd_bard_font_of_inspiration.dart` prüft vor der Regelwirkung gültige Haupt- und Zweitklasse, keine doppelten Aliase, Gesamtstufen 1–20 und die Klassenstufenverteilung. `_validate` wird bei Vorschlag und `SrdBardFontProposal.applyTo` aufgerufen; auch gefälschte Vorschläge scheitern ohne Mutation. Der bestehende Snapshot- und Controller-Revisionsschutz bleibt. Der Sperrgrund für gültige Barden unter Stufe 5 bleibt `StateError`.

**Tests:** neue `app/test/srd_bard_font_class_preflight_test.dart`: 12 ungültige Profile, 5 gültige deutsche/englische Einzel- und Mehrklassen, verbliebene Stufengrenze, manuell erzeugte Vorschläge, Wiederholungsschutz, unveränderte Ausgangs-JSONs und kanonischer Roundtrip.

**GETESTET:** GitHub-Livezustand (offene PRs #579–#581), vorhandener Bard-Font-Code/-Tests, Requirement und Schnittstellen geprüft; Fach- und Testdateien auf eigenem Branch gesichert. **NICHT GETESTET:** Dart-Formatierung, Flutter-Analyse/-Tests, APK-/Hardwaretest auf finalem Commit (lokal kein Flutter-/Dart-SDK); GitHub Actions separat prüfen.

**Kompatibilität:** Keine Änderung an `models.dart`, `game_engine.dart`, Controller, UI, Backend, SQLite-/JSON-/Eventformat, App-Version und bestehender bestätigter Aktion. Keine Migration; README ausschließlich unten angefügt. Andere PRs #579–#581 bearbeiten getrennte Domänen; gemeinsame Dokumentationsanhänge bei Integration verlustfrei konsolidieren.

**Nächster Schritt:** PR-CI auf finalem HEAD auswerten und Fehler im eigenen Branch korrigieren; Integration anschließend separat koordinieren.



## 2026-11-05 – Strukturierter NPC-Kontext: ältere Unicode-Formatmarken (#582)

- **Zuständigkeit:** Story/Kampagne (CHAT B). **Basis-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. **Branch:** `feat/chat-b/structured-npc-legacy-unicode-20261105`. **Draft-PR:** [#582](https://github.com/ManuEtt/Dnd/pull/582).
- **Implementiert:** In `app/lib/story/npc_identity_story_payload.dart` behandeln `_fold` und `_validText` künftig U+00AD/U+034F/U+180E/U+206A–U+206F beim Namensvergleich und bei strukturierten, untrusted Provider-Kontexten. Die Rohtexte im Spielstand werden nicht verändert; strukturierte unsichere Felder werden fail-closed ausgelassen statt umgeschrieben. Explizit gewählte sichere NPC-IDs bleiben zulässig.
- **Neue Regressionen:** `app/test/npc_identity_legacy_unicode_payload_test.dart` – vier Testgruppen mit Namenkollision, unsicheren Feldern, gültigen deutschen Namen, JSON-/Revisionstests und SQLite-Neustart mit identischem Helden- und Journalzustand.
- **Fach-/Testcommits:** `ae5b889b7549b656bba3292cfdb44161ce7c8770`, `998ebcd49484c5929c3b920ec76a8e2caf367cde`, `247a4dfeb7119dd61aa7b9cfc0b26e7fe5c995c8`. Finalen Branch-HEAD live prüfen.
- **Prüfstatus:** GitHub-Quellcode, aktueller Masterprompt, `main`, offene PR-Fachpfade und Story-Grenzen geprüft. Neue Tests, Dart-Format, Flutter, Python, Backend und Android sind bis zum tatsächlichen finalen CI-Lauf **nicht als bestanden belegt**. Keine Geräte- oder produktive KI-Abnahme.
- **Koordination:** Keine Überschneidung mit den drei offenen Regel-PR-Fachdateien zum Start; README-Nachtrag strikt ans Ende und ohne Chat-Bezeichnungen, zentralen Checkpoint additiv halten. Kein automatischer Merge, kein Force-Push, keine Schema-/JSON-/SQLite-Migration. Nächster Schritt: CI prüfen, Fehler auf dem eigenen PR-Branch beheben, kontrolliert durch Integration prüfen lassen.



## 2026-11-06 – TalkBack-Hinweise bei gesperrten Abenteuer-Schnellaktionen

- **Zuständig:** Chat C. **Basis-main:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`, nach Paketbeginn wurde `main` auf `84c6259b38c5f742198276ae3d3d0f80d0c4f51e` durch unabhängig bearbeitete Release-/ZIP-Dateien aktualisiert.
- **Branch:** `feat/chat-c/quick-actions-busy-semantics-20261106`; **PR:** [#588](https://github.com/ManuEtt/Dnd/pull/588) (Draft), **Code-/Testcommit:** `90cb263a396912257974422c7dfdb20969ff8f5a`.
- **Problem:** Die vier fixierten Abenteuer-Schnellaktionen sind bei laufender Aktion deaktiviert, doch nur der Angriff erläuterte für TalkBack den Busy-Grund. Tab-/Enter-Navigation bei 320 dp/2x/IME ist bereits regressionsgetestet und wird nicht dupliziert.
- **IMPLEMENTIERT:** `app/lib/ui/fantasy_art.dart` übergibt bei `busy` auch `Sprache`, `Untersuchen` und `W20` den Semantik-Hinweis „Eine Handlung wird bereits verarbeitet.“. Kein zusätzlicher Tooltip, keine Callback- oder InkWell-Änderung. Der separate Angriffskontext bleibt erhalten.
- **TESTS HINZUGEFÜGT:** `app/test/fantasy_quick_actions_busy_semantics_test.dart`: fünf positive/negative Widgettests bei 320/360 dp, 200 % Schrift und simuliertem 270-dp-IME, alle Busy-Hinweise/Labels/Disable-Flags, unerlaubte Aktionen nicht ausgeführt, Bereitschaft nach Busy ohne veraltete Hints, Angriff mit eigenständigem Kontextgrund.
- **GETESTET:** GitHub-Quellcode und vorhandene Keyboard-/Barrierefreiheitsregressionen untersucht, acht offene PR-Dateilisten gegen diese Fachmodule geprüft. Keine neue Regeländerung.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse, Widget-/Gesamttests, Android-APK und native Tests auf finalem PR-HEAD bis zur CI-Auswertung; echtes Android/TalkBack/IME.
- **BLOCKIERT:** Kein lokales Flutter/Dart-SDK; Review und finale CI erforderlich. Gemeinsame Dokumentationsnachträge anderer Chats append-only und verlustfrei integrieren.
- **Migration:** Nicht erforderlich; keine App-Format-, Spielstands-, Versions- oder Berechtigungsänderung.
- **NÄCHSTER SCHRITT:** GitHub-CI final prüfen und eventuelle Test-/Formatfehler im selben Branch beheben.



## 2026-11-06 – Confirmed Memory: unsichtbare NPC-Namensformatierung (#590)

- **Bereich:** Story/Kampagne (CHAT B); **Basis-main:** `84c6259b38c5f742198276ae3d3d0f80d0c4f51e`. **Branch:** `feat/chat-b/npc-memory-hidden-name-identity-20261106`; [Draft-PR #590](https://github.com/ManuEtt/Dnd/pull/590).
- **Ursache:** `MemoryEngine.retrieve` und `MemoryEngine.buildSessionSummary` verglichen optisch gleiche Legacy-Namen mit unsichtbaren Unicode-Marken als unterschiedliche Strings, sodass im bestätigten NPC-Kontext die unterscheidende sichere ID fehlen konnte.
- **Lösung:** In `app/lib/story/story_memory_engine.dart` werden unsichtbare Formatmarken beim lexikalischen Vergleich und bei der Sichtdarstellung der NPC-Namen entfernt. Die explizite `NPC-ID` bleibt für doppelte angezeigte Namen zwingend, ungültige / duplizierte IDs bleiben ausgeschlossen. Alte Rohwerte bleiben in SQLite/JSON unberührt; keine neue Quelle für KI-Regelbehauptungen.
- **Neu:** `app/test/story_memory_npc_legacy_format_test.dart` (vier Gruppen: neun Formatmarken in Doppelidentitäten, ungültige Identität, DE-Umlaute/Emoji + bestätigter GameEngine-Recap und altes JSON, SQLite-Neustart/Journalrekonstruktion mit Revision 0).
- **Koordination:** Fachdateien überlappten beim Start nicht mit offenen PRs #579–#589, auch nicht mit dem strukturierten Wire-Kontext-PR #582. Gemeinsame Dokumentation ausschließlich append-only; zentrale Zusammenführung durch Chat D.
- **Status:** Implementiert, auf eigenem Branch committed und Draft-PR veröffentlicht. Dart-Format/Flutter-Analyse/Flutter-Suite/Backend/Python/Android-CI auf Dokumentations-HEAD bis zum konkreten Actions-Nachweis **offen**; echtes Android-Gerät und produktiver KI-Anbieter nicht getestet. Keine Schema-/GameEngine-/Persistenzänderung, kein Force-Push oder automatischer Merge.
- **Nächster Schritt:** CI auf finalem HEAD prüfen, einzelne Format-/Testbefunde auf dem eigenen Branch korrigieren, grüne CI nachweisen; kontrollierte Integration und README-Konsolidierung durch Chat D.




## 06.11.2026 – Light-Kampfstil: Paladin und Waldläufer ab eigener Stufe 2

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`. **Arbeitsbranch:** `fix/chat-a/two-weapon-style-paladin-ranger-20261106`. **Code-/Teststand:** `19c6ed888fe1f3c4a3fab7ba01a42a52017fcd7a`; finalen SHA/PR nach GitHub-CI abgleichen.
- **Befund:** `TwoWeaponFightingRules.getStyle` erkannte den ausdrücklich gewählten Kampfstil `Kampfstil: Kampf mit zwei Waffen` nur bei Kämpfern ab Stufe 1, obwohl SRD 5.2.1 Paladin und Ranger ab Klassenstufe 2 ebenfalls das Fighting-Style-Talent wählen dürfen. Dadurch verloren legale Light-Nebenhandtreffer den positiven Attributsmodifikator.
- **Implementiert:** Read-only Kampfstil-Voraussetzung für Kämpfer 1, Paladin 2 und Waldläufer 2; erforderlicher bestätigter Stil im Helden bleibt Pflicht. Haupt-/Nebenklassen-Konsistenzprüfung vor Boni, inklusive deutscher/englischer Aliase und doppelter Klassen-/Stufensperre. Basisangriffe, individuelle Waffenübung, Bonusaktion und Revisionsautorität bleiben unberührt.
- **Regressionen:** `app/test/two_weapon_style_class_eligibility_test.dart`: positive Klassen/Multiclass-Aliase und Stufe-2-Grenzen; negative Klassen, nicht gewählte Stile, zehn manipulierte Profile, Attributsmodifikatoren, echte Paladin-/Ranger-Nebenhandaktion (W20, HP, Event, Roundtrip). Bestehende `two_weapon_fighting_test.dart` und `light_weapon_bonus_attack_test.dart` unverändert.
- **Fachquelle:** Wizards of the Coast LLC, SRD 5.2.1, Classes/Fighting Style (Fighter 1, Paladin 2, Ranger 2), Feats/Two-Weapon Fighting, Equipment/Light, CC BY 4.0, <https://www.dndbeyond.com/srd>. Requirement `RULE-COMBAT-TWO-WEAPON-FIGHTING` bleibt `partial`, keine allgemeine Talentauswahl oder Nick-/Fernkampfmechanik behauptet.
- **GETESTET:** Live-GitHub-Main, sämtliche offenen PR-Dateilisten, SRD-Anforderungsregister, bestehende Fachmodule, GameEngine-Anbindung und vorhandene Tests geprüft. Eigene Laufzeit-/Testdatei auf getrenntem Branch gespeichert. **NICHT GETESTET:** Lokale Dart-Formatierung, Flutter-Analyse, Flutter-Tests, Android-/Gerätetests auf finalem Head (kein Dart-/Flutter-SDK). Finale Actions gesondert prüfen, Fehler im Branch beheben.
- **Kompatibilität:** Keine Änderungen an `models.dart`, `game_engine.dart`, Controller, UI, Story, SQLite-, JSON-, Eventformat oder App-Version. Keine Migration. Gemeinsame README-/Checkpoint-Anhänge anderer PRs bei Integration verlustfrei erhalten.
- **Nächster Schritt:** Draft-PR mit korrektem Ausgangs-main veröffentlichen, finale GitHub Actions (inkl. APK-Matrix) prüfen, anschließend zur konfliktfreien Integration an Chat D übergeben.



## 2026-11-06 – Legacy-Unicode in typisierten NPC-Kontexten (#593)

- **Rolle:** Story/Kampagne (CHAT B). **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`. **Branch:** `feat/chat-b/npc-typed-context-legacy-main-20261106`. **Draft-PR:** [#593](https://github.com/ManuEtt/Dnd/pull/593).
- **Problem:** `NpcIdentityContext.toContextMap()` ließ nicht sichtbare Unicode-Format- und Richtungszeichen aus historisch importierten NPC-Namen, Beziehungen und Notizen ungefiltert in die für einen möglichen ID-basierten KI-Transport bereitgestellte Kontextprojektion. `NpcIdentityMemory.read` akzeptierte abweichend vom Story-Vertrag auch nichtkanonische oder bis zu 128 Zeichen lange NPC-IDs.
- **Implementiert:** In `app/lib/story/npc_identity_memory.dart` werden Legacy-Marken U+00AD, U+034F, U+061C, U+180E, U+200B–U+200F, U+202A–U+202E, U+2060–U+206F und U+FEFF rein lesend entfernt (für Namen) oder in Wortabstände umgewandelt (für Beziehungen und bestätigte Notizen). C0-/C1- und Unicode-Zeilensteuerzeichen werden zu Leerzeichen. Nur kanonische gespeicherte NPC-IDs `[A-Za-z0-9_-]{1,64}` werden im typisierten Kontext zugelassen; `_sourceStamp` hält unverändert die vollständigen Rohdaten zur Revalidierung fest.
- **Regressionen:** Neues `app/test/npc_typed_context_legacy_marks_test.dart` mit vier Testgruppen für neun Formatcodepunkte, Steuerzeichen, 1–64-Zeichen-ID-Vertrag, ältere JSONs ohne Notizen, unveränderliche Projektionen, vollständige SQL-/Journal-Neustart-Rekonstruktion und Ablehnung gleichrevisionierter Rohwertänderungen trotz gleicher sichtbarer Projektion.
- **Code-/Testcommits auf aktueller Basis:** `d6f95935c20312014fb04af456ef24b9d4add108`, `395c43924141bf112a722c6994a5838eaaff7178`. Vorherige lokale Arbeitscommits wurden als eigenständige Entwicklung auf neuestem `main` wiederholt; der veröffentlichte PR baut ausschließlich auf dem neueren Basis-Commit. Finalen Dokumentations-HEAD und Actions separat prüfen.
- **Prüfung:** Masterprompt, Architektur, aktuelle main-/PR-Fachdateien, vorhandene Context-/ID-/SQLite-Tests geprüft. Keine Überschneidung mit den offenen Fachdateien der übrigen PRs, insbesondere #582/#590. Bis zum Abschluss der vollständigen CI: Dart-Format, Flutter-Testlauf, Backend, Python und Android **nicht als bestanden nachgewiesen**. Keine Realgerät-/Produktivanbieter-Abnahme.
- **Migration:** Keine Schema-, Speicher-, Event-, GameEngine-, UI-, Controller- oder Regeländerung. Alte gespeicherte Namen/Beziehungen/Notizen unverändert.
- **Nächster Schritt:** Actions auf finalem PR-HEAD prüfen und eventuelle konkrete Befunde im selben Fachbranch korrigieren; gemeinsame README-/CODEX-Änderungen bei der Integration durch CHAT D verlustfrei übernehmen. Kein automatischer Merge.



## 2026-11-06 – Zustandskreis-Verwaltung mit 200 % Android-Schrift

- **Zuständigkeit:** CHAT C, Flutter-UI/Widgettests. **Basis-main:** `84c6259b38c5f742198276ae3d3d0f80d0c4f51e`. Neuer main-Stand `9a0fa855374a67805e531ad8574e048d99b33745` enthält unabhängige Checkpoint-/README- und Skriptänderungen, die vor endgültiger Freigabe als Merge-Vorfahren zu übernehmen sind.
- **Branch:** `feat/chat-c/ward-management-large-text-20261106`; **PR:** [#591](https://github.com/ManuEtt/Dnd/pull/591) (Draft). **Code-/Testcommit:** `8a562f633262ae304dc927465f337d3bc8ca5e27`.
- **Problem:** Die langen `TextButton.icon`-Beschriftungen „Zauberwirkungen verwalten“ und „Zustandsquellen verwalten“ können bei 200 % Systemschrift auf 320/360 dp aufgrund ihres kompakten Row-Layouts den verfügbaren Raum überschreiten; neue spezifische 200-%-/IME-Tests fehlten.
- **IMPLEMENTIERT:** `app/lib/ui/fantasy_effect_ward.dart` verwendet nur bei Textskalierung ab 1,8 und unter 500 dp Inhaltsbreite einen vollbreiten `TextButton` mit `Row` und `Expanded(Text)`, sonst das originale `TextButton.icon`-Layout. Bestehende Keys, Icon-Typen, Callbacks und Anzeige-Bedingungen bleiben erhalten. Keine Fach- oder Datenänderung.
- **TESTS HINZUGEFÜGT:** `app/test/fantasy_ward_management_large_text_test.dart` – fünf Fälle: 320/360 dp mit 200 % Text und 220 dp IME, vollständige umbrechende Beschriftungen, Hit-Areale und beide Callbacks, unveränderter Heldensnapshot; fehlende Verwaltungsrechte zeigen keine Aktionen, normale Schrift erhält kompakte Buttons.
- **GETESTET:** Repository-Quellen, vorhandene Effekt-/Zauber-/UI-Tests, `main`-SHA und die fachlich geänderten Dateipfade aller offenen PRs verglichen; keine Überschneidung der Fach-/Testdatei.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse und Tests, Debug-/ABI-APKs, native Androidtests und Realgerät/TalkBack/IME auf dem finalen Commit bis zur tatsächlichen CI.
- **BLOCKIERT:** Lokales Flutter/Dart-SDK nicht verfügbar. CI und Review vor Integration erforderlich; README-/Checkpoint-Nachträge paralleler PRs verlustfrei zusammenführen.
- **Migrationen:** keine. Spielregeln, Story, Controller, Persistenz, JSON-/SQLite-Version und Berechtigungen unverändert.
- **NÄCHSTER SCHRITT:** Branch mit neuem main konfliktfrei synchronisieren, finale CI inklusive fünf Widgettests prüfen und ggf. Format-/Widgetfehler im selben PR korrigieren.




## 2026-11-06 – SRD-Klassenkatalog: nur konsistente Profile schalten Klassenmerkmale frei

- **Basis-main bei Branch-Erstellung:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. **Branch:** `fix/chat-a/class-feature-catalog-profile-20261106`. **Code-/Testcommit:** `b86ae91afdf124a028eeb1f61730a92014cc7ec6`. Main bewegte sich danach durch parallele Integration zu `84c6259b38c5f742198276ae3d3d0f80d0c4f51e`; PR/CI und Dokumentationskonflikte bei Integration erneut prüfen.
- **Ursache:** `SrdClassFeatureCatalog.unlocked` konnte bei ungültigen historischen/direkt erstellten Klassenprofilen teilweise Merkmale anzeigen. `SrdClassAutomation.unlocked` übernahm diese und stufte teils einen nur scheinbaren Unlock als bestätigte Aktion ein. `derivedValues` berechnete weiterhin einzelne Klassenressourcen aus derselben inkonsistenten Stufenverteilung.
- **Implementiert:** `SrdClassFeatureCatalog.hasConsistentClassLevels` prüft Gesamtstufe 1–20, mindestens eine primäre Stufe, kanonische/verschiedene Klassenidentitäten, bestätigte positive Nebenstufe bei echter Zweitklasse, keine verwaisten Nebenstufen. Lesende Unlock- und Automatikberechnung liefern bei unbestätigtem Profil leere unveränderliche Listen statt fälschlicher Ansprüche. Kein Eingriff in Level-up, Ressourcenverbrauch, Story oder Speicherung.
- **Akzeptanztests:** `app/test/srd_class_feature_profile_preflight_test.dart` deckt 12 ungültige Profile, deutsche/englische Barden-/Barbaren-/Mönchsaliase, gemischte Fighter/Rogue- und Ranger/Wizard-Klassenstufen, bestätigte Feature-Unlocks, abgeleitete Werte, unveränderte Snapshots, Listen-Immutabilität und gültigen JSON-Roundtrip ab. Vorhandene `srd_class_feature_catalog_test.dart` und `srd_class_automation_test.dart` bleiben erhalten.
- **Quelle:** Wizards of the Coast LLC, D&D SRD 5.2.1, Classes / Class Features, CC BY 4.0, <https://www.dndbeyond.com/srd>. Scope: alle katalogisierten Level-Freischaltungen; z. B. `CLASS-BARDE-5-BASE-FONT-OF-INSPIRATION-0` und `CLASS-WALDL-UFER-18-BASE-FERAL-SENSES-0` bleiben nur teilweise automatisiert, keine Änderung im SRD-Requirements-Register.
- **Getestet:** GitHub-Main-/PR-Stand einschließlich PR #586 geprüft, kein fremder Laufzeit-/Testpfad überschrieben, Fach- und Testcode auf eigenem Branch gespeichert. **Noch nicht getestet:** Dart-Format, Flutter-Analyse/Tests, Android-APK/Hardware auf finalem PR-HEAD (lokal kein SDK). GitHub-Actions-Ergebnis auswerten, nicht vom alten erfolgreichen Main-Stand ableiten.
- **Verträge:** `models.dart`, `game_engine.dart`, Controller, Backend, UI, JSON-, SQLite- und Eventformate unverändert. Kein Versionswechsel, keine Migration. README nur am absoluten Ende erweitert; parallel bearbeitete README-/Checkpoint-Anhänge beim Merge verlustfrei konsolidieren.
- **Nächster Schritt:** Draft-PR erstellen, vollständige Actions auf finalem Commit auswerten, ggf. Formatierung/Testfehler im eigenen Branch korrigieren, danach Integrationsprüfung durch Chat D.




## 2026-11-06 – Kombinierte Zauberplätze nur mit bestätigten Mehrklassenprofilen

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`, **Branch:** `fix/chat-a/multiclass-normal-slots-profile-20261106`, Fach-/Teststand vor Dokumentation: `565d1e4cb1fdd8bef596cbee1b30aeabfc62cb3d`. PR-Nummer, finalen SHA und CI nach Veröffentlichung prüfen.
- **Ursache / reproduzierter Testfehler:** In `MulticlassRules.combinedSpellcasterLevel` wurde eine gültig benannte Zweitzauberklasse selbst bei unbekannter Hauptklasse als normaler Slot-Anteil gezählt; der bestehende Test `multiclass_spell_slot_alias_test.dart` erwartete für `Unknown Homebrew / Wizard 2` tatsächlich zwei Zauberstufen und drei Grad-1-Plätze. Das konnte über `SpellcastingRules.cast` eine echte Ressourcenbuchung autorisieren.
- **Implementiert:** Vor dem additiven SRD-5.2.1-Zauberstufenrechner Klassenprofil-Vorprüfung mit Gesamtstufe 1–20, Hauptstufe >=1, bekannter kanonischer Hauptklasse, bei Zweitklasse bestätigter, verschiedener Klassenidentität und positiver Zweitstufe sowie keinen verwaisten Nebenstufen. Unbestätigte Profile liefern lesend null Zauberstufen/Slots und sind für reguläre Slot-Casts gesperrt. Bereits gespeicherter ungültiger Verbrauch führt weiterhin zu `FormatException`; kein stilles Bereinigen von Altdaten. Gültige Alias-/Paladin-/Ranger-Mehrklassen, Hexenmeister-Paktplätze und gültige normale Casts unverändert.
- **Tests:** Alt-Test auf korrekte Sperre einschließlich Cast und unverändertem Ursprungs-JSON aktualisiert. Neue `app/test/multiclass_spell_slot_class_profile_test.dart`: 14 falsche Profilvarianten, illegaler Legacy-Slotverbrauch, 5 positive Aliase, gültige Multiclass-Wizard-/Ranger-Slotverteilung und erfolgreiche Slotbuchung, Paktmagie unabhängig, JSON-Roundtrip und Snapshot-Schutz.
- **Fachquelle:** Wizards of the Coast LLC, D&D SRD 5.2.1, *Character Creation / Multiclassing / Spellcasting*, S. 25, CC BY 4.0; <https://www.dndbeyond.com/srd>. `RULE-CHARACTER-CREATION-MULTICLASS-SPELLCASTING` und `RULE-SPELLS-SPELL-SLOTS` bleiben `unverified`; keine vollständige SRD-Zaubereffekt- oder Vorbereitungsautomatik behauptet.
- **GETESTET:** Live-main, PR-Fachdateien (PR #594 betrifft andere Regeldatei), bestehenden Alias-/Multiclass-/Cast-Code sowie offizielle SRD-Regel geprüft; Änderungen auf separatem GitHub-Branch gesichert. **NICHT GETESTET:** lokale Dart-Formatierung, Flutter-Analyse/Tests, Android-/ABI-APK und reales Gerät (lokal kein Dart-/Flutter-SDK); GitHub-Actions auf finalem PR-HEAD zu prüfen.
- **Kompatibilität:** Kein Modell, keine Datenmigration, kein JSON-/SQLite-Formatwechsel, keine Änderung an UI, Controller, GameEngine, Story, Backend, Spells-Katalog oder Pact-Magic-Resolver. README nur als neutraler Nachtrag am Dateiende, bestehende Checkpoints erhalten. Review/Integration durch zuständigen Chat D, keine eigenmächtige Main-Änderung.
- **Nächster Schritt:** Draft-PR erzeugen; rote Format-/Test-/Buildgates im eigenen Branch beheben; nach final grüner CI kombinierte Integrationsprüfung.



## 2026-11-06 – Zauberwirkzeit-Klassifizierung: bestätigte Triggeridentitäten

Ausgangs-`main` `9a0fa855374a67805e531ad8574e048d99b33745`; eigener Branch `fix/chat-a/triggered-spell-casting-time-identity-20261106`; Fachcode/Test-HEAD `b3b6b502ab1bc93c6a15e135831b7ff8ebb138e4`; [PR #597](https://github.com/ManuEtt/Dnd/pull/597) (Draft). Das Regelmodul akzeptiert nur noch exakt acht im SRD-5.2.1-Arbeitskatalog nachgewiesene Reaction-/Triggered-Bonus-Action-Wirkzeiten, jeweils an den Zaubernamen gebunden. Ein umgeschriebener ausgelöster Zauber fällt nicht länger als normale Action durch. Keine Auswirkungen auf die eigentliche Triggerbestätigung oder die Persistenz.

Fachdateien: `app/lib/domain/srd_spell_casting_time_rules.dart` und `app/test/srd_spell_casting_time_integrity_test.dart`; neue Positiv-/Negativ- und Abgrenzungsfälle. Statischer GitHub-Katalogabgleich 8/8 erfolgreich (**kein Dart-Test**). Vollständiges `dart format`, `flutter analyze`, `flutter test`, Python-/Backend-Prüfungen sowie Android-/ABI-/Release-CI auf finalem PR-HEAD und reale Geräteabnahme sind ausstehend. Keine Migration, kein Versionswechsel, keine Änderungen an SQLite/JSON, GameEngine, Controller, Story oder Flutter-UI. Lokales Flutter/Dart-SDK und Git-DNS fehlen; PR nicht automatisch mergen. Gemeinsame Checkpoint- und README-Einträge additiv integrieren. Regelquelle: [SRD 5.2.1](https://www.dndbeyond.com/srd), Wizards of the Coast LLC, CC BY 4.0.

Nächster Schritt: Finale Actions am PR-HEAD prüfen und danach gewöhnliche Bonus-Action-Zauber auf vergleichbare, noch ungeschützte Direktkonstruktor-Umklassifizierung testen.

---

## 06.11.2026 – Wiederaufnahmetexte von historischen Unicode-Formatmarken bereinigen (PR #598)

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`. **Branch:** `feat/chat-b/resume-legacy-format-marks-20261106`. **PR:** [#598](https://github.com/ManuEtt/Dnd/pull/598) (Draft bis finale CI). **Fach-/Testcommit:** `49be541a4d2a841d09d182c424f202b8440c2166`; Dokumentationscommit und finalen PR-HEAD gesondert prüfen.
- **Ausgangsproblem:** Der schreibgeschützte `CampaignResumeReader` ließ U+00AD, U+034F, U+180E und U+206A–U+206F in historischen Szenen, Recaps, Fakten und offenen Handlungsnotizen ungefiltert.
- **IMPLEMENTIERT:** Die reine Anzeigeprojektion ersetzt diese Formatmarken durch Leerraum und fasst Leerraum zusammen; gespeicherte Unicode-Rohdaten bleiben unverändert, normale Unicode-Buchstaben und Emoji erlaubt, Revisions-/Stale-Stamp bleibt an Rohdaten gebunden.
- **Dateien:** `app/lib/story/campaign_resume_context.dart`, `app/test/campaign_resume_legacy_format_marks_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Main-/PR-/Fachdatei-Inspektion und Branchvergleich; keine Fachpfadüberschneidung mit den offenen Story-PRs #582, #590, #593.
- **NICHT GETESTET:** Drei neu ergänzte Flutter-Regressionen, gesamte lokale Flutter-/Dart-Suite, finales PR-CI/Android-APK, reales Gerät und Produktiv-KI; SDK und vollständiger Checkout in der aktuellen Umgebung fehlen.
- **BLOCKIERT:** Finale CI-Abnahme und koordinierte Integration der gleichzeitig berührten README-/zentralen Checkpoint-Nachträge.
- **Migrationen:** Keine; SQLite-/JSON-Format, Regelzustand, bestätigte Ereignisse, Replay und App-Version unverändert.
- **NOCH NICHT IMPLEMENTIERT:** Erweiterte fachliche Abnahme der kombinierten offenen Story-/Regel-PRs.
- **Nächster Schritt:** GitHub-CI auf finalem PR-HEAD inklusive Format-/Flutter-/Android-Gates prüfen; bei Bedarf gezielt im selben Branch reparieren, anschließend die Dokumentationsnachträge verlustfrei integrieren.

---





## 2026-11-06 – Eldritch Blast: TP-Integrität vor jeder Strahlenauflösung

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745` (Main-CI `42168660349` erfolgreich), **Branch:** `fix/chat-a/eldritch-blast-hp-preflight-20261106`; **Code-/Testcommit:** `f80157dc12e11457ecb4fd700a1146960486a842`. Pull Request und finalen CI-HEAD nach Eröffnung über GitHub prüfen.
- **Ursache:** `SrdEldritchBlastRules.resolve` prüfte ausdrücklich `caster.hitPoints == 0`; negative aktuelle TP und unmögliche Maximal-TP konnten in direkten oder fehlerhaften Alt-Snapshots dennoch zur Auswertung von W20 und Energieschaden führen. `HeroCharacter.isDead` allein deckt diesen Fall nicht ab.
- **Implementiert:** Rein lokaler Preflight prüft bestätigte aktuelle TP >0, falls vorhanden, bestätigte Maximal-TP >0, falls vorhanden, und aktuelle TP <= bestätigter Maximal-TP. Ungültige Kombinationen: `StateError` vor erstem W20, ohne Mutation oder Nebeneffekt. Optionale `null`-Felder historischer Helden bleiben unbekannt und werden nicht künstlich gesetzt. Keine Änderung der Strahlanzahl, Angriffswürfe, Deckung, Ziel-, Klassen- oder Komponentenprüfungen.
- **Tests:** In `app/test/srd_eldritch_blast_rules_test.dart` sieben unzulässige TP-Fälle (0, negative aktuelle TP, maximal 0 TP, aktuelle TP oberhalb des Maximums) mit null Zufallsaufrufen, unverändertem Quell-Snapshot und drei positive TP-/Legacy-Fälle mit zwei W20- und zwei Schadenswürfen. Vorhandene Strahlen-/Ziel-/Abdeckungsregressionen bleiben erhalten.
- **SRD/Lizenz:** Wizards of the Coast LLC, SRD 5.2.1, *Playing the Game / Damage and Healing / Dropping to 0 Hit Points*, S. 17, und *Spells / Eldritch Blast*, CC BY 4.0, <https://www.dndbeyond.com/srd>. `SPELL-ENTRY-ELDRITCH-BLAST` im maschinenlesbaren Entities-Register bleibt `partial` (kein Kampf-/HP-Commit behauptet).
- **Getestet:** GitHub-Livezustand/15 offene PRs samt Dateilisten, geänderte Fachdatei exklusiv, Fachcode und bestehende deterministische Tests geprüft; Code und Test auf eigenem Branch gesichert. **Nicht getestet:** lokale Dart-Formatierung, `flutter analyze`, Flutter-Gesamtsuite, APK/ABI/Release und echtes Android-Gerät (lokal kein Dart-/Flutter-SDK). Finale CI auf finalem Head auswerten und bei Rot ursächlich korrigieren.
- **Verträge/Migration:** `models.dart`, `game_engine.dart`, `rules_api.dart`, Controller, Story, UI, SQLite/JSON, Events und App-Version unverändert. Kein Datenmodell-/Versionswechsel und keine Migration. Neutrale README-Notiz nur am absoluten Dateiende. Andere parallele README-/Checkpoint-Anhänge bei Integration durch Chat D verlustfrei konsolidieren.
- **Nächster Schritt:** Draft-PR erzeugen; vollständige CI einschließlich Python-/Backend-/Flutter-/Android-/ABI-/Release-Abnahme prüfen, danach Integrationsentscheidung getrennt treffen.



## 06.11.2026 – Ungesicherte NPC-Beziehungsnotizen beim Figurenwechsel zurücksetzen

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745`; App-Version `0.8.52+102`.
- **Branch:** `feat/chat-c/npc-relationship-note-reset-20261106`; **Fach-/Test-Commit:** `bc9fe9f24554980e180cfa5c3057b80331237f8d`; **Draft-PR:** [#596](https://github.com/ManuEtt/Dnd/pull/596). Endgültigen Dokumentations-HEAD gesondert prüfen.
- **IMPLEMENTIERT:** Android-/Flutter-Dialog verwirft nur den nicht bestätigten Notizentwurf bei Wechsel der NPC-ID; das bisherige FormField wird durch einen NPC-spezifischen Key zurückgesetzt.
- **Dateien:** `app/lib/ui/campaign_memory_panel.dart`, `app/test/campaign_memory_npc_switch_draft_test.dart`, `README.md`, dieses Dokument und `docs/parallel/CHAT_C_CHECKPOINT.md`.
- **Regressionen ergänzt:** Wechsel A→B verhindert fälschliche Bestätigung der alten Notiz, bewusste neue Notiz wird dem Ziel-NPC zugeordnet, Wechsel A→B→A und Abbrechen ohne gespeicherte Nebenwirkung, bestehender Snapshot bleibt unverändert.
- **GETESTET:** aktueller main-HEAD und 15 offene PRs samt Dateilisten auf Konflikte geprüft; eigener GitHub-Branch, Quellcode, Tests und PR gesichert. Der vorherige [Main-Workflow #42168660349](https://github.com/ManuEtt/Dnd/actions/runs/42168660349) war erfolgreich, beweist aber die neue Änderung nicht.
- **NICHT GETESTET:** lokale Flutter-/Dart-Ausführung mangels SDK; Python-, Backend-, Flutter- und Android-CI auf dem finalen PR-SHA; reales TalkBack-/IME-Gerät; Upgrade und Signierung.
- **BLOCKIERT:** Draft bis finaler CI-Abnahme, gemeinsame README-/Checkpoint-Nachträge müssen vor Integration additiv konsolidiert werden.
- **Migration:** Keine Änderung an Spielständen, JSON, SQLite, Domain-/Story-Regeln, Controller, Version oder Berechtigungen.
- **NÄCHSTER SCHRITT:** GitHub-Actions auf dem finalen PR-HEAD vollständig prüfen und eventuelle Format-/Testfehler im selben Branch beheben; danach echte Bedienprüfung bei 320 dp mit 200 % Schrift und IME.

---



## 06.11.2026 – Vollbreite Angriffs- und Schildstatuszeilen für große Android-Schrift

- **Main beim Start:** `9a0fa855374a67805e531ad8574e048d99b33745`; neu übernommener Main `95c605898f1bcae26e0a23afa55c767ec5b20744` (PR #599 integriert).
- **Branch:** `feat/chat-c/combat-threat-wide-seals-20261106`; **Fach-/Test-Commit:** `66e1b4ddf3cd0e1fcc9ced00b2bfab47e6907790`; **Main-Synchronisationscommit:** `837c00ffe3f4e97648c482224f16426e7d918204`. **Draft-PR:** [#603](https://github.com/ManuEtt/Dnd/pull/603).
- **IMPLEMENTIERT:** Der reine Flutter-Kampfstatus `FantasyCombatThreatStatus` stellt bei Inhaltsbreite unter 500 dp und Textskalierung ab 180 % Statussiegel vollbreit dar; unter normalen Bedingungen bleiben nebeneinander angeordnete Siegel bestehen. Semantik, Textinhalt und bestätigte Zustandsdaten werden nicht geändert.
- **Dateien:** `app/lib/ui/fantasy_combat_threat_status.dart`, `app/test/fantasy_combat_threat_large_text_test.dart`, README und drei Checkpoints einschl. dieses.
- **Regressionen ergänzt:** Vier positive/negative Widgetfälle für 320/360 dp mit 200-%-Text/220-dp-IME, vollständige separate Semantik-/Textanzeige und senkrechte Reihenfolge, kompakte Standardansicht, abgeschlossenen Kampf ohne alte Warnungen.
- **GETESTET:** Alle zunächst 20 offenen PRs mit Dateipfaden abgeglichen; GitHub-Branch, Fach-/Testcommits und PR #603 erstellt. Die vorherige [CI #42185102701](https://github.com/ManuEtt/Dnd/actions/runs/42185102701) war auf PR #596 erfolgreich, **nicht** auf diesem neuen Stand.
- **NICHT GETESTET:** Aktueller vollständiger GitHub-Actions-Lauf auf finalem Dokumentations-HEAD, lokale Flutter-/Dart-Ausführung (SDK fehlt), echte Android-/TalkBack-/IME-Abnahme bei 200 % und Altversionsinstallation.
- **BLOCKIERT:** Endgültige CI/Android-Freigabe und gemeinsame Checkpoint-/README-Integration mit anderen offenen PRs; kein automatischer Merge.
- **Kompatibilität:** Keine Änderung an Regeln, Story, Kampagnen, Controller, SQLite-Schema, JSON, App-/Android-Version, Berechtigungen; keine Migration.
- **NÄCHSTER SCHRITT:** Vollständige CI auf dem finalen PR-HEAD abnehmen und bei Bedarf UI-/Widgetfehler im eigenen Branch reparieren, anschließend echtes Android-TalkBack bei 320/360 dp und 200 % Text prüfen.

---


## 06.11.2026 – Statusnachträge für PR #586 separat koordiniert

Die wiederholten README-/Checkpoint-Konflikte werden nach Abschnitt 9 des Parallel-Masterprompts in diesem reinen Dokumentationsbranch gebündelt. Main-Basis `2a4fab5a56127d866dd2a8933836fd1136d772b3` enthält neue Paketierungsprüfungen, aber gegenüber dem geprüften Fokusstand keine App-/Backendänderung. Der funktionale Code und seine 34 neuen Regressionen liegen ausschließlich in [PR #586](https://github.com/ManuEtt/Dnd/pull/586); dieser Dokumentationsbranch ändert keine App, Speicherung oder Spielregel und behauptet keine bereits erfolgte Main-Integration.

Belegte Abnahme des vorherigen Code-Heads `9eb6de6e`: CI [42162661840](https://github.com/ManuEtt/Dnd/actions/runs/42162661840) mit allen sechs Jobs erfolgreich; 3354 Flutter-, 347 Python- und 79 Backend-Tests, Debug/native und drei ABIs. Lokales ARM64-Debug, 14 native Fälle und eine zusätzliche ARM64-Test-APK im Releasemodus mit allen 30 Button-PNGs sind geprüft. Die finale aktuelle Code-Abnahme steht bei den [PR-Checks](https://github.com/ManuEtt/Dnd/pull/586/checks); Geräte-/TalkBack-/Upgrade-Abnahme und produktive Signierung bleiben offen. Folgende ältere Einträge sind historische Momentaufnahmen und werden erhalten. Gemeinsame Nachträge koordiniert durch die Integration übernehmen.

---

## 06.11.2026 – aktueller Main ohne Regelquellenänderung übernommen

Main `84c6259b38c5f742198276ae3d3d0f80d0c4f51e` (Merge #584, Windows-sichere ZIP-Namen) wurde regulär in den eigenen Perfect-Focus-Branch übernommen. Nur README und zentraler Checkpoint kollidierten; Main-Inhalte vollständig erhalten, eigene README-Nachträge danach angehängt. App-Regel-/Testquellen, Backend, Android und Version sind bytegleich zum vorher vollständig lokal geprüften Head `1bb7c977` (3354 Flutter-, 341 Python-, 79 Backend-Tests, ARM64-Debug und 14 native Fälle bestanden). Die neue Python-Prüfung und der aktuelle kombinierte CI-Head werden erneut abgenommen. Kein Main-Push, kein Force-Push. Die folgenden ursprünglichen Einträge bleiben historische Momentaufnahmen der frühen Basis 0e4474c5.

Zusätzliche APK-Prüfung: vorhandene CI-Alpha enthält keine generierten Button-PNGs, lokales Debug enthält alle 30; Architekturjobs im Workflow erzeugen sie nicht. Eine lokale ARM64-Test-APK im Releasemodus mit den 30 Bildern wird aus identischen App-Quellen gesichert. CI-Paketierung ist ein gesonderter Integrationshinweis; keine Änderungen am CI-Workflow im Regelpaket. Tatsächliche finale Ergebnisse stehen in PR #586 und im externen Importleitfaden.

---

## 06.11.2026 – Perfekter Fokus aus konsistenten Mönchsklassen

**Arbeitsbranch:** `fix/chat-a/monk-perfect-focus-profile-20261106`. **Main-Basis:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`, zugehörige Main-CI [42099192485](https://github.com/ManuEtt/Dnd/actions/runs/42099192485) tatsächlich vollständig erfolgreich. **Fachcommit:** `62e4544571f86ac5366b90ce2b91fab698e2eab7`. **PR:** [#586](https://github.com/ManuEtt/Dnd/pull/586), [aktuelle Head-Checks](https://github.com/ManuEtt/Dnd/pull/586/checks). Version **0.8.52+102** unverändert.

**IMPLEMENTIERT:** MonkPerfectFocus.onInitiative prüft vor jeder automatischen Fokusgutschrift bekannte kanonische Klassen, unterschiedliche Mehrklassen und gültige Stufen 1–20. Unbekannte Begleitklassen, doppelte Mönchsaliase und unmögliche Stufensplits erhalten denselben Hero mit recovered=0. Kein nachträgliches Reparieren gespeicherter Figuren. Gültige deutsche/englische Aliase, Mönch 15/Kämpfer 2 in beiden Reihenfolgen und vorhandene Auffüllung auf vier bleiben erhalten. Kein automatischer Unheimlicher Stoffwechsel und keine Heilung. Die veraltete Quellkommentarbehauptung, Stoffwechsel sei nicht implementiert, wurde an die tatsächlich vorhandene separate Integration angepasst.

**GETESTET beim Einfrieren:** 26 neue Domainfälle, sechs echte Controller-/SQLite-Flows und zwei tatsächliche App-UI-Flows sowie 15 bestehende Fachtests. Alle drei Kampfstartwege (Waldschrein, Rabenwacht, bestätigtes KI-Kampfangebot), tatsächlicher Legacy-JSON-Import, Fokusgrenzen, gültige Aliase/Mehrklassen, unveränderte TP/andere Ressourcen, Export/Import, Rekonstruktion, Neustart, requestId-Replay, stale Controller und später SQL-Rollback. Die regulären zwei Initiativewürfe finden weiterhin statt; das Paket blockiert unberechtigte Gutschriften und behauptet keine RNG-freie Kampfabweisung. Bei spätem SQL-Fehler rollt die gespeicherte Transaktion zurück, nicht legitime Würfel; stale/replay verursachen keine zusätzlichen Würfe.

**WEITERE ABNAHME:** Vollständiges `bash scripts/check.sh` läuft auf gleichem Regel-/Testcode. Finale GitHub-CI, lokale Android-/native Prüfung sowie tatsächliche Source-/APK-Artefakte nach Abschluss separat im PR und externen Importleitfaden dokumentieren. Dieser eingefrorene Quellstand beschreibt ausdrücklich den Zeitpunkt vor Gesamtabnahme; keine noch offene Prüfung als Erfolg ausweisen. **NICHT GETESTET:** reales Androidgerät, TalkBack, tatsächliches APK-Upgrade, produktive Signierung. **BLOCKIERT:** keine Implementierungsblockade; Review und koordinierte Main-Integration noch ausstehend. Die bekannte nullable-NPC-whereArgs-Warnung in unverändertem removePendingAction ist kein neuer Fokus-Testfehler.

**UMFANG:** Nur `app/lib/domain/monk_perfect_focus.dart`, drei neue `monk_perfect_focus_profile{,_flow,_ui}_test.dart`, Nachweisdokumentation und vorhandenes Requirement. GameEngine, MonkInitiativeFeatures, öffentliche API, Modelle, Controller und Speicher unverändert. SQLite 3 / äußeres JSON 1 ohne Migration. Alle sieben zuvor offenen PR-Dateilisten geprüft, keine Modulüberschneidung; #579 Sanfter Fall bearbeitet ein anderes spezialisiertes Modul. README gemäß neuer Regel ausschließlich neutral am absoluten Dateiende ergänzt. Fremde Fortschritte bei Integration additiv bewahren. Bardenpaket #576 und frühere Regelpakete sind bereits durch die Integration in Main übernommen; hier keine zweite Implementierung oder Branchlöschung.

**REGELNACHWEIS:** Offizielles SRD 5.2.1 S. 52, Perfect Focus / Monk 15, CC BY 4.0. Tatsächliche Initiative ohne Uncanny Metabolism regeneriert verbrauchte Punkte bei höchstens drei vorhandenen bis auf vier. `CLASS-M-NCH-15-BASE-PERFECT-FOCUS-0` von unverified nach partial mit Code-/Testnachweisen; keine globale SRD-/Charaktererstellungs-Fertigstellung oder erfundenen Entity-Einträge.

**NÄCHSTER KONKRETER SCHRITT:** Nach frischem Main-/PR-Dateiabgleich den expliziten Pfad `MonkInitiativeFeatures.onInitiative(useUncannyMetabolism: true)` auf bekannte, konsistente Klassenberechtigung prüfen. Akzeptanz: ungültige Profile dürfen weder Heilung/Fokus noch einmalige Nutzung/Zusatzwürfel auslösen, gültige Mönchsklassen und Spielerentscheidung bleiben erhalten. Diese zusätzliche Fähigkeit ist nicht durch das aktuelle Paket vollständig abgesichert. Keine automatische Hintergrundentwicklung nach Sitzungsende.

---




## 2026-11-06 – Mönch-Selbstwiederherstellung: Klassenprofil-Sperre (offener PR #601)

**Stand/Koordination (09:40 MEZ):** Ausgangs-main `9a0fa855374a67805e531ad8574e048d99b33745`; neues main `95c605898f1bcae26e0a23afa55c767ec5b20744` auf dem eigenen Branch durch echten verlustfreien Merge-Commit `f2102a99d6d94aa0c64a362f9889abcadbbefa2b` übernommen. Arbeitsbranch `feat/chat-a/monk-self-restoration-profile-20261106`; [PR #601](https://github.com/ManuEtt/Dnd/pull/601) (Draft, ungemergt). Andere offene PRs und main unberührt; Regeldatei kollidiert mit keinem der zu Beginn geprüften offenen PRs.

**IMPLEMENTIERT:** `app/lib/domain/monk_self_restoration.dart` prüft den vollständigen gültigen Klassen-/Mehrklassenlevel-Vertrag vor `unlocked`, `choices`, `validateChoice` und `atEndOfTurn`. Manipulierte oder widersprüchliche Klasse kann keine Zustandsheilung auslösen; legitime Einzel-/Mehrklassen und Aliasnamen werden bewahrt. Anforderung `CLASS-M-NCH-10-BASE-SELF-RESTORATION-1`, SRD 5.2.1 Classes/Monk 10, CC BY 4.0; Beleg `app/test/monk_self_restoration_class_preflight_test.dart`.

**GETESTET:** Quellcode/Tests und Fremd-PR-Dateipfade direkt geprüft; die Branch-Synchronisierung und GitHub-Commits bestätigt. **Keine lokal bestandene Dart-/Flutter-Testsuite behauptet.** Vor dem Dokumentationsnachtrag lief [PR-Actions 42189212393](https://github.com/ManuEtt/Dnd/actions/runs/42189212393) noch; neuere finale Actions separat prüfen.

**NICHT GETESTET:** `dart format`, `flutter analyze`, `flutter test`, `flutter build apk --debug`, Python-/Backend-Vollsuite, Geräte-/TalkBack-/Upgrade-Abnahme im lokalen Container (Dart/Flutter fehlen; vollständiger Repo-Checkout wegen Netzwerk-DNS nicht verfügbar).

**BLOCKIERT:** Lokale SDKs/Checkout; finale PR-CI noch ohne bestätigten Abschluss. Dokumentations-README-/Checkpoint-Konflikte mit parallelen PRs muss der Integrationslauf verlustfrei additiv zusammenführen.

**NOCH NICHT IMPLEMENTIERT:** Komplette Mönchsmerkmale (insbesondere anderer Self-Restoration-Aspekt: Nahrung/Trinken) und restliche SRD-Automatik; Requirement-Status bewusst unverändert, keine neue globale Testquote.

**Migration:** Keine: SQLite-/JSON-Schema, Story, Regel-Fassade, GameEngine, Flutter-UI und Appversion unverändert. Historische Profile werden nicht stillschweigend korrigiert.

**Nächster einzelner Schritt:** PR #601 auf seinem finalen Commit via GitHub Actions vollständig abnehmen; falls fehlerhaft, die konkrete Ursache im selben Branch beheben, anschließend unabhängige Integrationsprüfung auf dem aktuellen main (ohne fremde Dokumentationsnachträge zu verlieren).


## 06.11.2026 – Kanonische IDs für priorisierte NPC-Erinnerungen im Erzählertransport (PR #605)

- **Ausgangs-main:** `2a4fab5a56127d866dd2a8933836fd1136d772b3`, nach erneuter Live-PR-/CI-Prüfung; **Branch:** `feat/chat-b/npc-narrator-note-id-integrity-20261106`; **PR:** [#605](https://github.com/ManuEtt/Dnd/pull/605) (Draft). **Fach-/Testcommit:** `9e6f7f33bdfb4d7cfe60fbfe76cc1784c74d2e7c`; finalen Dokumentations-HEAD im PR ablesen.
- **Ausgangsproblem:** `NpcNarratorMemory.merge` priorisierte gespeicherte NPC-Notizen ohne gültige und eindeutig belegte Notiz-ID. Ungültige Legacy-IDs sowie kollidierende direkte In-Memory-Notizen konnten so widersprüchliche angeblich bestätigte Erzählererinnerungen bilden.
- **IMPLEMENTIERT:** Für die namensbasiert ausgewählten NPCs und die priorisierten Beziehungsnotizen nur `^[A-Za-z0-9_-]{1,64}$` akzeptieren; alle Notiz-IDs vor Auswahl zählen, Duplikate unabhängig vom NPC und der Zeit vollständig auslassen. Bleibende sichere Notizen behalten Datum, Reihenfolge und die vorhandenen Wire-Grenzen.
- **Dateien:** `app/lib/story/npc_narrator_memory.dart`, neuer `app/test/npc_narrator_note_id_integrity_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Main-HEAD, alle offenen PRs und deren Story-Fachdateien abgeglichen (keine fachliche Überschneidung). Bisherige vollständige Story-PR-CI [#598](https://github.com/ManuEtt/Dnd/actions/runs/42184643176) war auf Commit `a05e50b19572305520a62bb09a4ec0c5753e079b` grün; **kein** Nachweis für den neuen PR.
- **NICHT GETESTET:** Vier neue Flutter-Tests lokal nicht ausführbar (kein Dart/Flutter-SDK); vollständige neue PR-CI/Flutter-/Android-Gates, reales Android-Gerät und Produktiv-KI noch nicht abgenommen. PR #602 hatte beim letzten Abruf einen laufenden CI-Schritt `SQLite für Linux-Tests installieren`; keine Fehlerdiagnose durch bloßes Warten oder Änderung an fremden PRs.
- **BLOCKIERT:** Finaler GitHub-CI- und Review-Nachweis; koordinierte, verlustfreie Integration paralleler README-/zentraler Checkpoint-Nachträge.
- **Migration:** Keine; original gespeicherte Notizen, SQLite, JSON, Events, Hero/Quests/Regeln und App-Version bleiben unangetastet. Keine neuen KI-Kosten oder Lizenzquellen.
- **NOCH NICHT IMPLEMENTIERT:** Integrierte Abnahme aller parallel offenen Story-PRs auf einem gemeinsamen Main-Stand.
- **Nächster Schritt:** CI-/Format-/Analyse-/Flutter-/Android-/Release-Gates auf dem exakten finalen #605-Head prüfen, gegebenenfalls diesen Branch reparieren, anschließend mit Chat-D-Integration zusammenführen.

- **CI-/Integrationsnachtrag (06.11.2026):** Die vollständige [GitHub-CI #42194582591](https://github.com/ManuEtt/Dnd/actions/runs/42194582591) war für den ursprünglichen Fach-HEAD `2a2d6bad4926f84d070ba6c393c6cce2d96b8981` erfolgreich. Wegen neuer `main`-Änderungen wurden alle dortigen Dokumentationsnachträge erhalten und der PR-Branch durch einen Merge-Commit aktualisiert; für diesen neuen HEAD ist eine eigene vollständige CI-Abnahme erforderlich. Kein Merge in `main` und keine Geräteabnahme.

---




## 2026-11-06 – Klassenprofilprüfung vor Handauflegen (PR #609, offen)

**Arbeitsstand:** Basis-main `0a813df100aa649c2204018349b0db9af09fb83f`, App-Version `0.8.52+102`; Branch `feat/chat-a/paladin-lay-on-hands-profile-20261106`, Quellcodecommit `6936e94edd70fbf53910370ae94f04747427d32b`, Testcommit `81a0e91feadd199476455c3f54ada7d193d95dde`, [Draft-PR #609](https://github.com/ManuEtt/Dnd/pull/609). Gleichzeitiger unabhängiger [PR #601](https://github.com/ManuEtt/Dnd/pull/601) (Selbstwiederherstellung) hat auf `626bd820645d5dfc5406966182d2c286ee11aff0` [GitHub Actions 42190575034](https://github.com/ManuEtt/Dnd/actions/runs/42190575034) vollständig mit Erfolg bestanden; danach aktualisiert auf `8585edb106c6dad359b95820c6817bf57fa493db`, dessen neue CI getrennt zu prüfen ist.

**IMPLEMENTIERT:** `PaladinLayOnHands` gibt bei inkonsistenten Primär-/Sekundärklassen und Stufen keine ausgebbaren Punkte mehr frei und sperrt den tatsächlichen Selbstheil-/Vergiftungsentfernungsbefehl vor dem Ressourcenverbrauch. Klassennormalisierung über vorhandenen SRD-Katalog. `CLASS-PALADIN-1-BASE-LAY-ON-HANDS-0` (SRD 5.2.1, Classes / Paladin, CC BY 4.0); kein pauschaler Abschlussstatus.

**Geändert:** `app/lib/domain/paladin_lay_on_hands.dart`; neuer Test `app/test/paladin_lay_on_hands_class_preflight_test.dart`, neu angehängter README-Bericht, persönlicher und zentraler Checkpoint. Regeln bleiben unabhängig von Story/Provider. Keine Spielstands-, Ereignis-, SQL- oder JSON-Migration, keine Versionsänderung.

**GETESTET:** Aktueller Code und die offenen PR-Bereiche vor der Implementierung überprüft, Branch und PR auf GitHub angelegt. Keine lokal durchgelaufenen Unit-/Buildtests behauptet.

**NICHT GETESTET:** `dart format`, `flutter analyze`, `flutter test`, `flutter build apk --debug`, lokale Python-/Backend-Vollsuite, native Android-/Geräte- und Upgrade-Abnahme. Auf diesem Ausführungscontainer fehlen Dart/Flutter und der Git-Checkout (DNS).

**BLOCKIERT:** Vollständige GitHub-Actions-CI auf dem finalen PR-HEAD; die gemeinsam benutzten Markdown-Anhänge (README, CODEX_CHECKPOINT, persönlicher Checkpoint) dürfen bei parallelen PRs nur additiv konsolidiert werden.

**NOCH NICHT IMPLEMENTIERT:** vollständige Paladin-SRD-Featureautomatik, sichere Validierung sämtlicher historischen Klassenressourcen und andere Klassenaktivierungen. Der Coverage-Registerstatus bleibt unverändert.

**Genau nächster Schritt:** PR #609 auf finalem HEAD durch CI (Dart-Format, Analyse, neue plus alte Flutter-/Backend-/Python-Tests, Android-Debug und native Tests) abnehmen, Fehler im selben Branch beheben; erst danach zur Integration freigeben.


## 06.11.2026 – Korrektur des Problemnachweises und Sitzungsgültigkeit (PR #610)

- **Aktualisierter Fach-/Teststand:** `a6d02c839323b383272ba37309ec3912773ca0e7`; **Branch:** `fix/chat-b/npc-selection-terminal-newline-id-20261106`; **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; **PR:** [#610](https://github.com/ManuEtt/Dnd/pull/610) (Draft).
- **Berichtigung:** Der normale Dart-/ECMAScript-Endanker `$` ohne Multiline erlaubt den ursprünglichen `^...$`-ID-Guard *nicht*, die angehängten Zeilenumbrüche zu überspringen. Der neue vollständige `stringMatch == id`-Vergleich ist defensiv, nicht der Nachweis einer vorherigen Lücke; die frühere anderslautende Formulierung bleibt nur als historischer Eintrag erhalten.
- **TATSÄCHLICHES PROBLEM:** `NpcStorySelection.choose` konnte auch bei leerer oder aus Whitespace bestehender `campaign.sessionId` eine angeblich sitzungsgebundene Auswahl erstellen.
- **IMPLEMENTIERT:** Frühzeitige `campaign.sessionId.trim().isEmpty`-Sperre; die vollständige sichere NPC-ID-Prüfung bleibt bestehen. Keine Änderung am gespeicherten Kampagnenzustand, an Regeln oder APIs.
- **Tests:** Nun fünf neue Regressionen in `app/test/npc_story_selection_terminal_id_test.dart`, einschließlich expliziter Negativfälle für leere/Whitespace-Sitzungs-IDs und positiver gültiger Sitzung; JSON-Roundtrip und SQLite-Reopen/Replay mit unveränderten Rohdaten.
- **GETESTET:** Live-GitHub-Analyse von Main, 26 offenen PRs/Fachpfaden, Vergleich und neuer Code-/Teststand auf Branch. Erstes [#610-CI](https://github.com/ManuEtt/Dnd/actions/runs/42201211687) scheiterte in der Dart-Formatierung (`test/npc_story_selection_terminal_id_test.dart`), nicht in einem fachlichen Test; verkürzte Ausdrücke wurden korrigiert. **Noch kein erfolgreicher finaler CI-Nachweis.**
- **NICHT GETESTET:** Lokale Dart-/Flutter-Tests (SDK fehlt), endgültige GitHub-PR-Gesamtabnahme, Android-APK, echtes Gerät, Produktiv-KI.
- **BLOCKIERT:** Finale CI und Review, koordinierter Merge gemeinsamer README-/Checkpoints; #602/#605 bleiben unabhängig von diesem PR.
- **Nächster Schritt:** Finale CI auf Head nach Dokumentationscommit prüfen, Format-/Flutter-/SQLite-Fehler im eigenen Branch beheben und erst nach vollständigem Nachweis Integrationsreview anfordern.
- **Migration:** Keine; JSON/SQLite/Events, NPC-, Hero- und Questdaten, SRD und App-Version bleiben unverändert.

---

## 06.11.2026 – Explizite NPC-Auswahl gegen abschließende Zeilentrennzeichen abgesichert (PR #610)

- **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `fix/chat-b/npc-selection-terminal-newline-id-20261106`; **PR:** [#610](https://github.com/ManuEtt/Dnd/pull/610) (Draft).
- **Fach-/Teststand:** `231b98e1ad68e848674a3a4de87a61fcf5a73972` (finalen Head nach Dokumentationscommit und CI prüfen).
- **Problem:** `NpcStorySelection.choose` verwendete `RegExp.hasMatch` für `^[a-zA-Z0-9_-]{1,64}$`. Ein Endanker vor einem abschließenden Zeilenumbruch konnte `mira\n` fälschlich als sichere Identität einstufen; der spätere Identitätskontext ist ein separater Guard.
- **IMPLEMENTIERT:** Vollständige Kennung wird über `_safeNpcId.stringMatch(npcId) == npcId` geprüft, bevor ein ausgewählter NPC übernommen wird. Keine Änderung an Identitätswerten, Spielständen oder Regelautorität.
- **Dateien:** `app/lib/story/npc_story_selection.dart`, `app/test/npc_story_selection_terminal_id_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **Tests neu:** Vier Flutter-Regressionen: gefährliche Endzeichen und gültige ID; JSON-Roundtrip bei gleichnamigen Legacy-NPCs; positive eindeutige Auswahl mit gleichnamigen NPCs plus Same-Revision-/Revision-Stale-Guards; SQLite-Reopen/Replay mit unverändertem Roh- und Herozustand.
- **GETESTET:** Main-/offene PR-/Pfadkonfliktprüfung; Fach- und Testcode auf separatem Branch in GitHub. Die vormals vollständig grüne [#605-CI](https://github.com/ManuEtt/Dnd/actions/runs/42194582591) gilt nur für den **alten** #605-HEAD `2a2d6bad4926f84d070ba6c393c6cce2d96b8981`; #602/#605 auf ihren neueren Merge-HEADs bei der letzten Beobachtung in vollständigen Flutter-Tests.
- **NICHT GETESTET:** Neue Flutter-Regressionen lokal mangels SDK; finale GitHub-CI/Android-Builds für #610, reales Gerät und Produktiv-KI.
- **BLOCKIERT:** CI-/Review-Abnahme; spätere koordinierte Zusammenführung der gemeinsamen README-/zentralen Checkpoint-Dateien.
- **Migrationen:** Keine. SQLite-/JSON-Spielstände, gespeicherte NPC-Identitäten, Events, Quests, Kampf, XP, Version und API-Verträge bleiben unverändert.
- **NOCH NICHT IMPLEMENTIERT:** Gemeinsame Integration sämtlicher offener Story-PRs und vollständige Geräteabnahme.
- **Nächster Schritt:** Vollständige GitHub-Actions-CI auf finalem #610-Head prüfen, Fehler auf demselben Branch korrigieren und nach erfolgreicher CI die kontrollierte Integration mit #602/#605 vorbereiten.

---



## 06.11.2026 – NPC-Rückblicke an gespeicherte Sitzung binden (PR #611)

- **Main-Basis:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `fix/chat-b/npc-resume-session-guard-20261106`; **PR:** [#611](https://github.com/ManuEtt/Dnd/pull/611) (Draft), Code-/Testcommits `6444570b1ad5d9fa7e539bef23ebe57aee9399f7` und `9aeb6ce8768a7831e1f0663230d18f068ea5b3fc`.
- **IMPLEMENTIERT:** Bestätigte NPC-Wiederaufnahme `ConfirmedNpcResumeSelector.read` verlangt nun eine nichtleere `campaign.sessionId` nach `trim()`; invalides oder unvollständig restauriertes Sitzungsprofil wird ohne NPC-Auswahl abgelehnt.
- **TESTS ERGÄNZT:** Drei positive/negative Regressionen in `app/test/confirmed_npc_resume_session_guard_test.dart` für Whitespace-Sitzungen, bestätigte NPC-Beziehungen und gleich-revisionierte fremde Sitzungen; unveränderte bestätigte Kampagnen-/Heldenwerte.
- **GETESTET:** Live-Main, 27 vorbestehende offene PRs sowie deren relevanten Fachdateipfade abgeglichen; zwei Fachcommits und PR veröffentlicht. Zuvor grüne fremde CI-Ergebnisse gelten nicht als Nachweis für diese Änderung.
- **NICHT GETESTET/BLOCKIERT:** Lokales Flutter/Dart-SDK fehlt; Format/Analyse/Fluttertests/Android-APK/kompletter PR-#611-Workflow auf finalem Dokumentations-HEAD und Realgerät/produktiver KI noch offen.
- **Dateien:** `app/lib/story/confirmed_npc_resume_selection.dart`, `app/test/confirmed_npc_resume_session_guard_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **Migrationen und Grenzen:** Keine SQLite-/JSON-Schema-, Regel-, Quest-, Android- oder Versionsänderung. Gleichzeitige README-/Checkpoint-Ergänzungen aus anderen PRs müssen beim späteren Merge additiv konsolidiert werden.
- **NÄCHSTER SCHRITT:** Finale CI von PR #611 auf exakt dessen Abschluss-HEAD prüfen und nötige Fehler auf demselben Branch beheben; erst danach koordinierte Integration.




## 06.11.2026 – Manuelle Initiative: direkte Akteuridentität gegen fremde IDs validieren

- **Chat-Zuständigkeit:** A / Regelwerk; **main-Ausgangs-SHA:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `feat/chat-a/manual-initiative-actor-integrity-20261106`; **PR:** [#612](https://github.com/ManuEtt/Dnd/pull/612) (Draft; nicht integriert).
- **IMPLEMENTIERT:** `SrdInitiativeRosterRules.isCurrent` prüft vor dem Live-Roster alle IDs einer manuell gespeicherten Zugfolge gegen aktuell registrierte Akteure. Unbekannte/entfernte IDs sowie doppelte Akteuridentitäten in direkt konstruierten Snapshots führen zu `false`, nachfolgend `FormatException` beim bestätigten Fortschalten. Registrierte besiegte Kreaturen bleiben überspringbar. Regelquelle SRD 5.2.1, *Playing the Game / Combat / Initiative*, CC BY 4.0, https://www.dndbeyond.com/srd; Requirement `RULE-COMBAT-INITIATIVE` weiterhin `partial`.
- **Dateien:** `app/lib/domain/srd_initiative_roster_rules.dart`, `app/test/srd_manual_turn_queue_test.dart` plus ausschließlich anhängende Statusnachträge `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **GETESTET:** GitHub-Dateien, PR-Überschneidungen, Hauptbranch und bisherige Tests im Quelltext geprüft; direkte positive und negative Regressionen eingecheckt. Keine behauptete Testausführung aus Quellinspektion.
- **NICHT GETESTET:** `python3 scripts/verify_project.py`, `python3 scripts/check_domain_boundaries.py`, `python3 scripts/srd_coverage.py --json`, Python-Unit-Tests, `dart format`, `flutter analyze`, `flutter test`, Android-Build und Backend-Suite lokal mangels vollständigem Repo bzw. Dart-/Flutter-SDK. Finaler CI-Status auf aktuellem PR-HEAD separat prüfen.
- **BLOCKIERT:** Lokaler CI-kompatibler Flutter/Dart-Toolchain-Zugriff und vollständiger Quell-Checkout; gemeinsame README/zentraler Checkpoint sind von anderen offenen PRs betroffen, daher verlustfreie Integration über Chat D.
- **NOCH NICHT IMPLEMENTIERT:** Vollständiger Mehrgegner-Zugplaner, neue Aktionsevents, Monsterturns und automatisierte Initiativegleichstandsentscheidung; ausdrücklich nicht Teil dieses Pakets.
- **Migrationen:** Keine; JSON-1-/SQLite-3-Speicherstruktur und ältere gültige Spielstände bleiben unverändert. KI, UI und Backend nicht geändert.
- **Nächster Schritt:** Unabhängigen Abnahmelauf für die SRD-Initiative sowie vollständige Flutter-/Android-CI auf dem finalen PR-HEAD prüfen; nur nach grünem Nachweis koordinierte Integration.



---

## 2026-11-06 – Ausrüstungskatalog: große Schrift und Android-Tastatur

- **IMPLEMENTIERT:** Im eigenständigen Flutter-UI-Paket `app/lib/ui/equipment_catalog_dialog.dart` richtet sich die Ergebnishöhe nun nach dem Bildschirm inklusive Tastatur-Inset; bei sehr großen Schriften und schmalem Display folgen die Aktionsicons auf einer eigenen Zeile nach dem vollständigen Gegenstandstext. Die Suche besitzt die IME-Aktion „Suchen“, die den Fokus freigibt. Das Ergebnis bleibt eine ausdrücklich zu bestätigende Auswahl ohne Inventar-/Ressourcenbuchung.
- **Änderungen:** `app/lib/ui/equipment_catalog_dialog.dart`; neue Widgettests in `app/test/equipment_catalog_large_text_ime_test.dart`.
- **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `feat/chat-c/equipment-catalog-large-text-ime-20261106`; **Fach-/Test-SHA:** `7fe870aab784880f7982c9fa1a298d50727d106c`; [PR #614](https://github.com/ManuEtt/Dnd/pull/614) (Draft).
- **GETESTET:** Repository-/PR-Dateipfadvergleich und GitHub-Veröffentlichung; keine Code-Tests lokal ausgeführt.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse/Tests, Python-/Backend-Tests, Android-Debug-/native-/ABI-/Alpha-Build und echte TalkBack-/Tastatur-/Upgrade-Prüfung; GitHub-CI auf dem exakten PR-HEAD noch separat abzunehmen.
- **BLOCKIERT:** Kein Flutter-/Dart-SDK und kein GitHub-DNS-Checkout im lokalen Container. Keine lokale APK oder grüne CI für den neuen Code behauptet.
- **NOCH NICHT IMPLEMENTIERT:** Kein realer Android-Gerätetest, kein Merge, keine Produktivsignierung. SQLite-/JSON-Schema und App-Version `0.8.52+102` unverändert, keine Migration.
- **NÄCHSTER SCHRITT:** #614 auf finalem Dokumentations-HEAD vollständig CI-prüfen; auftretende Fehler im selben Branch mit Regression korrigieren, erst dann menschliche Integration und separate Geräteabnahme.


---

## 2026-11-07 – Katalog-IME-Tests nach CI-Negativlauf korrigiert

- **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; eigener Arbeitsbranch `feat/chat-c/equipment-catalog-large-text-ime-20261106`; [PR #614](https://github.com/ManuEtt/Dnd/pull/614) (Draft).
- **Vorheriger Stand:** CI [#42288957572](https://github.com/ManuEtt/Dnd/actions/runs/42288957572) auf `30312de82392635abd012ea7d7677cf48ce082e6`: 3.321 Flutter-Tests bestanden, drei neue Widgettests scheiterten ausschließlich an noch nicht aufgebauten Lazy-List-Elementen; Flutter-Format und Analyse erfolgreich, Backend und Python grün. APK-Kette wegen Testfehler nicht ausgeführt.
- **IMPLEMENTIERT:** Scroll bis zum gesuchten Katalogeintrag und bis zur Leermeldung explizit vor Widgeterwartungen; gespeicherte Suchanfrage durch State-`TextEditingController` auch nach ListView-Recycling erhalten. Fach-/Testcommits `556707edfa5b9686138c934e505b010630361674`, `3c26b44144b2b3cd138fb10152928861a96244ba`.
- **GETESTET:** Fehlgeschlagene Fälle anhand kompletter CI-Logs klassifiziert, deren Prüfungen nicht deaktiviert; PR-Dateiüberschneidung mit offenen Arbeiten ausgeschlossen.
- **NICHT GETESTET:** Neue Regressionen auf finalem Dokumentations-HEAD, gesamte Flutter-/Python-/Backend-/Android-CI, echtes Android-Gerät, TalkBack und Upgrade. Die bereits gestartete CI auf Zwischen-Commits gilt nicht als finale Abnahme.
- **BLOCKIERT:** Lokales Flutter-/Dart-SDK fehlt; vollständige neue GitHub-Actions-Abnahme erforderlich.
- **NOCH NICHT IMPLEMENTIERT:** Weder Main-Merge noch produktive Signierung oder Gerätetest; keine Datenmigration, SQLite-/JSON-Schema und Versionsnummer `0.8.52+102` unverändert.
- **NÄCHSTER SCHRITT:** CI des finalen #614-HEADs prüfen; erst nach vollständigem erfolgreichen Flutter-/Backend-/Python-/Android-/Alpha-Workflow fachliche Freigabe und menschliche Integration.


## 07.11.2026 – NPC-Gedächtnis mit eindeutigen Notizidentitäten (PR #615)

- **Main-Basis:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `fix/chat-b/npc-continuity-note-id-20261107`; **PR:** [#615](https://github.com/ManuEtt/Dnd/pull/615) (Draft bis CI-Abnahme), Fach-HEAD `3bf714e1fe9cc616a7c47a8ccd6ad8180e758acb`, Regressionstest `3bad7257c43227695106d6033fdbdf95d3efc1ba`.
- **IMPLEMENTIERT:** Der `NpcContinuityReader.read` filtert kampagnenweit doppelte und unsichere Notiz-IDs aus der bestätigten Story-Chronik **vor** Sortierung und `limit`. Gesicherte eindeutige Notizen werden weiter unverändert und deterministisch angezeigt; KI-Texte erhalten keinerlei Regelautorität.
- **TESTS ERGÄNZT:** `app/test/npc_continuity_note_id_integrity_test.dart` mit vier positiven/negativen Fällen für Kollisionen, gefährliche IDs, begrenzte Auswahl, altes und gültiges JSON, SQLite-Neustart und unveränderte Heldendaten.
- **GETESTET:** Main/31 offene PRs sowie fremde Fachdateipfade geprüft und konfliktfrei zum Story-Modul abgegrenzt. Quell-Diff nach Korrektur gegen `main` auf 14 hinzugefügte und eine entfernte Zeile im Modul plus neue Testdatei begrenzt. Frühere CI-Erfolge (z. B. PR #611) nicht als Nachweis für diesen Branch werten.
- **NICHT GETESTET/BLOCKIERT:** Format, Flutter-Analyse und Tests, Android-Debug-/ABI-APKs, Alpha-Release und gesamter PR-#615-Workflow auf endgültigem Commit; echtes Android-Gerät, produktiver KI-Dienst/Upgrade.
- **Geänderte Dateien:** `app/lib/story/npc_continuity_reader.dart`, `app/test/npc_continuity_note_id_integrity_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **Migrationen:** Keine SQLite-/JSON-/App-Version-Änderungen, keine Mutation von Regeln, Quests, Inventar oder Spielständen. Bei späterem Merge README und zentrale Checkpoints anderer PRs additiv konsolidieren.
- **NÄCHSTER SCHRITT:** GitHub-CI auf finalem PR-#615-HEAD vollständig abnehmen, CI-Regressionen reparieren und nur mit nachgewiesenem grünen Lauf zur Review freigeben.




## 07.11.2026 – Zauberfreigabe gegen widersprüchliche Mehrklassenprofile absichern

- **Zuständigkeit:** Regelwerk, Bereich A. **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f`. **Branch:** `feat/chat-a/spell-preflight-class-profile-20261107`; **Code-/Testcommit:** `27bc0b69f5a0f175b01a289090afaf5efd54a6b4`; **PR:** [#616](https://github.com/ManuEtt/Dnd/pull/616) (Draft; nicht integriert).
- **IMPLEMENTIERT:** SRD-5.2.1-Vorabprüfung `SrdSpellPreflightRules.preflight` validiert alle primären und sekundären Klassen, Alias-Doppelungen, Vorhandensein und Stufen 1–20 vor Planerstellung. Unbekannte Klassen, leere/zu hoch gestufte Zweitklasse und ungültige Hauptklassenlevel scheitern vor einer Ressourcenfreigabe. Bestehende passende Single-/Multiclass-Nutzung bleibt intakt.
- **Fachbeleg:** https://www.dndbeyond.com/srd, SRD 5.2.1 *Character Creation / Multiclassing / Spellcasting*, CC BY 4.0. `RULE-CHARACTER-CREATION-MULTICLASS-SPELLCASTING` bleibt `unverified`: diese Teilkorrektur ist kein Vollabdeckungsnachweis.
- **Dateien:** `app/lib/domain/srd_spell_preflight_rules.dart`, neu `app/test/srd_spell_preflight_profile_guard_test.dart`, append-only `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **GETESTET:** Reproduzierbaren schwachen Profil-Guard im Ausgangscode nachvollzogen; Änderungen und deterministische positive/negative Regressionen eingecheckt. Keine Testläufe in diesem lokalen Container nachgewiesen.
- **NICHT GETESTET:** Lokale Python-, Backend-, Flutter-/Dart-, Android- und native Prüfungen; vollständiges GitHub-Actions-Ergebnis auf endgültigem PR-HEAD steht aus. Zuvor [#612](https://github.com/ManuEtt/Dnd/pull/612), CI [#42288981450](https://github.com/ManuEtt/Dnd/actions/runs/42288981450) auf `3b8cf401ec90ee30749761122db31de47d24b8fb` erfolgreich; #612 weiterhin nicht integriert.
- **BLOCKIERT:** Kein lokales Dart/Flutter-SDK und kein GitHub-Netzwerk aus Container; gemeinsame README-/Checkpoint-Änderungen anderer aktiver PRs erfordern bei Integration verlustfreie Konsolidierung durch Bereich D.
- **NOCH NICHT IMPLEMENTIERT:** Vollständige Zauber-SRD-Inventur, Zaubereffekt-Automatik, Klassen-/Subklassen-Ressourceneffekte und echte Multi-Gegner-Zugplanung.
- **Kompatibilität:** Keine Änderungen an `models.dart`, `game_engine.dart`, Datenbank, äußeren JSON-Feldern oder Story/UI. Gültige Legacy-Profile bleiben verwendbar, invalidierte Profile erfordern manuelle Korrektur, keine Migration.
- **Nächster Schritt:** PR-#616-CI auf finalem HEAD prüfen, erkannte Format-/Testsuite-/Buildfehler ausschließlich im eigenen Branch beheben und erst danach den isolierten PR zur koordinierten Integration an Bereich D übergeben.

## 07.11.2026 – Präzisierung des Zauber-Preflight-Fundaments

Der fachliche Mehrwert des PR #616 ist die **frühzeitige, stabile Fehlerreihenfolge** an `SrdSpellPreflightRules.preflight`. `HealingSpellRules.maximumPreparedSpellLevel` enthielt bereits eine spätere Klassenprofilprüfung und konnte ungültige Profile ablehnen, sobald dieser Pfad erreicht war. Nicht behaupten, dass jedes inkonsistente Profil zuvor einen bestätigten Zauber ausgelöst hätte. Ein zusätzlicher Regressionstest über einen **nicht vorbereiteten Zauber** beweist den neu gesicherten Klassenprofil-Guard vor der Vorbereitungsauskunft. Letzte Formatter-Korrektur und Rücksetzung der unveränderten CI-Prüfung im Commit `c7cb76e4956684c6d6e1af3ea221a4780cb18228`. Vollständige CI ist auf dem finalen dokumentierten HEAD getrennt zu prüfen; der historische Formatfehler von #616 war ausschließlich in zwei neuen Dart-Dateien.





---

## 2026-11-07 – Gesicherte Anzeige ungültiger Zauberressourcen

- **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; unabhängiger Branch `feat/chat-c/spell-resource-dialog-guard-20261107`.
- **IMPLEMENTIERT:** Im Zauberressourcen-Dialog werden ungültige reguläre oder Paktmagie-Verbrauchswerte als Fehlermeldung mit Live-Region angezeigt und die Ausführung explizit gesperrt; der Dialog ist weiterhin abbrechbar. Kein Verändern des Helden beim Öffnen. Code: `app/lib/ui/spellcasting_dialog.dart`, neue positive und negative Widgettests in `app/test/spell_resource_dialog_invalid_state_test.dart`.
- **GETESTET:** Bestehende Domain-Fehlerfälle und Widgettest-Konventionen geprüft; automatisierter CI-Lauf auf neuem Branch noch ausstehend.
- **NICHT GETESTET:** Flutter/Dart-Format/Analyse/Widgets auf neuem HEAD, Android-APK, echtes Gerät/TalkBack.
- **BLOCKIERT:** Flutter-SDK lokal nicht verfügbar; GitHub CI ist verbindliche Abnahme.
- **KOMPATIBILITÄT:** Speicher- und Regelverhalten, SQLite-3- und JSON-1-Kompatibilität, App `0.8.52+102` unverändert.
- **NÄCHSTER SCHRITT:** Eigenen PR veröffentlichen und tatsächliche CI inkl. Negativ-/Positivtests vollständig prüfen; keine fremden Branches mergen.


## 07.11.2026 – Rabenwacht-Rat nur nach ausdrücklicher Einberufung (PR #619)

- **Main-Basis:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `fix/chat-b/act8-council-explicit-intent-20261107`; **PR:** [#619](https://github.com/ManuEtt/Dnd/pull/619), initial Draft.
- **IMPLEMENTIERT:** `FourteenthVoiceAct8.advance` löst `voice-threshold` → `voice-council` ausschließlich bei einer erkennbaren Einberufungsaktion plus bezeichnetem Rat/Zeugen aus. Vorher genügte „rat“ als Teil eines anderen Wortes (z. B. „verrate“) oder „Dorfplatz“ ohne Beschluss. Gespeicherte Beweise, eidliche Verwahrung und Negationssperre bleiben zwingend.
- **Tests ergänzt:** `app/test/rabenwacht_act8_council_intent_test.dart` mit vier Szenarien: nicht handelnde Dialoge/Ortsangaben, vier explizite Einberufungen, unerfüllte Beweis-/Verwahrungsbedingungen, Wiederaufnahme aus JSON. Assertions auf unveränderte Heldendaten, Revision, gespeicherte Fakten und Ursprungsobjekt.
- **Dateien:** `app/lib/story/fourteenth_voice_act8.dart`, neue Testdatei, neutrale README-Ergänzung am Dateiende, `docs/CODEX_CHECKPOINT.md` und `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Live-main, offene PRs und betroffene Quellbereiche auf fachliche Dateikonflikte geprüft; selbstständiger Branch, Code und Tests committed; keine Codeüberschneidung mit den bei Beginn offenen PRs.
- **NICHT GETESTET/BLOCKIERT:** Vollständige CI des neuen PR-Head (Flutter-Analyse/Tests, Android/Release), echtes Android-Gerät, produktive KI. Vorherige grüne CI auf [PR #615](https://github.com/ManuEtt/Dnd/pull/615) ist kein Nachweis für #619.
- **Daten/Rules:** Keine Migration oder Änderung von SQLite-/JSON-Schema, Regelautorität, App-Version, Helden-, Kampf-, Quest- oder Inventardaten. Dokumentationsnachträge der parallelen PRs beim Merge verlustfrei vereinigen.
- **Nächster Schritt:** CI auf finalem Dokumentations-Head vollständig prüfen, Fehler innerhalb des eigenen Branches beheben, nach grüner Gesamt-CI zur Review freigeben; kein automatischer Merge.




## 07.11.2026 – SRD-Zauberdauer-Metadaten streng an aktuelle Katalogformen binden

- **Bereich:** A/Regelwerk. **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`. **Branch:** `feat/chat-a/spell-duration-metadata-integrity-20261107`. **Code-/Testcommit:** `67fd670040e7f8e16cec430ac9669f2049e99ae1`. **PR:** [#620](https://github.com/ManuEtt/Dnd/pull/620) (Draft).
- **Problem:** `SrdSpellDurationRules.parse` ließ beliebig große, nur syntaktisch gültige Werte wie `999 days` als plausible Dauer durch. `inspect` konnte bei öffentlichen `SrdSpellDefinition`-Konstruktoren einem bekannten Dauer-sensitiven Zauber wie `Shield` eine andere kataloggültige Dauer zuordnen.
- **Implementiert:** Strikte Whitelist der 23 aktuellen, nachweislich klassifizierbaren Katalog-Zeitformen (24. `Special` bewusst unsupported); 14 namentlich abgegrenzte Zauber zusätzlich über genaue *Name/ID/Dauer*-Tupel abgesichert. Nicht geprüfte einzelne andere Zauber bleiben nur grammatisch validiert; keine allgemeine Metadaten-Auditvollständigkeit behaupten. Keine Zeituhr, keine neue Konzentrationsausführung, keine Wirkung.
- **Tests erstellt:** `app/test/srd_spell_duration_catalog_guard_test.dart` prüft 339 Zauber (338 auswertbar), kanonische Rundendauern, unsupported nicht inventarisierte Formen und manipulierte 14-Pin-Angaben inklusive ID, Name und Konzentration. Vorhandene Dauerregressionen bleiben unverändert.
- **Fachquelle:** Wizards of the Coast LLC, https://www.dndbeyond.com/srd, SRD 5.2.1 *Spells / Duration*, CC BY 4.0. Requirement `RULE-SPELLS-SPELL-DURATION` weiterhin `unverified`; kein kompletter offizieller Katalogabgleich.
- **Geänderte Dateien:** `app/lib/domain/srd_spell_duration_rules.dart`, `app/test/srd_spell_duration_catalog_guard_test.dart`, append-only `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`. 35 aktuelle PR-Dateilisten geprüft: keine fachliche Überschneidung.
- **GETESTET:** Datenvokabular im Main-Katalog und offene PR-Dateipfade geprüft. Echter Lauf neuer Dart-Tests beim Schreiben dieser Notiz **nicht** behauptet.
- **NICHT GETESTET:** Lokale Dart-/Flutter-/Android- und Gesamtprüfungen wegen fehlendem Dart-/Flutter-SDK; GitHub-CI auf endgültigem PR-HEAD folgt.
- **BLOCKIERT:** Kein lokaler Flutter/Android-Runner. README und zentraler Checkpoint sind in mehreren offenen PRs append-only geändert: Integrationsbereich D muss alle Nachträge ohne Verlust koordinieren.
- **Migration/Kompatibilität:** Unveränderte Speicherung (`models.dart`, SQLite/JSON), vorhandene Katalogeinträge klassifizieren exakt wie zuvor. Syntaktisch plausible, aber nicht katalogbelegte neue Dauerformen erhalten jetzt `UnsupportedError`.
- **Nächster Schritt:** Format-/Analyse-/Flutter-/Android-CI des finalen PR #620 prüfen, konkrete Fehler ausschließlich im eigenen Branch korrigieren und danach auf Prüfung durch Bereich D vorbereiten.



## 07.11.2026 – SRD-Zauberreichweiten auf belegte Katalogformen begrenzt

- **Bereich:** Regelwerk A. **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f`. **Branch:** `feat/chat-a/spell-range-metadata-integrity-20261107`; **erster Code-/Testcommit:** `fe95d546faa128cb80af73b3fa2ee6c93c9d9f8a`. **Pull Request:** [#621](https://github.com/ManuEtt/Dnd/pull/621), Draft bis vollständiger CI-Abnahme.
- **Problem:** `SrdSpellTargetRules.validateOrigin` interpretierte auch beliebige wohlgeformte Metadaten (`999 feet`, `2 miles`), die im aktuellen SRD-Zauberindex gar nicht vorkommen. Öffentliche direkte `SrdSpellDefinition`-Konstruktoren erlaubten außerdem die Austauschbarkeit von Reichweiten einzelner bekannter Zauber.
- **Implementiert:** Whitelist der genau 18 in allen 339 Katalogzaubern vorkommenden Reichweitenformen; `Unlimited`/`Special` bleiben ohne separate Regel `UnsupportedError`. Zwölf bekannte Zauber durch genaue *Name/ID/Reichweite*-Tupel gebunden; forged IDs/Namen und fremde Reichweiten werden `FormatException`. Die bestehende allgemeine Fuß-/Meilenrechnung `maxRangeFeet` bleibt unverändert. Kein eigentlicher Ziel- oder Zaubereffektvollzug.
- **Dateien:** `app/lib/domain/srd_spell_target_rules.dart`, neue `app/test/srd_spell_range_catalog_guard_test.dart`; append-only `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **Tests erstellt:** 339-Katalogdurchlauf (337 Klassifikationen, zwei ausdrücklich unsupported), unbekannte numerische/Unicode-Angaben, zwölf Name-/ID-/Reichweiten-Pins, positiver `Magic Missile`-Preflight und abgewiesene unveränderte Helden-/Slotzustände. Statische Quell-/Katalogabgleiche vor Commit ergaben 18/18 bekannte Formen und 12/12 korrekte Tupel; sie ersetzen **keinen** Dart-Testlauf.
- **SRD:** Wizards of the Coast LLC, *System Reference Document 5.2.1*, *Spells / Range, Targets* S. 105–106, https://www.dndbeyond.com/srd, CC BY 4.0. `RULE-SPELLS-SPELL-RANGE`/`RULE-SPELLS-SPELL-TARGETS` bleiben `partial`; keine globale Fertigstellungsquote.
- **Getestet:** Masterprompt, operative Dokumentation, tatsächliches Main, alle 36 offenen PR-Dateipfade vor der Branch-Erstellung und die relevanten positiven/negativen Testquellen gelesen. Keine Fachdateiüberschneidung. Auf anderer Branchbasis ist PR #620 seit Actions #42349898083 komplett CI-grün und ready for review, **noch nicht gemergt**.
- **Nicht getestet:** Neue Flutter-Tests/Dart-Format/Analyzer/Android/Native auf diesem neuen Branch lokal, weil Dart/Flutter im Container fehlt. Finale GitHub-CI für PR #621 steht aus.
- **Blockiert:** Kein lokales Flutter-SDK. README und zentrale Checkpoints in anderen offenen PRs append-only geändert; Integrationsbereich D muss alle Nachträge verlustfrei übernehmen.
- **Kompatibilität:** Keine Modelle, GameEngine, Backend/Story/UI, SQLite-/JSON-Felder, externe Events oder Migrationen verändert; valide SRD-Katalogwerte behalten ihre bisherigen Ergebnisse.
- **Nächster konkreter Schritt:** Finale PR-#621-CI (Formatter, Analyzer, vollständige Flutter-Tests, Debug-/ABI-APKs und native Tests) abnehmen und ggf. konkrete Fehler auf demselben Branch korrigieren; anschließend PR zur Integration durch Bereich D freigeben.

## 07.11.2026 – Bestehende Fehlertypen bei Reichweiten-Ablehnung bewahren (PR #621)

- **Branch:** `feat/chat-a/spell-range-metadata-integrity-20261107`; **Basis-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Code-/Testkorrektur:** `f07efba564223a944f830649cfbaa2acff4f832b`; **PR:** https://github.com/ManuEtt/Dnd/pull/621 (Draft).
- **Befund:** [Actions #42352116576](https://github.com/ManuEtt/Dnd/actions/runs/42352116576) beendete den vollständigen Flutter-Lauf mit **3.322 bestanden / 2 fehlgeschlagen**. `srd_spell_range_metadata_guard_test.dart` (gemischte Schreibweise) und `srd_spell_target_rules_test.dart` (nicht kanonische/überlaufende Zahlen) erwarteten `UnsupportedError`, erhielten aber infolge der neuen Identitätsprüfung `FormatException`. Python, Backend, strikte Formatierung und Flutter-Analyse bestanden; Android-Jobs wurden wegen Flutter-Testfehlern übersprungen.
- **Korrektur:** Im einzigen Fachmodul `app/lib/domain/srd_spell_target_rules.dart` die Existenz einer katalogbelegten Reichweitenform *vor* dem ID-/Name-Pin prüfen; bekanntes, aber fremdes Reichweitenmetadatum bleibt Identitäts-`FormatException`. `app/test/srd_spell_range_catalog_guard_test.dart` ergänzt beide Fehlertypen als expliziten Regressionstest.
- **GETESTET:** Fehlerdaten aus tatsächlichem GitHub-Joblog gelesen; korrigierter Code und Regression im eigenen Branch gesichert. Nachfolgende vollständige Actions-CI auf finalem HEAD ausstehend.
- **NICHT GETESTET:** Dart/Flutter/Android lokal mangels SDK. Android-Release/Native auf Korrektur-HEAD noch nicht abgenommen.
- **BLOCKIERT:** Kein fachlicher Blocker; fehlende lokale Flutter-Toolchain. Keine Änderung an Persistenz, GameEngine, Modellen oder unabhängigen PR-Fachdateien.
- **Nächster Schritt:** Finale PR-#621-CI einschließlich gesamter Flutter-Tests und Android-ABI-Artefakte kontrollieren, Fehler im gleichen Branch korrigieren, erst bei Erfolg zur Review freigeben.

## 07.11.2026 – Veraltete 1-Fuß-Zulassung für Magisches Geschoss entfernt (PR #621)

- **Lauf:** [GitHub Actions #42355054722](https://github.com/ManuEtt/Dnd/actions/runs/42355054722) am damals finalen `f3e332fda6fedc62fdf5286e830ad181d1f253ff`: **3324 Fluttertests bestanden, ein Fehltest** in `app/test/srd_spell_target_rules_test.dart`. Die erste Reparatur des `UnsupportedError`-Verhaltens beseitigte die vorher zwei Fehltests; der verbleibende Legacy-Test verlangte für `Magic Missile` aus einer öffentlichen, manipulierten Zauberdefinition `range='1 foot'` eine erfolgreiche Bestätigung. Diese Freigabe ist mit dem neuen SRD-Range-Pin ausdrücklich unvereinbar.
- **Korrektur und Akzeptanz:** Der allgemeine Umrechner `SrdSpellTargetRules.maxRangeFeet('1 foot')` bleibt **1**, ebenso `2 miles = 10560`; nur die zwei historischen, künstlich zugelassenen Reichweitenbeispiele prüfen nun `throwsUnsupportedError`. Das bestehende Regelschutzmodul, alle anderen Legacytests sowie die neuen katalogübergreifenden Positiv-/Negativfälle bleiben aktiv. Keine Tests übersprungen oder ausgeschaltet.
- **Geänderte zusätzliche Fachtestdatei:** `app/test/srd_spell_target_rules_test.dart`; kein weiterer Laufzeit- oder öffentlicher API-Code geändert. Basis-main `0a813df100aa649c2204018349b0db9af09fb83f`, Branch `feat/chat-a/spell-range-metadata-integrity-20261107`; PR https://github.com/ManuEtt/Dnd/pull/621 bleibt Draft.
- **Status:** Vorheriger Flutter-Lauf ausdrücklich **fehlgeschlagen**; neue vollständige CI am nächsten Commit erneut durchzuführen. Keine Android-Artefakte oder Geräteabnahme für diesen Stand behauptet. Kein JSON-/SQLite-/Story-/UI-/Backend-Eingriff, keine Migration. Alle 38 zum Prüfzeitpunkt offenen Pull Requests anhand der Fachtest-Dateilisten abgeglichen, keine Überschneidung.
- **Nächster Schritt:** Finale Gesamt-CI inklusive 3325+ Flutter-Tests und Android-Build/ABI prüfen; bei Erfolg PR zur Integration bereitstellen, ohne selbst zu mergen.




---

## 2026-11-07 – Android-Stufenaufstieg: Meilenstein bei großer Schrift auswählbar

- **Ausgangs-main:** `0a813df100aa649c2204018349b0db9af09fb83f`; **Branch:** `feat/chat-c/levelup-method-large-text-20261107`. Getrennt von #614/#618 und fremden Domain-/Story-/CI-PRs.
- **IMPLEMENTIERT:** `app/lib/ui/srd_class_level_up_dialog.dart` hält die Methode „Erfahrung“/„Meilenstein“ in einem horizontal scrollbaren `SegmentedButton` erreichbar; `app/test/srd_class_level_up_large_text_method_test.dart` deckt 320 und 360 dp bei TextScaler 2, 0-EP-Positiv-/Negativpfad und unveränderten 1x-EP-Pfad ab.
- **GETESTET:** Fachcode und vorhandene UI-/Regeltests auf main geprüft, keine Regeländerung; automatisierter Lauf für dieses Inkrement steht noch aus.
- **NICHT GETESTET:** Dart-Formatierung, Flutter-Analyse und -Tests auf eigenem PR-HEAD, Backend-/Python-/Android-CI, reales Gerät/TalkBack.
- **KOMPATIBILITÄT:** App `0.8.52+102`; SQLite 3/JSON 1 unverändert, keine neue Speicher- oder Spielregelaktion, Heldenwerte bleiben bis zum ausdrücklich bestätigten Apply unberührt.
- **BLOCKIERT:** Lokales Flutter-/Dart-SDK nicht vorhanden. GitHub Actions verbindlich.
- **NÄCHSTER SCHRITT:** CI bis einschließlich Debug-/optimierter APKs vollständig abnehmen; bei Fehlern isoliert reparieren und erst nach erfolgreicher Gesamt-CI zu Review wechseln. Kein Main-Merge.




## 07.11.2026 – Rabenwacht-Nachgeschichte: Abschluss nur nach bestätigter Spielerwahl (PR #623)

- **Main-Basis:** `f580d4c40f6a29df0098f656094844bfca1ed573` (bereits mit PR #613); **Branch:** `fix/chat-b/morrow-ending-explicit-choice-20261107`; **PR:** [#623](https://github.com/ManuEtt/Dnd/pull/623), vor CI-Abnahme Draft.
- **IMPLEMENTIERT:** Im `FourteenthVoiceMorrow.advance` bindet `_choosesEnding` die drei finalen Ratsentscheidungen an vollständige direkte Kommandos oder klare Ich-/Wir-Absichtserklärungen. Fragen wie „Sollten wir den Brief versiegelt verwahren?“, Zitate, Erwägungen und hypothetische Alternativen lösen dadurch kein eigenmächtiges finales `voice-morrow-end-*` mehr aus. Exakte alte Kommandos bleiben gültig; `_negated`, erforderliche zwei Spuren, gelesener Brief und bestehende Einmaligkeit bleiben erhalten.
- **Positive/negative Tests:** `app/test/rabenwacht_morrow_explicit_ending_test.dart` mit fünf Szenarien: unverbindliche Fragen/Zitate, alle finalen Optionen mit echten Wahläußerungen, abgewiesene unvollständige Beweise, JSON-Neustart, SQLite-Roundtrip und Journalrekonstruktion. Heldenwerte/Revision/ursprünglicher Spielstand und bereits abgeschlossene Entscheidungen bleiben unverändert.
- **Dateien:** `app/lib/story/fourteenth_voice_morrow.dart`, neue Testdatei, append-only `README.md`, `docs/CODEX_CHECKPOINT.md` und `docs/parallel/CHAT_B_CHECKPOINT.md`.
- **GETESTET:** Live-GitHub-main, Masterprompt, Pflichtdokumentation, 38 offene PRs mit geänderten Fachdateien und Bestands-Tests geprüft; Fachänderung und Tests versioniert. PRs #615 und #619 erfolgreich über volle CI abgenommen, jedoch **kein** Nachweis für dieses neue Paket.
- **NICHT GETESTET/BLOCKIERT:** CI auf finalem PR-#623-HEAD bei Erstellung dieses Eintrags offen (Dart-Format, Flutter-Analyse/-Tests, Android-Debug/ABI/Release). Echter Gerätetest und produktive KI/Upgrade nicht durchgeführt.
- **Kompatibilität:** Keine Migration, Versionserhöhung oder Veränderung der SQLite-/JSON-Struktur, Regelengine, Questlogik, KI-Provider oder Inventarbuchung. Bestehende Story- und Abschlussdaten bleiben gültig. Andere README-/Checkpoint-Nachträge bei Integration verlustfrei zusammenführen.
- **NÄCHSTER SCHRITT:** Vollständige CI einschließlich aller Artefakt-Jobs auf dem endgültigen Commit kontrollieren und bei Fehlern korrigieren; danach PR zur Review freigeben. Kein autonomer Merge.




---

## 2026-11-07 – Auswahl der Stufenaufstiegsmethode bei 200 % Android-Schrift

- **Ausgangs-main:** `f580d4c40f6a29df0098f656094844bfca1ed573`; **Branch:** `feat/chat-c/levelup-method-large-text-20261107-mainf580` (nach Integration von #613 neu von main erzeugt). Keine Überschneidung mit anderen offenen UI-PRs #614/#618 und Domain-/Story-PRs.
- **IMPLEMENTIERT:** Horizontales Scrollen für „Erfahrung“/„Meilenstein“ im bestehenden Dialog `app/lib/ui/srd_class_level_up_dialog.dart`. Neuer Widgettest `app/test/srd_class_level_up_large_text_method_test.dart` prüft 320/360 dp, 2× Text, bewusste Meilensteinwahl ohne EP, Abbruch ohne Zustandsänderung und normale EP-Bestätigung.
- **GETESTET:** Code-/bestehende UI-Test-/Domain-Regeln und identische Fachdatei auf neuer main-Basis geprüft. Branch-Änderungen sind gesichert.
- **NICHT GETESTET:** Automatisierte Dart-/Flutter-/Python-/Backend-/Android-CI für diesen neuen HEAD sowie Realgerät/TalkBack; lokale Flutter-SDK-Installation fehlt.
- **BLOCKIERT:** Vollständige CI auf endgültigem Branch-HEAD erforderlich.
- **KOMPATIBILITÄT:** Keine Spielregel- oder Datenmodelländerung, kein gespeicherter Aufstieg ohne bestätigte Aktion, SQLite/JSON und Version `0.8.52+102` unverändert.
- **NÄCHSTER SCHRITT:** PR erstellen, CI bis APK-Artefakte auswerten, fehlschlagende Tests gezielt korrigieren und erst danach Review-Status ändern.



## 07.11.2026 – Teure SRD-Mehrfachmaterial-Rezepte gegen gefälschte Zauberidentität

- **Bereich:** Regelwerk A, neu gewähltes unabhängiges Paket. **Basis-main:** `1816115990cc7420ecfb2d1ba7c6babb557f76da`. **Branch:** `feat/chat-a/audited-material-recipe-identity-20261107`. **Fachcommit:** `33ffcef4396070b17da36c2152bda55f9f6fb33d`; **Testkorrektur:** `aed8755c0fdab14c1f05b1b9a1b339ee4383f35a`. **PR:** https://github.com/ManuEtt/Dnd/pull/627 (Draft bis vollständige CI).
- **Problem:** `SrdSpellComponentRules.auditedItems` akzeptierte die vier hochpreisigen mehrteiligen SRD-Rezepte nur anhand von `name`, `material` und `components` und ignorierte fremde bzw. gefälschte `id`, `level`, `school`, `classes`, `castingTime`, `range`, `duration` und weitere V/S/Konzentrations-/Ritualkennzeichen. Ein direkt gebauter Zauber konnte deshalb mit verändertem Grad auditierte Einzelmaterialpositionen beantragen.
- **Implementiert:** Vier genaue SRD-Katalogidentitäten mit ID, Level, Schule, kompletter geordneter Klassenliste, Wirkzeit, Reichweite und Wirkungsdauer. Originale müssen alle V/S/M-Flags wahr, Konzentrations-/Ritual-Flags falsch und weiterhin ihren exakt geprüften Materialtext tragen. Prüf-ID unter anderem Namen führt zur Ablehnung statt Downgrade zum freien Materialpfad. Andere Zauber erhalten weiterhin `[]`. Preis- und Verbrauchsevidenz bleibt eigenständige notwendige Prüfung; keine behauptete Verfügbarkeit aus Item-Namen.
- **Dateien:** `app/lib/domain/srd_spell_component_rules.dart`; neue `app/test/srd_spell_audited_recipe_identity_test.dart`; nur append-only Nachträge an `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_A_CHECKPOINT.md`.
- **Neue Regressionen:** 4/4 echte Katalogrezepte besitzen zwei bestätigte Materialpositionen; direkte Fälschungen für Name, ID, Grad, Schule, Klasse samt Ein-/Mehrklassenliste, Wirkzeit, Reichweite, Dauer, Materialien und alle Flags müssen abgewiesen werden. Bei verweigerter teuer bepreister Materialprüfung bleiben JSON, Inventar und Slotzähler des Helden unverändert.
- **Quellen:** Wizards of the Coast LLC, *SRD 5.2.1*, *Spells / Components* und *Spell Descriptions*, CC BY 4.0, https://www.dndbeyond.com/srd. Die vier konkreten Namen/Attribute wurden aus dem Arbeitskatalog abgelesen, nicht als amtliche Gesamt-Reconciliation aller 339 Zauber bestätigt.
- **Geprüft:** Repository-Stand, sämtliche 40 zu Beginn offenen PRs auf Fachdateiüberschneidung – keine. Vier Katalogeinträge mit Namen, IDs, Levels, Zeit, Reichweite, Dauer, Klasse, Schule und Komponenten geprüft. Tests eingecheckt, noch nicht lokal ausgeführt (Dart/Flutter-SDK fehlt).
- **Nicht getestet:** Finale GitHub-CI auf vollständigem Dokumentations-HEAD, Dart-Formatierung, Analyzer, gesamte Flutter-Tests, Android/native/ABI-Artefakte und reales Gerät. Keine Behauptung eines funktionierenden Releases.
- **Blockiert:** Nur lokale Flutter-Toolchain; Dokumentation konkurrierender PRs muss bei Merge durch D verlustfrei zusammengeführt werden.
- **Kompatibilität:** Keine Änderungen an Modellen, GameEngine, Backend, Story/UI, SQLite, JSON, Android-Version oder Event-Journal, keine Migration. Vorhandene bestätigte vier Katalogrezepte bleiben zulässig.
- **Nächster Schritt:** Finale CI-Fehler auf dem eigenen Branch beheben und erst nach vollständig grünem Lauf PR zur Review freigeben. Kein automatischer Merge.




---

## 2026-11-07 – Kämpfer-Kampfstil-Dropdown auf kleinen Android-Displays

- **Ausgangs-main:** `5766d64880fee8e35d15ac39fc14dc7ef965ccba`, **Branch:** `feat/chat-c/fighter-style-large-text-20261107`; getrennt von parallelen Story-/Regel-/CI- und UI-PRs.
- **IMPLEMENTIERT:** `app/lib/ui/srd_class_selection_dialog.dart` begrenzt die Kämpfer-Kampfstil-Auswahl horizontal, passt Menüeintraghöhen an und verhindert einzeiligen Textüberlauf. `app/test/fighter_style_large_text_dialog_test.dart` testet 320/360 dp, 200 % Schrift, IME, bewusst gewählte Kampfart, Fertigkeiten/Meisterschaften, negatives Abbrechen und Normaltext.
- **GETESTET:** Verfügbare Fach- und Testdateien abgeglichen, GitHub-Dateien erstellt. Automatisierter Build/Tests auf finalem Commit noch ausstehend.
- **NICHT GETESTET:** Python, Backend, Dart-Format, Flutter-Analyse und -Suite, Debug-/optimierte APKs und Realgerät.
- **KOMPATIBILITÄT:** Keine Änderungen an SRD-Regeln, bestehenden Spielständen, SQLite/JSON oder der Versionsnummer; ausgewählter `styleId` bleibt identisch.
- **BLOCKIERT:** Flutter/Dart lokal nicht verfügbar; vollständige GitHub-Actions-Abnahme erforderlich.
- **NÄCHSTER SCHRITT:** Draft-PR erstellen, CI prüfen und etwaige neue Layout-/Testfehler isoliert korrigieren, danach Review-Freigabe ohne Main-Merge.



## 2026-11-07 – Sending-Vorschau mit vollständiger Katalogidentität

- **Basis / PR:** Main `bbe6ee0901f1873af67647bf54462e4a44821762`; Branch `feat/chat-a/sending-catalog-identity-20261107`; [PR #633](https://github.com/ManuEtt/Dnd/pull/633) (Draft, nicht integriert).
- **Problem / Lösung:** Die Sending-Vorschau prüfte bisher nur fünf Zauberangaben. Nun müssen alle bekannten Metadaten des aktuellen SRD-Katalogeintrags `spell-sending` einschließlich ID, Schule, geordneter Klassenliste, Komponenten/V-S-M-Flags, Dauer und Ritual übereinstimmen; gefälschte Definitionen scheitern vor der Planerstellung.
- **Betroffene Dateien:** `app/lib/domain/srd_sending_rules.dart` (Commit `a8f143ff3d945fb1197b25c4fd4e7c38c1e147cb`); `app/test/srd_sending_rules_test.dart` (Commit `d8b2cb9fe8f7973da26bf202801be4496965c91f`). 15 negative Mutationen plus positiver Originalfall ergänzt.
- **GETESTET / NICHT GETESTET:** Repository/PR-Dateipfade und Quellen geprüft; kein lokales Dart-/Flutter-SDK, daher neue Tests nicht lokal ausgeführt. Vollständige Actions-Abnahme auf finalem Head, Android-APK und Gerät noch nicht nachgewiesen; kein grüner Gesamtlauf behauptet.
- **Kompatibilität / Grenzen:** Nur lesende Regelprüfung. Keine Slotbuchung, RNG, Persistenz, Events, UI, Story, Schema- oder Versionsänderung. SRD 5.2.1 *Sending*, CC BY 4.0; Registerstatus `SPELL-ENTRY-SENDING` weiterhin `unverified` (kein amtlicher Vollabgleich). Andere offene Regel-PRs bleiben unangetastet; gemeinsame Dokumentationsnachträge additiv zusammenführen.
- **Nächster Schritt:** Finale PR-CI kontrollieren und eventuelle Format-/Testfehler vor Integration auf diesem Branch korrigieren.





## 07.11.2026 – Akt VII: Namenverwahrung erfordert eine bewusste Spielerwahl (PR #632)

- **Basis-main:** `bbe6ee0901f1873af67647bf54462e4a44821762`; **Branch:** `fix/chat-b/act7-custody-explicit-intent-20261107`; **PR:** [#632](https://github.com/ManuEtt/Dnd/pull/632) (initial Draft).
- **IMPLEMENTIERT:** Im Ledger des siebten Rabenwacht-Akts wählt die lokale Storylogik die Verwahrung des vierzehnten Namens bei Liora oder dem Helden nur noch nach einer vollständigen ausdrücklichen Entscheidung. Bisher konnte eine bloße Erwähnung von `liora den namen` oder `selbst bewahr` bereits `voice:nameCustody`, `voice:act7Reached` und den Übergang nach Akt VIII auslösen. Fragen, Negationen und hypothetische Erwägungen bestätigen nun keinen Übergang. Die bestätigte Untersuchung des Eidblatts bleibt zwingend.
- **CODE UND TESTS:** `app/lib/story/fourteenth_voice_act7.dart` und neuer `app/test/rabenwacht_act7_custody_intent_test.dart`: sechs Negativ-/Positivtests (zehn unverbindliche Formulierungen, Liora-Übergabe, Selbstverwahrung, fehlendes Blatt, JSON-Neustart, SQLite-Neuöffnung und Journalrekonstruktion). Original-Snapshot, Hero, Quest- und Revisionswerte bleiben erhalten.
- **DOKUMENTATION:** Neutrale README-Notiz ausschließlich am Dateiende angefügt, `docs/CODEX_CHECKPOINT.md` und `docs/parallel/CHAT_B_CHECKPOINT.md` additiv fortgeschrieben.
- **GETESTET:** Live-Repository-/Main-/Masterprompt-/PR-/Actions-Bestandsaufnahme; 43 offene PRs hinsichtlich Fachdateikonflikten geprüft, betroffene Tests/Storyquelle gelesen, Fach- und Teständerungen committed. Vorherige erfolgreiche CI (#628) ist nicht auf diesen PR übertragbar.
- **NICHT GETESTET/BLOCKIERT:** Vollständiger Workflow auf endgültigem Commit noch offen (Dart-Format, Flutter-Analyse/Tests, Python/Backend, Android-Debug/optimierte APKs, Release), Gerätetest, produktiver KI-Anbieter, Bestandsupdate.
- **KOMPATIBILITÄT:** Keine Schema-/JSON-/App-Versions-/Rule-Engine-Änderung. Bereits gespeicherte Verwahrungen werden nicht verändert. Kein automatischer Merge, parallele README-/Checkpoint-Nachträge verlustfrei integrieren.
- **NÄCHSTER SCHRITT:** GitHub Actions für finalen Head vollständig abnehmen und gegebenenfalls im Branch korrigieren; danach Review-Freigabe und Integration durch Chat D.



## 2026-11-07 – Lioras erste Wahl absichern (PR #636)

- **Ausgangs-main:** `bbe6ee0901f1873af67647bf54462e4a44821762`; **Branch:** `feat/chat-b/liora-square-explicit-intent-20261107`; **PR:** [#636](https://github.com/ManuEtt/Dnd/pull/636) (Draft). Fachcommit `e78365af402026ea90774a995cb343e9eb6ea3d9`, Testcommit `64815cfbf1d92d6914d74909a65d0ece12a79166`; zusätzlicher Dokumentationscommit folgt.
- **IMPLEMENTIERT:** Schutz, Anschuldigung und vorläufiges Ermitteln bei der ersten Liora-Begegnung erfordern ausdrücklich formulierte Handlungen. Erwähnungen und Fragen setzen keine Beziehungs- oder Questentscheidung; eine gespeicherte erste Wahl kann nicht durch späteren widersprüchlichen Text überschrieben werden.
- **Dateien:** `app/lib/story/fourteenth_voice_campaign.dart`, neuer `app/test/rabenwacht_liora_square_explicit_intent_test.dart`, README und persönliche/zentrale Checkpoints. Fünf Testgruppen mit positiven und negativen Beispielen, Mehrfachversuchen, anderen Zeugen, JSON und SQLite-Neustart ergänzt.
- **GETESTET:** Aktuelle Main-/Branch-SHA und offene PRs einschließlich #632 erneut geprüft. Kein fremder Fachdatei-Konflikt: #632 bearbeitet Akt VII; dieses Paket Akt VI. Eigener sich überschneidender Entwurf #635 wurde vor Integration geschlossen. Neue Testfälle sind versioniert, nicht als bestanden behauptet.
- **NICHT GETESTET:** Lokale Projekt-/SRD-/Python-/Backend-/Dart-/Flutter-/APK-Tests, finaler CI-Lauf auf Dokumentations-HEAD, produktive KI, echtes Android-Gerät und Upgrade. GitHub-Android-Alpha-CI [#42411071998](https://github.com/ManuEtt/Dnd/actions/runs/42411071998) war auf Testcommit `64815c` noch in Arbeit.
- **BLOCKIERT:** Lokal keine GitHub-DNS-Auflösung und kein Flutter-/Dart-SDK. Vollständige CI-Abnahme und verlustfreie Zusammenführung parallel veränderter README-/Checkpoint-Einträge stehen noch aus.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge; keine Änderungen an Regelzustand, Controller, Backend, SQLite-/JSON-Schema, App-Version oder vorhandenen Spielständen; keine Migration.
- **NÄCHSTER SCHRITT:** CI aller betroffenen Prüfjobs auf dem endgültigen PR-HEAD prüfen, gegebenenfalls Format-/Testsfehler auf eigenem Branch korrigieren, danach aktuellen Main und konkurrierende PR-Dateipfade vor der koordinierten Integration erneut vergleichen.




## 2026-11-07 – Feuerwand-Vorschauen nur mit vollständiger Katalogidentität (PR #639)

- **Ausgangs-main:** `6623e4d61b664a066352068500959cf2988133fb`; **aktualisiert auf main:** `1efb5e219dc0b00965e3be2dfb4b2b52d621d362`. **Branch:** `feat/chat-a/wall-of-fire-catalog-identity-20261107`. **Fachcommit:** `8f8713a6e5676afa4926d73bcc3eb86d9a1769ba`. **PR:** https://github.com/ManuEtt/Dnd/pull/639 (Draft).
- **Problem:** Zwei `Wall of Fire`-Vorschauen ließen öffentlich konstruierte `SrdSpellDefinition` mit falscher Schule, Klassenliste, Wirkzeit, Komponenten, Dauer oder Konzentration zu, sofern vier Grundfelder passten.
- **Implementiert:** Gemeinsamer `srd_wall_of_fire_catalog_identity.dart`-Validator prüft alle 14 katalogisierten Felder vor Wandseiten-/Hitze- und Ring-Raster-Preflight. Beide bisherigen Previewfunktionen bleiben lesend und ohne Kampfzustandsänderung.
- **Regressionen:** Neue `app/test/srd_wall_of_fire_catalog_identity_test.dart` mit Originalkatalog-Positivfällen und 16 manipulierten Metadatenvarianten an beiden Eingängen und direkt am Validator; bestehende Feuerwandtests unverändert.
- **GETESTET:** Originalcode, tatsächliche Katalogdaten, amtliche SRD-5.2.1-Fachreferenz sowie offene PR-Änderungsbereiche überprüft; neuer Main-Merge #637 einschließlich vollständiger README-/Checkpoint-Anhänge übernommen. **Nicht lokal ausgeführt:** Gesamte Python-/Backend-/Dart-/Flutter-/Android-Suite (kein vollständiger Checkout wegen DNS, kein Dart-/Flutter-SDK). GitHub-Actions-Status auf dem finalen Dokumentations-HEAD gesondert prüfen.
- **Kompatibilität:** Bestehender `FormatException`-Vertrag; Ablehnung manipuliert abweichender Zauberdefinitionen. Keine Änderung an `models.dart`, `game_engine.dart`, `rules_api.dart`, SQLite/JSON, Controller, App-Version, Android, Story oder vorhandener Kampagne; keine Migration. Entitätsstatus `SPELL-ENTRY-WALL-OF-FIRE` bleibt `unverified`.
- **Koordination:** Offene PRs berühren nicht die vier Regel-/Testdateien; README und Checkpoints nur am absoluten Ende fortgeschrieben. Parallele Anhänge anderer PRs später additiv durch Integrationsarbeit zusammenführen.
- **Nächster Schritt:** Finale CI von PR #639 prüfen und mögliche Format-/Testfehler im Branch korrigieren; nicht ohne Prüfung mergen.




---

## 2026-11-08 – Unsichtbare Operatoren in KI-generierten Abenteuern ablehnen (PR #643)

- **Basis:** `main` `0ce0ad86e9eddf8302e495561d12a889008de49a`; Branch `feat/chat-b/ai-invisible-operators-20261108`; [Draft-PR #643](https://github.com/ManuEtt/Dnd/pull/643). Zugehörige Code-/Testcommits `89b87a524e8a358f22c1671c40cd2af51432b454`, `4ea6a7e0f9df6d748b10ec40b8cf4ce2b077707d`; erläuternde Ergänzung `3fae4ee48d32665b2067bdcf142b86beee004db7`.
- **IMPLEMENTIERT:** In `app/lib/story/ai_story.dart` werden U+2061, U+2062, U+2063 und U+2064 in unbestätigter KI-Erzählung, generierten Kampagneninformationen, NPC-Beziehungen und optionalen Abenteuerangeboten nicht mehr akzeptiert. Textfilter U+2060–U+206F vollständig, normale Mehrzeiligkeit/Emoji weiterhin gültig.
- **Regressionen hinzugefügt:** `app/test/ai_story_invisible_operator_test.dart` mit vier positiv/negativ angelegten Testgruppen über Plan-, Turn-, NPC-, Angebotsfelder und unveränderte JSON-Snapshots.
- **GETESTET:** GitHub-Main-/PR-/Dateipfadabgleich, Code und neue Tests committed. Initiale [Actions #42458390622](https://github.com/ManuEtt/Dnd/actions/runs/42458390622) bei letzter Sichtung in Arbeit, **nicht erfolgreich abgenommen**. Erfolgreiche frühere Main-CI ist kein Testnachweis für dieses Paket.
- **NICHT GETESTET:** Vollständige finale CI (Format/Flutter-/Backend-/Android-/APK-Jobs), reales Android-Gerät und echte KI-Verbindung; kein lokales Flutter/Dart, DNS-Checkout blockiert.
- **BLOCKIERT:** CI und Review; parallele append-only README-/Checkpoint-Änderungen erst koordiniert integrieren. Keine fachliche Überschneidung mit den offenen Story-PRs bei Paketstart.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge nach main, keine Regeländerung, keine Schema-/JSON-Migration, keine neue Buildversion.
- **NÄCHSTER SCHRITT:** Finalen PR-HEAD inklusive der vier Regressionstests durch alle GitHub-Jobs prüfen; bei Problemen im selben Branch korrigieren und erst danach zur Integration vorlegen.



## 2026-11-08 – Säurespritzer: unsichtbare Kreaturen-Zielidentitäten vor Regelwirkung abweisen (PR #641)

- **Ausgangs-main:** `0ce0ad86e9eddf8302e495561d12a889008de49a`. **Branch:** `feat/chat-a/acid-splash-target-unicode-20261108`. **Fachcommit:** `9ecabb4454a1b1aa0e96c05dc88a3d5a2d8d4c69`. **PR:** https://github.com/ManuEtt/Dnd/pull/641 (Draft, nicht gemergt).
- **Ausgangsproblem:** `AcidSplashRules.cast` wies lediglich ASCII-Steuerzeichen in `target.id` ab, keinerlei versteckte Unicode-Format-/Richtungsmarken in `target.name`. Optisch täuschende IDs/Namen konnten in `spell.acidSplash`-Ereignisse übertragen werden.
- **IMPLEMENTIERT:** Eine in `app/lib/domain/acid_splash_rules.dart` deklarierte Regex prüft beide Eingabefelder auf C0/C1, Unicode-Zeilentrenner und nicht darstellbare Unicode-Bidi-/Formatsteuerzeichen; Treffer führen vor Save-/Damage-RNG zu `FormatException`. Unveränderte SRD-Area- und Attack-/Save-/Damage-Regeln.
- **Neue Regression:** `app/test/acid_splash_unicode_identity_test.dart` (4 Testgruppen), internationale sichtbare Zeichen bleiben erhalten, 20 Steuerzeichen werden jeweils in ID und Name abgewiesen, manipuliertes zweites Flächenziel blockiert sämtliche Würfe, GameEngine-Kampf-JSON/TP/Revision bleiben bei Fehler unverändert.
- **GETESTET:** Tatsächliche Fachquellen `acid_splash_rules.dart`, `game_engine.dart`, vorhandene Säurespritzer-Tests, offizielles SRD 5.2.1 und Pfade aller 48 offenen PRs geprüft. **Nicht lokal ausgeführt:** Python-Projektprüfungen, Backend, Dart/Flutter-Analyse/Tests, Debug-/Release-APK (kein lokaler vollständiger Checkout wegen DNS; Dart/Flutter fehlen). CI-Status am endgültigen Head separat prüfen. Die erfolgreiche CI von PR #639 ist keine Abnahme dieses Pakets.
- **Kompatibilität/Koordination:** Keine Änderung an `models.dart`, `game_engine.dart`, `rules_api.dart`, Controller, Datenbank, JSON-Schema, App-Version, alten Spielständen oder D&D-Regelinhalten; keine Migration. Neue Checks gelten nur beim Versuch einer expliziten Säurespritzer-Regelaktion, nicht für die Anzeige älterer Daten. README, dieser Checkpoint und persönlicher Chat-A-Checkpoint nur append-only am absoluten Ende. Aktuell offene PR-Änderungsdateien ohne Fachüberschneidung; zentrale Nachträge bei Integration verlustfrei konsolidieren.
- **NÄCHSTER SCHRITT:** Finalen PR-#641-Commit vollständig durch GitHub Actions prüfen, eventuelle Format-/Testfehler nur im eigenen Branch korrigieren und danach aktuellen Main-/PR-Dateiabgleich wiederholen; kein ungeprüfter Merge.






---

## 2026-11-08 – Zustandsquellen-Dialog bei geänderten Live-Snapshots aktualisieren

- **Ausgangs-main:** `0ce0ad86e9eddf8302e495561d12a889008de49a`; **eigener Branch:** `feat/chat-c/condition-source-live-refresh-20261108` und getrennte UI-Dateien aller geprüften offenen PRs.
- **IMPLEMENTIERT:** Flutter-Dialog `app/lib/ui/condition_effect_dialog.dart` setzt verschwundene Quellen-IDs ohne implizite Neuwahl zurück, remountet die alten Dropdown-Zustände nur bei relevanter Datenänderung, und verwirft zeitgebundene Zugendentscheidungen bei geänderter Begegnung oder aktivem Zug. Bei Charakterwechsel bleiben keine Quell- oder Entwurfswerte des alten Helden vorausgewählt.
- **REGRESSIONSTESTS ERGÄNZT:** `app/test/condition_effect_live_snapshot_test.dart` prüft 320/360 dp bei 200 % Text/IME, ausgewählte verschwundene Quelle, erneute explizite Auswahl, letzte entfernte Quelle, identische Effekt-ID verschiedener Helden sowie Ende des eigenen Kampfzuges mit nicht übernommenen Endpunkten; positiver/negativer Dialogrückgabepfad und unveränderte Daten.
- **GETESTET:** Code-/Domain-/Testbestand auf main und parallele PR-Fachdateien geprüft; eigene GitHub-Commits vorhanden. Automatische CI für diesen Inkrement-HEAD ausstehend, kein lokales Flutter-/Dart-SDK.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse, Regressionen/Vollsuite, Python/Backend, native Android-Checks, Android-APKs, Gerät/TalkBack.
- **BLOCKIERT:** GitHub-CI muss den Branch-HEAD inklusive dokumentierter Änderungen vollständig prüfen.
- **KOMPATIBILITÄT:** Regeln, Spielstände, App `0.8.52+102`, SQLite-/JSON-Format und gesicherte Effekte unverändert; UI gibt weiterhin nur einen bestätigten Vorschlag an den Controller zurück.
- **NÄCHSTER SCHRITT:** Draft-PR, CI bis Debug- und ABI-Alpha-APKs, konkrete Fehler im eigenen Branch korrigieren; nur nach vollständig grünem Lauf Review-Freigabe und kein automatischer Main-Merge.



## 08.11.2026 – SRD-Zauberangriff: aufgehobene Würfelumstände und manuelle W20

- **Basis:** `main` `8bfaa22cded60e7731f5a3dc95684949bad49276`, separater Branch `feat/chat-a/spell-attack-cancelled-manual-roll-20261108`, Fachcommit `60dd34d12e0a6e6f977a4328a218a4423f0d48f4`, [PR #646](https://github.com/ManuEtt/Dnd/pull/646).
- **IMPLEMENTIERT:** `SrdSpellAttackRollRules.resolve` erlaubt einen ausdrücklich bestätigten manuellen Natur-W20 bei gleichzeitigem Vorteil und Nachteil, weil beide nach SRD 5.2.1, S. 8, neutralisiert werden. Die Vorprüfung verweigert weiterhin einen Einzelwurf bei nur einem aktiven Vorteil-/Nachteil-Flag. Keine Änderung an `DiceEngine` oder Ressourcen-/Zustandsübergängen.
- **REGRESSIONEN:** Ergänzt im bestehenden `app/test/srd_spell_attack_roll_rules_test.dart`: natürliche Würfe 1/11/20 nach Aufhebung ohne RNG-Verbrauch, unveränderte Kritisch- und Trefferregeln, weiterhin ablehnende Autorisierungs- und Deckungsvorabprüfung sowie Negativfälle für unaufgehobene Flags.
- **QUELLE:** Wizards of the Coast LLC, *SRD 5.2.1*, Playing the Game, D20 Tests / Advantage/Disadvantage, S. 8, CC BY 4.0, https://www.dndbeyond.com/srd.
- **GETESTET:** 52 offene Pull Requests mit geänderten Fachdateien verglichen; keine Überschneidung der zwei betroffenen Dateien. Code und Tests auf GitHub veröffentlicht. Eine lokale Dart-/Flutter-Ausführung war mangels SDK nicht möglich.
- **NOCH NICHT GETESTET:** Endgültige CI des vollständigen dokumentierten Commits mit Python, Backend, Dart-Format, Analyzer, Flutter, Android- und Release-Paketen; kein Gerätetest.
- **BLOCKIERT/NOCH NICHT IMPLEMENTIERT:** Kein automatischer Main-Merge, keine zusätzliche Zauberfreigabe, keine Änderung an JSON, SQLite, Kampfevents, Ausrüstung, UI, Story oder App-Version. Abnahme der offenen PRs #639 und #641 bleibt getrennt, obwohl deren Einzel-CI auf ihren finalen Commits erfolgreich war.
- **NÄCHSTER SCHRITT:** Finalen CI-Status auf dem PR-Head prüfen und bei Fehlern nur den isolierten Branch korrigieren; Main-/Mergeability- und Dokumentations-Integrationsprüfung vor Merge durch Koordination.


## 2026-11-09 – SRD-Zauberrettungswurf-SG an bestehende Zauberklassen gebunden

- **Basis-`main`:** `1cb332437624b9440cf21d338da45aa680578d53`. 54 offene PRs samt geänderten Fachdateien vor Beginn geprüft, keine Überschneidung.
- **Branch:** `feat/chat-a/spell-save-dc-class-identity-20261109`, **PR:** [#653](https://github.com/ManuEtt/Dnd/pull/653), **Fachcommit:** `803d3545e809660449713dbd362a2f0c0c0f454c`.
- **IMPLEMENTIERT:** Der ältere Fähigkeitseinstieg `SrdSpellSavingThrowRules.spellSaveDc` prüft nun, ob das übergebene Attribut zu einer eigenen bestätigten Zauberklasse gehört, und delegiert die Zahl an `statsForClass`. Die Klasse des konkreten Zaubers muss der Aufrufer selbst belegen. Kein weiterer Zauberspruch, kein neuer Klassenbonus und kein Würfelwurf.
- **GEÄNDERTE FACHDATEIEN:** `app/lib/domain/srd_spell_saving_throw_rules.dart` und neu `app/test/srd_spell_save_dc_class_identity_test.dart` mit positiven/negativen Klassen-, Mehrklassen-, Attribut-, Bestätigungs- und Immutabilitätsfällen. Dazu nur diese Checkpoint-/README-Nachträge.
- **GETESTET:** Quell-/PR-Dateiabgleich; zunächst keine lokal ausführbaren Dart-/Flutter-Tests. [CI #42560123322](https://github.com/ManuEtt/Dnd/actions/runs/42560123322) auf dem ersten Fachcommit gestartet, Ergebnis zum Zeitpunkt dieses Abschnitts offen.
- **NICHT GETESTET/BLOCKIERT:** Finale CI auf dem letzten Dokumentationscommit, Flutter-Analyse/Tests und Android-APKs bis zum Beleg; physischer Android-Gerätetest und produktive Signierung bleiben aus.
- **KOMPATIBILITÄT:** Bestehende Methodensignatur unverändert, strengere Ablehnung ungültiger Eingaben; keine Migration, keine JSON-/SQLite-/Version-/UI-/Storyänderung.
- **NÄCHSTER SCHRITT:** Dart-Format/Analyzer und den gesamten sechsfachen CI-Workflow auf dem End-HEAD verifizieren, konkrete Fehler im eigenen Branch beheben und erst danach Main-/Integrationsreview durch zuständige Koordination.




## 2026-11-09 – Eindeutige NPC-Notizbelege in kompakter Wiederaufnahme (PR #654)

- **Ausgangs-main:** `1cb332437624b9440cf21d338da45aa680578d53`. **Branch:** `fix/chat-b/npc-excerpt-unique-note-ids-20261109`. **PR:** [#654](https://github.com/ManuEtt/Dnd/pull/654) (Draft).
- **Fachcommit:** `cecfb1f6cd5400aa06447767737f3e039833c45b`; **Testcommit:** `36efbc691636c3ba6f673334ea0a56ba7b88daa7`. Späterer Dokumentationskopf ist über den PR-Branch nachzuweisen.
- **Ausgangsproblem:** Die bestätigte NPC-Kurzfassung übernahm auch NPC-Notizen mit mehrfach vorhandenen oder unsicheren IDs aus nicht validierten In-Memory-/Legacy-Snapshots als scheinbar bestätigte Erzählhistorie.
- **IMPLEMENTIERT:** Globale Eindeutigkeitsprüfung von Notiz-IDs für den schreibgeschützten Rückblick, sichere 1–64-ASCII-ID, deterministische Zeit-/Speicherreihenfolge und Nachfüllen sichtbarer Notizen nach entfernten Leertexten. NPC-Identität wird weiterhin vom bewährten Lesemodul geprüft. Keine freie KI-Erzählung als Beleg.
- **Tests neu:** Fünf positive/negative Regressionen in `app/test/confirmed_npc_continuity_excerpt_note_id_test.dart`: doppelte IDs innerhalb/über NPCs, unsichere Unicode-/Leerzeichen-IDs, leerer Text, gleicher Zeitstempel, keinerlei geeignete Notizen und gültiger JSON-/SQLite-Neustart samt unveränderten Heldendaten.
- **GETESTET:** GitHub-Main-/PR-Bestandsaufnahme; 54 offene PRs einschließlich Fachdateilisten auf Konflikte überprüft; keine Überschneidung der Fachdateien. Code/Testdatei auf eigenem Branch versioniert.
- **NICHT GETESTET:** Flutter/Dart lokal nicht verfügbar; GitHub Actions [#42560154778](https://github.com/ManuEtt/Dnd/actions/runs/42560154778) auf Fach-/Test-HEAD gestartet, noch ohne Abschlussnachweis bei diesem Nachtrag. Keine Geräte-/Provider-/Signierungsabnahme.
- **Kompatibilität:** Nur Präsentationsprojektion, schreibfrei; SQLite/JSON, Hero, Regeln, Quests, Ereignisse und App-Version unverändert. Keine Migration.
- **Koordination:** README und zentraler Checkpoint nur am Ende ergänzt; parallele andere PRs besitzen eigene Anhänge und müssen additiv durch Integration konsolidiert werden, kein automatischer Merge.
- **Nächster Schritt:** Vollständige PR-CI des finalen Heads kontrollieren, bei Format-/Testfehlern im eigenen Branch korrigieren und erst danach Integrationsreview; als nächstes fachlich unabhängiges Paket weitere Kontext-Limit-/Identitätschecks bei gespeicherten Ortsrückblicken nach frischer PR-Prüfung.

## 2026-11-09 – Präzisierung zur NPC-Kurzfassung und CI von PR #654

- Der Fachfehler betrifft zusätzlich die Reihenfolge **Text bereinigen vor Anzeigelimit**. Auch nach über 20 unsichtbaren/neuer als die gültige alte Notiz gespeicherten Einträgen muss die bestätigte Erinnerung erreichbar bleiben. Der sechste neue Test prüft 24 solche Einträge und unverändertes Kampagnen-JSON.
- Offener PR #615 behandelt die allgemeine Reader-ID-Prüfung, nicht die neue Kurzfassungs-Lücke. Beide Fachdateien bleiben getrennt.
- [PR-CI #42560261362](https://github.com/ManuEtt/Dnd/actions/runs/42560261362): Struktur/Python/Backend bestanden, Dart-Format beanstandete beide neuen Dateien, Flutter-/Android-Pfade darum nicht geprüft. Exakte Formatter-Ausgabe per temporärem Diagnose-Workflow [#42560601010](https://github.com/ManuEtt/Dnd/actions/runs/42560601010) ermittelt und in Commits `3b856557661caac458fcda25e5e49b57f45ac102` und `d716d6a2ba934a04bdb6017fc1745d67858aaa2a` übernommen. Diagnose-Workflow mit Commit `9bbefd9e9d9be754bbb65ad5a5770943af902399` wieder entfernt.
- Alle sechs neuen Flutter-Fälle und die vollständige Android-/Release-CI müssen noch am abschließenden PR-Head überprüft werden. Keine Migration und kein Main-Merge.


## 2026-11-09 – Attributgrenzen vor automatischem Rettungswurffehlschlag validieren

- **Main-Basis:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`, 53 offene PRs mit Dateiabgleich konfliktfrei geprüft.
- **Fachbranch:** `feat/chat-a/automatic-save-ability-bounds-20261109`, **Fachcommit:** `7054a7704af1a0c6144d929980cca05a3cf285ed`, **PR:** [#656](https://github.com/ManuEtt/Dnd/pull/656).
- **IMPLEMENTIERT:** `SrdManualSavingThrowRules.prepare` validiert vor dem zustandsbedingten `null`-Ergebnis nicht nur ein vorhandenes Attribut, sondern den SRD-konformen Wertbereich 1–30. Ungültige -1/0/31 => `FormatException`; fehlende Attributbestätigung und der vorhandene Klassen-Profilguard behalten ihre Semantik.
- **GEÄNDERT:** `app/lib/domain/srd_manual_saving_throw_rules.dart`, neu `app/test/srd_manual_saving_throw_ability_bounds_test.dart`; außerdem nur diese drei append-only Checkpoint-/README-Nachträge. Vier Zustände × zwei automatische STR/DEX-Fehlschläge mit gültigen und ungültigen Zahlen, zusätzliche reguläre/Legacy-/Null-/Unveränderlichkeitstests.
- **GETESTET:** PR-Dateipfade und Codebasis geprüft; [Actions #42594880639](https://github.com/ManuEtt/Dnd/actions/runs/42594880639) für ersten Fachcommit gestartet, finale Tests auf End-HEAD bei diesem Nachtrag ausstehend.
- **NICHT GETESTET / BLOCKIERT:** Kein lokales Dart-/Flutter-SDK oder nutzbarer Checkout; vollständige Flutter-Suite, Android-Debug-/ABI-APKs und Release auf dem Endcommit müssen CI-Status noch belegen. Realgerät, Signatur und Integration gesondert offen.
- **MIGRATION:** Keine neuen Speicherfelder, JSON-/SQLite-Änderungen oder Versionserhöhung. Bestehende Klassen- und Auto-Failure-Fachregeln sowie Datenhistorie bleiben erhalten.
- **NÄCHSTER SCHRITT:** Strengen Formatcheck, Analyse und gesamte CI auf dem letzten Commit prüfen; erkannte Fehler im eigenen Branch korrigieren. Danach Integrationsreview ohne ungeprüften Merge.




## 2026-11-09 – Revisionssichere ausdrücklich ausgewählte Orts-Wiederaufnahme (#658)

- **Ausgangs-main:** `b2e1a021067cec39b7c85bdad11aa98477cac14e` (Merge #655). **Branch:** `fix/chat-b/place-resume-full-id-match-20261109`; **PR:** [#658](https://github.com/ManuEtt/Dnd/pull/658) (Draft).
- **Ausgangsproblem:** Der allgemeine bestätigte Ortsrückblick listet höchstens vier Orte. Eine konkrete, ältere Orts-ID außerhalb dieses Limits ließ sich über dieselbe revisionsgebundene, schreibfreie Projektion nicht unabhängig wieder aufnehmen. Gleichnamige Orte dürfen keine automatisch geratenen Identitäten erzeugen.
- **IMPLEMENTIERT:** `ConfirmedPlaceResumeSelector.readSelected` übernimmt genau eine vom Spieler gewählte, eindeutig gespeicherte sichere 1–64-ASCII-Orts-ID. Namen/Beschreibungen einzeilig/limitiert; leerer Name, Dubletten, fremde und veraltete Ortsdaten werden abgewiesen. Bestehender vollständiger Quellenstempel prüft auch verdeckte gleichrevisionsgebundene Änderungen. Allgemeine `read`-Auswahl verwendet expliziten Vollmatch ihrer Orts-IDs.
- **Betroffene Dateien:** `app/lib/story/confirmed_place_resume_selection.dart`, `app/test/confirmed_place_resume_terminal_id_test.dart` (neu: fünf positive/negative Regressionen) plus rein additive README-/Checkpoint-Nachträge.
- **Akzeptanztests:** sichere/unzulässige IDs einschließlich abschließender Zeilentrenner, 64-Zeichen-Limit, Nachrücken bei begrenzter Übersicht, fünfter/sechster gleichnamiger Ort explizit auswählbar, fehlende/duplizierte/unanzeigbare Identität, Revision und gleichrevisionsgebundene Rohdatenänderung, unveränderte Heldenwerte sowie JSON-/SQLite-Neustart.
- **GETESTET:** aktueller GitHub-Main-/Quellstand und alle offenen PR-Fachpfade vor Branch-Anlage geprüft; keine Überschneidung der beiden Fach-/Testdateien. Flutter-/Dart-SDK in ausführender Umgebung nicht installiert, keine bestandenen Fluttertests behauptet.
- **NICHT GETESTET/BLOCKIERT:** GitHub-CI auf finalem Branch-HEAD, Backend-/Flutter-/APK- und Alpha-Release-Ergebnisse dieser Änderung, reales Android/TalkBack/Upgrade, produktiver KI-Dienst und Signierung. Bei CI-Fehlern eigenen Branch korrigieren.
- **Kompatibilität:** Nur bestätigte schreibgeschützte Story-Projektion; keine Mutation von Hero, Kampf-/Regelzustand, Quest/Inventar, Speicher-Events, SQLite/JSON oder App-/Build-Version, keine Migration.
- **Koordination:** Dokumentations-Nachträge anderer offener PRs vor Merge verlustfrei additiv vereinigen. Nicht automatisch mergen.
- **Nächster Schritt:** Finalen Actions-Lauf für PR #658 auf identischer SHA prüfen und bei Bedarf Format-/Laufzeitfehler im eigenen Branch reparieren; danach geprüfte Story-Änderung zur koordinierten Integration bereitstellen.



### 09.11.2026 – Heilzauber-Dialog aktualisiert Charakter- und Ressourcenangebot live

Der geöffnete `HealingSpellDialog` verwirft nun bei einem neuen Charakter-Snapshot seine bisherigen Zauber-/Klassen-/Platzangebote und sämtliche Komponentenbestätigungen. Versionsgebundene Schlüssel initialisieren auch die Dropdown-Formularfelder neu, deren `initialValue` sonst nach einem Widget-Update veraltet bliebe.

Zwei Widget-Regressionstests decken geänderte vorbereitete Zauber und Ressourcen sowie das vollständige Entfernen des Angebots bei fehlender Vorbereitung ab. Branch `feat/chat-c/healing-spell-live-hero-refresh-20261109`; UI-Commit `1e20a8f639ceecece9d39c513405e2f043bd1cde`, Testcommit `852f4fa329a7a092495072e930da7bd235ba6b78`. GitHub-CI nach PR-Erstellung ausstehend; lokale Flutter-/Dart-Ausführung in dieser Umgebung nicht verfügbar. Keine Regel-, Speicher-, JSON-/SQLite-, Spielstands- oder Versionsänderung; keine Geräteabnahme.


## 2026-11-09 – Live-Snapshot-Wechsel im Heilzauberdialog
- **Ausgangslage:** `HealingSpellDialog` initialisierte vorbereitete Heilzauber, Klassen, Zauberplätze und Komponentenbestätigungen ausschließlich in `initState`. Bei einem neuen `HeroCharacter` im bereits geöffneten Dialog konnten Auswahlfelder und Bestätigungen zum vorherigen Charakter gehören.
- **Änderung:** Gemeinsame Initialisierung in `_initializeForHero`; `didUpdateWidget` lädt bei Austausch der Hero-Instanz alle abhängigen Werte neu und löscht Bestätigungen/Fehler. Eine an `ObjectKey(widget.hero)` gebundene Auswahl-Unterstruktur erneuert auch die Dropdown-Initialwerte.
- **Regressionstest:** Neuer Widget-Test wechselt mit offenem Dialog von zwei Heilzaubern und aktiven Bestätigungen auf einen Charakter mit nur „Heilendes Wort“ und ohne freie Plätze. Erwartet werden die neue Zauberauswahl, zurückgesetzte Komponenten, keine veraltete Platzwahl und deaktivierte Bestätigung.
- **Branch:** `feat/chat-c/healing-spell-live-hero-refresh-20261109-v2`. **CI/Build/PR:** zum Dokumentationszeitpunkt noch ausstehend; kein lokaler Flutter-/Dart-SDK-Nachweis. Kein Geräte-/TalkBack-Test.
- **Grenzen:** Keine Änderung der Heilungsregeln, Ressourcenbuchung, persistierten Daten oder App-Version. Änderungen am Heldensnapshot werden anhand der Objektidentität erkannt; in-place Mutation eines unveränderlichen Modells ist nicht vorgesehen.
- **Nächster Schritt:** Vollständige GitHub-Actions-CI am finalen PR-Head prüfen und eventuelle Format-/Testfehler korrigieren; danach Mergefähigkeit erneut kontrollieren.



## 2026-11-09 – Live-Snapshot-Wechsel im Heilzauberdialog
- **Ausgangslage:** `HealingSpellDialog` initialisierte vorbereitete Heilzauber, Klassen, Zauberplätze und Komponentenbestätigungen ausschließlich in `initState`. Bei einem neuen `HeroCharacter` im bereits geöffneten Dialog konnten Auswahlfelder und Bestätigungen zum vorherigen Charakter gehören.
- **Änderung:** Die bereits parallel in `main` integrierte Initialisierung `_loadOffer` wird von `didUpdateWidget` bei Austausch der Hero-Instanz erneut ausgeführt und löscht Bestätigungen/Fehler. `_offerVersion` erneuert die Schlüssel der drei Dropdowns, damit ihre alten Initialwerte nicht fortbestehen.
- **Regressionstest:** Neuer Widget-Test wechselt mit offenem Dialog zu einem Charakter mit nur „Heilendes Wort“ und vollständig verbrauchten Plätzen; er prüft neue Zauberauswahl, zurückgesetzte Komponenten und deaktivierte Bestätigung.
- **Branch:** `feat/chat-c/healing-spell-live-hero-refresh-20261109-final`. **CI/Build/PR:** zum Dokumentationszeitpunkt ausstehend; kein lokaler Flutter-/Dart-SDK-Nachweis. Kein Geräte-/TalkBack-Test.
- **Grenzen:** Keine Änderung der Heilungsregeln, Ressourcenbuchung, persistierten Daten oder App-Version. Snapshot-Austausch wird anhand der Objektidentität erkannt; in-place Mutation eines unveränderlichen Modells ist nicht vorgesehen.
- **Nächster Schritt:** Vollständige GitHub-Actions-CI am finalen PR-Head prüfen und eventuelle Format-/Testfehler korrigieren; danach Mergefähigkeit erneut kontrollieren.




### 2026-11-09 – Verneinte Rabenwacht-Rückreisen nicht als Reisebefehl behandeln

- **Arbeitsbereich:** Story/Kampagnenlogik, eng begrenzte Korrektur an der schreibgeschützten Erkennung bereits besuchter Orte.
- **Basis-main:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`. **Branch:** `fix/chat-b/rabenwacht-negated-travel-20261109`.
- **Problem:** `RabenwachtStoryModule._revisit` suchte nach Reiseverben und Ortsnamen, ignorierte aber eine ausdrückliche Verneinung. So konnte „Ich gehe nicht zurück zur Mühle“ trotz gegenteiliger Absicht eine gespeicherte Ortsrückreise auslösen.
- **Implementiert:** Sobald ein bekannter Zielort und eine Verneinung in derselben Eingabe erkannt werden, bleibt die Kampagne unverändert; der Spieler erhält eine Bitte um eindeutige Neuformulierung. Keine Ortswechsel- oder Questlogik außerhalb dieses Schutzes geändert.
- **Regressionen:** drei neue Fälle für verneinte Rückreise, weiterhin erlaubte positive Rückreise und verneinte Ortsnennung ohne Reisebefehl. Zusätzlich werden Etappe, Ortsfakt und Heldenzustand geprüft.
- **Geänderte Fach-/Testdateien:** `app/lib/story/rabenwacht_campaign.dart`, `app/test/rabenwacht_negated_revisit_test.dart`. README und beide Checkpoints ausschließlich am Ende ergänzt.
- **Kompatibilität:** keine Migration; keine Änderung an SQLite/JSON, Version, Würfen, XP, HP, Ressourcen, Quests oder KI-/Backend-Vertrag.
- **Parallelität:** aktuelle 53 offenen PRs und deren Fachpfade geprüft. Keine Überschneidung mit diesen beiden Fach-/Testpfaden. Insbesondere die aktuellen Story-PRs #654/#658 sowie die Rabenwacht-Fortsetzungs-PRs ändern andere Dateien. Gemeinsame Dokumentationspfade bleiben append-only.
- **GETESTET:** Quell-/Teständerung versioniert; PR-CI wird nach Veröffentlichung abgenommen. **NICHT GETESTET:** lokale Flutter/Dart-Ausführung (SDK nicht verfügbar), Android-Gerät, vollständige CI auf finalem HEAD.
- **BLOCKIERT:** Freigabe/Integration bis vollständige grüne GitHub-CI und Review. Kein Merge.
- **Nächster Schritt:** CI auf dem endgültigen PR-HEAD auswerten; Format-/Testfehler auf demselben Branch beheben und anschließend Chat D zur Integration übergeben.




## 09.11.2026 – Magic-Missile-Zielverteilung an vollständige Katalogidentität binden

- **Bereich:** Regelwerk A. **Ausgangs-main:** `f848cedef7787e2e89df7b63d93d04dfb06ed8ed`. **Branch:** `feat/chat-a/magic-missile-catalog-identity-20261109`.
- **Ausgangsproblem:** `SrdMagicMissileMultiTargetRules.prepare` validierte Name, Grad, Wirkzeit, Reichweite, Komponenten, Flags und eine ungeordnete Klassenmenge. Der öffentliche Konstruktor von `SrdSpellDefinition` erlaubte jedoch eine gefälschte ID, Schule oder vertauschte Klassenreihenfolge, ohne dass die reine Zielverteilung dies erkannte.
- **IMPLEMENTIERT:** Exakte Prüfung der vollständigen SRD-Identität: `spell-magic-missile`, `Magic Missile`, Grad 1, Schule Evocation, Klassen exakt `[Sorcerer, Wizard]` in Katalogreihenfolge, Action, 120 feet, V/S, Instantaneous und alle fünf Komponenten-/Wirkungsflags. Bestehende Ziel-, Sicht-, Reichweiten-, Deckungs- und gleichzeitige Geschosszuordnung bleiben bestehen.
- **Geänderte Laufzeit-/Testdateien:** `app/lib/domain/srd_magic_missile_multi_target_rules.dart`, `app/test/srd_magic_missile_multi_target_rules_test.dart`. Neue Negativtests für falsche IDs, falsche Schule, vertauschte Klassen und doppelte Klassen; positiver Katalogfall.
- **Dokumentation:** README-Nachtrag am absoluten Dateiende; dieser zentrale Checkpoint und `docs/parallel/CHAT_A_CHECKPOINT.md` additiv.
- **Commits:** Fachcommit `0731f671d89cbbad603e83951a4e9f00b699f761`; Testcommit `b2e5a923ae91aa470da907ea0f381df1c61ad08f`; README-Commit `04aedc9a009b11e6382eb22c1563377b48ceb93f`. PR ist noch nicht erstellt.
- **GETESTET:** Quellcode, Katalogeintrag und bestehende Teststruktur gelesen; Regressionen ergänzt. Keine lokalen Dart-/Flutter-Tests ausgeführt.
- **NICHT GETESTET:** Dart-Format, Flutter-Analyse, betroffene Magic-Missile-Tests, vollständige Flutter-Suite, Python-/Backend-Gates, Debug-/ABI-APK, native Android-Tests und finale GitHub-CI auf dem endgültigen PR-HEAD.
- **Kompatibilität/Migration:** Reine Vorprüfung ohne Spell-Cast, Würfel, Schaden, Slotverbrauch oder Kampagnenänderung. JSON, SQLite, Events, UI, Version und bestehende Spielstände unverändert; keine Migration.
- **Quelle/Coverage:** Wizards of the Coast LLC, SRD 5.2.1, *Magic Missile*, S. 146, CC BY 4.0. Keine globale SRD-Abdeckung oder vollständige Zauberwirkung behauptet.
- **NÄCHSTER SCHRITT:** PR erstellen, finale CI auf exakt dem PR-HEAD abwarten und jeden Format-/Testfehler im selben Branch korrigieren.


## 09.11.2026 – PR-Erstellung für Magic-Missile-Katalogidentität

- **PR:** [#665](https://github.com/ManuEtt/Dnd/pull/665), Draft gegen `main`.
- **Branch:** `feat/chat-a/magic-missile-catalog-identity-20261109`; **aktueller HEAD vor diesem Dokumentationsnachtrag:** `d3456a3a9cf5362531cba4d593a7b6272c694713`.
- **Status:** PR ist erstellt. Die Actions-Prüfung des Code-/Teststands wurde angestoßen; die finale CI auf dem abschließenden Dokumentations-HEAD ist noch ausstehend. Frühere/laufende Läufe auf Vorgängercommits gelten nicht als Abnahme.
- **Nächster Schritt:** Nach diesem append-only Nachtrag den neuen Workflow abwarten und ausschließlich den finalen PR-HEAD als getestet dokumentieren.




## 2026-11-09 – Android-SAF-Backupziele gegen Überschreiben und Fehlerlöschung absichern

- **Main-Basis:** `f848cedef7787e2e89df7b63d93d04dfb06ed8ed`.
- **Branch:** `fix/chat-d/android-backup-existing-target-20261109`.
- **Problem:** `ACTION_CREATE_DOCUMENT` kann laut Android-API-Referenz auch ein bestehendes Dokument liefern. Die Bridge öffnete den URI truncierend und löschte ihn bei Schreibfehlern/Abbruch.
- **Implementiert:** `OpenableColumns.SIZE` vor dem Öffnen prüfen; ausschließlich bestätigte 0-Byte-Ziele akzeptieren. Unbekannte/nichtleere Ziele fail-closed ablehnen. Fehler- und Abbruchpfade löschen den zurückgegebenen URI nicht mehr; mögliche unvollständige neue Datei wird transparent gemeldet.
- **Regressionen:** Kotlin-Test für 0, null, negative und positive Größen. Bestehende Native-Backup-I/O-Tests unverändert.
- **Nicht getestet:** Finaler GitHub-Actions-Lauf, tatsächliche SAF-Provider auf Geräten, racefreier Schutz vor externen Änderungen zwischen Metadatenabfrage und Öffnen.
- **Migration:** Keine; JSON-Format, SQLite, Spielstände und App-Version unverändert.
- **Nächster Schritt:** PR-CI vollständig abnehmen und Android-Provider-Verhalten auf echtem Gerät prüfen.




### 2026-11-09 – Verneinte Rabenwacht-Rückreisen nicht als Reisebefehl behandeln

- **Arbeitsbereich:** Story/Kampagnenlogik, eng begrenzte Korrektur an der Erkennung bereits besuchter Orte.
- **Basis-main:** `f848cedef7787e2e89df7b63d93d04dfb06ed8ed`. **Branch:** `fix/chat-b/rabenwacht-negated-travel-main-sync-20261109`.
- **Problem:** `RabenwachtStoryModule._revisit` suchte nach Reiseverben und Ortsnamen, ignorierte aber eine ausdrückliche Verneinung. So konnte „Ich gehe nicht zurück zur Mühle“ trotz gegenteiliger Absicht eine gespeicherte Ortsrückreise auslösen.
- **Implementiert:** Sobald ein bekanntes Ziel und eine Verneinung in derselben Eingabe erkannt werden, bleibt die Kampagne unverändert; der Spieler erhält eine Bitte um eindeutige Neuformulierung. Positiv formulierte Rückreisen bleiben erhalten.
- **Regressionen:** drei neue Fälle für verneinte Rückreise, weiterhin erlaubte positive Rückreise und verneinte Ortsnennung ohne Reisebefehl. Etappe, Ortsfakt, Szene und Heldenzustand werden geprüft.
- **Geänderte Fach-/Testdateien:** `app/lib/story/rabenwacht_campaign.dart`, `app/test/rabenwacht_negated_revisit_test.dart`. README und beide Checkpoints ausschließlich am Ende ergänzt.
- **Kompatibilität:** keine Migration; keine Änderung an SQLite/JSON, Version, Würfen, XP, HP, Ressourcen, Quests oder KI-/Backend-Vertrag.
- **Parallelität:** Der ursprüngliche Branch wurde wegen 27 zwischenzeitlicher main-Commits nicht weitergeführt. Die drei gemeinsamen Dokumentationsdateien wurden auf dem aktuellen main neu aufgebaut; der Fachpfad war in diesen main-Commits unverändert.
- **GETESTET:** Änderungen auf aktuellem main neu angewendet und versioniert. **NICHT GETESTET:** lokaler Flutter/Dart-Lauf, vollständige GitHub-CI auf finalem HEAD, Android-Gerät.
- **BLOCKIERT:** Freigabe bis vollständige grüne CI und Review. Kein Merge.




## 2026-11-09 – Klassenprofil vor Stufenaufstieg vollständig validieren

- Branch: fix/chat-a/level-up-class-profile-validation-20261109b2e; Basis-main: f848cedef7787e2e89df7b63d93d04dfb06ed8ed; PR: https://github.com/ManuEtt/Dnd/pull/661.
- Problem: Der Stufenaufstieg prüfte die ausgewählte Klasse, konnte aber inkonsistente vorhandene Zweitklassenprofile nicht durchgängig ablehnen.
- Lösung: Vollständige SRD-Klassenidentität und Klassenstufenverteilung vor Ableitung der nächsten Klassenstufe prüfen. Unbekannte/identische Zweitklassen, verwaiste oder fehlende Zweitklassenstufen und unzulässige Stufensplits werden fail-closed abgewiesen.
- Tests: Neue negative Regressionen für sechs ungültige Profilformen, jeweils mit Auswahl beider Klassen; bestehende positive Einzel-/Mehrklassen- und Capstone-Tests bleiben aktiv. Frühere CI-Läufe scheiterten an Dart-Formatierung; der formatterkorrigierte PR-Head benötigt noch einen vollständigen CI-Nachweis.
- Kompatibilität: Keine Modell-, JSON-, SQLite-, API- oder Spielstandänderung. Historische Daten bleiben lesbar; nur die ungültige Stufenaufstiegsaktion wird blockiert.


## 2026-11-09 – Dart-Formatkorrektur für Klassenprofilvalidierung

- **Auslöser:** GitHub Actions [#42700994265](https://github.com/ManuEtt/Dnd/actions/runs/42700994265) bestand Struktur-/SRD-Prüfungen sowie Backend-Typprüfung, Build und Tests; Dart-Formatierung meldete ausschließlich `app/lib/domain/srd_class_level_up.dart` als verändert. Flutter-Analyse, Flutter-Tests und Android-Build wurden deshalb übersprungen.
- **Korrektur:** Die verschachtelte ternäre Klassenprofilbedingung wurde durch explizite Guards für ungültige Hauptklasse/Gesamtstufe, ungültige Zweitklasse/Stufensplit und verwaiste Zweitklassenstufen ersetzt. Commit `46d702606c92cd39061460a786cc115ceb5a5e5e` auf Branch `fix/chat-a/level-up-class-profile-validation-20261109b2e`, PR [#661](https://github.com/ManuEtt/Dnd/pull/661).
- **Nicht getestet:** Der neue Commit hat noch keinen vollständigen CI-Nachweis; lokale Dart-/Flutter-SDKs stehen nicht zur Verfügung. Der alte fehlgeschlagene Lauf ist kein Testnachweis für den neuen Commit.
- **Kompatibilität:** Keine Modell-, JSON-, SQLite-, API-, UI-, Story- oder Spielstandänderung; keine Migration.
- **Nächster Schritt:** CI auf dem finalen PR-Head abwarten und Formatter, Flutter-Analyse, Regressionstests sowie Android-Build vollständig verifizieren.


## 2026-11-10 – Offizielle Dart-Formatkorrektur der Klassenaufstiegsprüfung

- **Auslöser:** Auf PR-Head `e68652bca23dfcfdac5adae365daabbb85346d8e` meldete [CI #42702739265](https://github.com/ManuEtt/Dnd/actions/runs/42702739265) ausschließlich `app/lib/domain/srd_class_level_up.dart` als nicht formatterkonform; 667 Dartdateien geprüft, eine Datei verändert. Flutter-Analyse, Tests und Android-Build wurden dadurch übersprungen.
- **Korrektur:** Der offizielle Flutter-/Dart-Formatter 3.35.7 formatierte genau diese Datei. Die einmalige Formatter-Ausführung war in [Workflow #42780777239](https://github.com/ManuEtt/Dnd/actions/runs/42780777239) erfolgreich. Formatcommit `db3e2213a39d723761ca1e9d869ff75a836ecd99`; die temporäre Formatter-Workflowdatei wurde im selben Commit wieder entfernt.
- **Zwischenlauf:** [CI #42780784186](https://github.com/ManuEtt/Dnd/actions/runs/42780784186) lief auf dem kurzlebigen Commit mit temporärer Workflowdatei und scheiterte in `test_every_active_workflow_uses_supported_runtime_majors`, weil der Test nur die explizit freigegebenen Workflowdateien zulässt. Dieser temporäre Pfad ist nicht im aktuellen Tree enthalten und kein Produktcodefehler.
- **Finaler Stand:** Nachtrag in README und Checkpoints; vollständige CI muss auf dem danach entstandenen finalen PR-Head neu abgenommen werden. Kein erfolgreicher Flutter-/APK-Nachweis vorweggenommen.
- **Kompatibilität:** Keine Modell-, JSON-, SQLite-, API-, UI-, Story-, Spielstand- oder Versionsänderung; keine Migration.




## 2026-11-10 – Story-/Regelgrenzen: Symlink-Vorfahren

- Ausgangs-main: `73f377ece91cb14a5074ddba16fbbc57b153026e`; Branch: `fix/chat-d/boundary-parent-symlink-20261110`.
- Änderung: `scripts/check_domain_boundaries.py` prüft `app/`, `app/lib/` und beide Modulverzeichnisse auf symbolische Links vor dem rekursiven Scan.
- Tests: `scripts/tests/test_domain_boundaries.py` deckt beide Eltern-Symlinkvarianten und das Verbot externer Dart-Lesezugriffe ab.
- Teststand: GitHub-CI des finalen Branches noch nicht abgenommen; bestehende Main-CI erfolgreich. Kein Geräte- oder Migrationslauf; keine Datenformatänderung.




### 2026-11-10 – Rabenwacht: verneinte Rückreisen, erneuter main-Abgleich

- Basis-main: `73f377ece91cb14a5074ddba16fbbc57b153026e`; Branch `fix/chat-b/rabenwacht-negated-revisit-main-20261110`.
- Nach dem erfolgreichen vollständigen CI-Lauf #42701756432 (6/6 Jobs) auf dem älteren Branch von PR #666 war dieser aufgrund neuer main-Commits nicht mehr mergebar. Die Fachänderung und drei Regressionstests wurden deshalb auf einem neuen Branch vom aktuellen main konfliktarm neu erstellt.
- Verneinte Rückreise verändert Etappe, Szene, Ort und Heldenzustand nicht; positive Rückreise bleibt möglich. Betroffen: `app/lib/story/rabenwacht_campaign.dart`, `app/test/rabenwacht_negated_revisit_test.dart` sowie append-only-Dokumentation.
- CI des neuen Branches: noch ausstehend; ältere erfolgreiche CI gilt nicht als Abnahme des neuen HEAD. Keine SQLite-/JSON-/Regeländerung, keine Migration. Nächster Schritt: PR öffnen, CI auswerten, Chat D zur Integration informieren.



## 2026-11-10 – Feuerball-Flächenvorschau mit 48-dp-Feldern und gemeinsamem Dialog-Scrollen

- **Quelle:** [Draft-PR #673](https://github.com/ManuEtt/Dnd/pull/673), Branch `feat/chat-c/fireball-grid-accessibility-20261110`, Basis-main `73f377ece91cb14a5074ddba16fbbc57b153026e`.
- **Ausgangsproblem:** 26-dp-Touchziele im Kartenraster und verschachteltes vertikales Scrollen erschweren den Dialog bei 320/360 dp, 200 % Schrift und 220 dp simuliertem Android-IME.
- **Änderung:** Nur `app/lib/ui/srd_fireball_grid_preview_dialog.dart`: 48-dp-Kartenzellen, `AlertDialog(scrollable: true)` mit 12-/16-dp-Einzug statt innerem vertikalem Scrollbereich; horizontale Karte bleibt scrollbar; Validation-Error in Live-Region.
- **Regression:** `app/test/srd_fireball_grid_small_screen_test.dart` mit vier positiven/negativen Widgettests für schmale Bildschirme, Zugänglichkeit von Bestätigung/Fehler/Aktionen, 32×32-Karte, ausdrückliche Kartenprüfung und Rücksetzen von Bestätigung und Vorschau.
- **Fach-/Testcommits:** `c9b56edd103f47bdec39feb3174c2dac3f4dff39`, `52158f792b4265bcbeb55a76817e709c122fcb65`; nach Dokumentationscommit finalen PR-HEAD prüfen.
- **Prüfung:** Code- und Testdateien auf GitHub veröffentlicht; bisher keine lokale Flutter-/Dart-/Android-Ausführung mangels SDK und GitHub-DNS. Letzte **main**-CI #42788659259 erfolgreich, **keine** bestätigte PR-CI auf dem neuen HEAD zum Zeitpunkt dieses Eintrags. Keine physische Android-/TalkBack-/IME-Abnahme.
- **Konfliktkoordination:** 58 offene PRs und ihre Dateipfade bei der Planung geprüft, keine Fachdateiüberschneidung. README und zentrale Checkpoint-Datei append-only; parallele Nachträge bei Integration verlustfrei koordinieren und vor Merge neu vergleichen.
- **Kompatibilität:** Keine Änderungen an Regeln, Kampagnen, Persistenz, SQLite/JSON, APIs, Backups, Versionsnummer oder Berechtigungen. Kein Migrationsbedarf. Draft bis finale CI erfolgreich ist.





### 10.11.2026 – Unabhängige Waffenwürfel für Wilder Angreifer

- Entwurfs-PR [#670](https://github.com/ManuEtt/Dnd/pull/670) auf `feat/chat-a/savage-attacker-independent-rolls-20261110` ab Main `73f377ece91cb14a5074ddba16fbbc57b153026e`.
- Recycelte `DiceResult`-Referenzen in normalen/kritischen Würfelpaaren werden abgewiesen; gleiche Augenzahlen aus getrennten Objekten sind erlaubt.
- Tests ergänzt; CI steht noch aus. Keine Migration. Dokumentationsintegration mit parallelen PRs abstimmen.




### 2026-11-10 – Chat B: Regressionstests zur Story-/Regelzustandsgrenze

- Basis `main` `5fa4037450c955f9dd393472239e7b5de1aa7fc3`; Branch `test/chat-b/story-rule-boundary-regression-20261110`.
- Vier deterministische Tests der vorhandenen `StoryRuleBoundary.ensureRuleStateUnchanged` hinzugefügt: positive reine Erzähländerung und identische Kampagne; negative Fakten- und Kampagnenname-Änderung.
- Keine Änderung an Produktionscode, Schema, Controller, Regelwerten oder Persistenz. CI des neuen Branches gesondert prüfen.



### 2026-11-11 – Rabenwacht-Reiseverbprüfung auf aktueller Main-Basis integriert (CI offen)

- Übernahme des eigenständigen Wortgrenzen-Fixes aus PR #684 mit positivem Gegenbeispiel für Kapellenuntersuchung. Quellbranch-HEAD `b9836aecd8507cf0af96685643cc6e28801d988f` als zweiter Commit-Elternknoten erhalten.
- Konfliktfreie Konsolidierung der README ausschließlich am Dateiende; alle früheren Main-Nachträge und Story-Checkpoints bleiben erhalten.
- **Teststand:** Vorgänger-CI #42957164227 bestand 3.353 Flutter-Tests und scheiterte an einem inzwischen korrigierten Regressionstest. Finale CI auf Integrationsstand noch offen; keine Behauptung eines grünen APK-Builds, keine Speicher- oder Schemaänderung.



### 2026-11-11 – Kampfchronik übernimmt nur plausible Zahlen

- **Basis:** `cddaa07e1656e220ed4ee79a7dc0dc6062577b4c`; **Branch:** `feat/chat-c/chronicle-numeric-display-20261111`; **Produkt-/Testcommit:** `50373e4987b2bb25cce9e4427c1c338351acdccc`; **PR:** [#685](https://github.com/ManuEtt/Dnd/pull/685), Draft.
- In `fantasy_combat_chronicle.dart` werden ausschließlich endliche, für das jeweilige Feld passende Zahlen als bestätigt angezeigt/vorgelesen. Ein negativer ganzzahliger Wurf, null Schaden und positive Bruchmeter bleiben zulässig; negative Schäden/Heilungen, gebrochene TP/Würfe und NaN/Infinity werden ausgeblendet.
- Drei neue Widgettestfälle in `fantasy_combat_chronicle_test.dart` (ein Negativfall und 320/360 dp bei 200 % Text) ergänzt. Lokales Flutter/Dart nicht verfügbar: weder Flutter-Tests noch APK, Analyse oder CI als bestanden gewertet; neue PR-Abnahme ausstehend.
- Spielstands-/Regelzustand, Controller, SQLite/JSON und App-Version unverändert. Main hat zwischenzeitlich unabhängige Dokumentations-/Qualitätsänderungen erhalten; bei Integration verlustfrei erhalten. Nächster Schritt: PR-CI auswerten, Format-/Analyse-/Testfehler auf demselben Branch korrigieren; vor Merge mit aktuellem Main und Parallel-PRs vergleichen.

### 2026-11-11 – CI-Abschluss der Kampfchronik-Zahlenvalidierung

- **Abnahme-Code-HEAD:** `bb21090386bde88867789a34e4e577ff11349602`; **PR:** [#685](https://github.com/ManuEtt/Dnd/pull/685), Draft; **Branch:** `feat/chat-c/chronicle-numeric-display-20261111`.
- [Vollständige Android-Alpha-CI #42958511774](https://github.com/ManuEtt/Dnd/actions/runs/42958511774) **erfolgreich**: alle sechs Jobs bestanden; Python-Struktur-/Regelgrenzen-/Coverage-/Unit-Gates und Backend-Typcheck/-Build/-Tests ohne Fehler; 669 Dartdateien ohne Formatabweichung, Flutter-Analyse ohne Befunde, 20 zusätzliche UI-Tests, 3.355 Flutter-Tests und Android-Debug/native Prüfungen erfolgreich. Drei optimierte ABI-APKs und Alpha-/Quellartefakte vorhanden.
- Dies ist ein Nachweis für den angegebenen Code-HEAD; nachfolgende reine README-/Checkpoint-Kommentare führen keinen neuen Testlauf aus. Keine DB-/JSON-Migration, keine Regel-/Story-/Controlleränderung. Praktischer Gerätetest, TalkBack und installierte Upgradeprüfung fehlen weiterhin. Nicht automatisch nach main gemergt.
- **Nächster unabhängiger Schritt:** die Questanzeige in `app/lib/ui/fantasy_adventure_hud.dart` bei langen Titeln und 320/360 dp mit 200 % Schrift, Tastatur und TalkBack prüfen; neue positive/negative Widgettests ohne Regel-/Speicheränderung und vorab PR-Dateikollisionen prüfen.



### 2026-11-11 – Abschließende Rabenwacht-Vermächtniswahl gegen unbeabsichtigte Bestätigung absichern

- **Basis-main:** `e8a4c18026f24d801c33d7c6d8d87e6d7dad0930`; vor PR-Erstellung neueres `main` `436ce018f672933ce6782119a5afaac694bbe888`. **Branch:** `fix/chat-b/epilogue-explicit-legacy-choice-20261111`. **PR:** [#694](https://github.com/ManuEtt/Dnd/pull/694) (Draft). Exakten aktuellen Branch-HEAD/CI im PR prüfen.
- **IMPLEMENTIERT:** Epilog-Dorfvermächtnisse benötigen jetzt eine eigenständige eindeutige Spielerentscheidung; bloße Zitate, Fragen, Alternativenvergleiche oder Negationen dürfen keinen Abschluss auslösen. Neue isolierte Regressionen für alle drei Vermächtnisse, JSON-Wiederaufnahme, Wiederholung und fehlende Voraussetzungen.
- **Geänderte Fachdateien:** `app/lib/story/fourteenth_voice_epilogue.dart`, `app/test/rabenwacht_epilogue_explicit_legacy_choice_test.dart`. Kein Eingriff in Regel-Engine, Controller, Backend oder Speicherschicht.
- **GETESTET:** GitHub-Codezustand, andere offene Story-PRs und ihre Fachdateipfade auf Überschneidungen geprüft. Lokale Toolverfügbarkeit geprüft.
- **NICHT GETESTET:** Dart-/Flutter-Format, Flutter-Tests, Analyse, APK und Geräteabnahme – lokale Flutter-/Dart-SDKs fehlen. CI dieses PRs nicht als erfolgreich bestätigt.
- **BLOCKIERT:** Finale CI-Abnahme und additive Integration der gemeinsamen README-/Checkpoint-Dokumentation durch Chat D.
- **NOCH NICHT IMPLEMENTIERT:** Isolierter Schutz weiterer Epilog-Navigationseingaben und Versammlungs-Intents gegen beiläufige Erwähnungen.
- **Migration:** Keine. Kampagnen-JSON, SQLite-Schema, bestätigter Regelsnapshot, Version `0.8.52+102` und externe Dienste unverändert.
- **Nächster Schritt:** Finale PR-#694-Actions auf neuestem Commit prüfen und gegebenenfalls gezielt reparieren; danach kontrolliertes Review.



### 2026-11-11 – Feuerpfeil: Dialogentwürfe bei aktualisiertem Kampfzustand verwerfen

- **Ausgangs-main:** `436ce018f672933ce6782119a5afaac694bbe888`; Branch: `feat/chat-c/fire-bolt-live-snapshot-20261111`; Code/Test: `dac1c59aca348fa957fe595d7f5615fd41d3835a`.
- **IMPLEMENTIERT:** `FireBoltDialog.didUpdateWidget` verwirft bei Helden- oder Encounter-Instanzwechsel alte Zauberklassen-Wahl, alle zwölf Angriffsvoraussetzungen/Vorteil-/Nachteil-/Liegend-Checkboxen sowie veraltete Fehlermeldungen. Der initiale Klassen-Cache wird neu aufgebaut; eine generationenbasierte `KeyedSubtree` verhindert alte Dropdown-Formzustände. Beim identischen Snapshot bleiben Eingaben bestehen.
- **GETESTET:** Code und aktuelle Regel-/Widgettestverträge geprüft; vier neue Widgettests versioniert für unveränderte Instanz, Klassenwechsel, Gegnerwechsel und nun fehlenden vorbereiteten Zauber. Ausführung noch ausstehend.
- **NICHT GETESTET:** Dart-Formatierung, Flutter-Analyse, vollständige Flutter-Tests, Android-Debug-/ABI-APK-Builds und echte Android-Geräteabnahme/TalkBack/IME.
- **BLOCKIERT:** Lokales Flutter-/Dart-SDK in dieser Sitzung nicht vorhanden; GitHub Actions nach PR-Öffnung als Testinstanz verwenden. Bei Integration die gemeinsamen README-/Checkpoint-Anhänge anderer PRs verlustfrei bewahren.
- **NOCH NICHT IMPLEMENTIERT:** Geräte- und Screenreader-Abnahme; weitere unabhängige Kampfdialog-Regressionen.
- **Kompatibilität:** Keine Änderung an SRD-Engine, Story, Controller, gespeicherten Kampagnen, SQLite/JSON oder Version. Keine Migration.
- **Nächster Schritt:** Finalen GitHub-CI-Lauf prüfen, echte Fehler beheben und den PR erst nach vollständig grünen Jobs zur Review freigeben.



### 2026-11-12 – Gesamtintegration der vorhandenen Entwicklungsbranches

86 Nebenbranches mit erhaltener Quellhistorie auf einem Integrationsbranch zusammengeführt. Konflikte bei Akt VII, Heilzauber-Formularen, Reiseverben, Profilprüfungen und Dokumentation aufgelöst. Lokal 426 Python- und 79 Backendtests, Typecheck, Build, Struktur und Modulgrenzen bestanden. Gemeinsame Flutter-/Android-CI und sichere Branchbereinigung noch offen. Details und Herkunft: [Migrationsbericht](docs/parallel/MIGRATION_20261112.md), Branch `fix/integration/all-branches-20261112`. Keine Änderung der Spielstandformate.

### 2026-11-12 – Story-Kommandos dürfen gespeicherte Revisionen nicht überspringen

- **Basis-main:** `31607a6eb0924970aa4d6d1869ab65352e808787`; **Branch:** `fix/chat-b/story-revision-boundary-20261112`; **PR:** [#700](https://github.com/ManuEtt/Dnd/pull/700) (Draft). Finalen Head nach Dokumentationscommit prüfen.
- **IMPLEMENTIERT:** Die Story-Regelgrenze schützt die monotone Kampagnenrevision: gleiche Revision für eine unverbindliche Erzählersetzung, genau +1 für einen abgeschlossenen Story-Commit. Rücksprünge und übersprungene Revisionen sind fehlerhaft, auch wenn ansonsten nur Storytexte verändert wurden.
- **Fachdateien:** `app/lib/story/story_rule_boundary.dart`, `app/test/story_revision_boundary_test.dart` (5 neue Testgruppen: Positiv/Negativ, Regelunveränderlichkeit, Callback-Integration, JSON-Wiederaufnahme).
- **GETESTET:** Tatsächliche Main-/PR-/Codeprüfung; offene Arbeitspakete auf identische Fachdateipfade geprüft. Vorheriger Story-PR [#694](https://github.com/ManuEtt/Dnd/pull/694) hat vollständige grüne [CI #43047667100](https://github.com/ManuEtt/Dnd/actions/runs/43047667100) auf `dd6e628c`, ist aber noch **nicht in main**. Dieser CI-Nachweis gilt nicht für #700.
- **NICHT GETESTET:** Neue Flutter-/Dart-/Android-Gates lokal mangels SDK; CI für #700 auf finalem Commit ist noch abzuwarten. Kein Realgerät oder produktiver KI-Provider getestet.
- **BLOCKIERT:** Abschließendes CI-Ergebnis und koordinierte Integration des neuen PRs inklusive additiver README-/Checkpoint-Nachträge.
- **NOCH NICHT IMPLEMENTIERT:** Weitergehender Schutz der Ereignishistorie gegen unautorisierte KI-/Story-Modifikationen.
- **Migration:** Keine, Schema-Version 1 und App-Version `0.8.52+102` unverändert; keine Änderungen an bestätigten Helden-/Regel-/Questwerten oder bestehenden Spielständen.
- **Nächster Schritt:** PR #700 auf finalem Head vollständig in GitHub Actions abnehmen; danach konfliktfreies Review vor Merge.

### 2026-11-12 – Bestätigte Story-Ereignisse bleiben bei Commit-Callbacks unverändert

- **Ausgangs-main:** `f028a6f3bce7649bd07b9bb2eeca83214bfff7b8`; **Branch:** `fix/chat-b/story-event-history-append-only-20261112`; **PR:** [#703](https://github.com/ManuEtt/Dnd/pull/703) (Draft). Endgültigen HEAD im PR prüfen.
- **IMPLEMENTIERT:** `StoryCampaignEngine._commitStory` verhindert abgeworfene, umsortierte oder umgeschriebene Journalereignisse und mehrfache Neu-Anhänge. Ein neuer Eintrag muss eine eindeutige ID, die aktuelle Kampagne/Sitzung, die identische Einzelrückmeldung und einen zum resultierenden Kampagnenzustand passenden `stateAfter`-Checkpoint besitzen.
- **Dateien:** `app/lib/story/story_campaign_engine.dart`, `app/test/story_event_history_append_only_test.dart` (5 deterministische Positiv-/Negativgruppen), additive README- und persönliche/zentrale Checkpoints.
- **GETESTET:** Main/Quellcode/Tests und konkurrierende PR-Dateipfade geprüft. Letzter vollständiger positiver CI-Nachweis für den vorherigen Revisionsschutz PR #700: [#43159713255](https://github.com/ManuEtt/Dnd/actions/runs/43159713255), Commit `3a06107f6bdd6149baa55bb4151082a2205cb7ad` (nur Vorarbeit, kein Nachweis für #703). Integration des Revisionsschutzes wird separat unter [#702](https://github.com/ManuEtt/Dnd/pull/702) geprüft.
- **NICHT GETESTET:** Neue Tests und vollständige Flutter-/Backend-/Android-Alpha-CI für #703 auf finalem Branch-HEAD. Lokale SDKs fehlen; kein Realgerät und kein echter externer Erzähler geprüft.
- **BLOCKIERT:** CI-/Review-Abnahme und koordinierte Integration mit dem derzeit laufenden PR #702; gemeinsame README-/Checkpoint-Nachträge beim Merge verlustfrei übernehmen.
- **NOCH NICHT IMPLEMENTIERT:** Erweiterter Schutz unabhängiger unbestätigter KI-/Nachrichtenhistorien; dieses Paket schützt bestätigte Ereignisse im Story-Commit-Pfad.
- **Migration:** Keine; unveränderte JSON-/SQLite-/App-Version `0.8.52+102`, keine bestätigten Regelwerte oder vorhandenen Spielstände verändert, keine Provider-/Kostenänderungen.
- **Nächster Schritt:** CI für finalen Commit #703 komplett auswerten und Fehler beheben; erst bei grüner Gesamt-CI als Review-PR freigeben.

### 2026-11-12 – Bestätigte Dialognachrichten sind bei Story-Commits append-only

- **Basis-main:** `32d1ffac6f022af65550cd02895e9915816e0f34`; **Branch:** `fix/chat-b/story-message-history-append-only-20261112`; **PR:** [#706](https://github.com/ManuEtt/Dnd/pull/706) (Draft), finalen Commit im PR prüfen.
- **IMPLEMENTIERT:** Neue Story-Callback-Nachrichtengrenze in `app/lib/story/story_campaign_engine.dart`: bestätigte Nachrichten werden nicht gelöscht, vertauscht oder umgeschrieben. Eine zusätzliche GM-Nachricht benötigt eine frische ID und den exakten bestätigten Erzähltext. Bestehende Legacy-/Preview-Callbacks mit unverändertem `messages` bleiben möglich.
- **Tests:** Fünf Gruppen in `app/test/story_message_history_append_only_test.dart` (normaler Story-Commit/JSON, negative historische Eingriffe, neue falsche Antwort, Legacy-Preview und unverändert erlaubter unbestätigter KI-Freeturn-Rewrite).
- **GETESTET:** Aktueller main, Checkpoints, Main-/PR-CI, Story-Quellcode und alle derzeit offenen PR-Dateipfade geprüft. Vollständige erfolgreiche Vorgänger-CI: [#43176604693](https://github.com/ManuEtt/Dnd/actions/runs/43176604693) auf `411601b7dcb40d696257cab4af7309d70f60d781`; Main-CI [#43185323211](https://github.com/ManuEtt/Dnd/actions/runs/43185323211) auf `32d1ffac`. Beide sind **keine** Abnahme dieses neuen PRs.
- **NICHT GETESTET:** Neue Flutter-Tests, Dart-Format/Analyse und Android-Debug-/ABI-/Release-Builds auf finalem Branch-HEAD stehen aus; mangels lokalem SDK ausschließlich GitHub-CI-Abnahme möglich.
- **BLOCKIERT:** Finale CI auf PR #706 und Review-/Integrationskoordination. Offene PRs #704 (CI-Modulgrenzentests) und #705 (Hochsprung-Tests) haben keine Überschneidung im Story-Fachcode.
- **NOCH NICHT IMPLEMENTIERT:** Separater Integritätsnachweis für andere KI-/Story-Schreibpfade außerhalb des `_commitStory`-Callbacks.
- **Migration:** Keine; JSON/SQLite, Story-API, SRD-Werte und App-Version `0.8.52+102` bleiben unverändert. Vorhandene bestätigte Daten werden nicht verändert.
- **Nächster Schritt:** Finalen GitHub-CI-Workflow vollständig prüfen und bei Fehlern auf eigenem Branch beheben; erst danach PR zur Review freigeben.


### 2026-11-13 – Paket-Metadaten ohne doppelte JSON-Schlüssel validieren

- **Ausgangs-main:** `184d93c2139b35cfbd4943da201ecef2f7e20dc7`; **Branch:** `fix/chat-d/verify-backend-json-duplicate-keys-20261113`; **PR:** [#736](https://github.com/ManuEtt/Dnd/pull/736) (Draft bis abschließende CI); **Code-Commit:** `c7d0f84f34d8845ab857b6e8609506ee2dd76413`.
- **IMPLEMENTIERT:** Python-Uploadprüfung verwendet `object_pairs_hook` und verweigert doppelte Backend-JSON-Objektschlüssel rekursiv. Die bestehenden begrenzten UTF-8-Lesezugriffe und neutralen Fehlertexte werden erhalten.
- **Tests ergänzt:** Zwei neue Python-Testmethoden mit doppelten Top-Level-, verschachtelten und Unicode-escaped Schlüsseln in beiden Paketdateien sowie gültigen gleichen Schlüsseln in getrennten Objekten.
- **GETESTET:** Aktuellen Main-HEAD, alle offenen PR-Dateipfade, tatsächlichen Uploadprüfer und bestehende Testfälle geprüft; kein Fachdateipfadkonflikt.
- **NICHT GETESTET:** Neue Python-Tests, komplette Backend-/Flutter-/Android-/APK- und Release-CI auf finalem HEAD; kein lokaler Checkout, da github.com hier nicht auflösbar war. Keine reale Geräteabnahme.
- **BLOCKIERT:** Vollständige CI-Abnahme und danach gegebenenfalls koordinierte, verlustfreie Integration mit parallelen Dokumentations-Nachträgen.
- **Migration:** Keine. Spielstand-/SQLite-/JSON-Exportformate und App-Version unverändert.
- **NÄCHSTER SCHRITT:** GitHub-Actions-Lauf von PR #736 am finalen HEAD überprüfen, Fehler im selben Branch beheben und dann PR-Integration koordinieren.

### 2026-11-14 – Wartungsbranch-Löschung mit abschließender Schutz- und HEAD-Prüfung (PR #754)

- **Ausgangs-main:** `e66e895175c72220aa4df56a8cbd3f449f7ccbd5`; **Branch:** `fix/chat-d/branch-retirement-revalidation-20261114`; **Code-/Testcommit:** `38a6d8a9eb440a6dfbc3fa6c13ea946cbe145389`; **PR:** [#754](https://github.com/ManuEtt/Dnd/pull/754), Draft bis finaler CI.
- **Produkt:** Würfelraunen – Der lebendige Spielleiter, `app/pubspec.yaml` unverändert `0.8.52+102`.
- **IMPLEMENTIERT:** Das explizit freigegebene `scripts/retire_merged_branches.py` berücksichtigt bei der zweiten Branch-Abfrage einen inzwischen aktiven Schutzstatus. Vor tatsächlichem DELETE werden nach Main-/Merge-Abgleich der HEAD und Schutzstatus nochmals live aus der Branch-API gelesen. Keine automatische Löschung, keine Änderung der Allowlist oder `--execute`-Bedingung.
- **Dateien:** `scripts/retire_merged_branches.py`, `scripts/tests/test_retire_merged_branches.py`; Dokumentationsnachtrag in `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** GitHub-main-HEAD, 41 andere offene PRs und deren betroffene Fachdateien kontrolliert; aktuelle Branchdateien sowie vorhandene Tests überprüft. Vorheriger vollständiger erfolgreicher Main-Lauf [#43448981760](https://github.com/ManuEtt/Dnd/actions/runs/43448981760) auf `e66e895175c72220aa4df56a8cbd3f449f7ccbd5` ist **kein** Nachweis für #754.
- **NICHT GETESTET:** Vier neue Python-Regressionen (zulässiger Löschlauf; verspätete HEAD-Änderung; neuer Schutz nach erster Abfrage; neuer Schutz nach finalem Vergleich) sind committed, aber nicht lokal ausgeführt: Repository-Checkout wegen GitHub-DNS-Auflösung unmöglich. Finale PR-CI einschließlich Python-, Backend-, Flutter- und Android-Gates steht aus; keine Geräte-/APK-Abnahme.
- **BLOCKIERT:** Vollständige CI-Abnahme und koordinierte Zusammenführung konkurrierender README-/zentraler Checkpoint-Nachträge. GitHub-REST bietet für diesen Ablauf kein atomisches Compare-and-delete; ein verbleibendes Zeitfenster zwischen letztem GET und DELETE ist nicht vollständig vermeidbar.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge von #754 oder fremden PRs; keine Branch-Löschung durch diesen Entwicklungszyklus. Kein Eingriff in Domäne, KI, SRD, Datenbank, JSON, Version oder reale Spielstände; **Migration:** keine.
- **NÄCHSTER SCHRITT:** Python-Regressionen und vollständige Actions-CI auf finalem PR-HEAD #754 prüfen, bei Fehlern gezielt auf demselben Branch korrigieren und erst nach erneuter Main-/PR-Dateikonfliktprüfung eine Integration erwägen.


### 2026-11-17 – Android-SDK-Wiederholungsverzögerung fail-closed validieren

- **Ausgangs-main:** `fe220104f836e146275f1753d327290633b52326`; **Branch:** `fix/chat-d/android-sdk-retry-delay-bounds-20261117`; **PR:** [#765](https://github.com/ManuEtt/Dnd/pull/765) (Draft bis finaler CI); **Code-Commit:** `6dcfe983147f36dbb1ed516bb2b58665a35f3a64`.
- **IMPLEMENTIERT:** Retry-Konfiguration verweigert 31+ Sekunden, führende Nullen, Vorzeichen, Dezimalbrüche und überlange Ziffernfolgen vor jeder SDK-Operation; gültig sind dezimale 0–30 Sekunden. Standard und bisherige Retry-/Cache-/NDK-Logik bleiben bestehen.
- **Tests ergänzt:** Zwei Offline-Python-Unittests: ungültige Angaben rufen `sdkmanager` nicht auf und liefern Fehlerstatus; gültiger Oberwert 30 erzeugt mit gemocktem `sleep` nacheinander 30 und 60 Sekunden lineare Wartezeit.
- **GETESTET:** Aktuellen GitHub-Main-Stand, offene Fach-PRs, vorhandenen CI-Installer und Regressionstests analysiert; separate Code-/Test-Commits veröffentlicht. Vollständig grüne GitHub Actions für den separat integrierten Vorgänger PR #754 (CI #43575982269), nicht als Nachweis dieses neuen Pakets.
- **NICHT GETESTET:** Lokale gesamte Python-/Backend-/Flutter-/Android-Tests, abschließende GitHub-CI auf neuem PR-HEAD und echtes Android-Gerät.
- **BLOCKIERT:** CI-Abnahme und erneuter Konflikt-/Main-Abgleich vor Integration. Keine Änderungen an parallelen PRs.
- **Migration:** Keine; keine Änderung an Spielständen, JSON/SQLite, APIs, Regeln, App-Version oder SDK-Paketliste.
- **NÄCHSTER SCHRITT:** Finalen CI-Lauf von #765 prüfen, Fehler auf demselben Branch beheben und erst bei vollständig grüner CI und Konfliktfreiheit integrieren.

---

## 2026-11-17 – Versionierte Alpha-Release-Notizen gegen Provenienz-Injektion schützen

- **Ausgangs-main:** `fe220104f836e146275f1753d327290633b52326`; **Branch:** `fix/chat-d/release-notes-provenance-20261117`; **PR:** [#766](https://github.com/ManuEtt/Dnd/pull/766); **Code-Korrektur:** `814afef6c9b68983494e3286a0ae0a376387b251`; **Tests zuletzt:** `468fb80fb51f87b86cbfd7e89631cd2e71324953`.
- **Problem:** Frei wählbare CLI-Parameter `--commit` und `--run-url` erlaubten täuschende Zeilen, Markdown und unsichtbare Steuerzeichen in ReleaseNotes.md.
- **Lösung:** Vor APK-Validierung und Ausgabeverzeichnis-Anlage Commit-Kennung und optionalen HTTPS-CI-Link auf sichere einzeilige druckbare Werte prüfen; gültige CI-Ports und lokale Quellkennungen weiterhin zulassen.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** Ein zusätzlicher Positivfall und drei Tests mit negativen Unterfällen bzw. Erhalt einer vorhandenen Release-Dateigruppe. Bereits existierende vollständige Alpha-Build-, Sicherungs- und Integritätstests unverändert.
- **GETESTET:** Isolierter Python-Check der verwendeten Regex-/URL-Parser-Bedingungen; keine vollständigen neuen Repository-Tests vor Veröffentlichung des finalen Commitstandes behauptet.
- **NICHT GETESTET:** Vollständige PR-CI inkl. Android-Debug-/3 ABI-/Alpha-Pakete, Realgerät, APK-Upgrade und echte CI-Link-Gültigkeit.
- **Kompatibilität:** Kein Wechsel an App-Version, Dateiformat, SQLite, JSON, Spielständen, Backend, Regeln oder APIs; kein Datenmigrationsschritt.
- **Nächster Schritt:** Vollständige GitHub-CI für die finale SHA abnehmen, erst danach koordinierte Integration ohne Verlust paralleler README-/Checkpoint-Änderungen.

---

## 2026-11-17 – Schutz vor fremden Dateien beim Rollback der Quellpaket-Ausgabe

- **PR:** [#761](https://github.com/ManuEtt/Dnd/pull/761), Branch `fix/chat-d/archive-rollback-identity-20261117`, Code-Commit `40581a1ed962973a8d42848805766f4688d0371b`, Test-Commit `6ff9408f410d735a6478e9bfe08496b2c7412497`, Ausgangs-`main` `e66e895175c72220aa4df56a8cbd3f449f7ccbd5`.
- **Problem:** Ein fehlgeschlagener zweiter Dateiaustausch der ZIP-/SHA256-Publikation konnte die erste ZIP-Datei ungeprüft zurücksetzen. Ein fremder Dateiaustausch vor dem Rollback ging so verloren.
- **Lösung:** Nur dann zurückrollen, wenn `lstat()` am ZIP-Ziel dieselbe reguläre Datei mit derselben Geräte-/Inode-Identität wie die eigene ursprünglich bereitgestellte Staging-ZIP bestätigt. Fremde Ersetzung/Symlinks unangetastet lassen.
- **Dateien:** `scripts/package_project.py`, `scripts/tests/test_package_project.py` (drei neue positive/negative Regressionsfälle).
- **Prüfungen:** Code und Tests committed; automatischer Python-, Backend-, Flutter-, Android- und Release-Nachweis für den finalen Branch-HEAD bei Dokumentation noch offen. Kein lokaler SDK-/Realgeräte-Nachweis.
- **Kompatibilität:** Keine Änderung an App, Regeln, SQLite, JSON, Speicherschema oder Version. Kein automatischer Merge und keine Branchlöschung. POSIX-Rename/Prüfung ist nicht atomar vergleichend.
- **Koordination:** PR #757 für das Checkpoint-Tool ist eine getrennte Baustelle; der aktuelle Paket-Export-Pfad wird dort nicht verändert. Integration erst nach kompletter grüner CI und PR-Konfliktprüfung.

### 2026-11-17 – SRD-Audit: Bool- und Floatwerte in Ganzzahlfeldern ablehnen

- **Ausgangs-main:** `e8ef44ffddc169942eae1ac9d526bd69fafcf517`; **Branch:** `fix/chat-d/srd-inventory-integer-types-20261117`; **PR:** [#769](https://github.com/ManuEtt/Dnd/pull/769) (Draft bis finaler CI); **Code-Commit:** `9018c85567fd529c50c7445444a540809bc6902d`.
- **IMPLEMENTIERT:** Matrix- und Entity-Schema-Versionen müssen echte Ganzzahlen mit Wert 1 sein. Klassenstufen müssen tatsächliche Integers von 1 bis 20, Zaubergrade tatsächliche Integers von 0 bis 9 sein. Bool- und Float-Koerzierung wird abgewiesen.
- **Regressionen:** Drei neue Python-Testmethoden prüfen bool/float/statt int bei Schema-Version, Klassenstufe und Zaubergrad; gültige Bestandsinventare bleiben akzeptiert.
- **GETESTET:** Aktuellen Main-HEAD, alle offenen Pull-Request-Fachpfade, SRD-Audit-Validator und vorhandene Testmethoden geprüft. Keine Fachdateiüberschneidung; eigener Branch und PR erstellt.
- **NICHT GETESTET:** Neue Python-Regressionen und vollständige Backend-/Flutter-/Android-/Release-CI auf finalem Dokumentations-HEAD; kein echtes Android-Gerät.
- **BLOCKIERT:** Finale CI-Abnahme und Verlustfreiheit der gemeinsamen README-/Checkpoint-Nachträge bei Integration.
- **Migration:** Keine. SRD-Zählungen, Quellenkatalog, JSON-/SQLite-Spielstände, App-Version und Regellaufzeit unverändert.
- **NÄCHSTER SCHRITT:** Vollständige GitHub Actions für PR #769 auswerten, Fehler im selben Branch beheben, dann konfliktfreie Integration gegen den neuesten Main-Stand prüfen.

### 2026-11-17 – Originalgrafiken: ZIP-Quellmetadaten als reguläre Dateien prüfen

- **Ausgangs-main:** `c52d7ded4a0764a7d0819495343c278b2cf2872e`, vor PR-Erstellung auf `06e7e678f8146a4926fab98def8b7cbc8e99d7ac` angeglichen; **Branch:** `fix/chat-d/artwork-zip-regular-entry-validation-20261117`; **Code-Commit:** `45f48008a805e9ad8621c49fec8db5a36eabf55f`, aktueller Sync-Commit `57b839db268b2d508203371846bbb8e640f96023`.
- **IMPLEMENTIERT:** `_is_regular_zip_member` akzeptiert normale ZIP-Dateien mit üblichen Unix-Modi und verwirft ausdrücklich als Link, FIFO, Verzeichnis oder Spezialdatei deklarierte Einträge. Für Manifest und alle 13 Bilder erfolgt die Ablehnung vor dem ungebremsten `testzip()`-CRC-Scan.
- **Tests ergänzt:** Zwei Regressionstestmethoden mit negativen Fällen für Unix-Symlink/-Verzeichnis/-FIFO als Manifest bzw. Asset und positivem Unix-`S_IFREG`-Bild. Keine Modifikation bestehender Importziele bei fehlgeschlagener Vorprüfung.
- **GETESTET:** Tatsächlichen Importpfad und bestehende Python-Sicherheitsregressionen analysiert; Unix-ZIP-Modussemantik mit Python-`ZipInfo` isoliert überprüft. Offene PR-Dateipfade geprüft; eigenständiger Code-Branch aus aktuellem Main und verlustfreier Main-Abgleich.
- **NICHT GETESTET:** Neue vollständige Python-/Backend-/Flutter-/Android-/Release-CI auf finalem Dokumentations-HEAD; kein echtes Gerät. Der isolierte ZIP-Metadatentest ist nicht die vollständige Regression.
- **BLOCKIERT:** CI-Abnahme auf finalem HEAD und erneute GitHub-Konfliktprüfung vor Merge.
- **Migration:** Keine; keine Änderung an JSON-/SQLite-Kampagnen, WebP-Dateinamen, App-Version, Story oder Regeln.
- **NÄCHSTER SCHRITT:** Finalen PR-CI-Lauf prüfen; bei Fehlern im eigenen Branch korrigieren und erst bei vollständig grüner CI konfliktfrei integrieren.

---

## 2026-11-20 – Android-Release-APKs bei HTTP-429-Downloadfehler gezielt erneut bauen (PR #785)

- **Problem/Nachweis:** Main-Run [#44056627641](https://github.com/ManuEtt/Dnd/actions/runs/44056627641) verlor nur den ARM64-Release-Build, weil Maven Central Kotlin-/Gradle-Abhängigkeiten mit HTTP 429 ablehnte. Python-, Backend-, Flutter-, Debug- und die übrigen ABI-Jobs waren erfolgreich; kein App-Compilerfehler.
- **Ausgangs-main:** `06e7e678f8146a4926fab98def8b7cbc8e99d7ac`; aktualisiert mit Main `764d59feb978eb9b676b98d06a334d931388d623` via `01a7f2f84252d52f3993e0c88990d1a4b4e0e9d7`.
- **Branch/PR:** `fix/chat-d/gradle-network-retry-20261120`, [PR #785](https://github.com/ManuEtt/Dnd/pull/785), Draft; Source-Codefix `cbc4551e65a3d8426312ea7bec7ea1b7236c64f6`, Tests `a3ad14dbe659a2d5a2551c2599d2d327d534cf10`, Workflow `84732a51c77e16ff3bc83bbde282fa5c519130ab`.
- **Implementiert:** Bounded network-only retries für alle drei `flutter build apk --release --target-platform`-Jobs; keine Wiederholung bei Compilerfehlern und keine Unterdrückung des finalen Exit-Codes. Validierte Versuchs-/Delay-Grenzen und temporäre Logbereinigung.
- **GETESTET:** 7 lokale Mock-Flutter-Python-Regressionen erfolgreich; `bash -n` erfolgreich. **NICHT GETESTET:** gesamte neue PR-CI auf finaler SHA, echte Maven-429-Wiederholung in GitHub, Realgerät/Upgrade.
- **Kompatibilität:** Keine Spielstands-, SQLite-, JSON-, Signatur-, Gradle-, Kotlin-, Android-SDK- oder App-Versionsmigration.
- **Nächster Schritt:** PR-CI einschließlich aller drei ABI-Builds und Release-Packaging abnehmen; bei verändertem Main README- und Checkpoint-Nachträge verlustfrei erhalten.

### 2026-11-30 – Filterbarer Katalog gespeicherter Handlungsstränge (PR #789)

- **Zeitstand:** 30.11.2026, Europe/Berlin. **Ausgangs-main:** `be011b52a7e785421387f47271876d67c6d12d5f`. **Branch:** `feat/chat-b/thread-history-catalog-20261130`. **PR:** [#789](https://github.com/ManuEtt/Dnd/pull/789) (Draft); Fach-/Test-Commit `42c544a03c29f5bf8eac9196f804f8277a70bbbc`, aktueller Dokumentations-HEAD im PR; App-Version `0.8.52+102` unverändert.
- **IMPLEMENTIERT:** Neues `app/lib/story/confirmed_story_thread_catalog.dart` projiziert gespeicherte Handlungsstränge read-only, maximal vier je Seite, Statusfilter `open`/`resolved`/`abandoned`, stabile umgekehrte Listenreihenfolge ohne erfundenes Datum, exakte sichere eindeutige IDs und Unicode-sichere Titel. `requireCurrent` erkennt unterschiedliche Kampagnen/Sitzungen/Revisionen und same-revision Änderungen des vollständigen Rohkatalogs. Beschriftung verweigert Quest-/Belohnungsautorität.
- **Dateien:** Neues Fachmodul, neuer `app/test/confirmed_story_thread_catalog_test.dart`, ausschließlich angehängte README und beide Checkpoints. Vorhandene Modelle, `story_api.dart`, Controller/SQLite/Regeln/Backend nicht verändert.
- **GETESTET:** Nur Code-, Modul- und PR-Pfadprüfung im verbundenen Repository. **Kein Dart-/Flutter-/Python-/Backend-/Android-Testlauf eigenständig ausgeführt.**
- **NICHT GETESTET:** Acht neue Dart-Regressionstestgruppen (Pagination, Filter, doppelte/unsichere IDs, Unicode, Grenzen, Stale-Snapshot, Legacy-JSON, SQLite-Reopen/Replay), Dart-Formatierung, `flutter analyze`, vollständige CI, Android-Builds und echtes Gerät.
- **BLOCKIERT:** Test-/CI-Abnahme und koordinierte Integration einschließlich verlustfrei zusammengeführter README-/Checkpoint-Nachträge liegen beim separaten Test-/Integrations-Chat. PR bleibt Draft.
- **NOCH NICHT IMPLEMENTIERT:** Android-Auswahl und zentrale Story-Fassadenanbindung zusammen mit dem Einzelabruf aus PR #758.
- **Migration/Kosten:** Keine Migration, Schemaänderung, neue Autorität für KI-Erzählungen oder Providerkosten.
- **NÄCHSTER SCHRITT:** Im Integrationsbereich nach unabhängiger Testabnahme die neue Katalogseite mit dem ID-Einzelabruf und UI verbinden; dabei Filter-/Seitenwechsel, same-revision-Stale und gesperrte Quest-/Belohnungswirkungen absichern.
