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

## 06.11.2026 – Checkpoint-Manifest, Patch, Archive und Prüfsummen: portable Namen

- **Ausgangs-main:** `84c6259b38c5f742198276ae3d3d0f80d0c4f51e` nach regulärer Integration von PR #584 mit grünem PR-Lauf [#42108899271](https://github.com/ManuEtt/Dnd/actions/runs/42108899271); Main-CI separat.
- **Branch:** `fix/chat-d/checkpoint-portable-filenames-20261106`; **Code-/Testcommit:** `3fc10f558b165b39f5ac2f28e568d911391738da`; **PR:** [#587](https://github.com/ManuEtt/Dnd/pull/587), Draft bis vollständiger CI-Nachweis.
- **Problem:** Checkpoint-`safe_name` akzeptierte Windows-illegale Dateinamen (`scene?.json`), Gerätebasen (`CON.txt`), abschließende Punkte/Leerzeichen, obwohl der Quell-ZIP-Exporter sie schon verwehrt. Historische Sicherungen mit solchen Namen konnten die Prüfsummenliste beeinflussen.
- **Implementiert:** In `scripts/create_checkpoint.py` werden die bestehenden `WINDOWS_INVALID_CHARACTERS` und `WINDOWS_RESERVED_STEMS` importiert und alle Pfadkomponenten beim Manifest/Archiv/Patch/Checksum-Scan vor Inhaltssichtung geprüft. Vorhandene Artefakte werden nicht migriert oder überschrieben.
- **Akzeptanz:** Vier neue Python-Regressionstestmethoden: ungültige und gültige Namen, blockierter Quellcheckpoint vor Publikation, bösartige Archivnamen vor Datenlesen und Bewahrung von `LATEST` und `SHA256SUMS.txt` bei gefährlichem historischem Namen.
- **Geänderte Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktkontrolle:** Aktuelles Main und offene PRs #579, #580, #581, #582, #583, #585, #586 geprüft; keine Fachdateiüberschneidung. README nur am absoluten Dateiende, mit fachlichem Titel ohne Chat-Kennung; gemeinsame Checkpoint-Fortschritte bleiben additiv.
- **GETESTET:** PR #584 vollständige [CI #42108899271](https://github.com/ManuEtt/Dnd/actions/runs/42108899271) bestanden; Branch/PR/Testcode für dieses neue Paket committed und Dateilisten geprüft. **Dieser ältere CI-Erfolg beweist keine neue Änderung.**
- **NICHT GETESTET:** finale vollständige GitHub-CI auf neuem Dokumentations-HEAD, lokaler Kompletttest (Checkout/DNS), echte Android-Geräteabnahme, bestehende Backups auf anderen Dateisystemen.
- **BLOCKIERT:** Finale CI zur Mergefreigabe; keine produktive Android-Signierung.
- **Migrationen:** keine. SQLite 3, JSON 1, Kampagnen-/Spielstände, Backups, App-/Buildversion, SRD und Story unverändert.
- **Nächster Schritt:** finalen Actions-Lauf auf Python-, Backend-, Flutter-, Debug-APK-, allen ABI-APK- und Alpha-Release-Gates vollständig prüfen und nach neuer Main-/PR-Konfliktprüfung integrieren.

---

## 05.11.2026 – ZIP-Pfadportabilität in Alpha-APK und Gradle-Wrapper (PR #584)

- **Ausgangs-Main-SHA:** `0e4474c55ce80f625f373394d6f7855b4a2487ad`. Bestehende Main-CI auf diesem SHA erfolgreich (kein Beleg für den neuen Branch).
- **Eigener Branch:** `fix/chat-d/archive-windows-invalid-chars-20261105`.
- **Fach-/Testcommit:** `ec826fa27e7d4bd23935a91f81b7830577677ceb`; separater Dokumentationscommit auf demselben Branch.
- **Pull Request:** [#584](https://github.com/ManuEtt/Dnd/pull/584), zunächst Draft.
- **Problem:** Quellarchiv-Validator prüft Windows-illegale Zeichen und reservierte Namen; APK- und Wrapper-JAR-ZIP-Metadatenprüfung war inkonsistent, wodurch mit ZIP-CRC gültige, aber nicht portable Namen `scene?.json`, `folder|` oder `CON.txt` durchgelassen werden konnten.
- **IMPLEMENTIERT:** `scripts/prepare_alpha_release.py` lehnt alle `WINDOWS_INVALID_CHARACTERS` in jedem ZIP-Namen vor CRC ab; `scripts/verify_project.py` lehnt dieselben Zeichen sowie `WINDOWS_RESERVED_STEMS` für jede JAR-Datei-/Verzeichniskomponente ab. Beide referenzieren die zentralen Konstanten in `scripts/package_project.py`.
- **Akzeptanz/Testumfang:** sechs neue Regressionstestmethoden: 21 negative APK-ZIP-Varianten, 21 negative JAR-ZIP-Varianten, elf reservierte Wrapper-Gerätenamen; je ein Positivtest für zulässige Interpunktion/Unicode; keine Änderung des Wrapper-JAR bei Abweisung und keine Veröffentlichung bei unsicherer APK.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/verify_project.py`, `scripts/tests/test_prepare_alpha_release.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktkontrolle:** Offene PRs #579–#583 prüfen verschiedene Regeln/Story/UI; keine Überschneidung der Fachdateien. Gemeinsame Checkpoints additiv, README nach aktuellem Masterprompt ausschließlich am absoluten Dateiende, fachlicher Titel ohne Chat-Zuordnung.
- **GETESTET:** GitHub-Branch/Datei-/Commit- und PR-Vergleich; vollständiger Testnachweis steht noch aus.
- **NICHT GETESTET:** Lokale vollständige Suite (Checkout/DNS eingeschränkt), finale GitHub-CI auf Dokumentations-HEAD, Android-Realgerät, Store-Signierung, Altdatenupgrade.
- **BLOCKIERT:** PR-CI bis zur vollständigen Abnahme.
- **Migration:** keine; Datenbank/JSON, Spielstände, Backups, Regeln, Android-Version unverändert.
- **Nächster Schritt:** Finale Actions mit Python, Backend, Flutter, Android-Debug, nativen Sicherungstests, allen drei ABI-APKs und Alpha-Release abnehmen; nach Grün Main/PR-Dateilisten erneut prüfen und kontrolliert integrieren.

---

## CHAT D – Node.js-24-Action im sicheren Branch-Cleanup (05.11.2026)

- **Main-Ausgangscommit:** `7d7bb421261af0f690fd0af9012996e45b95ff95`.
- **Branch:** `fix/chat-d/github-script-node24-20261105`; **Pull Request:** [#571](https://github.com/ManuEtt/Dnd/pull/571) (Draft); **Code-/Testcommit:** `c9244ae9e6350005907226cd033da44ace54485c`.
- **Ausgangsproblem:** Veraltete Runtime-Definition durch `actions/github-script@v7` trotz GitHub-Node-24-Migration.
- **IMPLEMENTIERT:** Aktiven GitHub-Script-Schritt auf `@v8` aktualisiert; 3 Python-Regressionstests gegen v7, entfernte/duplizierte Steps sowie kommentierte Scheineinträge.
- **Akzeptanzkriterien:** Genau eine echte `@v8`-Referenz, kein Node-20-Opt-out; bestehende Tests für aktuelle Main-CI, geschützte/offene PR-Branches, Vorfahren/SHA/Archivtags bleiben grün; vollständige Workflow-CI auf finalem Head.
- **Betroffene Dateien:** `.github/workflows/cleanup-merged-safe-20261027.yml`, `scripts/tests/test_cleanup_github_script_runtime.py`, README und die beiden Checkpoints.
- **GETESTET:** Dateikonflikte aller 18 beim Beginn offenen PRs geprüft – keine Überschneidung mit dem Cleanup-Workflow oder neuem Regressionstest. Branch und PR veröffentlicht; frühere Main-CI für einen anderen Commit grün, nicht auf diesen PR übertragbar.
- **NICHT GETESTET:** Neue Python-Suite, vollständige Flutter-/Backend-/Android-PR-CI, echter Cleanup-Lauf auf `@v8`, reale Android-Hardware.
- **BLOCKIERT:** Finalen CI-Nachweis abwarten und erneuten Main-HEAD-Abgleich ausführen, bevor dieser Draft gemergt werden darf.
- **Migrationen:** keine; Spielstände, JSON/SQLite, App-Version, SRD- und Story-APIs unverändert.
- **Nächster Schritt:** Alle CI-Jobs von PR #571 auf dem letzten Commit kontrollieren und bei Fehlern gezielt im eigenen Branch korrigieren.

---

## Chat D – portables Alpha-APK-ZIP vor Veröffentlichung (05.11.2026)

- **Ausgangs-Main-SHA:** `f11701efd46d0fee058f5f8e80b57f38ed4f7af4`.
- **Branch:** `fix/chat-d/apk-portable-trailing-paths-20261105`.
- **Fach-/Testcommit:** `cbc9f90d0d28c99097c3551d9c553f0ee84f4fc2`; zusätzliche Dokumentationsaktualisierung im PR-Head.
- **Pull Request:** [#563](https://github.com/ManuEtt/Dnd/pull/563), Draft bis zur vollständigen CI-Abnahme.
- **Ausgangsproblem:** In validierten APK-ZIPs waren Dateinamen und Verzeichniskomponenten mit abschließendem Punkt bzw. Leerzeichen erlaubt; auf Windows-kompatiblen Extraktionszielen können sich dadurch unterschiedliche ZIP-Einträge überschneiden.
- **IMPLEMENTIERT:** Ablehnung solcher Namen in `validate_arm64_apk` schon bei ZIP-Metadaten vor CRC-Entpackung. Keine Veränderung gültiger APKs oder Android-Buildartefakte.
- **Akzeptanzkriterien:** Sechs Varianten in Datei und Verzeichnisteilen werden vor `testzip` abgewiesen; Namen mit inneren Punkten/Leerzeichen bleiben gültig; fehlerhafte APK erstellt weder Release-Output noch verändert bestehende Spielstände.
- **Regressionen:** `scripts/tests/test_prepare_alpha_release.py` ergänzt drei gezielte Testmethoden (sechs Negativfälle, ein Positivfall, eine Publikations-Negativprobe).
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`; `scripts/tests/test_prepare_alpha_release.py`; `README.md`; `docs/CODEX_CHECKPOINT.md`; `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktkontrolle:** elf offene PRs #543, #545, #546, #548, #549, #551, #554, #556, #557, #560 und #561 samt geänderten Fachdateien geprüft; kein offener PR berührt die zwei Skript-/Testdateien. Gemeinsame Dokumentation nur additiv geändert.
- **GETESTET:** GitHub-main und Branch-SHA verglichen; Code/Test-Commits erfolgreich veröffentlicht. Ausgangs-main erfolgreich in [Main-CI #42053653539](https://github.com/ManuEtt/Dnd/actions/runs/42053653539); dieser Lauf testet **nicht** die Änderung.
- **NICHT GETESTET:** lokale Python-Suite (Container ohne Checkout/DNS), Backend-/Flutter-/Android-Build auf finalem PR-HEAD, Release-APKs auf echtem Gerät und Altdatenupgrade.
- **BLOCKIERT:** Verlässlicher vollständiger Testnachweis erst nach Prüfung der CI auf letztem Dokumentationscommit.
- **Migrationen:** keine. Unverändert: SQLite-Schema 3, JSON-Format 1, Spielstände, Backups, Regeln, Android-Version.
- **Genau nächster Schritt:** abschließende Python-/Backend-/Flutter-/Android-CI für PR #563 prüfen und nur bei voll bestandenem Ergebnis zur Integration freigeben.

---

## Chat D – Integration PR #555: bestätigte Ortsrückblicke Unicode-sicher anzeigen (05.11.2026)

- **Ausgangs-main:** `c8fa5ae32fac740dff4ff677d2141ddfd1c81a6e`; **Original-PR:** [#555](https://github.com/ManuEtt/Dnd/pull/555), Original-HEAD `2af06a6231fe55dbd0652b3177582a2eec5bc97b`.
- **IMPLEMENTIERT:** Vollständig getesteter Chat-B-Fachcode und drei Regressionstestgruppen mit Original-Commit als zweitem Elterncommit in einen aktuellen Main-basierten Integrationsstand überführt; `ConfirmedPlaceResumeSelector` entfernt sieben zusätzliche unsichtbare Legacy-Zeichen aus der **Anzeige** gespeicherter Orte, ohne die gespeicherten Rohdaten zu ändern.
- **Dateien:** `app/lib/story/confirmed_place_resume_selection.dart`, `app/test/confirmed_place_resume_legacy_format_marks_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_B_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`. Gemeinsame Dokumentation additiv; vorherige Einträge und Tests erhalten.
- **GETESTET:** Original-PR-HEAD [CI 42037924128](https://github.com/ManuEtt/Dnd/actions/runs/42037924128) vollständig grün, einschließlich Flutter, Python, Backend, drei Android-ABIs und Artefakten. Das ist kein kombinierter Testnachweis.
- **NICHT GETESTET:** kombinierte GitHub-CI auf dem Integrations-Commit, danach aktualisierte Main-CI, reale Geräteinstallation/TalkBack, Altdatenupgrade oder Produktiv-KI.
- **BLOCKIERT:** reguläre Integration erst nach finaler kombinierter CI und erneuter Prüfung paralleler PRs.
- **Kompatibilität:** kein SQLite-/JSON-/Backup-Formatwechsel, kein Spielstand-Eingriff, keine App-Versionsänderung.
- **NÄCHSTER SCHRITT:** Integrations-PR-CI und aktuelle Main-CI abnehmen, bei Bedarf eigene Fehler reparieren, dann regulär mergen.

---

# CHAT D – unveränderte geprüfte ARM64-APK veröffentlichen (05.11.2026)

- **Ausgangs-main-SHA:** `d9fc2396dc44b9e03fc9a86d9dcc9c456c5a80a9`.
- **Eigener Branch:** `fix/chat-d/alpha-apk-source-identity-20261105`.
- **Fach-/Testcommit:** `333d00776672a4f36b8b50a6b93bcc454e4e6cd2`.
- **Pull Request:** [#552](https://github.com/ManuEtt/Dnd/pull/552), Draft.
- **Ausgangsproblem:** Zwischen `validate_arm64_apk` und `shutil.copy2` konnte eine reguläre, bereits geprüfte APK durch eine andere Datei, einen verlinkten Dateipfad oder einen verlinkten Elternordner ersetzt werden. Eine anschließend gültige ZIP-APK wäre dadurch nicht zwingend die zuvor geprüfte Quelle.
- **IMPLEMENTIERT:** Stat-Identität vor/nach Validierung prüfen; POSIX-Quellpfad-Komponenten per `O_NOFOLLOW|O_DIRECTORY` und geöffnete Quelldatei per `O_NOFOLLOW` fixieren; kopierten Inhalt auf Ursprung und Endidentität prüfen; vor Abschluss den Quellpfad nochmals kontrollieren.
- **Tests ergänzt:** drei gezielte Regressionen in `scripts/tests/test_prepare_alpha_release.py` für späten Dateilink, Austausch der regulären APK und nachträglichen Elternordner-Symlink.
- **GETESTET:** Github Branch/Commit und PR erstellt; bestehende positive/negative Testfälle im Quelltext geprüft; Ausgangs-main-CI vollständig grün.
- **NICHT GETESTET:** neue Python-Unittest-Suite, vollständige Backend-/Flutter-/Android-/APK-Release-CI auf dem finalen Dokumentations-Head und Realgerät.
- **BLOCKIERT:** Vollständige Projekt-Abnahme muss noch von GitHub Actions bestätigt werden; der lokale Checkout war zuvor durch fehlendes GitHub-DNS eingeschränkt.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Kompatibilität:** keine SQLite-/JSON-/Save-/Migration-/Versionseffekte; valide Alpha-APKs bleiben zulässig.
- **Nächster Schritt:** finale PR-CI durchlaufen lassen, Probleme auf eigenem Branch lösen und erst nach grüner CI konfliktfrei integrieren.

---

# CHAT D – Java-Properties-Kommentare nicht fortsetzen (05.11.2026)

- **Ausgangs-main-SHA:** `d9fc2396dc44b9e03fc9a86d9dcc9c456c5a80a9`.
- **Eigener Branch:** `fix/chat-d/gradle-comments-continuation-20261105`.
- **Fach-/Test-HEAD vor Dokumentation:** `9a88f16448b2baa42fa8e75773bd370cfca29987`.
- **PR:** [#547](https://github.com/ManuEtt/Dnd/pull/547), Draft bis vollständiger CI.
- **Ausgangsproblem:** Auf `#` oder `!` beginnende physische Properties-Kommentare dürfen trotz abschließendem Backslash keine Folgezeile konsumieren. Der Python-Uploadvalidator tat dies jedoch und konnte eine wirksame zweite `distributionUrl` oder `distributionSha256Sum` übersehen.
- **IMPLEMENTIERT:** Frühzeitige Kommentarerkennung in `_gradle_logical_lines`; fortgesetzte echte Property-Zeilen bleiben erhalten; unveränderte HTTPS-/SHA256-Eindeutigkeitsprüfung.
- **Akzeptanzkriterien:** Kommentierte Backslashes verdecken weder gültige Pflichtwerte noch manipulierte doppelte Schlüssel. CR/LF/CRLF gültig. Marker `#`/`!` in wirklich fortgesetzten Werten sind keine Kommentare. Keine Änderung der bereits akzeptierten Wrapper-Datei.
- **Neue Tests:** vier Methoden, 23 positive/negative Parametervarianten, in `scripts/tests/test_verify_project.py`.
- **GETESTET:** Echte Java-21-Properties-Dekodierung mit Kommentar + späterer HTTP-URL für CR/LF/CRLF nachgewiesen; GitHub-Branch/Codecommit/PR erstellt.
- **NICHT GETESTET:** Projekt-Python-Unittests, vollständig kombiniertes GitHub Actions auf endgültigem HEAD, reales Android-Gerät und Altdatenupgrade.
- **BLOCKIERT:** GitHub-DNS-Zugriff für lokalen Repository-Klon war in vorigen Sitzungen nicht verfügbar; vollständige Abnahme über Projekt-CI.
- **Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Migrationen:** keine. SQLite, JSON-Spielstände, Backups, Android-Release-Version unverändert.
- **Nächster Schritt:** finalen PR-HEAD in GitHub Actions prüfen, bei CI-Fehlern im selben Branch korrigieren und erst nach erfolgreicher Integrationsprüfung nach main übernehmen.

---

# CHAT D – Wiederholte Versionsnamen vor Checkpoint-Veröffentlichung sperren (05.11.2026)

- **Ausgangs-main-SHA:** `74548d3d5243485c05fa7cb26bf1cea945e6ce9b`.
- **Branch:** `fix/chat-d/checkpoint-name-race-20261105`.
- **Code-/Testcommit:** `0216724630759ce853c722c05e904c39aad59289`.
- **Pull Request:** [#544](https://github.com/ManuEtt/Dnd/pull/544) (Draft bis vollständiger CI).
- **Ausgangsproblem:** Ein gleichnamiges, versioniertes Quellcode-Checkpointartefakt kann nach der frühen Vorprüfung während der Manifestphase durch einen zweiten Schreiber entstehen. Ein späteres `os.replace` überschriebe die erste, bereits gültige Ausgabe. Hängende Symlinks zählen in `Path.exists()` nicht als bestehend.
- **IMPLEMENTIERT:** Zweite Namensprüfung unter exklusiver `.checkpoint.lock`-Sperre; Vorabprüfung berücksichtigt Symlinks. ZIP/Patch/Manifest/SHA-Dateien werden nur bei freiem Versionsnamen veröffentlicht.
- **Akzeptanz:** Nachträglich erschienene Dateien/Links verhindern jede Veröffentlichung; konkurrierende Originaldateien und externe Symlinkziele bleiben unverändert; LATEST und Checksummen-Alias bleiben wie vorher; Sperre wird freigegeben.
- **Neue Tests:** `scripts/tests/test_create_checkpoint.py` mit einer spät angelegten ZIP und einem spät angelegten hängenden Manifest-Symlink, jeweils mit Alias- und Lock-Negativprüfungen.
- **GETESTET:** Dateivergleich des Quellcodes und gültige GitHub-Branch-/Commit-/PR-Erstellung. Tatsächliche Projekt-Unittests noch nicht ausgeführt.
- **NICHT GETESTET:** Projekt-Python-Suite, gesamte Backend-/Flutter-/Android-Actions-Pipeline für letzten PR-HEAD, Android-Gerät.
- **BLOCKIERT:** Lokaler Git-Clone im Container mangels DNS zu GitHub nicht verfügbar; GitHub Actions zur vollen Abnahme nötig.
- **Geänderte Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Migrationsstatus:** keine; SQLite, JSON, Backups, Spielstände, Versionsnummer und bestehende Module unberührt.
- **Nächster Schritt:** Finale PR-CI abnehmen, Fehler gegebenenfalls reparieren und erst nach erneuter Konfliktprüfung reviewfähig markieren/integrieren.

---

## Konsolidierung 04.11.2026 – PR #537

Die ursprüngliche Chat-Dokumentation wird unter Erhalt ihrer bisherigen Abschnitte im übergreifenden Integrationsbranch `fix/chat-d/branch-migration-actions-20261104` ergänzt. Die Gesamt-CI ist unabhängig von den Einzel-PRs zu prüfen.

---

# CHAT D – Gradle-Properties-Werte ohne Java-fremdes Trimmen lesen (04.11.2026)

- **Main-Basis:** `c8f25132a82bcf55368a79100e0c2ea5595140b6`.
- **Branch:** `fix/chat-d/gradle-properties-value-whitespace-20261104`.
- **Fach-/Testcommit:** `15304e04861aec5913a55ce312448f2a4cd80a8b`.
- **PR:** [#537](https://github.com/ManuEtt/Dnd/pull/537), Draft.
- **Ausgangsproblem:** `str.strip()` auf Java-Property-Werten beseitigt auch abschließende Leerzeichen und führende Unicode-Leerzeichen, obwohl Java diesen Zeicheninhalt beibehält. Dadurch konnten ungültige Werte als sichere Gradle-URL oder SHA angenommen werden.
- **IMPLEMENTIERT:** `unique_gradle_property()` bewahrt Werte bis auf von Java tatsächlich zu ignorierenden führenden ASCII-SP/Tab/FF; vorhandene strikte HTTPS- und SHA-Prüfung bleibt.
- **TESTS ERGÄNZT:** Drei Regressionstestmethoden mit 22 Parametervarianten für trailing Space/Tab/FF/NBSP/Em-Space, führende NBSP/Em-Space und erlaubtes führendes Java-Whitespace.
- **GETESTET:** Lokaler OpenJDK-21-Verhaltensnachweis für `Properties.load()` aus `StringReader`.
- **NICHT GETESTET:** Repository-Python-Unittests, gesamte Flutter-/Backend-/Android-Projektprüfung, finale GitHub Actions für PR-HEAD, echtes Gerät.
- **BLOCKIERT:** GitHub-Checkout über Container-Netzwerk war in vorigen Sitzungen nicht verfügbar, Flutter-/Dart-SDK lokal nicht vorhanden; vollständige CI als verlässliche Prüfumgebung.
- **Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Migration:** keine; SQLite, JSON, Save/Load, Backupformat, Android-Version unberührt.
- **Nächster Schritt:** CI auf finalem Dokumentations-/Test-HEAD prüfen, Fehler gegebenenfalls auf diesem Branch beheben und erst danach Review/Merge.

---

---

# CHAT D – Java-Properties-Zeilentrennung für verlässliche Gradle-Uploads (03.11.2026)

- **Ausgangs-main-SHA:** `7be2135f5046c4139a7340cc2bfa876a7d311c93`
- **Branch:** `fix/chat-d/gradle-properties-physical-lines-20261103`
- **Eigener Fach-/Testcommit:** `ab0a8c8827dbfc092d53ca048be24e13c1b23a64`
- **PR:** [#528](https://github.com/ManuEtt/Dnd/pull/528) (Draft bis vollständiger, finaler CI)
- **Ausgangsproblem:** `str.splitlines()` teilt auch an Unicode-Zeichen, die Java `Properties.load` als normale Zeichen innerhalb von Kommentaren/Werten behandelt. Ein scheinbar vorhandener `distributionUrl`-/SHA-Wert war damit nicht zwingend im tatsächlichen Gradle-Properties-Parser vorhanden.
- **Erwartetes Verhalten:** Exakt CR/LF/CRLF bilden physische Zeilen; Unicode-Kommentare dürfen weder Pflichtwerte vortäuschen noch fälschliche Duplikate erzeugen. Normale Gradle-Konfigurationen bleiben akzeptiert.
- **IMPLEMENTIERT:** `_gradle_logical_lines` nutzt `re.split(r'\r\n|\r|\n', text)` statt `splitlines()` ohne sonstige Parseränderungen.
- **Tests ergänzt:** `scripts/tests/test_verify_project.py` mit vier Unicode-Separatortypen (NEL, VT, U+2028, U+2029), positivem Kommentarfall und drei gültigen physischen Zeilentrennungen.
- **GETESTET:** GitHub-Actions [Run 41713843451](https://github.com/ManuEtt/Dnd/actions/runs/41713843451) auf ursprünglichem PR-HEAD `1e04364c63bf1890c716adae2fe7b76dad356f6a` vollständig erfolgreich: Python-/Domain-/SRD-Skripte, Backend, Flutter, Android-Debug-/Alpha-APK, native Backuptests und Quellcode-Checkpoint. Eine neue gemeinsame CI für den Integrations-HEAD ist gesondert erforderlich.
- **NICHT GETESTET:** Finale kombinierte CI des Integrationscommits, reales Android-Gerät und Altspielstand-Upgrade.
- **BLOCKIERT:** DNS-Zugriff des lokalen Git-Containers verhindert Checkout; Flutter-/Dart-SDK fehlt.
- **Geänderte Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Migrationen:** Keine; SQLite, JSON 1, bestehende Spielstände, Backups, App-Version und Lizenzdaten unverändert.
- **Weitere Fehler:** Keine weiteren Fehler in diesem Paket nachgewiesen; vollständige Regression bleibt CI-pflichtig.
- **Nächster konkreter Schritt:** Auf finalem #528-HEAD komplette GitHub Actions inklusive Python-Unittests, Backend, Flutter und Android-APK prüfen, erst bei Grün Review/Integration.


---

# CHAT D – UTF-8-Byteobergrenze für JSON-Spielstandimport (02.11.2026)

- **Ausgangs-main-SHA:** `84437e4e92d735e179bb2585427b46a10451951d`.
- **Eigener Branch:** `fix/chat-d/utf8-import-size-limit-20261102`.
- **Code-/Testcommit:** `f3359b826f65027979b6e9af09640ff304a1188f`.
- **Pull Request:** [#502](https://github.com/ManuEtt/Dnd/pull/502).
- **Ausgangsproblem:** Eine 10-MiB-Importgrenze wurde allein über
  `String.length` (UTF-16-Codeeinheiten) geprüft. Mehrbyteige Unicodezeichen
  können die tatsächlich importierte UTF-8-Datei größer machen.
- **IMPLEMENTIERT:** tatsächliche UTF-8-Bytezählung mit einem vorgelagerten
  billigen Zeichenlängenfilter; frühzeitige `InvalidSaveException` vor
  JSON-Parsing/SQLite-Transaktion; bisherige Fehlermeldung bleibt bestehen.
- **Geänderte Dateien:** `app/lib/data/sqlite_campaign_repository.dart`,
  `app/test/storage_repository_test.dart`, `README.md`,
  `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanz:** 10-MiB-UTF-8-Grenze gilt auch für mehrbyteiges JSON,
  bestehender Spielstand/Revision bleiben nach Ablehnung unverändert;
  valide Unicodeimporte werden akzeptiert.
- **Regressionen hinzugefügt:** zwei SQLite-FFI-Tests mit übergroßer
  Unicode-Szene sowie legalen Umlauten/Emoji und persistiertem Roundtrip.
- **GETESTET:** GitHub-Schreibzugriff, isolierter Branch und PR-Erstellung
  tatsächlich erfolgreich. Kein Testlauf wurde lokal behauptet.
- **NICHT GETESTET:** finale Python-/Backend-/Flutter-/Android-CI, realer
  Android-Backup-Picker; Flutter-/Dart-SDK in dieser Sitzung nicht vorhanden.
- **BLOCKIERT:** keine lokale Flutter-Toolchain, kein Netzwerk-Git-Clone;
  GitHub Actions muss den vollständigen PR-HEAD prüfen.
- **Migrationen:** keine. SQLite-Version 3, äußeres JSON-Schema 1,
  vorhandene Spielstände, Version, Controller und Exportformat unverändert.
- **Konfliktkoordination:** keine überschneidenden offenen Fachdateipfade;
  zentrale Dokumente können beim Zusammenführen andere Statusnachträge
  enthalten, daher ausschließlich additiv konsolidieren.
- **Nächster konkreter Schritt:** PR #502-CI auf dem finalen Head prüfen;
  bei Rot Formatierung/Ursache im selben Branch reparieren, bei Grün
  unabhängigen Integrationsreview veranlassen.

---

# CHAT D – Android-Backupdateinamen: Unicode-Zeilenumbruch sperren (31.10.2026)

- **Ausgangs-main-SHA:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Eigener Branch:** `fix/chat-d/backup-unicode-separators-20261031`.
- **Codecommits:** `147b86ad80ed32b1bdcddd940dbc492312db7909` und `3a32be9c74d79a141602f4461db4714d38902a0c`.
- **Pull Request:** [#449](https://github.com/ManuEtt/Dnd/pull/449), Draft bis vollständiger CI.
- **Ausgangsproblem:** `JsonBackupIo.isSafeName` erlaubt U+2028/U+2029, weil Unicode `LINE_SEPARATOR` und `PARAGRAPH_SEPARATOR` weder ISO-Steuerzeichen noch `FORMAT` sind. Der native SAF-Picker soll keine optisch mehrzeiligen Dateinamen erhalten.
- **IMPLEMENTIERT:** Die Codepoint-Schleife verbietet `Zl`/`Zp` explizit; bisheriger Unicode-FORMAT-/Surrogatschutz bleibt unverändert. Positive und negative Regressionstests schützen internationale, normal sichtbare Namen.
- **Geänderte Dateien:** `app/android/app/src/main/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupIo.kt`, `app/android/app/src/test/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupIoTest.kt`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanz:** U+2028/U+2029 sicher abgewiesen; U+0085 weiterhin abgewiesen; gewöhnliche Leerzeichen, Umlaute, Emoji und kombinierte Unicodezeichen weiterhin erlaubt. End-to-End-/native Tests auf dem finalen HEAD ohne Regression.
- **GETESTET:** technische Änderung und Testfälle in GitHub gesichert; tatsächliche CI auf finalem Dokumentations-Commit zum Dokumentationszeitpunkt ausstehend.
- **NICHT GETESTET:** finale Remote-Python-/Backend-/Flutter-/JVM-/Android-Builds und echter SAF-Dialog auf Gerät.
- **Bekannte Grenzen:** Unicode-Homoglyphen und providerabhängige Umbenennungen werden durch diese kleine Änderung nicht allgemein gelöst.
- **Kompatibilität:** keine Migration; unveränderte bestehende SQLite-/JSON-Spielstände, Version, Berechtigungen und übrige Komponenten.
- **Koordination:** bei Beginn ausschließlich #446, #447 und #448 offen; keine Fachdateien in deren PRs betroffen. README/zentralen Checkpoint vor Zusammenführung additiv konsolidieren.
- **Genau ein nächster Schritt:** vollständige CI auf dem finalen PR-HEAD prüfen; erst dann Review- und Mergeentscheidung.

---

# CHAT D – D-Backup-Dateinamen: Unicode-Formatzeichen sperren (30.10.2026)

- **Ausgangs-main-SHA:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/backup-filename-format-20261030`.
- **Implementierungs-Commits:** `554774752a0d7c63da21d014f57065fc4ba9793d`, `4f26cdd51ad0e0a40a609b9e70f7a7e05e2f4f4f`; aktueller dokumentierter Branch-HEAD ist im PR einzusehen.
- **Pull Request:** [#421](https://github.com/ManuEtt/Dnd/pull/421) (nach grüner CI zur Review freigegeben).
- **Ausgangsproblem:** Native `JsonBackupIo.isSafeName` akzeptierte bislang unsichtbare Unicode-FORMAT-Codepoints und verwaiste UTF-16-Surrogate. Daraus konnten mehrdeutig angezeigte Backup-Dateinamen entstehen.
- **IMPLEMENTIERT:** Native Dateinamenprüfung weist Formatzeichen (einschließlich Bidi-Overrides/-Isolates, Zero-Width-Zeichen, Unicode-Tags) und unpaarige Surrogate ab; sichtbares Unicode einschließlich Umlauten, Emoji und kombinierenden Zeichen bleibt zulässig.
- **Betroffene Dateien:** `app/android/app/src/main/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupIo.kt`, `app/android/app/src/test/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupIoTest.kt`, `README.md`, `docs/CODEX_CHECKPOINT.md`, diese Checkpointdatei.
- **Tests/CI bei Dokumentation:** Vollständige GitHub-CI [#41119725865](https://github.com/ManuEtt/Dnd/actions/runs/41119725865) auf `da12ce1` erfolgreich; dabei Python-/Backend-/Flutter-/native Gradle-Tests und APK-Builds erfolgreich. Erneute CI nach main-Integration erforderlich, Android-SAF-Realgerät weiterhin ungetestet.
- **Akzeptanz:** Pfad-/Steuerzeichen bleiben verboten; beliebige FORMAT-Codepoints oder einzelne Surrogate werden abgelehnt; bekannte sichtbare Namen bleiben zulässig; die bestehende Gesamtsuite bleibt grün.
- **Migration/Kompatibilität:** keine Änderung an SQLite, JSON, Spielstandsdateien, App-Version, Regeln, Story, Android-Berechtigungen oder Picker-Ablauf.
- **Bekannte Grenzen:** Keine Garantien gegenüber UI-Spoofing durch andere Unicode-Buchstabenähnlichkeiten (Homoglyphen). Ein echter Android-SAF-Gerätetest bleibt notwendig. Parallele README-/Checkpoint-Einträge vor Integration verlustfrei konsolidieren.
- **Nächster konkreter Schritt:** finale CI und die 12+ nativen `JsonBackupIoTest`-Fälle auf PR #421 vollständig prüfen, anschließend Abnahme/Integration nur bei nachgewiesen grünem HEAD und Review.

---

# Chat D D-021 – Verifizierten Grafikimport gegen Symlink-Umleitung absichern (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/fantasy-import-symlink-20261030`.
- **Code-Commit:** `e2d28c1e35be405a8e09cd86a0e6f249259f2799`.
- **Pull Request:** [#409](https://github.com/ManuEtt/Dnd/pull/409), initial Draft.
- **Ausgangsproblem:** `Path.exists()` liefert für einen hängenden Symlink `False`; `Path.write_bytes()` würde externe Zielpfade indirekt erzeugen. Auch symlink-basierte Assets-Verzeichnisse konnten den Import umleiten.
- **IMPLEMENTIERT:** `ensure_safe_destination` prüft den Projektzielordner und jeden Pfadbestandteil auf Symlinks, während der ZIP-Analyse und vor/nach dem Erstellen von Verzeichnissen; neue Dateien mit `open("xb")` exklusiv erzeugen statt Links zu folgen oder bestehende Dateien zu überschreiben.
- **Geänderte Dateien:** `scripts/import_complete_fantasy_assets.py`, `scripts/tests/test_import_complete_fantasy_assets.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** gültiger erstmaliger und idempotenter Import, symlink-basiertes Zielverzeichnis, dangling Symlink am Assetziel und Symlink als Projektziel; bisherige negative Daten-/Checksum-Tests bleiben.
- **GETESTET:** Code und Tests auf PR-Branch gesichert; vollständige CI auf finalem Head noch nicht als Erfolg verifiziert.
- **NICHT GETESTET:** vollständiger Python-/Backend-/Flutter-/Android-Durchlauf, APK-/Release-Paketierung und realer Gerätetest bis zur CI-Abnahme.
- **BLOCKIERT:** GitHub-DNS für lokalen Checkout; GitHub-Connector sowie Actions funktionieren.
- **Migrationen:** keine Änderungen an Spielständen, SQLite-/JSON-Dateiformaten oder App-/SRD-Version.
- **Koordination:** Dateipfade aller zum Start offenen PRs #387–#408 geprüft; keine technischen Überschneidungen, gemeinsame README und Checkpoints vor Merge verlustfrei konsolidieren. Keine fremden Branches verändert oder gelöscht.
- **Vorgänger:** PR #401 und #402 vollständig CI-grün und zur Review freigegeben. PR #406 zuletzt weiter im vollständigen Android-Build in Prüfung, kein automatischer Merge.
- **Nächster Schritt:** finalen GitHub-Actions-Lauf von #409 abnehmen, etwaige Fehler auf diesem Branch korrigieren und bei vollständigem Erfolg zur Review freigeben.

---

# Chat D D-022 – Fehlertoleranter SRD-Qualitätscheck (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/srd-audit-malformed-records-20261030`.
- **Code-Commit:** `248500247eb98f1cbde46d29448a9ca3303878e3`.
- **Pull Request:** [#410](https://github.com/ManuEtt/Dnd/pull/410), initial Draft.
- **Ausgangsproblem:** Fehldatentypen in ansonsten gültigen SRD-Inventur-JSONs konnten beim Audit `TypeError` oder `KeyError` auslösen; Fehlerdiagnosen gingen verloren.
- **IMPLEMENTIERT:** sichere Enum-/Datentypprüfungen in `validate_matrix`/`validate_entities`, robustes Einlesen von Katalogreferenzen und Inventarlücken, Hash-/Duplikatchecks nur für gültige Metadaten; `main` bricht nach Validierungsfehlern vor der statistischen Auswertung mit Exitcode 1 ab.
- **Dateien:** `scripts/srd_coverage.py`, `scripts/tests/test_srd_requirements_matrix.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Tests:** vier neue negative Testmethoden für unhashbare Requirement-Felder, kaputte Katalogeinträge, Entity-Datentypen und Nicht-Objekt-Wurzeltypen. Positive Bestandsinventur bleibt unverändert.
- **GETESTET:** Implementierung und Regressionstests committed und in PR gesichert; vollständige CI noch nicht als grün belegt.
- **NICHT GETESTET:** finale Python-/Backend-/Flutter-/Android-/APK-Suite und Realgerät bis zur erfolgreichen GitHub-CI.
- **Migrationen:** keine; SRD-Quellen, Spielregeln, SQLite/JSON, Spielstände und Appversion unverändert.
- **Koordination:** alle 21 beim Start offenen PRs geprüft; keine Änderungen an den zwei technischen Skript-/Testdateien in fremden PRs. README und zentralen Checkpoint nur verlustfrei gemeinsam integrieren.
- **Vorarbeiten:** PRs #401, #402, #406 und #409 vollständig CI-erfolgreich und zur Review freigegeben; kein Merge in `main`.
- **Nächster Schritt:** endgültigen Actions-Lauf für #410 auf letztem SHA prüfen, Fehler auf dem eigenen Branch beheben und erst bei vollständigem Grün zur Review freigeben.

---

# Chat D D-018 – Modulwurzeln fail-closed prüfen (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/boundary-module-presence-20261030`.
- **Code-Commit:** `8a14e706deeceff2fc5709cfdc928e5e25c3115b`.
- **Pull Request:** [#401](https://github.com/ManuEtt/Dnd/pull/401), Draft.
- **Problem:** `check_repository()` brach nur bei fehlendem Story-Ordner ab; ein fehlender Domain-Ordner, eine Datei statt Modulverzeichnis oder symlink-basierte Modulwurzel konnte den Importgrenzen-Prüfauftrag umgehen oder entwerten.
- **IMPLEMENTIERT:** Beide Modulwurzeln müssen echte, nicht-symlinked Verzeichnisse sein; sonst Rückgabe von Fehlern und kein erfolgreiches `OK`. Danach unveränderte rekursive Import- und Whitelist-Prüfung.
- **Geänderte Dateien:** `scripts/check_domain_boundaries.py`, `scripts/tests/test_domain_boundaries.py`, `scripts/tests/test_nested_domain_boundaries.py`, dazu additive Einträge in `README.md`, `docs/CODEX_CHECKPOINT.md` und diesem Checkpoint.
- **Regressionen:** beide Modulwurzeln fehlen; nur Domain fehlt; reguläre Datei statt Story-Verzeichnis; Story-Modul als Symlink; gültige Modulverzeichnisse; gültige verschachtelte Story-Imports mit vollständiger Fixture.
- **GETESTET:** zum Zeitpunkt dieses Checkpoints keine tatsächliche vollständige Testausführung. Der Workflow wurde über Skriptpfadänderungen ausgelöst; finale Ergebnisse gesondert prüfen.
- **NICHT GETESTET:** vollständige Python-, Backend-, Flutter-, Android-CI/Debug-APK, native Tests und Realgerät; keine grünen Resultate unterstellen.
- **BLOCKIERT:** GitHub-DNS-Checkout im lokalen Container fehlgeschlagen; Flutter und Dart lokal nicht verfügbar.
- **Migrationen:** keine; unveränderte SQLite-/JSON-Spielstände und Appversion.
- **Koordination:** offene PRs #387–#399 ändern nicht die drei technischen Dateien dieses Pakets; gemeinsame README-/Checkpoint-Zeilen vor späterer Integration additiv bewahren.
- **Nächster konkreter Schritt:** finale GitHub-Actions-CI auf dem Dokumentations-HEAD verifizieren, dann bei grüner Gesamt-CI und konfliktfreier Abnahme Draft prüfen und gegebenenfalls zur Review freigeben. Keine fremden PRs automatisch mergen.

---

# Chat D D-019 – Vollständig installiertes Android-NDK bei Retry bewahren (30.10.2026)

- **Basis-main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Arbeitsbranch:** `fix/chat-d/preserve-installed-ndk-20261030`.
- **Code-Commit:** `0999d7a44d75233a6091b0808b9ab60c740e5412`.
- **Pull Request:** [#402](https://github.com/ManuEtt/Dnd/pull/402), bis zur finalen CI im Draft.
- **Problem:** Ein fehlgeschlagenes SDK-Installationskommando löschte vor jedem weiteren Versuch auch ein bereits installiertes `ndk;27.0.12077973`, obwohl der Fehler durch andere Pakete verursacht sein konnte.
- **IMPLEMENTIERT:** Vor dem NDK-Cleanup auf `source.properties` prüfen; ohne Marker unvollständiges NDK entfernen, mit Marker Daten bewahren. Download-Staging und Android-Cache wie bisher bereinigen.
- **Dateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanz:** Zwei zusätzliche Fälle (vorinstalliertes NDK, transient/dauerhaft gescheiterter `sdkmanager`) müssen NDK bewahren; bestehende Fälle müssen unvollständiges NDK entfernen, Cache bereinigen, Retry/Fehlercodes erhalten.
- **GETESTET:** Code und Tests in GitHub gesichert; kein lokaler Gesamttest bestätigt.
- **NICHT GETESTET:** CI auf finalem Commit, vollständiges Backend/Flutter/Android, APK, natives Gradle und Realgerät.
- **BLOCKIERT:** GitHub-DNS nicht im lokalen Container auflösbar; lokale Toolchain/Checkout fehlen.
- **Migrationen:** keine; SQLite-/JSON-Version, Spielstände, Regel-/Storymodule und Appversion unverändert.
- **Koordination:** bei Start alle offenen PRs #387–#401 geprüft, technische Dateipfade überschneidungsfrei; gemeinsam genutzte README-/Checkpoint-Dateien vor Integration verlustfrei konsolidieren.
- **Vorgänger PR #401:** Code-/Doku-Commit `0544c238c39da11b4f18e77a70c1cb0af10b4bbd` vollständig erfolgreich in [Actions #41007222064](https://github.com/ManuEtt/Dnd/actions/runs/41007222064), zur Review bereit, nicht gemergt.
- **Nächster Schritt:** finale CI von #402 auf exakt dem letzten Commit abnehmen und nur bei vollständigem Erfolg zur Review freigeben. Kein automatischer Merge fremder oder ungeprüfter PRs.

---

# Chat D D-020 – Quell-ZIP-Exklusivsperre auf aktuellen Main integriert (29.10.2026)

- **Basis:** `55fe44475a113943c6310ec16a8ffb481185f4e9`,
  bestehender PR-Head `5d5d615d9fc6b8c5152cc5fae1cb1725f1fc4758`.
- **IMPLEMENTIERT:** exklusives Ausgabe-Lock umfasst ZIP- und
  Prüfsummenveröffentlichung sowie Rollback; konkurrierende Ausgaben
  blockieren fail-closed. Drei neue Regressionen.
- **GETESTET:** ursprünglicher PR-Head in
  [CI #40918352502](https://github.com/ManuEtt/Dnd/actions/runs/40918352502)
  mit **36/36** Schritten erfolgreich.
- **OFFEN:** kombinierte CI nach dokumentationstreuer Main-Aufnahme;
  reale Mehrprozess-Runner, Windows, Android-Gerät.
- **KOMPATIBILITÄT:** kein Produkt-/Speicher-/Schemawechsel.
- **STATUS:** [PR #391](https://github.com/ManuEtt/Dnd/pull/391)
  reviewbereit; kein automatischer Produkt-Merge.

---

# Chat D D-020 – Unix-Typkontrolle für Alpha-APKs (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/apk-entry-types-20261030`.
- **Code-Commit:** `df45e36d78f2fba2372df4fec462a6df6eb5f7a6`.
- **Pull Request:** [#406](https://github.com/ManuEtt/Dnd/pull/406), Draft bis finaler CI.
- **Ausgangsproblem:** CRC-valide ZIP-Einträge können Unix-FIFOs, Devices, Sockets oder eine Verzeichnisdatei mit Dateinamen wie `libapp.so` deklarieren. Die Alpha-APK-Prüfung sperrte bisher nur Symlinks und unsichere Namen.
- **IMPLEMENTIERT:** Unix-ZIP-Modustypen nur als reguläre Datei, Verzeichnis oder ohne bekannten Typ akzeptieren; Typ-/Namens-Widersprüche abweisen. Bestehende Symlink-Prüfung unverändert.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** vier unzulässige Unix-Sonderdateitypen; Verzeichnis statt Pflichtbibliothek; gültige Unix-Regulärdatei plus Verzeichnis; bestehende APK-Symlink-/ZIP-/Archivtests.
- **GETESTET:** Implementierung und Tests auf GitHub gesichert; vollständige CI noch nicht als erfolgreich bestätigt.
- **NICHT GETESTET:** Python-/Backend-/Flutter-/Android-Gesamtsuite auf finalem Commit und Gerätetest.
- **BLOCKIERT:** lokaler GitHub-Checkout wegen DNS nicht möglich. GitHub Actions verfügbar.
- **Migrationen:** keine; alle vorhandenen Spielstände, SQLite- und JSON-Formate unverändert.
- **Koordination:** zum Start alle PRs bis #405 geprüft; keine betroffene technische Datei bereits durch fremde PRs in Arbeit. Gemeinsame README-/Checkpoint-Änderungen später verlustfrei konsolidieren. Keine automatischen Merges/Löschungen.
- **Vorarbeiten:** #401 und #402 auf jeweiligem finalem Commit erfolgreich per GitHub Actions geprüft und zur Review freigegeben; weiterhin nicht in `main` integriert.
- **Nächster Schritt:** komplette PR-CI #406 am finalen Head verifizieren, Fehler auf demselben Branch reparieren und bei Grün zur Review freigeben. Keine produktive Signatur oder echten Gerätetests behaupten.
# Chat D D-023 – Remote-Backend PUBLIC_ORIGIN strikt prüfen (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/backend-public-origin-20261030`.
- **Code-Commit:** `7ffa749d8be11ff9a518faaf8a65fc86f940dad1`.
- **Pull Request:** [#411](https://github.com/ManuEtt/Dnd/pull/411), zunächst Draft.
- **Problem:** `PUBLIC_ORIGIN` akzeptierte HTTPS-Adressen mit Pfad, Query oder Fragment, obwohl nur ein reiner Serverursprung vorgesehen ist.
- **IMPLEMENTIERT:** HTTPS-/Credentials-Checks um `pathname === '/'`, leeren `search` und leeren `hash` erweitern. Bestehende erlaubte Ursprünge mit optionalem Port erhalten.
- **Dateien:** `backend/src/config.ts`, `backend/test/backend.test.ts`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** gültige Ursprünge mit/ohne Schrägstrich und mit Port; ungültige Pfade, Query, Fragmente, Benutzerinformationen und HTTP.
- **GETESTET:** Code, Regressionstests und Checkpoints auf PR-Branch gesichert; CI auf finalem Head noch nicht abgeschlossen.
- **NICHT GETESTET:** finale Backend-/Flutter-/Android-Gesamtsuite und realer Reverse-Proxy-/Gerätetest.
- **BLOCKIERT:** lokaler GitHub-Checkout wegen DNS nicht möglich; GitHub-Connector und Actions sind verfügbar.
- **Migrationen:** keine; Spielstände und SQLite-/JSON-Dateien bleiben erhalten, kein SRD-/Appversionswechsel.
- **Koordination:** alle offenen PR-Dateipfade geprüft und keine technischen Überschneidungen; README/zentralen Checkpoint vor Merge verlustfrei konsolidieren. Keine fremden Branches verändert.
- **Vorgänger:** #401, #402, #406, #409 vollständig CI-grün und zur Review freigegeben. #410 beim letzten Abruf im Android-CI-Lauf, kein automatischer Merge.
- **Nächster Schritt:** finale GitHub-Actions-Abnahme für #411; Fehler auf eigenem Branch korrigieren, danach zur Review freigeben, keine ungeprüfte Integration.
# Chat D D-019 – Ressourcenbegrenzung in der Projektvorprüfung (29.10.2026)

- **Main-SHA bei Beginn:** `fde0ef6ed8b419d6a31c701a03aa05d61994c352`.
- **Eigener Branch:** `fix/chat-d/bounded-metadata-preflight-20261029`.
- **Code-Commits:** `76ffccf718ffd0f807c0b8a90d0545b4f2308a50`,
  `d32e318c6f00782ccbd4deed64a4999235ec02df`.
- **Ausgangsproblem:** Metadaten-JSON, Gradle-Properties und `gradlew`
  wurden im Vorabprüfer unabhängig von tatsächlicher Dateigröße ganz
  eingelesen. Beschädigte, extrem große Uploads konnten Ressourcen
  verschwenden, ehe Flutter/Android-Tests beginnen.
- **IMPLEMENTIERT:** `_read_bounded_utf8` begrenzt den tatsächlichen
  Leseumfang auf höchstens Limit+1 Byte für JSON (16 MiB) und Properties
  (64 KiB); kein nur auf `stat` basierender Schutz. Das Launcher-Shebang
  wird per `readline(4097)` mit LF- und CRLF-Prüfung geprüft.
  Bestehende Datenformate und normale Projektdateien unverändert.
- **Dateien:** `scripts/verify_project.py`,
  `scripts/tests/test_verify_project.py`, `README.md`,
  `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanzkriterien:** beide übergroßen JSON-Dateien abweisen;
  übergroße Properties abweisen; ein gültiges kurzes Launcher-Shebang
  bei 64-MiB-Testdatei ohne `Path.read_bytes()` verarbeiten; zu langes
  Shebang abweisen; ursprüngliche Positiv- und Negativtests bestehen.
- **GETESTET:** vorherige Main-CI
  [#40867945743](https://github.com/ManuEtt/Dnd/actions/runs/40867945743)
  erfolgreich, **nicht** diese Änderungen. Zu Beginn keine offenen PRs.
- **NICHT GETESTET:** neue vollständige CI, Backend, Flutter, Android,
  natives APK-Packaging und Realgerät auf diesem Branch.
- **BLOCKIERT:** vollständiger lokaler Checkout durch GitHub-DNS
  nicht verfügbar; Flutter-/Dart-SDK nicht installiert.
- **Grenze:** keine neue racefreie Verifikation gegen während der
  Prüfung ausgetauschte Symlinks oder Dateien; nur Lesegrößen-Begrenzung.
- **Kompatibilität:** keine SQLite-/JSON-/Schema-/Versionsmigration.
- **Nächster Schritt:** CI auf finalem PR-Commit abnehmen; danach
  aktuelle Main-/PR-Dateien vor Review und Integration erneut prüfen.
# Chat D D-021 – Checkpoint-Veröffentlichung exklusiv sperren (29.10.2026)

- **Basis-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/checkpoint-publish-lock-20261029`.
- **Code-Commit:** `cc2c557ea6f3eedb1e2aacf0fa761f70574528a2`.
- **Problem:** Parallele `create_checkpoint`-Aufrufe auf dasselbe
  Verzeichnis konnten das versionierte Checkpoint-Set und seine stabilen
  `Wuerfelraunen_LATEST_Vollprojekt.zip`- bzw. `SHA256SUMS.txt`-
  Aliase gegenseitig überschreiben.
- **IMPLEMENTIERT:** Mit `mkdir` atomar beanspruchtes
  `.checkpoint.lock` über temporäre Erzeugung, Prüfung,
  historische Dateihashes, veröffentlichte Versionen und beide Aliase.
  Zweiter Lauf scheitert fail-closed, ohne fremde Sperren oder bereits
  veröffentlichte Dateien anzufassen. Eigener Lock wird in `finally`
  freigegeben; harte Crash-Sperren bleiben zur manuellen Prüfung.
- **Technische Dateien:** `scripts/create_checkpoint.py`,
  `scripts/tests/test_create_checkpoint.py`.
- **Dokumentation:** `README.md`, `docs/CODEX_CHECKPOINT.md`,
  `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Tests:** Drei neue Regressionen (vorhandenes Lock,
  konkurrierender Aufruf vor ZIP-Veröffentlichung, `KeyboardInterrupt`
  und sicherer Retry). Bestehende Manifest-/Git-Patch-/Symlink-/
  Integritätstests bleiben aktiv.
- **GETESTET:** vorherige Main-CI, **nicht** die neue Branch-CI.
- **NICHT GETESTET:** neuer vollständiger CI-Run, Windows,
  externe Mehrprozess-Rennen, Realgerät.
- **KOMPATIBILITÄT:** keinerlei Änderung an Spielständen,
  Regelsystem, Datenbank, JSON oder App-Version.
- **KOORDINATION:** PRs #387, #388, #389, #391, #392 und #394
  vor Paketstart überprüft; keine technischen Dateiüberschneidungen.
  README und zentraler Checkpoint beim späteren Merge additiv bewahren.
- **NÄCHSTER SCHRITT:** CI auswerten, neue PRs prüfen, Review-Freigabe.
# Chat D D-024 – Fantasy-Button-Generierung sicher veröffentlichen (30.10.2026)

- **Ausgangs-Main:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Branch:** `fix/chat-d/fantasy-button-output-safety-20261030`.
- **Code-Commit:** `69d691a58fb12dfc850920d2c1e0f7960c4084de`.
- **Pull Request:** [#412](https://github.com/ManuEtt/Dnd/pull/412), Draft bis abschließender CI.
- **Ausgangsproblem:** `Path.write_bytes()` konnte eine vorhandene Button-PNG durch einen abgebrochenen Schreibvorgang beschädigen oder über vorhandene Symlinks in fremde Verzeichnisse schreiben; auch `mkdir(parents=True)` konnte über Symlink-Vorfahren umgeleitet werden.
- **IMPLEMENTIERT:** bekannten Symlinks an allen vorhandenen Ausgabepfad-Komponenten, direkt vor/nach `mkdir` und vor der Veröffentlichung ausweichen; nur reguläre Ausgabedateien zulassen. Vollständig generierte PNGs temporär speichern und per `os.replace` atomar veröffentlichen, Staging stets aufräumen; Dateimodus bestehender PNGs erhalten.
- **Geänderte Dateien:** `scripts/generate_fantasy_buttons.py`, `scripts/tests/test_generate_fantasy_buttons.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanz/Regressionen:** bestehende 30-PNG-/Reproduzierbarkeitstests sowie fünf neue Tests gegen verlinktes Zielverzeichnis, verlinkten Vorfahr, PNG-Symlink, fehlgeschlagenen atomaren Publish und nicht-reguläre Ausgabedatei.
- **GETESTET:** Branch-Commit und PR angelegt; vollständiger CI-Lauf auf finalem Commit noch nicht als Erfolg bestätigt.
- **NICHT GETESTET:** finale Python-/Backend-/Flutter-/Android-/APK-/Release-Kette, Realgerät.
- **BLOCKIERT:** GitHub-DNS für lokalen Checkout; CI über GitHub Actions verfügbar.
- **Migrationen:** keine; kein Einfluss auf Spielstände, SQLite/JSON, SRD/Story oder Appversion.
- **Koordination:** alle offenen PRs bis #411 überprüft, keine technischen Dateipfad-Überschneidungen. Gemeinsam verwendete README-/Checkpoint-Dateien erst bei Integration additiv abgleichen; keine fremden Branches verändert, kein Merge.
- **Vorgänger:** #401, #402, #406, #409 und #410 vollständig CI-grün und zur Review freigegeben; #411 beim letzten Abruf noch im Android-Build.
- **Nächster Schritt:** CI für finalen #412-Commit vollständig abnehmen; bei Fehlern auf eigenem Branch korrigieren, andernfalls PR zur Review freigeben.

---

# Chat D – Integration von PR #358 nach Checkpoint-Fix #363 (29.10.2026)

# Chat D D-018 – Main-/Referenzabgleich bei Branch-Bereinigung (30.10.2026)

- **Ausgangs-main-SHA:** `55fe44475a113943c6310ec16a8ffb481185f4e9`.
- **Eigener Branch:** `fix/chat-d/retire-main-recheck-20261030`.
- **Code-/Testcommit:** `b33ef1597630d2e6e896a97072a22da0b2101782`;
  **Pull Request:** [#419](https://github.com/ManuEtt/Dnd/pull/419), Draft.
- **Ausgangsproblem:** Das historische, allowlistbasierte Cleanup prüfte den
  `main`-SHA nur beim Start und behauptete nach DELETE ohne GET-Ergebnis
  eine erfolgreiche Entfernung.
- **IMPLEMENTIERT:** Erneute `main`-Konsistenz-, Branchschutz- und
  Compare-Prüfung unmittelbar vor tatsächlichem DELETE; danach
  branchspezifisches GET mit Fehler bei noch vorhandener Referenz.
- **Betroffene Dateien:** `scripts/retire_merged_branches.py`,
  `scripts/tests/test_retire_merged_branches_execution.py`,
  `README.md`, `docs/CODEX_CHECKPOINT.md`,
  `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Regressionen:** sechs neue vollständig gemockte Positive-/Negative-Tests
  (Löschung, geänderter main, Protection, Divergenz, wirkungsloser DELETE,
  Standard-Dry-Run). **Noch kein Test als erfolgreich ausgeführt belegt.**
- **CI:** finale GitHub Actions noch auf PR-HEAD zu verifizieren.
- **BLOCKIERT:** Lokaler Repository-Checkout per DNS und Flutter-/Dart-SDK.
- **Migration:** keine; keine Flutter-/Backend-Produkt- oder
  SQLite-/JSON-Spielstandsänderung. Keine echten Branchlöschungen.
- **Grenze:** nur Vorab-Race-Reduktion, kein atomarer DELETE-Lease.
- **Koordination:** 30 anfänglich offene PRs abgeglichen; beide
  Python-Fachdateien waren unbelegt. README-/Checkpoint-Dokumentation
  vor Integration mit den anderen Chats additiv zusammenführen.
- **Nächster Schritt:** vollständigen Test-/Actions-Status des finalen
  PR-Commits prüfen und bei Fehlschlag gezielt korrigieren.

---


## Integrationskandidat 29.10.2026 – Chat D

Zusammengeführte Fachpakete: [#378](https://github.com/ManuEtt/Dnd/pull/378), [#380](https://github.com/ManuEtt/Dnd/pull/380), [#381](https://github.com/ManuEtt/Dnd/pull/381), [#384](https://github.com/ManuEtt/Dnd/pull/384). Die ursprünglichen Branch-HEADs, PR-Beschreibungen, Tests, bekannte Grenzen und Statusmeldungen sind im [Integrationsjournal](INTEGRATION_20261029.md) mit Git-Historie dokumentiert. **Dieser Stand ist weder auf main integriert noch gemeinsam CI-abgenommen; Drafts sind nicht freigegeben.** Bisherige Checkpoint-Einträge bleiben erhalten.


- **Stand:** Alpha-Release-Lock in `scripts/prepare_alpha_release.py` (3 neue Tests), vorherige vollständige CI `40730971955` auf `1d7b1723` erfolgreich; kombinierter Head benötigt erneute CI.
- **Ausgangsbranch:** `fix/chat-d/alpha-release-version-lock-20261028`; **Integrationsbasis:** `b5f469f2163c1d60a63761e0a63434f4359e5e2a` enthält aktuelle Hauptbranch-Arbeit und PR #363. PR #358 bleibt bis gemeinsamer CI im Draft.
- **Risiko:** Lock-Verzeichnis bleibt nach hartem Crash fail-closed; gleichzeitige externe Runner und Geräteinstallation nicht geprüft. Keine SQLite-/JSON-Migration, bestehende Alpha-Artefakte unverändert.
- **Nächster Schritt:** vollständige GitHub Actions auf finalem Head, erst dann integrieren.

---

# Chat D D-017 – Sichere Checkpoint-Prüfsummenhistorie (28.10.2026)

- **Main-Basis:** `854ca85c0234c508f34f00cdbfbef2e10554ca13`; **Branch:** `fix/chat-d/checkpoint-history-safe-names-20261028`.
- **Problem:** Historische Checkpoint-Einträge wurden über `Path.is_file()` gesammelt (folgt Symlinks) und ihre Namen ohne Prüfungsnormalisierung in `SHA256SUMS.txt` geschrieben. Ein fremdes Ziel oder Zeilenumbruch kann so die Prüfsummenliste verfälschen bzw. einen externen Dateizugriff verursachen.
- **IMPLEMENTIERT:** `previous_checkpoint_files()` lässt ausschließlich sichere, reguläre historische Artefakte zu; invalides Inventar bricht vor dem Ersetzen der Version/Stable-Aliases ab.
- **Tests:** Drei neue negative Fälle (Symlink auf externe Datei, Zeilenumbruch, Verzeichnis mit ZIP-Endung) prüfen Ablehnung und unveränderte zuvor veröffentlichte Aliases. Alte positive Historienprüfung bleibt.
- **GETESTET:** Code-/Teständerungen über GitHub-Connector gesichert; tatsächliche Testausführung folgt über CI.
- **NICHT GETESTET:** Python-/Backend-/Flutter-/Android-Gesamtsuite und Realgerät.
- **BLOCKIERT:** Lokaler GitHub-DNS-Checkout und Flutter-/Dart-SDKs nicht vorhanden.
- **NOCH NICHT IMPLEMENTIERT:** Atomare Lock-/Race-Protektion für alle extern manipulierbaren Artefaktordner; diese Patch prüft Dateityp zum Auflistungszeitpunkt, keine No-Follow-Dateideskriptoren beim späteren Hashing.
- **Keine Migration:** Spielstands-/SQLite-/JSON-/Appversion unverändert.
- **Geänderte Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Nächster Schritt:** finale CI/PR-Abnahme der drei Regressionen sowie normaler Android-Gates, bevor über einen Merge entschieden wird.

---

# Chat D D-016 – Dart-Teilbibliotheken und Story-/Regelgrenzen (28.10.2026)

- **Basis-`main`:** `ab8bef62039a2c4df04ee0cbecf0baebfefc8d78`; **Branch:** `fix/chat-d/dart-part-boundary-20261028`; **Codecommit:** `4690b591dbf3664824981bb4fec5844a48d8bfa2`; **Pull Request:** [#360](https://github.com/ManuEtt/Dnd/pull/360) (Draft).
- **Ausgangsproblem:** `check_domain_boundaries.py` erkannte `import`/`export`, aber nicht `part`/`part of`. So konnten Regel-/Storydateien unbemerkt als Bibliotheksteile referenziert werden.
- **IMPLEMENTIERT:** Der Prüfer liest beide URI-basierten Direktiven einschließlich Kommentare und verbietet grenzüberschreitende Teilbibliotheken auch für bisher zulässige Shared-Model-/Fassaden-Imports. Zulässige lokale Parts bleiben erlaubt.
- **Akzeptanzkriterien:** Domain→Story und Story→Domain per `part` und `part of` verboten; Package-Aliase/Whitelist umgehen die Sperre nicht; lokale Parts und erlaubter Model-Import funktionieren.
- **Regressionen:** Fünf neue Testmethoden in `scripts/tests/test_domain_boundaries.py` (positive und negative Fälle).
- **GETESTET:** Fünf Parser-Stichproben mit lokalem Python erfolgreich. Keine vollumfänglichen Repo-Testresultate behauptet.
- **NICHT GETESTET:** komplette Python-/Backend-Suite, Flutter-/Dart-Analyse und Tests, Android-Build/native Tests, vollständige CI auf finalem PR-HEAD, Realgerät.
- **BLOCKIERT:** kein GitHub-Checkout via lokalen DNS und kein Flutter-/Dart-SDK. GitHub Actions separat prüfen.
- **Kompatibilität und Migration:** App-/Story-/Domaincode, SQLite, Kampagnen-JSON und Versionsdaten unverändert; keine Migration.
- **Technische Dateien:** `scripts/check_domain_boundaries.py`, `scripts/tests/test_domain_boundaries.py`. Zusätzliche additive Dokumentation in README und zentralem/persönlichem Checkpoint.
- **Koordination:** offene PRs #353/#355/#356/#357/#358 technisch überschneidungsfrei. Gemeinsame README-/Checkpoint-Änderungen vor Merge verlustfrei abgleichen; keine fremden PRs automatisch mergen.
- **Nächster Schritt:** Finale PR-CI des aktuellen HEAD samt allen neuen Regressionen und Android-Build verifizieren und nur bei Erfolg zur Review freigeben.

---

# Chat D D-014 – Bedingte Dart-Imports/Exports an Architekturgrenzen (27.10.2026)

- **Basis-main:** `8239f5e71ec6b229a2a0883500adaf431bb70087`, Branch `fix/chat-d/conditional-dart-boundaries-20261027`.
- **Ausgangsproblem:** `scripts/check_domain_boundaries.py` prüfte bei `import` und `export` nur die erste URI. Dart bietet `if (dart.library.io)` / `if (dart.library.html)` bedingte Dateivarianten, die je nach Plattform die Story-/Regelgrenze unbemerkt hätten überschreiten können.
- **IMPLEMENTIERT:** Jede bedingte Datei-URI derselben Import-/Exportanweisung durchläuft dieselbe bestehende Story-/Regel- und Package-URI-Prüfung. Mehrere `if`-Alternativen, Zeilenumbrüche, Dart-Kommentare zwischen Direktivenbestandteilen und konfigurierte String-Vergleiche werden erfasst. Die eng erlaubten Story-Fassadenimports bleiben auf genau ihre bekannten relativen Pfade beschränkt. Framework-/Dart-Bibliotheken werden nach den vorhandenen Regeln behandelt.
- **TESTS:** Neun Python-Regressionen für Domain→Story (relative/package URI), mehrfach bedingten Export, unveränderte Whitelist, Story→Dart-Plattform, Vergleichsbedingung, erlaubte Alternativen, Kommentare/Text ohne Importwirkung sowie bedingte Imports/Exports mit echten Block-/Zeilenkommentaren. Isolierte Regex-Stichprobe lokal ausgeführt; komplette Repository-Python- und Android-CI auf dem finalen Commit noch ausstehend.
- **VERSIONEN:** Flutter-App, Backend, SRD-Regelcode, SQLite-Schema 2, Kampagnen-JSON-Schema 1 bleiben unverändert; keine Migration.
- **KOORDINATION:** Bei Paketbeginn offene PRs #287–#312 geprüft. #311 (anderes Chat-D-Paket) bearbeitet `scripts/prepare_alpha_release.py` und dessen Tests, nicht die zwei hier geänderten Prüfdateien. README/zentraler Checkpoint nur additiv ändern und bei späteren Merges konsolidieren. Fremde Branches und PRs nicht bearbeiten.
- **BLOCKIERT/UNGETESTET:** endgültige GitHub Actions auf PR-HEAD, echte Android-Installation und Integration nach Main. Externer Branch-Cleanup-Lauf auf Main war unabhängig hiervon fehlgeschlagen; kein Code dieses Pakets betroffen.
- **NÄCHSTER SCHRITT:** PR-CI auf exakter SHA prüfen; gegebenenfalls nur eigenen Branch reparieren, anschließend aktuelle Main- und PR-Änderungen vergleichen.

---

# Chat D D-013 – APK-ZIP-Bomb-Abwehr vor Alpha-Veröffentlichung (27.10.2026)

- **Ausgangs-main:** `f9b2f72a4bf8e4216bf8baac60c7f92c4a8a997f`, Branch `fix/chat-d/alpha-apk-zipbomb-guard-20261027`. Würfelraunen `0.8.42+92`, SQLite 2, Kampagnen-JSON 1 unverändert.
- **Problem:** `scripts/prepare_alpha_release.py:validate_arm64_apk` durchlief `ZipFile.testzip()` ohne vorgelagerte Größen-/Kompressionsbegrenzung. Dadurch hätte eine manipulierte APK mit vielen oder hochkomprimierten ZIP-Einträgen bei der Verifikation sehr viel Zeit/Ressourcen beanspruchen können.
- **IMPLEMENTIERT:** Fail-Closed-Limits: APK-Datei höchstens **512 MiB**, ZIP höchstens **20.000 Einträge**, Summe der angegebenen entpackten Größen höchstens **1 GiB**; Einträge ab **1 MiB** dürfen nicht mehr als **1000-fach** expandieren (laut ZIP-Zentralverzeichnis). Die Limits werden vor `testzip()` geprüft. Bisherige Erkennung von duplizierten/unsicheren Pfaden, Symlinks, CRC-Schäden und fehlenden oder leeren Android-ARM64-Pflichtbibliotheken bleibt bestehen.
- **REGRESSIONEN:** Vier negative Python-Fälle: auf Datenträger zu große APK (ZIP-Prüfer darf nicht geöffnet werden), hochkomprimierter Deflate-Eintrag, fiktive zu große entpackte Gesamtsumme, ZIP mit überzähliger Eintragsliste. Die drei letzten Tests verlangen Ablehnung vor `testzip()`. Normale bestehende positive Release-Tests bleiben unverändert.
- **Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/CODEX_CHECKPOINT.md`, `README.md`. Codecommit `daea8b78d441b30c93fa8e825a5c2708ff104302`; Regressionen `912a662ed54dc8fa520a59d366bb4654a93c80ae`.
- **GETESTET:** Vorgänger-PR #258 vollständig erfolgreich [GitHub-CI #40391878647](https://github.com/ManuEtt/Dnd/actions/runs/40391878647), 36/36 Schritte; PR #258 wurde in Main gemergt. Das belegt **nicht** D-013.
- **NICHT GETESTET:** Neue Python-/Flutter-/Backend-/Android-/Alpha-CI auf finaler D-013-SHA, reale Android-Geräte, produktive APK-Signatur, alte Installationen. Kein lokaler vollständiger Checkout wegen GitHub-DNS-Ausfall.
- **BLOCKIERT:** CI des neuen PR-HEADs und Abgleich gegen inzwischen verändertes Main. Keine fremden PRs/Branches berührt oder automatisch gemergt.
- **KEINE MIGRATION:** Reine Alpha-Release-Prüfung, weder Spielregeln noch Story-/KI- oder SQLite-Code verändert; Schema 2 und Kampagnenformat 1 bleiben erhalten.
- **NÄCHSTER SCHRITT:** PR-CI auf exaktem Dokumentations-HEAD abnehmen, Fehler ggf. im eigenen Branch korrigieren, vor Freigabe neuen Main-HEAD und offene PRs erneut prüfen. Ein echter APK-Release ersetzt keine Geräteprüfung.

---

# Chat D D-014 – Störenden Alt-Workflow deaktivieren (28.10.2026)

- **Ausgangs-main-SHA:** `571edec9455fb32e4991432953c9a2479a6fffb2`.
- **Eigener Branch:** `fix/chat-d/disable-legacy-cleanup-20261028`.
- **PR:** [#329](https://github.com/ManuEtt/Dnd/pull/329) (reviewbereit).
- **Technische Commit-SHAs:** `45236f1b4d595303c19c1cf9e992ba36003026fc`, `c5b223389d75a9949a2bee13386d305bc586102e`; Dokumentation auf demselben Branch ergänzt.
- **Reproduzierter Befund:** Der alte Workflow [40589220593](https://github.com/ManuEtt/Dnd/actions/runs/40589220593) brach mit 404 bei `test/chat-b/story-12-memory-transport-20261027` ab. Der neue SHA-geprüfte Workflow [40589220368](https://github.com/ManuEtt/Dnd/actions/runs/40589220368) hatte diesen Branch nach Archivierung vorher gelöscht.
- **Implementiert:** Alter Workflow nur manuell und schreibgeschützt, ausschließlich informative Ausgabe, keine Branch-/Tag-Schreibzugriffe. Der aktive Nachfolger bleibt unverändert.
- **Geänderte Dateien:** `.github/workflows/retire-verified-branches-20261026.yml`, `scripts/tests/test_retired_cleanup_workflow.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **TESTS:** Drei neue Python-Tests (positiv, adversarial/negativ, Nachfolger); CI auf finalem SHA auf ursprünglichem CI-Commit grün, kombinierte CI neu gestartet, kein lokales Flutter-/Android-SDK.
- **Bekannte Einschränkungen:** Die aktuelle automatische Bereinigung im neueren Workflow ist ein eigenständiger Arbeitsbereich; keine Änderung oder Abnahme ihrer vollständigen Nebenläufigkeitsgarantien. Realgerät/Produktionssignierung nicht getestet.
- **Migration:** Keine, SQLite 2/JSON 1 unverändert.
- **Nächster Schritt:** Finale Python/Backend/Flutter/Android-CI für PR #329 nachweisen, bei Fehlern den eigenen Branch korrigieren und Review erst nach Erfolg anbieten.

---

# Chat D D-013 – Symlink-Sperre bei der Projektübertragungsprüfung (27.10.2026)

- **Ausgangs-main-SHA:** `ff245cc253194cd0858385d535ae7b2c9132bb06`.
- **Branch:** `fix/chat-d/verify-project-symlink-20261027`.
- **Technische Commits:** `4a81596a1bc2b729fe2c8cc739f7a201220f92f6`, `9c910244117ec4f7b3ea6149fedf5e78b279568a`; Dokumentationsstand folgt auf demselben PR-Branch.
- **Pull Request:** [#321](https://github.com/ManuEtt/Dnd/pull/321) (Draft, nicht mergen vor Prüfung).
- **Ausgangsproblem:** `scripts/verify_project.py` akzeptierte vorhandene, nichtleere Pflichtdateien trotz Symlink und konnte bei Backend-JSON/Wrapper-Inhalt auf Dateien außerhalb des hochgeladenen Baums folgen.
- **Implementiert:** Linkprüfung sämtlicher Dateipfad-Komponenten und Skip nachgelagerter Inhaltsprüfungen für Links, ohne Ausgabe von Zielpfaden.
- **Geänderte Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Tests:** Vier neue Regressionstests einschließlich positiver Bestandstest; Ausführung und finale CI **noch nicht nachgewiesen**. Kein lokaler vollständiger Checkout und kein Flutter-/Dart-SDK.
- **CI-Ergebnis:** Neu ausgelöste GitHub-Actions-Läufe auf finale PR-SHA prüfen, Status zum Dokumentationszeitpunkt ausstehend.
- **Bekannte Grenze:** Vorprüfung nicht race-/TOCTOU-sicher bei konkurrierendem Umtausch einer regulären Datei in einen Link.
- **Migration:** Keine. SQLite 2, JSON 1, Produktcode und App-Version unverändert.
- **Nächster konkreter Schritt:** Den Python-Test-Gate und Android-Workflow auf finalem PR-Commit nachweisen, Fehler im selben Branch beheben.

---

# Chat D D-012 – ZIP-Bomb-Schutz bei Gradle-Wrapper-Vorprüfung (26.10.2026)

- **Ausgangs-main:** `67f146e690306b13d490bd8e7fd5636bb187c77e`. **Arbeitsbranch:** `fix/chat-d/gradle-jar-zip-bomb-guard-20261026`. Implementierung `77a431955351e30a1dcf54e0dea7f8ba7b7b497a`, Regressionstests `86634965c6784994ecb731c4bacab476a9f50ffa`.
- **Ausgangsproblem:** `scripts/verify_project.py` prüft die JAR per `ZipFile.testzip()` und lädt danach die Startklasse; ein hochkomprimiertes manipuliertes JAR konnte ohne Begrenzung der Gesamtauspackgröße oder Eintragsanzahl CPU-/Speicheraufwand verursachen.
- **IMPLEMENTIERT:** Vor dem ersten CRC-Lesen maximal 16 MiB komprimierte JAR-Dateigröße, 16 MiB Summe entpackter Einträge und 512 ZIP-Mitglieder verlangen. Bestehende ZIP-Pfad-, Duplikat-, Symlink-, CRC- und Java-Bytecode-Kontrollen bleiben aktiv; bei Überschreitung gilt weiterhin dieselbe knappe Benutzerfehlermeldung ohne Dateiinhalte.
- **TESTS ERGÄNZT:** Zu große JAR-Datei vor ZIP-Öffnung; Deflate-ZIP-Bomb-Regression mit Mock, der einen unerwarteten `testzip()`-Aufruf erkennen würde; ZIP mit zu vielen Einträgen; positiver Test gegen unverändertes originales Gradle-Wrapper-JAR. Bestehende Upload-/Kopiertests weiter aktiv.
- **TESTSTATUS:** GitHub-CI für diesen Branch ist gestartet/noch auf dem exakten finalen HEAD zu verifizieren. Keine lokalen Vollprojekttests, da der Container das GitHub-Repository nicht per DNS auschecken kann. Früheres erfolgreiches GitHub-CI von PR #246 gehört zu D-011, nicht zu diesem Paket.
- **KOMPATIBILITÄT:** Nur `scripts/verify_project.py` und `scripts/tests/test_verify_project.py` verändert (außer Statusdokumenten). Weder Flutter-/Backend-Produktcode noch SRD-/Storymechanik, App-Version, SQLite 2 oder Kampagnen-JSON 1 geändert. Keine Migration.
- **KOORDINATION:** Vor Beginn alle offenen PRs #244–#254 geprüft; keine davon ändert die genannten zwei Python-Dateien. PR #250 übernimmt die technischen Dateien aus PR #246 bytegleich; kein paralleler Eingriff dort. `README.md`/`docs/CODEX_CHECKPOINT.md` nur additiv, spätere Integration durch Chat D konfliktbewusst.
- **NICHT GETESTET:** Finales CI/Android-APK auf Dokumentations-HEAD, reales Android-Gerät, produktive Signatur, historische Upgradepfade.
- **NÄCHSTER SCHRITT:** Exakte PR-HEAD-CI vollständig prüfen, bei Fehlern Korrekturen nur auf diesem Branch vornehmen, vor Merge erneut Main/PR-Konflikte und gemeinsame Dokumente vergleichen.

---

# Chat D D-010 – symlinksichere Checkpoint-Dateimanifeste (26.10.2026)

- **Basis-`main`:** `5e3116f9e3f8de0af6e8125a97b3962cb8910cdf`, PR #238 für Quell-ZIP sicher integriert. **Branch:** `fix/chat-d/checkpoint-manifest-nofollow-20261026`.
- **Ausgangsproblem:** `create_checkpoint.file_manifest` verwendete nach `source_paths` eine ungeschützte `sha256(path)`-Leseoperation und wiederholte `path.stat()`-Aufrufe. Ein nach der Auflistung vertauschter Datei- oder Ordner-Symlink konnte dabei auf fremde Daten zeigen, obwohl die ZIP-Paketierung seit D-009 auf POSIX dagegen gehärtet ist.
- **IMPLEMENTIERT:** Manifest liest durch `package_project.read_verified_source(root, path)` mit POSIX-Dateideskriptoren und `O_NOFOLLOW` bzw. Best-Effort-Fallback auf anderen Plattformen; SHA-256, Größe und Ausführbarkeit stammen aus **demselben geprüften Dateiinhalt und fstat/lstat** statt mehreren möglicherweise unterschiedlichen Dateizugriffen.
- **TESTS ERGÄNZT:** Drei konkrete negative Regressionen gegen nach Scan ausgetauschte Datei-/Elternordner-Symlinks sowie Erhalt zuvor gesicherter ZIP-, Patch-, Manifest- und Prüfsummenartefakte bei Fehlschlag. Bestehende normale Checkpoint-Roundtrip- und Unix-Modus-Tests bleiben aktiv.
- **GETESTET:** Branch-Code und Tests über GitHub gespeichert; die volle GitHub-CI auf dem finalen Stand ist noch **nicht** abgenommen. Eine erfolgreiche Basis-Main-CI beweist diesen neuen Branch nicht.
- **NICHT GETESTET:** vollständige neue Python-/Backend-/Flutter-/Android-/Alpha-CI auf finaler SHA, Android-/Windows-Realgerät, nicht-POSIX-Race-Sicherheit.
- **BLOCKIERT:** endgültige CI und erneuter Main-/PR-Dateiabgleich nach eventuellen parallelen Merges. PRs #236/#237/#239 anderer Chats bleiben unverändert.
- **KEINE MIGRATION:** App, SQLite, JSON, Regelengine, Story, Versionscode und gespeicherte Spielstände unverändert. Nur Checkpoint-Erstellung/Tests.
- **NÄCHSTER SCHRITT:** Finale CI und Checkpoint-Artefakte des tatsächlichen PR-HEAD kontrollieren, mögliche Fehler auf eigenem Branch beheben, nach konfliktfreier Synchronisierung integrieren.

---

# Chat D D-009 – Quell-ZIP gegen nachträglichen Symlink-Austausch schützen (26.10.2026)

- **Ausgangs-`main`:** `42d14ad36cc947691f7e5a1e8647a43f5421b86e`, Push/PR-CI auf `main` vorher erfolgreich. **Branch:** `fix/chat-d/source-zip-symlink-swap-20261026`.
- **Problem:** `source_paths` sperrt symbolische Links beim Auflisten, aber bisher konnten Quelldateien oder Verzeichnis-Ahnen nach dem Scan und vor `path.open('rb')` durch Symlinks auf externe/private Dateien ersetzt werden. Die alte `stat`/`fstat`-Konsistenzprüfung schützt nicht, wenn der Austausch vor dem ersten `stat` stattfand.
- **IMPLEMENTIERT:** `read_verified_source(root, path)` liest unter POSIX über Verzeichnis-Dateideskriptoren und `O_DIRECTORY|O_NOFOLLOW` alle Elternkomponenten und `O_NOFOLLOW|O_NONBLOCK` die Quelldatei; Typprüfung auf reguläre Dateien und bestehender Dreifachvergleich (Lstat/Fstat/Lstat, Größe) bleiben fail-closed. Windows-/Non-POSIX-Fallback prüft Symlinks/Projektgrenze best-effort, ist aber **nicht** garantiert rennbedingungsfrei.
- **TESTS ERGÄNZT:** Drei Regressionen simulieren nach der Dateiauflistung ausgetauschte Dateisymlinks (inklusive Erhalt alter ZIP-/SHA256-Paare), ausgetauschte Verzeichnis-Symlinks und private externe Quellen. Der ältere `fstat`-Testmock enthält nun das beim Dateitypvergleich erforderliche `st_mode`.
- **GETESTET:** Neue und vorhandene Python-Tests wurden durch GitHub Actions auf frühen Commits gestartet. Erste zwei Push-CIs meldeten den **Mockfehler `AttributeError: Changed.st_mode`**, ohne dass der Symlink-Schutz entfernt wurde. Dieser Testmock ist in Commit `273c3c5d` korrigiert. Neuer Push-Run [#40358698621](https://github.com/ManuEtt/Dnd/actions/runs/40358698621) läuft; finale PR-/Push-CI nach diesem Dokumentationscommit **noch nicht vollständig bestätigt**.
- **NICHT GETESTET:** Reales Android-Gerät, Windows-Race-Sicherheit, vollständiger Flutter-/Backend-/Android-/Alpha-End-zu-Ende-Build auf finaler Branch-SHA.
- **BLOCKIERT:** endgültiger Actions-Lauf; weitere Merge-Konflikte, falls sich `main` parallel verschiebt.
- **KEINE MIGRATION:** SQLite-/JSON-Spielstände, SRD-Regeln, Story, Android-UI und App-Version unverändert. Nur Quellarchiv-Export und Python-Regressionen betroffen.
- **NOCH NICHT IMPLEMENTIERT:** Dieser Schutz härtet `package_project.py` auf POSIX ab; er ersetzt kein separates formales Hardening sämtlicher Dateilesewege von `create_checkpoint.file_manifest`.
- **NÄCHSTER SCHRITT:** finale CI auf exaktem PR-Head prüfen, bei Fehlern auf diesem Branch korrigieren, und erst nach aktuellem Main-/Datei-Abgleich integrieren. Fremde PRs #236/#237 nicht überschreiben.

---

## D-007 – zusätzliche CI-Blocker bereinigt

Der Python-/Checkpoint-Fix war auf dem ersten D-007-Commit erfolgreich; die reguläre CI stoppte danach an unabhängigen Dart-Problemen. Die frühere Eldritch-Test-Formatierung ist durch Main-PR #214 bereits korrigiert. Ein vorübergehender, inzwischen vollständig entfernter CI-Diagnoseschritt zeigte exakt den Format-Diff in `app/lib/story/npc_identity_story_payload.dart`: Dort ist jetzt `length == 0` verhaltensgleich als `isEmpty` geschrieben und ein langer `FormatException`-Aufruf entsprechend dem Dart-Formatter umgebrochen. Keine NPC-Identitäts-, Auswahl-, Speicher- oder Regelwirkung geändert. Die unveränderte Workflowdatei aus `main` wird explizit wiederhergestellt. Die erste diagnostisch instrumentierte CI zählt nicht als finale Abnahme; reguläre vollständige CI auf dem neuen Head abwarten.

# D-007 – Synchronisierung mit Hauptbranch (26.10.2026)

Main `d03faea7ce032e8918da2204228473bd9999932c` enthält zwischenzeitlich PR #214 (Eldritch-Cover). Der eigene D-007-Branch `8eaf1fc1787ccf80c4c676fec3df1ce91da16034` wurde regulär mit `main` als weiterem Parent zusammengeführt. Die beiden D-007-Python-Dateien bleiben die einzigen technischen Änderungen. Frühere grüne Python-Schritte und die rote Format-CI gelten nicht als Freigabe des neuen Merge-Commits; alle finalen Tests erneut prüfen. Aktuelle fremde README-/Checkpoint-Fortschritte sind additiv erhalten.

---

# Chat D D-007 – Ausführbare Skripte und atomare ZIP-Tests wiederherstellen

- **Datum:** 26.10.2026, **Main-Basis:** `e903ae38c6ae99abfa99a432e7f7777f0eee853f`, **Branch:** `fix/chat-d/restore-checkpoint-zip-executable-modes-20261026`.
- **Analyse:** Quell-ZIP nutzt inzwischen `writestr()` nach sicherem Dateiinhalt-/Statistikvergleich, was im Gegensatz zu `ZipFile.write()` keine Unix-Dateimodi übernimmt. `create_checkpoint.validate_archive` vergleicht diese Modi mit dem Manifest und hat deshalb in der Python-Gesamtsuite versagt. Zwei ältere Tests mockten `ZipFile.write`, das im Produktionspfad nicht mehr verwendet wird. Die erste CI auf dem anderen Paket D-008 bestätigte diese drei **bestehenden** Fehler; sie sind nicht durch dessen Gradle-Code verursacht.
- **IMPLEMENTIERT:** `scripts/package_project.py` setzt für `ZipInfo` die regulären Dateimodus-/Ausführungsbits via `stat.S_IFREG | stat.S_IMODE(before.st_mode)`, behält `ZIP_DEFLATED` und den zuvor verifizierten Dateidateninhalt. Kein Rückfall auf den TOCTOU-anfälligeren direkten `ZipFile.write()`-Pfad.
- **TESTS ERGÄNZT:** Neuer ZIP-Metadaten-Regressionsfall mit `0755` und `0644`; bestehende zwei Rollbacktests simulieren Schreibfehler nun in `ZipFile.writestr` und prüfen, dass bestehende ZIP-/SHA256-Dateien unangetastet bleiben.
- **GEPRÜFT:** Technische Dateien über den GitHub-Connector auf den Branch gepusht. Die vollständige neue CI auf dem endgültigen Commit noch nicht abschließend bestätigt.
- **NICHT GETESTET:** Android-Realgerät, manuelle Installation sowie finale vollständige Flutter-/Backend-/Android-/Alpha-CI des neuesten Branch-Stands.
- **BLOCKIERT:** CI-Freigabe und anschließend Konfliktvergleich mit dem dann aktuellen Main. Unabhängiger nächster D-008-Branch (Java-Properties-escapte Schlüssel) bleibt technisch separat.
- **PERSISTENZ:** SQLite, JSON, App-Version und Regel-/Storydateien unverändert. Keine Migration.
- **NOCH NICHT IMPLEMENTIERT:** Keine funktionalen Erweiterungen der Kampagne, Regelengine oder UI in diesem Qualitätspaket.
- **NÄCHSTER SCHRITT:** CI der finalen Branch-SHA vollständig prüfen, Fehler korrigieren, PR konfliktfrei nach `main` integrieren; danach D-008 auf diesen geprüften Main synchronisieren.

---
# Chat D – D-006 Main-Abgleich nach A/B-Integrationen, 26.10.2026

Alter CI-geprüfter D-006 HEAD `46b869eb27c23cd8b250e7747b86b0b54ad6eed1`; neuester Main-HEAD `f1f3e997bc8650a757d34234eff49d870dcf9369`, enthält SRD-Zauber- und NPC-Erinnerungsintegrationen. Nur `scripts/package_project.py` und zugehörige Tests aus D-006 übernommen, Main-Historie und Dateien vollständig erhalten. Neues finales CI erforderlich, kein Force-Push.

---

# Chat D – D-006: plattformübergreifend sichere Quell-ZIP-Namen

## GitHub und Scope

- **Datum:** 26.10.2026
- **Ausgangs-Main:** `5f9a01dd73f68ad4f9e226f859a8ca87803b8337`, [Main-CI #40233719625](https://github.com/ManuEtt/Dnd/actions/runs/40233719625) erfolgreich.
- **Branch:** `fix/chat-d/portable-source-zip-paths-20261026`.
- **Technischer Commit:** `381d512d82fc9218c1d4769d25ec43629adc7012` (vor Dokumentation).
- **Vorgesehen:** eigener Draft-PR; finales CI-Ergebnis und URL im PR verifizieren.
- **Technische Pfade:** `scripts/package_project.py`, `scripts/tests/test_package_project.py`. Diese Pfade sind getrennt von PR #189 und den A/B/C-PRs.
- **Gemeinsam bearbeitete Dokumentation:** `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`; gegen neuen Main vor dem Merge additiv abgleichen.

## Problem

ZIP-Namen unterscheiden Groß- und Kleinschreibung. Windows sowie viele macOS-Volumes und Unicode-normalisierende Dateisysteme können `Card.png` und `card.PNG`, `Icons/` und `icons/` oder aus NFC/NFD zusammengesetzte Unicode-Namen beim Entpacken nicht eindeutig getrennt darstellen. Das bisherige Quellarchiv könnte daher beim Übertragen Dateien zusammenfallen lassen.

## IMPLEMENTIERT

- `validate_portable_source_paths(root, paths)` prüft alle für den Export zugelassenen relativen Datei- und Verzeichnisprefixe **bevor** die ZIP-Erstellung oder der Ersatz vorhandener Archive beginnt.
- Unicode-NFC plus `casefold()` kennzeichnen plattformübergreifende Dateinamenkollisionen, ohne rechtmäßige Großschreibung im ZIP zu verändern.
- Windows-unzulässige Zeichen, reservierte Namen, Steuerzeichen und abschließende Punkte/Leerzeichen werden vor dem Verpacken abgewiesen.
- **Sechs neue Tests:** Dateinamenskollision, Verzeichniskollision, Unicode-NFC/NFD-Kollision, unportable Windows-Namen, vollständige Bewahrung zuvor veröffentlichter ZIP-/SHA256-Paare bei Fehlprüfung, reguläre unterschiedliche Dateinamen.
- Normale ZIP-Ausgabe und bereits vorhandene Secrets-/SDK-Filter sind unverändert.

## Tests

- **GEPRÜFT:** über GitHub am Branch veröffentlichte Änderungen in den beiden technischen Dateien vorhanden; [Main-CI](https://github.com/ManuEtt/Dnd/actions/runs/40233719625) deckt lediglich die vorherige Basis ab.
- **NICHT GETESTET:** volle Python-/Flutter-/Android-/Backend-CI und ZIP-Artefakte des finalen D-006-Commits; außerdem reales Entpacken auf Windows/macOS.
- **BLOCKIERT:** unabhängige finale GitHub-Actions-Abnahme und GitHub-Main-Abgleich nach parallelen Merges.
- **PERSISTENZ/REGELN:** kein Datenbank- oder JSON-Eingriff, keine Android-App- oder SRD-Regeländerung, keine Migration.

## Genau ein nächster Schritt

Den **finalen** CI-Lauf für D-006 samt vollständiger Python-Regressionen und Alpha-Release-Quellarchiv abschließen, den aktuellen Main-Stand prüfen und Checkpoint-/README-Änderungen erst bei vollständiger Abnahme konfliktfrei zusammenführen.


---

# Chat D D-004 – Main-Synchronisierung nach PR #183

Neuer Basis-Main-HEAD `713b8cc2831f9d8039ef4e6ebf37c10682aec675` enthält D-001, D-002 und D-003. Branch D-004 wird per **normalem Merge-Commit ohne Force-Push** mit Main synchronisiert. Nur die zwei Python-Projektprüfer-/Testdateien werden aus D-004 übernommen; Dokumentation aus aktuellem Main bleibt erhalten und wird additiv ergänzt. Frühere Code-Tests/CIs auf `c7f2df12a9df474e6204ad1de4011f7c5b6e3e7f` sind keine finale Abnahme nach Synchronisierung. Offene PRs anderer Chats bleiben unverändert.

---

# Chat D – D-004: Gradle-Wrapper-JAR mit sicheren ZIP-Dateinamen prüfen

## Ausgangsstand

- **Datum:** 25.10.2026
- **Basis-main-SHA:** `45bea9c2a897275583bdbe32ed50afde5d0a76b0`.
- **Branch:** `fix/chat-d/gradle-wrapper-jar-safety-20261025`.
- **Technischer Commit:** `944762a8412ddd4eb5801d7832e424b238197deb` (vor Checkpoint-/README-Nachtrag).
- **PR:** auf eigenem Branch in GitHub zu erstellen.
- **Parallel:** Chat-D-PR #183 (Release-APK-Archivprüfung), andere Chat-PRs #178–#181, #184–#185.
- **Geänderte technische Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`. Kein technischer Konflikt zu den offenen PR-Dateien bekannt.

## Ausgangsproblem und Akzeptanzkriterien

Die bestehende Gradle-Wrapper-Prüfung validiert die ZIP-CRC und das Java-Startklassen-Magic. Doppelte Dateinamen oder Pfad-Traversal und ZIP-Symlinks wurden dabei nicht abgewiesen. Akzeptiert bleiben legitime ZIP-Unterverzeichnisse und der bisher geprüfte Gradle-Wrapper. Erwartet wird ein abbrechender Projektcheck vor Android-SDK-/Gradle-Ausführung.

## Implementiert

- Frühzeitige Ablehnung doppelter ZIP-Mitglieder, bevor `GradleWrapperMain.class` gelesen wird.
- Normalisierte Pfad-Sicherheitsprüfung gegen absolute Namen, Traversal-/Punktsegmente, Rückwärtsschrägstriche, Steuerzeichen und Windows-Laufwerkspfade.
- ZIP-Symlink-Erkennung per `stat.S_ISLNK`.
- Vier neue Python-Regressionstests: doppelte Startklasse, sechs unsichere Namen, Symlink-Member, erlaubtes normales ZIP-Verzeichnis.
- Bestehende Fehlerausgabe bleibt ein sicherer deutschsprachiger Hinweis auf ein ungültiges Gradle-Wrapper-JAR; keine Secrets ausgegeben.

## Tests und Migrationsfolgen

- **GETESTET:** Nach dem Push beide technischen Branch-Dateien über GitHub gelesen und Korrektur-/Testmethoden nachgewiesen.
- **NICHT GETESTET:** Python-Unittests und vollständige neue GitHub-CI des finalen D-004-Commits, npm, Flutter, Android-Builds und native Tests. Keine grünen Testläufe behaupten, solange Actions sie nicht bestätigt.
- **BLOCKIERT:** Vollständige lokale Android-/Flutter-Toolchain/Repository-Checkout in der Chat-Umgebung fehlen.
- **Migration:** keine Änderung an Android-Gradle-Wrapper-JAR, app/, SQLite, JSON, Gameplay oder SRD-Regeln. Keine Spielstandmigration erforderlich.

## Genau ein nächster Schritt

Vollständige GitHub-CI auf dem **finalen** D-004-PR-Head kontrollieren; negative Testfälle und bisherige Wrapper-Kompatibilität bestätigen. Nach anschließendem Main-Abgleich die gemeinsamen Dokumentationsdateien mit PR #183 und anderen Chats additiv konsolidieren. Ohne vollständigen erfolgreichen Test- und Dateiabgleich kein Merge.


---

# CHAT D – Integrations-Update D-003 (25.10.2026)

D-001 PR #177 und D-002 PR #182 wurden nach vollständig erfolgreicher CI in `main` integriert. Neuer Main-HEAD `45bea9c2a897275583bdbe32ed50afde5d0a76b0`, alter D-003-HEAD `ae0efbe2d1da4284093433c0851b147f101e3301`. Der neue D-003-Commit führt beide Stände als regulären Merge zusammen und erhält alle technischen Dateien und bisherigen Checkpoints. D-003 umfasst ausschließlich APK-ZIP-Validierungsdateien plus ergänzende Dokumentation; keine Spielstände, Story oder Regeln betroffen. Der neue Commit braucht eine eigene vollständige CI; alte CI-Ergebnisse sind nicht übertragbar. PRs #178–#181 und #184 haben eigene technische Module und überlappende README-/Checkpoint-Dokumentation. Keine fremden Änderungen zusammenführen oder überschreiben.

---


## D-003 – vollständiges ursprüngliches Paketprotokoll

# Chat D – D-003: Eindeutige, sichere APK-ZIP-Einträge

- **Datum / Zuständigkeit:** 25.10.2026 / Chat D Qualität, Speicherung, Integration.
- **Ausgangs-main-SHA:** `97a06118f17d71cc77be2cb15a2fc9a53db20ee0` (PR #177 integriert, PR #182 noch separat in Abnahme).
- **Branch:** `fix/chat-d/apk-zip-validation-20261025`.
- **Code-/Test-Commit:** `91c1911efcf39cc4a7708603e89a47c56c16cf32`.
- **Pull Request:** wird anschließend gegen `main` angelegt; PR und finale SHA dort überprüfen.
- **Offene parallele PRs:** Chat D #182 (anderer Prüfpfad), Chat A #180, Chat B #179/#181, Chat C #178; keine Regel-, Story-, Android-UI- oder Speicherdatei geändert.

## Ausgangsproblem

`validate_arm64_apk` in `scripts/prepare_alpha_release.py` prüfte native Komponenten und ZIP-CRC, akzeptierte jedoch doppelte Archivnamen und unsafe ZIP-Pfade. Zwei unterschiedlich enthaltene `lib/arm64-v8a/libapp.so`-Mitglieder erlauben beispielsweise eine mehrdeutige Prüfaussage. Unsichere Eintragsnamen oder symbolische Links gehören nicht in das Alpha-Paket.

## IMPLEMENTIERT

- Alle ZIP-Membernamen vor der Bestimmung erforderlicher Komponenten auf Eindeutigkeit prüfen.
- Absolute Pfade, Laufwerkspfade, Rückwärtsschrägstriche, leere/`.`/`..`-Segmente und Steuerzeichen abweisen.
- Symbolische ZIP-Links anhand der ZIP-Dateimodus-Metadaten ablehnen.
- Legitime Verzeichniseinträge mit abschließendem `/` weiterhin zulassen.
- Vier zusätzliche positive und negative Tests in `scripts/tests/test_prepare_alpha_release.py`.

## Geänderte Dateien

`scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/CODEX_CHECKPOINT.md`, `README.md`.

## Tests, CI, Spielstände

- **GETESTET:** GitHub-Connector hat beide veränderten Skript-/Testdateien auf dem Branch erneut gelesen; erwartete Korrektur ist dort vorhanden. Frühere Tests gelten nur für frühere Commits.
- **NICHT GETESTET:** Neue vier Regressionen und vollständige Repository-/Python-/Backend-/Flutter-/Android-CI dieses Commitstands sind noch abzunehmen. Aktive Push-CI: [#40220308644](https://github.com/ManuEtt/Dnd/actions/runs/40220308644). Keine grüne CI oder installierbare neue APK für diesen Commit behaupten.
- **Migration:** keine Änderungen an App- oder Backendcode, SQLite-Version, Datenformat, gespeicherten Spielständen oder SRD-Regeln. Keine Migration.
- **BLOCKIERT:** lokale vollständige Projekt-Toolchain/Checkout fehlen. Finale Actions-Läufe und Integration anderer Chats benötigen Koordination. README und zentraler Checkpoint können mit den anderen PRs kollidieren und müssen additiv zusammengeführt werden.

## Genau ein nächster Schritt

CI des finalen D-003-PR-Commitstands vollständig (inkl. Tests für den korrigierten Release-Paketpfad und erzeugte APK-Release-Artefakte) erfolgreich abnehmen, echten Main-/PR-Dateiabgleich wiederholen und erst danach integrationsbereit stellen. Keine fremden PRs mergen oder Branches löschen.


---

# CHAT D – Qualität und Integration: laufender Stand

## D-002-Abgleich nach vollständiger Integration von PR #177

Neuer Ausgangs- und gemeinsamer Main-Stand: `97a06118f17d71cc77be2cb15a2fc9a53db20ee0`. Der vollständig geprüfte [PR #177](https://github.com/ManuEtt/Dnd/pull/177) ist integriert (regulärer Merge; keine Fremd-PRs verändert). D-002 übernimmt die neue Architektur-/SRD-CI-Absicherung unverändert. Der vorherige D-002-Branch-HEAD `88455ce02a8467d8666f172890339815a2c8a863` und sein Main-Vorfahr werden in einem nicht-erzwingenden Merge zusammengeführt. Für die vollständige Abnahme des neuen Head ist eine weitere CI erforderlich. Die darunter dokumentierten ursprünglichen Basis-/PR-Statusangaben bleiben als historische Belege erhalten.

# CHAT D – Inkrement D-002: rekursiver Architekturgrenzen-Check

**Datum:** 25.10.2026

## GitHub-Stand und Zuständigkeit

- **Ausgangs-main-SHA:** `fb788a980b8ee9eb60439c249f3e1f5092a9f188` (PR #176 gemergt).
- **Eigener Branch:** `fix/chat-d/nested-boundary-scan-20261025`.
- **Technischer Commit:** `5d8a60d1133b7bb907597177395cb766bfd9c13e` (vor Dokumentation).
- **PR:** wird nach Veröffentlichung dieser Notizen erstellt; URL im PR-Beschreibungseintrag nachprüfen.
- **Parallel:** Chat D PR #177 (CI-Qualitätsgates), Chat C #178 (NPC), Chat B #179 (Erinnerungen), Chat A #180 (Zauberdauern).
- **Pfadabgleich:** Diese Arbeit ändert ausschließlich den Architekturprüfer, seinen neuen Python-Test sowie die ausdrücklich vereinbarten gemeinsam verwalteten README-/Checkpoint-Dokumente. Andere PRs bearbeiten nicht den Prüfer oder den neuen Test. Zentrale Dokumentation beim Integrationsschritt additiv erhalten.

## Ausgangsproblem

`scripts/check_domain_boundaries.py` nutzt `glob("*.dart")` und übersieht Dart-Dateien in Unterverzeichnissen von `app/lib/story/` bzw. `app/lib/domain/`. Außerdem kann `check_imports` bisher nur wörtlich geschriebene relative Imports wie `../story/` beziehungsweise `../domain/` zuverlässig beurteilen. Verschachtelte Pfade (`../../story/`) und äquivalente `./../`-Schreibweisen umgehen dadurch die Architekturgrenze.

## Implementiert

- Rekursives `rglob("*.dart")` in den zwei überwachten Bereichen.
- Pfadauflösung mit `posixpath.normpath` vor der Prüfung gegen die unveränderte Modulzugehörigkeit; die expliziten Legacy-Adapter bleiben zugelassen.
- Erlaubte gemeinsame Story-Datenmodelle anhand ihres kanonischen Dateiziels identifizieren, damit legitime verschachtelte Module funktionsfähig bleiben.
- Sechs neue positive/negative Python-Regressionstests in `scripts/tests/test_nested_domain_boundaries.py`.

## Geänderte Dateien

`scripts/check_domain_boundaries.py`, `scripts/tests/test_nested_domain_boundaries.py`, `docs/parallel/CHAT_D_CHECKPOINT.md` auf diesem Branch, `README.md`, `docs/CODEX_CHECKPOINT.md`.

## Tests und CI-Ergebnisse

- **GETESTET:** Sechs neue Python-Unit-Tests mit dem vorgeschlagenen Prüfer in einer isolierten lokalen Projektstruktur: **6 bestanden, 0 fehlgeschlagen**. Positive Fälle: erlaubte verschachtelte Story-/Modell-Imports; negative Fälle: verbotene verschachtelte Regel-/Story-Imports, Alias-Pfade und rekursive Unterordnerprüfung.
- **NICHT GETESTET:** Alle vorhandenen Python-, Flutter-, Node-/Backend-, Android- und JVM-Prüfungen gegen den vollständigen Checkout; die GitHub-Actions-Abnahme des aktuellen Branch-Commits. Eine abweichende CI-Basis oder einen alten grünen Lauf nicht auf diese Änderung übertragen.
- **BLOCKIERT:** Vollständiger Projekt-Checkout ist hier nicht lokal verfügbar, Flutter- und Android-SDK fehlen. GitHub Actions ist für die vollständige Abnahme zuständig.

## Spielstand-/Lizenzfolgen und offene Aufgaben

Keine Änderung an Domain- oder Story-Dart-Dateien, SQLite, JSON, SRD-Regelinhalten, Assets oder Lizenztexten; keine Migration. Hauptwirkung ist die zukünftige Ablehnung unzulässiger Modul-Imports auch bei Unterordnern.

## Genau ein nächster Schritt

Den **vollständigen CI-Lauf auf dem finalen D-002-Commit** (inkl. Python-Suite, zwei Architekturprüfern, Flutter/Android und APK-Artefakten) erfolgreich nachweisen und den PR erst nach konfliktfreier README-/Checkpoint-Konsolidierung gegen den dann aktuellen Main zur Integration freigeben.

---

# CHAT D – Qualität, Speicherung und Integration

## Main-Synchronisierung nach PR #176 – 25.10.2026

Main `fb788a980b8ee9eb60439c249f3e1f5092a9f188` enthält jetzt PR #176 (persistente Bewegungsunterbrechung). Der bisherige PR-D-Basisstand war `5c1499a9342449050bb946542659b221ac2653da`. Die geänderten technischen Pfade von Chat D überlappen weder mit #176 noch mit den offenen PRs #178–#180; README und zentraler Checkpoint wurden additiv anhand des neuen Main-Inhalts zusammengeführt. Frühere, inzwischen veraltete Angaben zur PR-176-Offenheit unten sind historisch.

Beobachtete CI [#40217436454](https://github.com/ManuEtt/Dnd/actions/runs/40217436454) für den **vorherigen** HEAD `1fdd3c0`: Architekturgrenze, SRD-Register, Python-Unit-Tests, Backend-Tests, Flutter-Analyse und Flutter-Tests erfolgreich, Android-Build zur Abfrage noch laufend. Für den neuen Kombinations-HEAD ist eine eigenständige finale CI nötig. Keine Fremd-PRs automatisch gemergt, keine Datenmigration.

## Inkrement 2026-10-25: Regel-/Story-Grenzen und SRD-Register als CI-Gates

- **Ausgangs-main-SHA:** `5c1499a9342449050bb946542659b221ac2653da` (PR #175 bereits gemergt).
- **Eigener Branch:** `fix/chat-d/ci-rule-quality-gates-20261025`.
- **Code-/Test-Commit:** `40bb07cd98f4e8ed65ea373acc913d016f60d4b6` (vor den späteren Dokumentations-Commits).
- **Pull Request:** [#177](https://github.com/ManuEtt/Dnd/pull/177), zunächst Draft, gegen `main`.
- **Parallel laufender PR:** [#176](https://github.com/ManuEtt/Dnd/pull/176) betrifft Gelegenheitsreaktionen und unter anderem die zentralen Dokumentationsdateien. Keine gemeinsam bearbeiteten **technischen** Dateipfade; Dokumentationskonflikte vor einem Merge manuell konsolidieren.

### Ausgangsproblem

Das Repository schreibt `scripts/check_domain_boundaries.py` und `scripts/srd_coverage.py --json` als Prüfungen vor, führt beide aber bislang weder in `scripts/check.sh` noch als eigene CI-Schritte aus. Eine grüne Android-CI konnte daher diese beiden Vertragseigenschaften nicht belegen.

### Implementiert

- `.github/workflows/android-build.yml`: zwei verpflichtende Schritte vor der Python-Unittestsuite.
- `scripts/check.sh`: dieselben Schritte mit `set -euo pipefail`; fehlschlagende Prüfungen stoppen die Folgearbeit.
- `scripts/tests/test_ci_rule_quality_gates.py`: vier Testfälle inklusive positiver und negativer Konfigurationsprüfung.

### Geänderte Dateien

`.github/workflows/android-build.yml`, `scripts/check.sh`, `scripts/tests/test_ci_rule_quality_gates.py`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/CODEX_CHECKPOINT.md`, `README.md`.

### Tatsächliche Prüfungen und CI

- **GETESTET:** 4 neue Python-Unittests mit Python 3 in einem lokalen, isolierten Mini-Projekt mit repräsentativen Konfigurationen bestanden; danach die drei geänderten technischen Dateien in GitHub erneut abgerufen und die aktiven Befehle geprüft.
- **NICHT GETESTET:** alle Python-Tests gegen den vollständigen Repository-Checkout; die zwei Prüfskripte gegen die tatsächlichen SRD-/Dart-Dateien; Flutter-/Dart-/npm-/Android-Tests lokal. Keine vollständige CI-Abnahme oder APK dieses Inkrements behaupten, bis ein zugehöriger Actions-Lauf mit passendem Commit tatsächlich erfolgreich abgeschlossen ist.
- **CI:** Zum Anlegen des Checkpoints noch offen. Erneut den endgültigen PR-HEAD und zugehörige GitHub Actions kontrollieren.

### Migrationen, Risiken und bekannte Fehler

Keine Änderung am SQLite-Schema, an JSON-Sicherungen, Regeln, UI oder Backend; **keine Migration**. Die strengeren Gates können echte bestehende Integrationsfehler sichtbar machen, die bisher nicht geprüft wurden. Das offene SRD-Inventar soll weiterhin unvollständig bleiben dürfen: daher bewusst **kein** `--require-complete-inventory` und keine behauptete globale SRD-Fertigstellungsquote. README-/Zentralcheckpoint-Konflikte mit PR #176 erst beim koordinierten Integrationsschritt auflösen.

### Nächster konkreter Schritt

PR #177 nach Abschluss der GitHub-Actions-Läufe auf dem **finalen** Commit prüfen; Akzeptanz: neue Gates, reguläre Python-/Backend-/Flutter-Jobs und Android-Artefakte erfolgreich, PR ohne Überschreiben paralleler Dokumentation konfliktfrei integrierbar. Keine automatische Zusammenführung oder Branchlöschung.

---

# Chat D – D-006 Main-Abgleich nach A/B-Integrationen, 26.10.2026

Alter CI-geprüfter D-006 HEAD `46b869eb27c23cd8b250e7747b86b0b54ad6eed1`; neuester Main-HEAD `f1f3e997bc8650a757d34234eff49d870dcf9369`, enthält SRD-Zauber- und NPC-Erinnerungsintegrationen. Nur `scripts/package_project.py` und zugehörige Tests aus D-006 übernommen, Main-Historie und Dateien vollständig erhalten. Neues finales CI erforderlich, kein Force-Push.

---

# Chat D – D-006: plattformübergreifend sichere Quell-ZIP-Namen

## GitHub und Scope

- **Datum:** 26.10.2026
- **Ausgangs-Main:** `5f9a01dd73f68ad4f9e226f859a8ca87803b8337`, [Main-CI #40233719625](https://github.com/ManuEtt/Dnd/actions/runs/40233719625) erfolgreich.
- **Branch:** `fix/chat-d/portable-source-zip-paths-20261026`.
- **Technischer Commit:** `381d512d82fc9218c1d4769d25ec43629adc7012` (vor Dokumentation).
- **Vorgesehen:** eigener Draft-PR; finales CI-Ergebnis und URL im PR verifizieren.
- **Technische Pfade:** `scripts/package_project.py`, `scripts/tests/test_package_project.py`. Diese Pfade sind getrennt von PR #189 und den A/B/C-PRs.
- **Gemeinsam bearbeitete Dokumentation:** `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`; gegen neuen Main vor dem Merge additiv abgleichen.

## Problem

ZIP-Namen unterscheiden Groß- und Kleinschreibung. Windows sowie viele macOS-Volumes und Unicode-normalisierende Dateisysteme können `Card.png` und `card.PNG`, `Icons/` und `icons/` oder aus NFC/NFD zusammengesetzte Unicode-Namen beim Entpacken nicht eindeutig getrennt darstellen. Das bisherige Quellarchiv könnte daher beim Übertragen Dateien zusammenfallen lassen.

## IMPLEMENTIERT

- `validate_portable_source_paths(root, paths)` prüft alle für den Export zugelassenen relativen Datei- und Verzeichnisprefixe **bevor** die ZIP-Erstellung oder der Ersatz vorhandener Archive beginnt.
- Unicode-NFC plus `casefold()` kennzeichnen plattformübergreifende Dateinamenkollisionen, ohne rechtmäßige Großschreibung im ZIP zu verändern.
- Windows-unzulässige Zeichen, reservierte Namen, Steuerzeichen und abschließende Punkte/Leerzeichen werden vor dem Verpacken abgewiesen.
- **Sechs neue Tests:** Dateinamenskollision, Verzeichniskollision, Unicode-NFC/NFD-Kollision, unportable Windows-Namen, vollständige Bewahrung zuvor veröffentlichter ZIP-/SHA256-Paare bei Fehlprüfung, reguläre unterschiedliche Dateinamen.
- Normale ZIP-Ausgabe und bereits vorhandene Secrets-/SDK-Filter sind unverändert.

## Tests

- **GEPRÜFT:** über GitHub am Branch veröffentlichte Änderungen in den beiden technischen Dateien vorhanden; [Main-CI](https://github.com/ManuEtt/Dnd/actions/runs/40233719625) deckt lediglich die vorherige Basis ab.
- **NICHT GETESTET:** volle Python-/Flutter-/Android-/Backend-CI und ZIP-Artefakte des finalen D-006-Commits; außerdem reales Entpacken auf Windows/macOS.
- **BLOCKIERT:** unabhängige finale GitHub-Actions-Abnahme und GitHub-Main-Abgleich nach parallelen Merges.
- **PERSISTENZ/REGELN:** kein Datenbank- oder JSON-Eingriff, keine Android-App- oder SRD-Regeländerung, keine Migration.

## Genau ein nächster Schritt

Den **finalen** CI-Lauf für D-006 samt vollständiger Python-Regressionen und Alpha-Release-Quellarchiv abschließen, den aktuellen Main-Stand prüfen und Checkpoint-/README-Änderungen erst bei vollständiger Abnahme konfliktfrei zusammenführen.


---

# Chat D D-004 – Main-Synchronisierung nach PR #183

Neuer Basis-Main-HEAD `713b8cc2831f9d8039ef4e6ebf37c10682aec675` enthält D-001, D-002 und D-003. Branch D-004 wird per **normalem Merge-Commit ohne Force-Push** mit Main synchronisiert. Nur die zwei Python-Projektprüfer-/Testdateien werden aus D-004 übernommen; Dokumentation aus aktuellem Main bleibt erhalten und wird additiv ergänzt. Frühere Code-Tests/CIs auf `c7f2df12a9df474e6204ad1de4011f7c5b6e3e7f` sind keine finale Abnahme nach Synchronisierung. Offene PRs anderer Chats bleiben unverändert.

---

# Chat D – D-004: Gradle-Wrapper-JAR mit sicheren ZIP-Dateinamen prüfen

## Ausgangsstand

- **Datum:** 25.10.2026
- **Basis-main-SHA:** `45bea9c2a897275583bdbe32ed50afde5d0a76b0`.
- **Branch:** `fix/chat-d/gradle-wrapper-jar-safety-20261025`.
- **Technischer Commit:** `944762a8412ddd4eb5801d7832e424b238197deb` (vor Checkpoint-/README-Nachtrag).
- **PR:** auf eigenem Branch in GitHub zu erstellen.
- **Parallel:** Chat-D-PR #183 (Release-APK-Archivprüfung), andere Chat-PRs #178–#181, #184–#185.
- **Geänderte technische Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`. Kein technischer Konflikt zu den offenen PR-Dateien bekannt.

## Ausgangsproblem und Akzeptanzkriterien

Die bestehende Gradle-Wrapper-Prüfung validiert die ZIP-CRC und das Java-Startklassen-Magic. Doppelte Dateinamen oder Pfad-Traversal und ZIP-Symlinks wurden dabei nicht abgewiesen. Akzeptiert bleiben legitime ZIP-Unterverzeichnisse und der bisher geprüfte Gradle-Wrapper. Erwartet wird ein abbrechender Projektcheck vor Android-SDK-/Gradle-Ausführung.

## Implementiert

- Frühzeitige Ablehnung doppelter ZIP-Mitglieder, bevor `GradleWrapperMain.class` gelesen wird.
- Normalisierte Pfad-Sicherheitsprüfung gegen absolute Namen, Traversal-/Punktsegmente, Rückwärtsschrägstriche, Steuerzeichen und Windows-Laufwerkspfade.
- ZIP-Symlink-Erkennung per `stat.S_ISLNK`.
- Vier neue Python-Regressionstests: doppelte Startklasse, sechs unsichere Namen, Symlink-Member, erlaubtes normales ZIP-Verzeichnis.
- Bestehende Fehlerausgabe bleibt ein sicherer deutschsprachiger Hinweis auf ein ungültiges Gradle-Wrapper-JAR; keine Secrets ausgegeben.

## Tests und Migrationsfolgen

- **GETESTET:** Nach dem Push beide technischen Branch-Dateien über GitHub gelesen und Korrektur-/Testmethoden nachgewiesen.
- **NICHT GETESTET:** Python-Unittests und vollständige neue GitHub-CI des finalen D-004-Commits, npm, Flutter, Android-Builds und native Tests. Keine grünen Testläufe behaupten, solange Actions sie nicht bestätigt.
- **BLOCKIERT:** Vollständige lokale Android-/Flutter-Toolchain/Repository-Checkout in der Chat-Umgebung fehlen.
- **Migration:** keine Änderung an Android-Gradle-Wrapper-JAR, app/, SQLite, JSON, Gameplay oder SRD-Regeln. Keine Spielstandmigration erforderlich.

## Genau ein nächster Schritt

Vollständige GitHub-CI auf dem **finalen** D-004-PR-Head kontrollieren; negative Testfälle und bisherige Wrapper-Kompatibilität bestätigen. Nach anschließendem Main-Abgleich die gemeinsamen Dokumentationsdateien mit PR #183 und anderen Chats additiv konsolidieren. Ohne vollständigen erfolgreichen Test- und Dateiabgleich kein Merge.


---

# CHAT D – Integrations-Update D-003 (25.10.2026)

D-001 PR #177 und D-002 PR #182 wurden nach vollständig erfolgreicher CI in `main` integriert. Neuer Main-HEAD `45bea9c2a897275583bdbe32ed50afde5d0a76b0`, alter D-003-HEAD `ae0efbe2d1da4284093433c0851b147f101e3301`. Der neue D-003-Commit führt beide Stände als regulären Merge zusammen und erhält alle technischen Dateien und bisherigen Checkpoints. D-003 umfasst ausschließlich APK-ZIP-Validierungsdateien plus ergänzende Dokumentation; keine Spielstände, Story oder Regeln betroffen. Der neue Commit braucht eine eigene vollständige CI; alte CI-Ergebnisse sind nicht übertragbar. PRs #178–#181 und #184 haben eigene technische Module und überlappende README-/Checkpoint-Dokumentation. Keine fremden Änderungen zusammenführen oder überschreiben.

---


## D-003 – vollständiges ursprüngliches Paketprotokoll

# Chat D – D-003: Eindeutige, sichere APK-ZIP-Einträge

- **Datum / Zuständigkeit:** 25.10.2026 / Chat D Qualität, Speicherung, Integration.
- **Ausgangs-main-SHA:** `97a06118f17d71cc77be2cb15a2fc9a53db20ee0` (PR #177 integriert, PR #182 noch separat in Abnahme).
- **Branch:** `fix/chat-d/apk-zip-validation-20261025`.
- **Code-/Test-Commit:** `91c1911efcf39cc4a7708603e89a47c56c16cf32`.
- **Pull Request:** wird anschließend gegen `main` angelegt; PR und finale SHA dort überprüfen.
- **Offene parallele PRs:** Chat D #182 (anderer Prüfpfad), Chat A #180, Chat B #179/#181, Chat C #178; keine Regel-, Story-, Android-UI- oder Speicherdatei geändert.

## Ausgangsproblem

`validate_arm64_apk` in `scripts/prepare_alpha_release.py` prüfte native Komponenten und ZIP-CRC, akzeptierte jedoch doppelte Archivnamen und unsafe ZIP-Pfade. Zwei unterschiedlich enthaltene `lib/arm64-v8a/libapp.so`-Mitglieder erlauben beispielsweise eine mehrdeutige Prüfaussage. Unsichere Eintragsnamen oder symbolische Links gehören nicht in das Alpha-Paket.

## IMPLEMENTIERT

- Alle ZIP-Membernamen vor der Bestimmung erforderlicher Komponenten auf Eindeutigkeit prüfen.
- Absolute Pfade, Laufwerkspfade, Rückwärtsschrägstriche, leere/`.`/`..`-Segmente und Steuerzeichen abweisen.
- Symbolische ZIP-Links anhand der ZIP-Dateimodus-Metadaten ablehnen.
- Legitime Verzeichniseinträge mit abschließendem `/` weiterhin zulassen.
- Vier zusätzliche positive und negative Tests in `scripts/tests/test_prepare_alpha_release.py`.

## Geänderte Dateien

`scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/CODEX_CHECKPOINT.md`, `README.md`.

## Tests, CI, Spielstände

- **GETESTET:** GitHub-Connector hat beide veränderten Skript-/Testdateien auf dem Branch erneut gelesen; erwartete Korrektur ist dort vorhanden. Frühere Tests gelten nur für frühere Commits.
- **NICHT GETESTET:** Neue vier Regressionen und vollständige Repository-/Python-/Backend-/Flutter-/Android-CI dieses Commitstands sind noch abzunehmen. Aktive Push-CI: [#40220308644](https://github.com/ManuEtt/Dnd/actions/runs/40220308644). Keine grüne CI oder installierbare neue APK für diesen Commit behaupten.
- **Migration:** keine Änderungen an App- oder Backendcode, SQLite-Version, Datenformat, gespeicherten Spielständen oder SRD-Regeln. Keine Migration.
- **BLOCKIERT:** lokale vollständige Projekt-Toolchain/Checkout fehlen. Finale Actions-Läufe und Integration anderer Chats benötigen Koordination. README und zentraler Checkpoint können mit den anderen PRs kollidieren und müssen additiv zusammengeführt werden.

## Genau ein nächster Schritt

CI des finalen D-003-PR-Commitstands vollständig (inkl. Tests für den korrigierten Release-Paketpfad und erzeugte APK-Release-Artefakte) erfolgreich abnehmen, echten Main-/PR-Dateiabgleich wiederholen und erst danach integrationsbereit stellen. Keine fremden PRs mergen oder Branches löschen.


---

# CHAT D – Qualität und Integration: laufender Stand

## D-002-Abgleich nach vollständiger Integration von PR #177

Neuer Ausgangs- und gemeinsamer Main-Stand: `97a06118f17d71cc77be2cb15a2fc9a53db20ee0`. Der vollständig geprüfte [PR #177](https://github.com/ManuEtt/Dnd/pull/177) ist integriert (regulärer Merge; keine Fremd-PRs verändert). D-002 übernimmt die neue Architektur-/SRD-CI-Absicherung unverändert. Der vorherige D-002-Branch-HEAD `88455ce02a8467d8666f172890339815a2c8a863` und sein Main-Vorfahr werden in einem nicht-erzwingenden Merge zusammengeführt. Für die vollständige Abnahme des neuen Head ist eine weitere CI erforderlich. Die darunter dokumentierten ursprünglichen Basis-/PR-Statusangaben bleiben als historische Belege erhalten.

# CHAT D – Inkrement D-002: rekursiver Architekturgrenzen-Check

**Datum:** 25.10.2026

## GitHub-Stand und Zuständigkeit

- **Ausgangs-main-SHA:** `fb788a980b8ee9eb60439c249f3e1f5092a9f188` (PR #176 gemergt).
- **Eigener Branch:** `fix/chat-d/nested-boundary-scan-20261025`.
- **Technischer Commit:** `5d8a60d1133b7bb907597177395cb766bfd9c13e` (vor Dokumentation).
- **PR:** wird nach Veröffentlichung dieser Notizen erstellt; URL im PR-Beschreibungseintrag nachprüfen.
- **Parallel:** Chat D PR #177 (CI-Qualitätsgates), Chat C #178 (NPC), Chat B #179 (Erinnerungen), Chat A #180 (Zauberdauern).
- **Pfadabgleich:** Diese Arbeit ändert ausschließlich den Architekturprüfer, seinen neuen Python-Test sowie die ausdrücklich vereinbarten gemeinsam verwalteten README-/Checkpoint-Dokumente. Andere PRs bearbeiten nicht den Prüfer oder den neuen Test. Zentrale Dokumentation beim Integrationsschritt additiv erhalten.

## Ausgangsproblem

`scripts/check_domain_boundaries.py` nutzt `glob("*.dart")` und übersieht Dart-Dateien in Unterverzeichnissen von `app/lib/story/` bzw. `app/lib/domain/`. Außerdem kann `check_imports` bisher nur wörtlich geschriebene relative Imports wie `../story/` beziehungsweise `../domain/` zuverlässig beurteilen. Verschachtelte Pfade (`../../story/`) und äquivalente `./../`-Schreibweisen umgehen dadurch die Architekturgrenze.

## Implementiert

- Rekursives `rglob("*.dart")` in den zwei überwachten Bereichen.
- Pfadauflösung mit `posixpath.normpath` vor der Prüfung gegen die unveränderte Modulzugehörigkeit; die expliziten Legacy-Adapter bleiben zugelassen.
- Erlaubte gemeinsame Story-Datenmodelle anhand ihres kanonischen Dateiziels identifizieren, damit legitime verschachtelte Module funktionsfähig bleiben.
- Sechs neue positive/negative Python-Regressionstests in `scripts/tests/test_nested_domain_boundaries.py`.

## Geänderte Dateien

`scripts/check_domain_boundaries.py`, `scripts/tests/test_nested_domain_boundaries.py`, `docs/parallel/CHAT_D_CHECKPOINT.md` auf diesem Branch, `README.md`, `docs/CODEX_CHECKPOINT.md`.

## Tests und CI-Ergebnisse

- **GETESTET:** Sechs neue Python-Unit-Tests mit dem vorgeschlagenen Prüfer in einer isolierten lokalen Projektstruktur: **6 bestanden, 0 fehlgeschlagen**. Positive Fälle: erlaubte verschachtelte Story-/Modell-Imports; negative Fälle: verbotene verschachtelte Regel-/Story-Imports, Alias-Pfade und rekursive Unterordnerprüfung.
- **NICHT GETESTET:** Alle vorhandenen Python-, Flutter-, Node-/Backend-, Android- und JVM-Prüfungen gegen den vollständigen Checkout; die GitHub-Actions-Abnahme des aktuellen Branch-Commits. Eine abweichende CI-Basis oder einen alten grünen Lauf nicht auf diese Änderung übertragen.
- **BLOCKIERT:** Vollständiger Projekt-Checkout ist hier nicht lokal verfügbar, Flutter- und Android-SDK fehlen. GitHub Actions ist für die vollständige Abnahme zuständig.

## Spielstand-/Lizenzfolgen und offene Aufgaben

Keine Änderung an Domain- oder Story-Dart-Dateien, SQLite, JSON, SRD-Regelinhalten, Assets oder Lizenztexten; keine Migration. Hauptwirkung ist die zukünftige Ablehnung unzulässiger Modul-Imports auch bei Unterordnern.

## Genau ein nächster Schritt

Den **vollständigen CI-Lauf auf dem finalen D-002-Commit** (inkl. Python-Suite, zwei Architekturprüfern, Flutter/Android und APK-Artefakten) erfolgreich nachweisen und den PR erst nach konfliktfreier README-/Checkpoint-Konsolidierung gegen den dann aktuellen Main zur Integration freigeben.

---

# CHAT D – Qualität, Speicherung und Integration

## Main-Synchronisierung nach PR #176 – 25.10.2026

Main `fb788a980b8ee9eb60439c249f3e1f5092a9f188` enthält jetzt PR #176 (persistente Bewegungsunterbrechung). Der bisherige PR-D-Basisstand war `5c1499a9342449050bb946542659b221ac2653da`. Die geänderten technischen Pfade von Chat D überlappen weder mit #176 noch mit den offenen PRs #178–#180; README und zentraler Checkpoint wurden additiv anhand des neuen Main-Inhalts zusammengeführt. Frühere, inzwischen veraltete Angaben zur PR-176-Offenheit unten sind historisch.

Beobachtete CI [#40217436454](https://github.com/ManuEtt/Dnd/actions/runs/40217436454) für den **vorherigen** HEAD `1fdd3c0`: Architekturgrenze, SRD-Register, Python-Unit-Tests, Backend-Tests, Flutter-Analyse und Flutter-Tests erfolgreich, Android-Build zur Abfrage noch laufend. Für den neuen Kombinations-HEAD ist eine eigenständige finale CI nötig. Keine Fremd-PRs automatisch gemergt, keine Datenmigration.

## Inkrement 2026-10-25: Regel-/Story-Grenzen und SRD-Register als CI-Gates

- **Ausgangs-main-SHA:** `5c1499a9342449050bb946542659b221ac2653da` (PR #175 bereits gemergt).
- **Eigener Branch:** `fix/chat-d/ci-rule-quality-gates-20261025`.
- **Code-/Test-Commit:** `40bb07cd98f4e8ed65ea373acc913d016f60d4b6` (vor den späteren Dokumentations-Commits).
- **Pull Request:** [#177](https://github.com/ManuEtt/Dnd/pull/177), zunächst Draft, gegen `main`.
- **Parallel laufender PR:** [#176](https://github.com/ManuEtt/Dnd/pull/176) betrifft Gelegenheitsreaktionen und unter anderem die zentralen Dokumentationsdateien. Keine gemeinsam bearbeiteten **technischen** Dateipfade; Dokumentationskonflikte vor einem Merge manuell konsolidieren.

### Ausgangsproblem

Das Repository schreibt `scripts/check_domain_boundaries.py` und `scripts/srd_coverage.py --json` als Prüfungen vor, führt beide aber bislang weder in `scripts/check.sh` noch als eigene CI-Schritte aus. Eine grüne Android-CI konnte daher diese beiden Vertragseigenschaften nicht belegen.

### Implementiert

- `.github/workflows/android-build.yml`: zwei verpflichtende Schritte vor der Python-Unittestsuite.
- `scripts/check.sh`: dieselben Schritte mit `set -euo pipefail`; fehlschlagende Prüfungen stoppen die Folgearbeit.
- `scripts/tests/test_ci_rule_quality_gates.py`: vier Testfälle inklusive positiver und negativer Konfigurationsprüfung.

### Geänderte Dateien

`.github/workflows/android-build.yml`, `scripts/check.sh`, `scripts/tests/test_ci_rule_quality_gates.py`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/CODEX_CHECKPOINT.md`, `README.md`.

### Tatsächliche Prüfungen und CI

- **GETESTET:** 4 neue Python-Unittests mit Python 3 in einem lokalen, isolierten Mini-Projekt mit repräsentativen Konfigurationen bestanden; danach die drei geänderten technischen Dateien in GitHub erneut abgerufen und die aktiven Befehle geprüft.
- **NICHT GETESTET:** alle Python-Tests gegen den vollständigen Repository-Checkout; die zwei Prüfskripte gegen die tatsächlichen SRD-/Dart-Dateien; Flutter-/Dart-/npm-/Android-Tests lokal. Keine vollständige CI-Abnahme oder APK dieses Inkrements behaupten, bis ein zugehöriger Actions-Lauf mit passendem Commit tatsächlich erfolgreich abgeschlossen ist.
- **CI:** Zum Anlegen des Checkpoints noch offen. Erneut den endgültigen PR-HEAD und zugehörige GitHub Actions kontrollieren.

### Migrationen, Risiken und bekannte Fehler

Keine Änderung am SQLite-Schema, an JSON-Sicherungen, Regeln, UI oder Backend; **keine Migration**. Die strengeren Gates können echte bestehende Integrationsfehler sichtbar machen, die bisher nicht geprüft wurden. Das offene SRD-Inventar soll weiterhin unvollständig bleiben dürfen: daher bewusst **kein** `--require-complete-inventory` und keine behauptete globale SRD-Fertigstellungsquote. README-/Zentralcheckpoint-Konflikte mit PR #176 erst beim koordinierten Integrationsschritt auflösen.

### Nächster konkreter Schritt

PR #177 nach Abschluss der GitHub-Actions-Läufe auf dem **finalen** Commit prüfen; Akzeptanz: neue Gates, reguläre Python-/Backend-/Flutter-Jobs und Android-Artefakte erfolgreich, PR ohne Überschreiben paralleler Dokumentation konfliktfrei integrierbar. Keine automatische Zusammenführung oder Branchlöschung.


# Chat D D-015 – Schutz vor Löschen geschützter PR-Branches (28.10.2026)

- **Ausgangs-main-SHA:** `bf5999e98335c1da94b1eafbf2fc8088b392b6ef`.
- **Arbeitsbranch:** `fix/chat-d/cleanup-protected-head-20261028`.
- **PR:** [#335](https://github.com/ManuEtt/Dnd/pull/335) (gestapelt auf PR #337, finale kombinierte CI offen).
- **Technische Commits:** `f6a541f886e65d4cf623e6e3b961256955fbf88c`, `0ce8be9028ece58618d8c7f33e3768d0cbe4c9a7`; Dokumentation auf demselben Branch.
- **Ausgangsproblem:** Die über GitHub gelieferte Branch-Protected-Eigenschaft wurde beim aktiven Cleanup vor dem Archivierungs-/Löschpfad nicht ausdrücklich berücksichtigt.
- **Implementiert:** Guard `branch.protected || protectedNames.has(name)` vor der weiteren Prüfung; geschützte Referenzen können keine Löschaktion auslösen.
- **Geänderte Dateien:** `.github/workflows/cleanup-merged-safe-20261027.yml`, `scripts/tests/test_safe_cleanup_protected_branch.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Tests:** Drei Python-Unittest-Methoden (reguläre Guard-Position, negative Fälle, unveränderte weitere Gates). Ausführung/CI auf ursprünglichem Commit erfolgreich, kombinierte CI noch ausstehend, physischer Gerätetest offen.
- **CI-Ergebnis:** Ausstehend auf finalem Commit. Keine bereits grüne fremde CI als Nachweis verwendet.
- **Risiken:** Snapshot der Schutzflags ist keine atomare Referenzsperre. Bei zwischenzeitlich neu gesetztem Schutz verweigert GitHub selbst die Löschung; keine endgültige Race-Freiheit behauptet.
- **Migration:** Keine, SQLite 2/JSON 1 und App-Version unverändert.
- **Nächster konkreter Schritt:** Finalen PR-Workflow kontrollieren und fehlerfreie Regressionstests bestätigen; bei Rot korrigieren.

---

- **Koordination am 28.10.2026:** Auf PR #337 `maintenance/cleanup-ancestor-branches-20261028` gestapelt; dessen geänderte Trigger und sichere Git-Ancestry-Gates bleiben erhalten. Die Prüfung in `test_safe_cleanup_protected_branch.py` wurde an `#337` angepasst, ohne dessen Testdatei zu überschreiben.


## Chat D D-018 – SQLite-Outbox-Aufträge beim direkten Speichern validieren (30.10.2026)

- **Basis-main:** `55fe44475a113943c6310ec16a8ffb481185f4e9` (Alpha 0.8.48+98). **Branch:** `fix/chat-d/pending-action-sqlite-validation-20261030`. **Technischer Commit:** `099a115b77af967483e9375a3fad9bed0cd1dd2b`. **PR:** [#397](https://github.com/ManuEtt/Dnd/pull/397), Draft.
- **Ausgangsproblem:** Direkte Aufrufe von `SqliteCampaignRepository.stagePendingAction` konnten leere, überlange oder ungültige Auftragsdaten dauerhaft speichern. Die spätere `PlayerActionOutbox.pendingFor`-Decodierung akzeptiert diese Daten nicht. Ein anschließender Neustart konnte damit an einem nicht wiederherstellbaren ausstehenden Auftrag hängen bleiben.
- **IMPLEMENTIERT:** Vor jedem SQLite-Schreibzugriff dieselben Längen-/Request-ID-Schranken wie bei der Outbox: Kampagnen-ID nicht leer, bis 128 Zeichen, ohne Steuerzeichen; Request-ID 1–128 ASCII-Buchstaben, Ziffern, Unterstrich oder Bindestrich; Handlung nicht blank und höchstens 4000 Zeichen. NPC-Identität, Revisionsbindung und atomare Duplikatsperre bleiben unverändert.
- **Neue Regressionen:** `app/test/pending_action_sqlite_validation_test.dart` prüft ungültige IDs, Steuerzeichen, Texte, Grenzwerte und den unveränderten Zustand bei Ablehnung; gültiges Staging, SQLite-Neustart, Outbox-Decodierung inklusive NPC-Auswahl sowie genaues Entfernen und Request-ID-Konflikt.
- **Geänderte Dateien:** `app/lib/data/sqlite_campaign_repository.dart`, `app/test/pending_action_sqlite_validation_test.dart`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Technischen Code-Diff gegen main erneut geprüft (13 zusätzliche Produktionszeilen, keine entfernten Zeilen); GitHub-Branch und Draft-PR existieren. **Die neuen Flutter-Tests sind zum Zeitpunkt dieser Dokumentation noch nicht als erfolgreich ausgeführt bestätigt.**
- **NICHT GETESTET:** Vollständige finale GitHub Actions auf finalem Dokumentations-Commit, Dart-Format und Analyse, Flutter-Suite, Backend/Python, Android-Build/native Tests, reales Android-Gerät. Lokaler GitHub-Checkout scheitert an DNS; Flutter/Dart fehlen.
- **BLOCKIERT:** Finaler CI-Nachweis und manueller Main-/PR-Abgleich vor Integration. Offene fachliche PRs #387, #388, #392, #394 sowie Chat-D-PRs #389, #391, #395 ändern keine der beiden technischen Dateien. Gemeinsame Dokumentation vor Merge additiv konsolidieren.
- **Migration:** Keine. SQLite-Schema 3, Kampagnen-JSON 1, bestehende Spielstände, Appversion und fachliche Regeln unverändert. Historische ausstehende Aktionen werden nicht mutiert.
- **Nächster Schritt:** Finale `flutter test test/pending_action_sqlite_validation_test.dart` und vollständige GitHub-Actions-Pipeline auf dem tatsächlichen PR-HEAD verifizieren; erst danach Review-/Integrationsfreigabe erwägen.

---

---

# Chat D – D-025: Unicode-sichere Quellcode-ZIP-Pfade (31.10.2026)

- **Ausgangs-Main-SHA:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Branch:** `fix/chat-d/archive-unicode-controls-20261031`.
- **Code-/Test-Commit:** `59757423be3bbd47be9a39a1a187a1cb3baee71e`;
  endgültigen Branch-HEAD und CI nach Dokumentationscommit im PR prüfen.
- **PR:** https://github.com/ManuEtt/Dnd/pull/451 (Draft).
- **Problem:** Source-ZIP-Path-Validator erlaubte C1-Steuerzeichen,
  Zero-Width-/Bidi-Formatzeichen, Zl/Zp-Trennzeichen und isolierte Surrogate.
  Dies kann irreführende oder nicht portable ZIP-Namen erzeugen.
- **IMPLEMENTIERT:** `scripts/package_project.py` verwirft in
  `validate_portable_source_paths` zusätzlich Kategorie Cc/Cf/Cs/Zl/Zp,
  bewahrt gültige sichtbare Unicode-Zeichen einschließlich kombinierender
  Akzente und Emoji, und lässt den bestehenden atomaren Export unberührt.
- **Tests ergänzt:** `scripts/tests/test_package_project.py` enthält
  vier Regressionen für Steuer-/Formatzeichen, Verzeichnisse/Surrogate,
  gültige Unicode-Dateinamen und Erhalt früherer ZIP/SHA256-Ausgaben.
- **Geänderte Dateien:** `scripts/package_project.py`,
  `scripts/tests/test_package_project.py`, `README.md`,
  `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** neue Tests geschrieben, noch nicht als bestanden ausgewiesen.
- **NICHT GETESTET:** Python-Gesamtsuite, Backend/Flutter/Android/APK und
  finale Actions auf PR-HEAD; kein reales Android-Gerät.
- **BLOCKIERT:** lokaler Checkout DNS `github.com` nicht auflösbar;
  Flutter/Dart nicht vorhanden. GitHub-CI muss die Ausführung bestätigen.
- **Migrationen:** keine. SQLite 3, äußeres JSON 1, Spielstände und API
  bleiben unverändert.
- **Koordination:** #449 betrifft native Kotlin-Dateinamen; dieses Paket
  ausschließlich Quellarchiv-Python. #446–#448 betreffen andere Codepfade.
  Dokumentationskonflikte in README/CODEX/CHAT_D nur additiv integrieren.
- **Nächster konkreter Schritt:** finale PR-#451-CI prüfen; bei Fehlern
  denselben Branch korrigieren, erst danach Review-/Merge-Freigabe erwägen.


---

# CHAT D – D-026: Unicode-Kontrollzeichen in APK-Archiven sperren (01.11.2026)

- **Ausgangs-main-SHA:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Branch:** `fix/chat-d/apk-unicode-entry-names-20261101`; **PR:** https://github.com/ManuEtt/Dnd/pull/460.
- **Code-Commit:** `1b5928ded1bd14fbe204b0bd82b725dc40b08a93`.
- **Test-Commit:** `14431b670ae4a6cd0c8b87d6d98d2d6be7d8ce88`.
- **Problem:** Der APK-Release-Validator akzeptierte Unicode C1, unsichtbare
  Format- und Bidi-Zeichen, Zeilen-/Absatztrennzeichen und Surrogat-Metadaten.
  CRC-gültige Einträge konnten dadurch irreführende ZIP-Namen tragen.
- **Implementiert:** Der Validator verweigert alle ZIP-Mitgliedsnamen
  mit Unicode-Kategorie `Cc/Cf/Cs/Zl/Zp` vor Dekomprimierung und Publikation.
  Bestehende Pfad-, Größen-, Dateityp- und Symlink-Sperren bleiben erhalten.
- **Dateien:** `scripts/prepare_alpha_release.py`,
  `scripts/tests/test_prepare_alpha_release.py`, `README.md`,
  `docs/CODEX_CHECKPOINT.md` und diese persönliche Checkpointdatei.
- **Tests:** fünf neue Python-Methoden für C1/Bidi/Zero-Width/Separator,
  Verzeichnis-Trenner, Surrogat-Metadaten, sichtbare Unicode-Namen und
  Schutz früherer Release-Artefakte.
- **GETESTET:** nur Testcode erstellt; finaler GitHub-CI-Nachweis steht aus.
- **NICHT GETESTET:** komplette Python-/Backend-/Flutter-/native Gradle-
  Testreihen und APKs auf endgültigem PR-HEAD; Realgerät/TalkBack.
- **BLOCKIERT:** GitHub-Checkout lokal DNS-Fehler, Flutter/Dart fehlen;
  PR-CI muss vollständige Ergebnisse liefern.
- **Koordination:** Beim Start wurden alle offenen PRs #446–#458 geprüft,
  keine Überschneidung bei den beiden Python-Technikdateien. README und
  zentraler Checkpoint erfordern verlustfreies Zusammenführen.
  Keine fremden PRs/Branches geändert oder gemergt.
- **Migrationsfolgen:** keine; SQLite 3, JSON 1 und ältere Spielstände bleiben
  unverändert. Kein Versionssprung, keine neue Android-Berechtigung.
- **Nächster konkreter Schritt:** PR-#460-CI auf dem finalen Commit auswerten;
  Konfliktprüfung vor Integration wiederholen, kein ungeprüfter Merge.


---

# CHAT D – D-027: Gradle-Wrapper-JAR Unicode-Kontrollzeichen (01.11.2026)

- **Ausgangs-main-SHA:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Branch:** `fix/chat-d/gradle-wrapper-unicode-entries-20261101`.
- **Code-Commit:** `2616c50fff45e64f9d577b3d3bf93d0dab5ad9ca`.
- **Test-Commit:** `5188d18ec791803ff79b21e91c00da230c344cc6`.
- **Pull Request:** https://github.com/ManuEtt/Dnd/pull/462 (Draft).
- **Ausgangsproblem:** Der Prüfpfad für
  `app/android/gradle/wrapper/gradle-wrapper.jar` lehnte ASCII C0/DEL,
  ZIP-Traversal, Duplikate, Symlinks und manipulierte CRCs bereits ab,
  aber nicht alle unsichtbaren Unicode-Formate und Separatoren.
- **IMPLEMENTIERT:** `scripts/verify_project.py` sperrt ZIP-Eintragsnamen
  der Unicode-Kategorien `Cc/Cf/Cs/Zl/Zp`, vor CRC-Dekomprimierung.
  Bestehende JAR-Binärdatei, Größenlimits und sichere ASCII-Pfade bleiben
  unverändert.
- **Geänderte Dateien:** `scripts/verify_project.py`,
  `scripts/tests/test_verify_project.py`, `README.md`,
  `docs/CODEX_CHECKPOINT.md` und diese Datei.
- **Regressionen:** `test_wrapper_rejects_invisible_unicode_names_before_crc`,
  `test_wrapper_rejects_unicode_separator_in_directory`,
  `test_wrapper_rejects_surrogate_member_metadata_before_crc`,
  `test_visible_unicode_wrapper_members_remain_allowed`.
- **GETESTET:** noch keine vollständige CI auf finalem PR-HEAD; diese
  Rubrik wird erst nach tatsächlich beobachtetem GitHub-Lauf aktualisiert.
- **NICHT GETESTET:** Python-Gesamtsuite, Backend, Flutter-Analyse/Tests,
  nativer Android-Test, APKs und reales Smartphone auf finalem Commit.
- **BLOCKIERT:** CI-Abnahme vor Freigabe sowie konfliktfreie Dokumentations-
  konsolidierung. GitHub-Checkout im Container durch DNS blockiert;
  Flutter/Dart-SDK lokal nicht verfügbar.
- **Migration:** keine. SQLite-Schema 3 / äußeres JSON 1 / vorhandene
  Spielstände bleiben unverändert, keine Version-/Berechtigungsänderung.
- **Parallele Koordination:** Vor Beginn alle offenen PRs #446–#461
  auf die beiden Python-Zieldateien geprüft; keine Überschneidung.
  Andere Branches, PRs und `main` nicht verändert.
- **Nächster konkreter Schritt:** finale CI am PR-HEAD prüfen; danach
  mit aktuellem Main und offenen PRs erneut Konflikte abgleichen.

---

# CHAT D – D-028: gemeinsame ZIP-Unicode-Schutzintegration (01.11.2026)

- **Ausgangs-main-SHA:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Eigener Branch:** `chore/chat-d/integrate-unicode-zip-guards-20261101`.
- **Quellen und finale geprüfte Head-SHAs:**
  - PR #451: `33463cc1c8719bbfb5aa0139497ca3a0a45c1cd0`;
    CI https://github.com/ManuEtt/Dnd/actions/runs/41244456398 erfolgreich.
  - PR #460: `d9fe14ac21d6f1ad2944ab77c7b35a8ec2d0bfeb`;
    CI https://github.com/ManuEtt/Dnd/actions/runs/41282041207 erfolgreich.
  - PR #462: `afe9853e14eb49b7e997a2c6400608361f99c210`;
    CI https://github.com/ManuEtt/Dnd/actions/runs/41312267140 erfolgreich.
- **Scope:** `scripts/package_project.py`,
  `scripts/tests/test_package_project.py`,
  `scripts/prepare_alpha_release.py`,
  `scripts/tests/test_prepare_alpha_release.py`,
  `scripts/verify_project.py`,
  `scripts/tests/test_verify_project.py` plus die drei
  gemeinsam genutzten Dokumentationen.
- **IMPLEMENTIERT:** Genau sechs fachliche Git-Blobs aus finalen
  Quellen ohne Quellcodeänderung übernommen; README/CODEX_CHECKPOINT
  und CHAT_D_CHECKPOINT mit allen drei kompletten Quellnachträgen und
  diesem aktualisierten Status additiv vereint.
- **GETESTET:** alle drei Quell-PRs auf finalem Commit vollständig
  erfolgreich (Python/Backend/Flutter/native Android/Alpha-APKs).
- **NICHT GETESTET:** kombinierte Integrations-CI auf neuem HEAD,
  Realgerät, Android-SAF/Dateipicker/TalkBack.
- **BLOCKIERT:** vollständige gemeinsame GitHub Actions und neue
  Main-/PR-/Dateikonfliktprüfung vor Merge.
- **Parallelität:** #454 enthält disjunkte Fachdateien, berührt aber
  dieselben Dokumentationsdateien. Keine automatische Zusammenführung
  mit dessen älterer README/Checkpoint-Version. Alle anderen aktiven
  Fach-PRs unberührt lassen.
- **Migration:** keine, SQLite-Schema 3 und JSON-Außenformat 1 bleiben
  unverändert; keine App-Version-/Berechtigungsänderung.
- **Nächster konkreter Schritt:** CI auf dem Integrations-HEAD
  vollständig abnehmen; danach PR-Rebase/Integration mit geprüften
  gemeinsamen Dokumentationsinhalten koordinieren, keine Altbranches
  ohne Archivsicherung löschen.

---

# CHAT D – D-029: sieben geprüfte Pakete gemeinsam integrieren (02.11.2026)

- **Main-Basis:** `5a88834c98f5aca40395088c20c7e1dc5b587868`.
- **Integrationsbranch:** `chore/chat-d/integrate-verified-ad-and-zip-guards-20261102`.
- **Quell-Integrationen:** #454 (A/B/C/D #446–#449;
  Head `6e55749aebdc5dbf8324ef6865d07973f5d5d52e`;
  CI #41244568578 erfolgreich);
  #466 (D #451/#460/#462;
  Head `1698fb37fac0696a5bde572959dd6f7ff3c3dd14`;
  CI #41323233143 erfolgreich).
- **IMPLEMENTIERT:** Disjunkte Fachdateien und zugehörige Tests
  der beiden vollständigen Vorintegrationen ohne jede neue
  Fachcodeänderung zusammengeführt. Original-Blob-SHAs
  unverändert übernommen, Quell-Commits als Eltern in der
  Integrationshistorie bewahrt.
- **Dateien:** 18 nicht gemeinsame Originaldateien einschließlich
  Fachcode, Tests und A/B/C-Checkpoints; dazu README,
  docs/CODEX_CHECKPOINT.md, docs/parallel/CHAT_D_CHECKPOINT.md
  mit vollständig erhaltenen Originalabschnitten beider Quellen
  und neuem Abnahmestatus.
- **GETESTET:** beide Vorintegrationen mit vollständiger GitHub-
  CI auf ihren endgültigen Head-SHAs; disjunkte Fachdateien,
  vollständige Quell-Blob-SHAs und Dokumentationshistorie geprüft.
- **NICHT GETESTET:** neue gemeinsame GitHub-CI dieses Branchs
  auf dem finalen Integrations-HEAD; keine reale Geräte-/SAF-
  oder TalkBack-Abnahme.
- **BLOCKIERT:** Abschluss der vollständigen kombinierten
  Python-/Backend-/Flutter-/Android-/APK-CI und Kontrolle neuer
  Main-/PR-Änderungen vor Integration.
- **Parallelität:** neue A-/B-/C-PRs wurden auf Fachpfade geprüft.
  Gleiche README-/CODEX-Dateien additiv zusammengeführt; andere
  parallele fachliche PRs und ihre Branches nicht verändert.
- **Migrationen:** keine zusätzlichen Änderungen an Datenbank,
  JSON-/Spielstandsformat, Versionsnummer und Android-Berechtigungen.
- **Nächster konkreter Schritt:** vollständige CI des neuen
  Gesamtintegrations-PRs auf finalem HEAD abnehmen und
  aktuellen PR-/Main-Stand erneut prüfen, bevor Merge/Altbranch-
  Bereinigung überhaupt erwogen wird.

---

# CHAT D – D-030: Unix-Member-Typen im Gradle-Wrapper-JAR absichern (02.11.2026)

- **Ausgangs-main-SHA:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`.
- **Eigener Branch:** `fix/chat-d/wrapper-jar-member-types-20261102`.
- **Code-Commit:** `778873d148e5170482b721a3f93b11ce93bcb41c`.
- **Test-Commit:** `b150cbb701912a616c3db497c128981768dd5e51`.
- **Problem:** Der Gradle-Wrapper-JAR-Prüfer vertraute
  nach korrekten ZIP-Namen, Symlinkschutz und CRC auf
  Eintragsinhalte; als Unix-FIFO/Gerät/Socket getarnte oder
  widersprüchlich Datei-/Verzeichnis-getypte Einträge wurden
  nicht vor dem Entpacken abgelehnt.
- **IMPLEMENTIERT:** In `scripts/verify_project.py` werden Unix-
  `S_IFMT`-Typen und Namens-/Typkonformität geprüft.
  `stat.S_IFREG`, `stat.S_IFDIR` sowie untypisierte Einträge
  bleiben erlaubt, Unix-Symlinks und Sondertypen nicht.
  Bestehender Quellcode unverändert außerhalb der Python-Prüfung.
- **DATEIEN:** `scripts/verify_project.py`,
  `scripts/tests/test_verify_project.py`, `README.md`,
  `docs/CODEX_CHECKPOINT.md` und dieser Checkpoint.
- **REGRESSIONEN:** Vier neue Unit-Testmethoden prüfen vier
  Unix-Spezialtypen, eine als Directory getarnte Startklasse,
  einen regulären Eintrag mit Directory-Pfad und den
  Positivfall mit regulären Unix-Klassendateien und Verzeichnissen.
  Die negativen Fälle sperren `ZipFile.testzip()` per Mock.
- **GETESTET:** nur bisheriges main@2e920f2 vollständig CI-grün.
- **NICHT GETESTET:** neuer PR-/finaler Commit, reale Geräteabnahme.
- **BLOCKIERT:** neue GitHub-CI und spätere Integration mit
  aktueller README/CODEX-Dokumentation aller offenen PRs.
- **Migrationen:** Keine. SQLite-/JSON-/Spielstände,
  Appversion, native Android-Rechte und Gradle-Binärdatei unverändert.
- **Koordination:** Bei Arbeitsbeginn alle 19 offenen PRs auf
  die beiden betroffenen technischen Pfade geprüft;
  keine Überschneidung. Andere Branches nicht verändert.
- **Nächster Schritt:** PR veröffentlichen, finalen HEAD testen,
  nach kompletter grüner CI zur Review freigeben.


---

# CHAT D – D-030: Casefold-/NFC-Kollisionen in Alpha-APKs (02.11.2026)

- **Basis-Main-SHA:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`.
- **Main-CI:** #41395163971 und #41396647217 erfolgreich.
- **Branch:** `fix/chat-d/apk-unicode-path-collisions-20261102`.
- **Pull Request:** https://github.com/ManuEtt/Dnd/pull/476 (Draft bis final-grüner CI).
- **Code-Commit:** `dc2055bfb4cad572b822672dd4f6dadd6bc3b3b3`.
- **Test-Commit:** `9de29379de5114cf6c1519e41123d60001853ab8`.
- **Problem:** Die Alpha-APK-ZIP-Prüfung lehnte exakte Duplikate
  und Unicode-Kontrollzeichen bereits ab, ließ aber zwei durch
  Unicode-NFC oder Casefold gleichwertige Eintrags-/Pfadpräfixe
  zu. Unterschiedliche ZIP-Schreibweisen könnten auf manchen
  Dateisystemen dieselbe extrahierte Ressource bezeichnen.
- **IMPLEMENTIERT:** `scripts/prepare_alpha_release.py`
  führt eine `canonical_prefixes`-Prüfung vor `testzip()` aus
  und weist Pfadkollisionen ohne Umbenennung ab.
- **Geänderte Fachdateien:** `scripts/prepare_alpha_release.py`,
  `scripts/tests/test_prepare_alpha_release.py`.
- **Tests:** Casefold-Kollisionen einschließlich `straße/strasse`,
  Unicode-NFC (`café/cafe + kombinierender Akzent`),
  ungleich geschriebene implizite Verzeichnisse, gültige
  internationale Namen sowie frühere Release-Dateien bei Fehler.
- **GETESTET:** erfolgreiche Baseline-Main-CI auf Ausgangs-Commit.
  Keine finale Branch-CI dieser Implementierung als bestanden behaupten.
- **NICHT GETESTET:** Python-Gesamtsuite, Flutter, native Android-Tests,
  APK-Build, realer SAF-/TalkBack-Gerätetest auf finalem Branch-SHA.
- **BLOCKIERT:** vollständige PR-CI und noch ausstehender erneuter
  PR-/Konfliktvergleich vor Integrationsfreigabe.
- **Koordination:** 19 offene PRs #450–#474 vor Bearbeitung geprüft;
  keine Änderung der technischen Python-Zieldateien. Gemeinsame
  README/CODEX-Ergänzungen nur additiv mergen.
- **Migration:** keine; unveränderte SQLite-/JSON-/Spielstände,
  App-Version, Android-Berechtigungen, Regel- und Storymodule.
- **Nächster konkreter Schritt:** finalen PR-HEAD und GitHub-Actions
  kontrollieren; bei Defekt denselben Branch korrigieren und
  vor Merge erneut Main-/PR-Stand abgleichen.

---

# CHAT D – D-031: gemeinsame Gradle-/APK-Sicherheitsintegration (02.11.2026)

- **Ausgangs-main-SHA:** `2e920f222ab8fd501d9d90bff580d0f8ccc42ff1`,
  CI #41395163971 und #41396647217 erfolgreich.
- **Neuer Branch:** `chore/chat-d/integrate-apk-wrapper-guards-20261102`.
- **Quell-PR #475:** Head `3c8bc937358c4a95e4fd75094c0e038b5638c379`;
  Unix-Spezialdateitypen und Dateityp/Namen-Widersprüche im
  Gradle-Wrapper-JAR frühzeitig abweisen, vier neue Python-Tests.
- **Quell-PR #476:** Head `cf12727bcaf493f5fb03775b67dbd423bd56618c`;
  Casefold-/NFC-Kollisionen bei APK-ZIP-Datei- und impliziten
  Verzeichnisnamen frühzeitig abweisen, fünf neue Python-Tests.
- **IMPLEMENTIERT:** genau vier fachliche Python-Code-/Test-Blobs
  aus den Quell-PRs 1:1 und beide jeweiligen D-030-/README-/
  CODEX-Nachträge vollständig und additiv übernommen. Die beiden
  historischen D-030-Überschriften bleiben bewusst unverändert;
  dieser neue Abschnitt ordnet sie unter D-031 ein.
- **GETESTET:** bereits positive Python-Paket-/Strukturtests,
  Backend-Tests, Flutter-Analyse und gezielte Flutter-Dialogtests
  auf beiden Quell-Branches.
- **NICHT GETESTET:** vollständige Einzel-CI auf den finalen
  Quell-Commits und neu anzustoßende gemeinsame CI auf dem
  Integrations-HEAD, reale Android-/SAF-/TalkBack-Abnahme.
- **BLOCKIERT:** grüne Endabnahme aller drei finalen CI-Läufe
  und abschließende Dateikonfliktprüfung unmittelbar vor Merge.
- **Parallelität:** Vier Fachdateien ohne Überschneidung; offene
  A/B/C-PRs ändern nur andere Fachmodule, aber teilweise gemeinsame
  README-/CODEX-Checkpoints. Keine fremden PRs oder Branches geändert.
- **Migration:** keine. SQLite-Schema, Kampagnen-JSON, Spielstände,
  App-Version und Berechtigungen bleiben unverändert.
- **Nächster konkreter Schritt:** endgültige CI von #475/#476
  überprüfen, dann Integrations-CI auf finalem HEAD abschließen;
  erst danach Review-Freigabe und erneute Main-/PR-Statusprüfung.

---

# CHAT D – D-032: Gradle-Wrapper-JAR gegen Unicode-Pfadkollisionen absichern (02.11.2026)

- **Ausgangs-main:** `885580202caeafc9787538b6dc1c833b3190a529`.
- **Integration #480:** Erfolgreich gemergt; ursprüngliche Quell- und
  Integrations-CI vollständig grün. Neue Main-CI #41401319969 war
  bei Beginn dieses Folgepakets noch in Arbeit.
- **Branch:** `fix/chat-d/wrapper-jar-unicode-collisions-20261102`.
- **Code-Commit:** `4b3a75daf3c6f2191f9776e98ffdbc2a880b0280`.
- **Test-Commit:** `e86ce230f57d42ffa4c857dfb9842a5a5a5004b7`.
- **Problem:** Die Gradle-Wrapper-JAR-Prüfung sperrte bereits Traversal,
  Unicode-Steuerzeichen, Duplikate, Unix-Spezialtypen und manipulierte
  Wrapper-Startklassen. ZIP-Namen, die nur nach Unicode-NFC/`casefold()`
  kollidieren, konnten aber vor der Weitergabe noch bestehen.
- **IMPLEMENTIERT:** `scripts/verify_project.py` erkennt gleichwertige
  Dateinamen und implizite Verzeichnispräfixe vor `ZipFile.testzip()`.
  Die Originalnamen werden nicht umgeschrieben und das Wrapper-JAR
  weder umgepackt noch verändert.
- **Fünf Regressionstests:** `scripts/tests/test_verify_project.py`
  prüft ASCII-Casefold und ß/ss, NFC-Dateinamen, implizite
  Casefold-/NFC-Verzeichnisse und zulässige voneinander
  unterscheidbare internationale Pfade; in den vier Negativtests
  ist ZIP-Dekomprimierung ausdrücklich verboten.
- **GETESTET:** die vorherige Quell-/Kombinations-CI für #480
  am damals finalen Head vollständig erfolgreich.
- **NICHT GETESTET:** neue Python-Gesamtsuite, Flutter, Android/Gradle,
  Alpha-APK auf endgültigem Arbeits-HEAD; reale Android-Geräteabnahme.
- **BLOCKIERT:** neue vollständige CI auf dem finalen PR-HEAD und
  abschließender konfliktfreier Merge-Abgleich.
- **Parallelität:** alle bei Beginn 22 offenen PRs der anderen Chats
  auf technische Dateikollisionen geprüft; keine gefunden. Später
  neu entstandene PRs erneut prüfen. Gemeinsame README/CODEX-
  Checkpoints nur verlustfrei additiv integrieren.
- **Migration:** keine Datenbank-/JSON-/Save-/Versionsänderung;
  keine Änderung an Spielregeln, Story, UI oder Berechtigungen.
- **Nächster Schritt:** finalen PR-Head und Actions-CI abnehmen,
  bei Fehlern auf diesem Branch korrigieren, ohne andere Branches
  zu überschreiben oder zu löschen.


---

# CHAT D – D-033: Datei-/Verzeichnis-Kollisionen in APK und Wrapper-JAR (02.11.2026)

- **Basis-main:** `982cc1f548a309f8eb54cdb2ea37697267813389`, enthält
  vollständig CI-geprüftes Paket #482. Die neue Main-CI
  #41408485671 lief beim Start des Folgepakets noch.
- **Eigener Branch:** `fix/chat-d/zip-file-directory-conflicts-20261102`.
- **Problem:** ZIPs erlauben einen Eintrag wie `assets` (Datei) und
  gleichzeitig `assets/map.json` oder `assets/` (Verzeichnis).
  Bei Entpacken kann das zu Verzeichnis-/Dateikonflikten und
  unterschiedlichen Resultaten je Dateisystem führen.
- **IMPLEMENTIERT:** In `scripts/prepare_alpha_release.py`
  und `scripts/verify_project.py` erfassen zwei Mengen die
  kanonischen vollständigen Dateipfade und expliziten/impliziten
  Verzeichnispräfixe. Bei Schnittmenge wird schon bei ZIP-Metadaten,
  vor CRC-/Inhaltsprüfung, abgebrochen. Die vorhandene Casefold-/NFC-
  Prüfung bleibt bestehen; die originalen ZIP-Einträge bleiben unverändert.
- **Tests:** vier zusätzliche APK-Regressionen, darunter Reihenfolge,
  explizite Verzeichnisse und unbeschädigtes Vorrelease;
  drei zusätzliche Wrapper-JAR-Regressionen für Reihenfolge,
  explizite Verzeichnisse und reguläre Unterdateien.
  Negative Tests verbieten vorzeitiges `ZipFile.testzip()` per Mock.
- **GETESTET:** Vorpaket #482 vollständig CI-grün vor Merge;
  neues Paket selbst noch nicht final durch GitHub Actions abgenommen.
- **NICHT GETESTET:** vollständige neue Python-/Backend-/Flutter-/Android-
  Build- und Testfolge auf finalem PR-HEAD sowie reales Gerät.
- **BLOCKIERT:** erfolgreiche neue CI und letzte Main-/PR-Dateiprüfung.
- **Koordination:** 28 andere offene PRs ändern keine der vier
  technischen Python-Zieldateien. README/zentralen Checkpoint
  mit parallelen Entwicklungs-Chats verlustfrei additiv halten.
- **Migration:** keine SQLite-, JSON-, Speicherstand-, Versions-,
  Berechtigungs-, Story-, Regel- oder UI-Änderung.
- **Nächster Schritt:** finalen PR veröffentlichen, gesamten GitHub-CI-
  Lauf prüfen; nur erfolgreich abgenommene PRs integrieren,
  Branches bis zur sicheren Bereinigung behalten.

---

# CHAT D – D-034: Vier erfolgreich geprüfte A/B/C-Pakete integrieren (02.11.2026)

- **Basis-main:** `c33448780dfe8b453f7f1db9d28c1396822901a7`.
- **Arbeitsbranch:** `chore/chat-d/integrate-verified-abc-features-20261102`.
- **Vier original CI-grüne Quell-PRs:**
  - #485 Chat A Metamagie-Auswahlbeleg: `62e25c89eaa820f32f9b28cbf639245704850ae4`,
    GitHub CI #41402170368 `completed/success`, 36 Schritte.
  - #487 Chat A Null-TP-Kriechen/-Aufstehen: `964b0b07aab5b43bf5d90616dea483cbdc428d1a`,
    CI #41405378184 `completed/success`, 36 Schritte.
  - #488 Chat C Initiative-IME: `e89cc6250fd4e26467d411e68f8a05850ffb5df0`,
    CI #41405839209 `completed/success`, 36 Schritte.
  - #489 Chat B bestätigte NPC-Beziehungen: `b98ebb7d3310a5b5a3391e9b37266565ec29422b`,
    CI #41404718886 `completed/success`, 36 Schritte.
- **IMPLEMENTIERT:** Zehn fachliche Dart-Code-/Test-Blobs aus den Quell-PRs
  ohne Inhaltsänderung in einen gemeinsamen Integrationsbaum übertragen;
  außerdem neues SRD-Metamagie-Fachdokument.
- **Dokumentationsschutz:** README, CODEX sowie CHAT_A/CHAT_B/CHAT_C
  enthalten jede rein additive Einfügung der jeweiligen Quell-PRs, selbst
  wenn die Quelle sie in der Dokumentmitte eingefügt hat. D-CHECKPOINT
  erhält diesen zusätzlichen Fortschritt. Vorherige Main-Nachträge
  bleiben erhalten.
- **GETESTET:** vier Quell-PRs voll GitHub-CI-grün auf ihren genauen
  Commit-SHAs, keine Assertion über kombinierten Endstand.
- **NICHT GETESTET:** die neue vollständige Integrations-CI, reale
  Android-IME-/TalkBack-/SAF-Gerätetests.
- **BLOCKIERT:** Main-CI #41424171660 der vorgängigen #490-Integration
  beim Start noch in Arbeit und zukünftige Gesamt-CI auf finalem Integrations-HEAD.
- **Parallelität:** #481/#483 enthalten fachlich sich überschneidende
  manuelle Zugfolgedialog-Änderungen; beide ausgeschlossen und kommentiert.
  Andere offene A/B/C-PRs bleiben eigenständig; vor Merge erneut Main und
  offene PR-Dateien prüfen.
- **Migration:** keine durch die Integration, SQLite-/JSON-/Version/
  Android-Berechtigungen unverändert. Die fachliche Begrenzung von #485
  (Auswahlbeleg derzeit nicht im Helden-/SQLite-Modell persistiert) bleibt
  ausdrücklich erhalten.
- **Nächster Schritt:** technischen Baum und Docs auf finalen
  unveränderten Git-Blobs verifizieren, vollständige kombinierte CI
  starten und abnehmen; ohne deren Erfolg kein Merge/Branchlöschen.

---

# CHAT D – D-035: CI-grüne Regeln, UI und Story zusammenführen (02.11.2026)

- **Basis-main:** `01259cbc93810a159c9a0d79d6055572f0bde3f1`, zuvor #493 vollständig CI-grün auf Quell- und Integrations-HEAD gemergt.
- **Branch:** `chore/chat-d/integrate-validated-story-rules-ui-20261102`.
- **Vier getrennte vollständig geprüfte Pakete:**
  - #478 Distant-Touch-Metamagie, finaler Head `98b1931a97fc7f1411cf7899d8167f99d10df4d9`, CIs #41398490052 und #41398483892 grün.
  - #479 barrierefreier Dialog bestätigter Zauberwirkungen, finaler Head `77c9d38857be71e04a9e62c201d5922805c87fc0`, CI #41398989518 grün.
  - #486 kurze bestätigte NPC-Rückblicke, finaler Head `cb5c8dd25471ff7dc5046c04b6067b029180eca6`, CI #41402073724 grün.
  - #491 Zero-Width-Schutz für unbestätigte KI-Geschichten, finaler Head `db84bb72ac2a2f18498697b35406eee3110cc8e7`, CIs #41426189797 und #41426180554 grün.
- **Implementierung:** acht technische Dart-Code-/Test-Git-Blobs aus den vier geprüften Quellen ohne Inhaltsänderung übernommen und das separate Distant-Touch-Fachdokument aus #478 gesichert.
- **Dokumentation:** Die vollständigen rein additiven Quell-Einfügungen in README, CODEX, CHAT_A/B/C bleiben erhalten, zusammen mit allen vorherigen Main- und Chat-D-Nachträgen. Einfügungen aus älteren Basen wurden unverändert in gekennzeichneten Quellenabschnitten nachgetragen.
- **GETESTET:** vier eigenständige PR-CIs auf finalen Heads. **NICHT GETESTET:** kombinierte vollständige CI und reale Android-/TalkBack-/SAF-Abnahme.
- **BLOCKIERT:** vollständiger PR- und Push-CI-Abschluss auf endgültigem Integrations-HEAD, Main-Postmerge-CI nach #493, finale Main-/PR-Konfliktprüfung vor Merge.
- **Parallelität:** alle 23 zum Paketbeginn anderen offenen PRs auf die acht technischen Pfade geprüft, ohne Überschneidung. Die problematisch überlappenden #481/#483 im manuellen Zugfolgedialog bleiben ausdrücklich separat.
- **Fachliche Grenzen:** Metamagie-Auswahlbeleg aus #485 ist weiterhin nicht im Helden-/SQLite-Modell gespeichert. Kein automatisches Cast-Recht ableiten; kein zusätzlicher Schema-, Versions-, Spielstands- oder Berechtigungswechsel durch diese Integration.
- **Nächster Schritt:** neuen Integrationsbaum und Quell-Git-Blobs abgleichen; vollständige kombinierte CI starten und bis `completed/success` auf finalem Head abnehmen; erst danach Review/Merge.

---

## 02.11.2026 – Chat D: Materialinventar- und Kreaturendialog zusätzlich zu #495

- **Stack-Basis:** `4641abccd579ab4cec2acfe7cacd4aefb7d339a8` aus [PR #495](https://github.com/ManuEtt/Dnd/pull/495) mit vier anderen geprüften A/B/C-Paketen.
- **Quellen:** #474 (`10bcd7022e38dfcb737333b7da1c67fc839ff042`, CI 41396373761 erfolgreich), #469 (`87c7fe3b6597407fdb6489c1c29335a00a0ff321`, CI 41393278139 erfolgreich).
- **Originalblobs:** `app/lib/ui/srd_material_inventory_dialog.dart` + Test sowie `app/lib/ui/area_creature_registration_dialog.dart` + Test exakt aus der Quelle.
- **Doku:** README, CODEX und CHAT_C-Checkpoint ausschließlich additiv ergänzt; bestehende Inhalte aus #495 und #493 erhalten.
- **Historie:** sichere Original-Commit-Vorfahren und die vorläufigen Integrationsvarianten #494/#496 werden als Eltern archivierungsfähig gemacht, ohne deren fachliche Änderungen doppelt zu übernehmen.
- **Abnahme:** kombinierte CI dieses Heads, erfolgreicher Merge #495 und erfolgreiche folgende Main-CI erforderlich; keine migrations- oder versionsbezogenen Änderungen, kein Realgerät/TalkBack abgenommen.
- **Nächster Schritt:** nach #495 in main diesen PR abschließend prüfen, mergen und erst nach erfolgreicher Main-CI sichere Branchbereinigung kontrollieren.

---

## 02.11.2026 – Chat D: vier unabhängige, CI-grüne Barrierefreiheitsdialoge

- **Stack-Basis:** `be1be6aac0cd8d2b53e0a1219f43fee2fcb35400`, nach #495 und #497.
- **Quellen:** #465 Zustandsquellen-Dialog (CI 41323668152), #458 Mehrklassen-Dialog (CI 41282153192), #457 Magieinitiierten-Dialog (CI 41248140576) und #455 Hintergrundpaket-Dialog (CI 41246044715), jeweils `completed/success` auf Original-HEAD.
- **Implementiert:** vier exakt geprüfte Flutter-UI-Git-Blobs und vier unveränderte Widgettest-Blobs ohne gemeinsame produktive Fachdateien. README, zentraler und CHAT_C-Checkpoint additiv konsolidiert.
- **Regeln/Speicherung:** keine Domain-, Controller-, SQLite-, JSON-, Schema- oder Appversionsmigration; Dialoge bleiben unverbindlich, bis Anwender bestätigen.
- **Noch offen:** neue kombinierte CI auf diesem Integrations-HEAD und Main-CI nach sequenziellen Merges, tatsächliche Android-Hardware-/TalkBack-Abnahme.
- **Nächster Schritt:** nach Abnahme von #495 und #497 diesen Stack mit erneuter Konfliktprüfung mergen und nach erfolgreicher Main-CI Original-Branch-SHAs als Git-Tags archivieren, nicht vorher löschen.

---

## 02.11.2026 – Chat D: fünf zusätzliche getestete Zauber- und UI-Arbeitspakete

- **Stack-Basis:** `ad9d2e6ebf960dbbb643ec093396b4335afb4ebc`, nach #495, #497 und #498.
- **Quellen:** #472 Raster-Berührungsreichweite (41393551106 erfolgreich), #467 Vorbereitungs-/Austauschregeln (41323611885), #453 Mehrklassen-Slotalias (41244807154), #461 Mehrklassen-Zauberquellen (41282290565), #450 Schildreaktion-Dialog (41244483591). Alle auf dem jeweiligen finalen Quell-HEAD erfolgreich.
- **Fachdateien:** nur die Original-Git-Blobs in fünf getrennten Modulen sowie jeweils eigenständige Testdateien und quellgetreue SRD-Dokumente. Alle bestehenden Modulbasis-Dateien exakt unverändert zur Quellbasis geprüft; neue Dateien vor Integration nicht vorhanden. README/Checkpoints additiv.
- **Historienschutz:** Original-Quell-HEADs zusätzliche Git-Commit-Eltern; keine doppelte Übernahme, keine Force-Pushes, kein direkter Main-Commit.
- **Akzeptanz:** Vollständige kombinierte PR-CI vor jedem Merge, #495/#497/#498 vorher erfolgreich integrieren, Main-CI und danach SHA-gesicherte Branchbereinigung. Keine realen Android-/TalkBack-Tests, keine SQLite-/JSON-Schema-/Versionsmigration in diesem Paket.
- **Nächster Schritt:** nach erfolgreicher kompletter CI auf finalem Head und aller Vorgänger Stacked PR prüfen und mergen; dann noch verbliebene kollidierende PRs getrennt prüfen.

---

## Chat D – sichere Integration Zaubertrigger und NPC-Historie (02.11.2026)

- **Basis-main:** `516bc14e06cb02e7035a6adfb8e2d21e54253184`; **Integrationsbranch:** `chore/chat-d/integrate-trigger-npc-20261102`.
- **Quellen:** [PR #500](https://github.com/ManuEtt/Dnd/pull/500) Head `709b9fa8fa60a908ab8dcc2acda6a7a840cfa155` (vollständige Quell-CI erfolgreich) und [PR #501](https://github.com/ManuEtt/Dnd/pull/501) Head `c203e4fde2e2bb5c24d04eeac5f8e1de77e832ad` (zwei vollständige Quell-CIs erfolgreich).
- **Änderungen:** Unicode-Formatcodes in Zaubertriggern zurückweisen; revisionsgebundene NPC-Auswahl gegen Änderungen verdeckter eigener Notizen absichern. Beide Fachmodule lagen auf der Integrationsbasis auf den exakt gleichen Git-Blobs wie auf der geprüften Quelle `84437e4e`.
- **Regressionen:** Original-Code- und Testblobs der beiden finalen Heads unverändert übernommen; keine neuen oder gelöschten Spielstands-/SQLite-/JSON-Schemadaten.
- **Dokumentation:** Originale reine Hinzufügungen aus beiden PRs in README, zentralen CODEX- und individuellen A/B-Checkpoints additiv erhalten. Keine vorherige Main-Dokumentation entfernt.
- **Git-Historie:** Quell-Heads sind zusätzliche Eltern des Integrationscommits; keine Fremdbranches überschrieben oder gelöscht.
- **Freigabe:** Neue vollständige kombinierte GitHub-Actions-CI auf dem exakten Integrations-HEAD und neue Main-CI nach Merge noch erforderlich. Keine Realgerät-/TalkBack-/Altversions-Upgrade-Abnahme.

**Nächster Schritt:** Nach vollständig grüner kombinierter CI und aktuellem Main-/PR-Konfliktabgleich regulären Merge durchführen; danach Main-CI abnehmen.

---

## Chat D – zwei CI-grüne Android-Dialogpakete ohne Fachkollision (02.11.2026)

- **Stack-Basis:** PR #507, Commit `15dbf85f531b23102b4f055f116cb0832ba4ec0b`. Dies ist ein gestapelter Integrationsschritt, der erst nach #507 und grüner Main-CI gemergt werden darf.
- **Quellen:** [#492](https://github.com/ManuEtt/Dnd/pull/492) Head `104ad73947c439f96d19bcd8f738813e23041763` (zwei finale vollständige CI-Läufe erfolgreich); [#503](https://github.com/ManuEtt/Dnd/pull/503) Head `8ded6d3afc74a1d5cd6914956c8ed022c58a5d24` (zwei finale vollständige CI-Läufe erfolgreich).
- **Übernommen:** Zusatzkreaturenangriffs- und Sending-Dialog bei 200 % Schrift und geöffneter Android-Tastatur bedienen; Tests und produktive UI-Blobs exakt von den originalen finalen Heads übernommen.
- **Konfliktprüfung:** Beide produktiven UI-Blobs der Stack-Basis entsprechen exakt den ursprünglichen Quell-Basisblobs; keine Überschneidung der Fach-/Testdateien mit #507 oder untereinander. Gemeinsame README-/CODEX-/CHAT_C-Checkpoint-Diffs waren ausschließlich Einfügungen und wurden additiv erhalten; alte Dokumentation nicht gelöscht.
- **Historie:** Quell-HEADs als zusätzliche Git-Eltern des Integrationscommits bewahrt. Keine Domain-/Regel-/Spielstands-/SQLite-/JSON-/Versionsänderung. Kein Force-Push, keine Fremdbranchlöschung.
- **Offen:** Vollständige neue kombinierte PR-CI auf dem exakt finalen Integrations-HEAD, Vorgänger- und Main-CI, danach aktueller Main-/PR-Abgleich und regulärer Merge. Echte TalkBack-/IME-/Altversions-Geräteprüfung separat offen.

**Nächster Schritt:** Vollständige CI dieses Stacks abnehmen und erst nach Merge von #507 mit grüner Main-CI integrieren.

---

---

## Chat D – Checkpoint-Checksumliste gegen unsichtbare Unicode-Dateinamen schützen (02.11.2026)

- **Basis-main:** `516bc14e06cb02e7035a6adfb8e2d21e54253184`.
- **Pull Request:** [#504](https://github.com/ManuEtt/Dnd/pull/504), Draft bis finaler CI-Abnahme.
- **Branch:** `fix/chat-d/checkpoint-unicode-ledger-20261102`; Code-/Teststand: `2b1386e4a43a15efa352ea5c6ff3afe143872830`.
- **Problem:** `scripts/create_checkpoint.py:safe_name` verbot bisher nur ASCII-Steuerzeichen. Historische Checkpoint-Artefakte mit C1-Steuerzeichen, Bidirectional-Formatzeichen oder Unicode-Zeilen-/Absatztrennern konnten in die Prüfsummenliste aufgenommen werden. Eine Zeile konnte dadurch visuell irreführend sein.
- **Lösung:** Historische Artefakt- und Quellnamen verwerfen, wenn ein Zeichen einer Unicode-Kategorie `Cc`, `Cf`, `Cs`, `Zl` oder `Zp` angehört. Normale internationale Namen einschließlich Umlaut, Emoji und kombinierender Zeichen bleiben erlaubt.
- **Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, diese Datei.
- **Regressionen:** sechs nicht sichtbare Steuer-/Format-/Trennzeichen in historischen ZIP-Namen mit unveränderten `LATEST`-/`SHA256SUMS`-Aliases nach Ablehnung; sichtbares internationales historisches Archiv bleibt im Prüfsummenledger.
- **GETESTET:** Code und zwei neue Regressionstests im Branch gespeichert. Vorläufige GitHub-Actions-Prüfung auf finalem Dokumentations-HEAD steht aus.
- **NICHT GETESTET:** vollständige Python-/Backend-/Flutter-/Android-CI auf dem finalen PR-HEAD; echte Geräteabnahme (nicht relevant für Python-Archivnamen).
- **Kompatibilität:** keine Spielstand-, SQLite-/JSON-, Android-/Dart-, API- oder Versionsänderung; frühere sichere Checkpointnamen bleiben lesbar.
- **Abgrenzung:** keine fachliche Dateikollision mit den beim Start offenen PRs #452–#503; insbesondere #502 ändert `sqlite_campaign_repository.dart` und dessen Test, nicht diese zwei Python-Dateien. Gemeinsame README-/Checkpoint-Nachträge nur additiv integrieren; kein automatischer Merge.
- **Nächster Schritt:** vollständige CI auf dem finalen PR-HEAD prüfen; erst nach erfolgreicher CI zur Review freigeben.

---

## Chat D – Integrationsstapel nach #508 (02.11.2026)

- Ausgangs-Stack: `04a9c339c0cda07158f5adc66cd8e5031e71d86e` (#508); zuvor #507.
- Quellen: #504 final `5b42483294e2f819ef680c2487348fa01e17b79a` und #505 final `7d7d7e101d56a0b78d9da984ac19814f9756d2ff`, jeweils zwei vollständig grüne Quell-CIs.
- Checkpoint-Namenfilter, Python-Regressionen sowie revisionsgesicherter Ortsrückblick und Dart-/SQLite-Tests als unveränderte Quell-Git-Blobs übernommen.
- Keine bestehende Fachdatei verändert, deren Stack-Basis von der geprüften Quellbasis abweicht; Dokumentationsnachträge aus beiden Quellen ausschließlich additiv erhalten.
- Original-Quellhistorien als zusätzliche Commit-Eltern erhalten. Keine Spielstandmigration, kein Force-Push.
- Offen: vollständige kombinierte CI, danach geregelter Merge nach #507 und #508 sowie Main-CI; Realgerät-/TalkBack-/Upgrade-Abnahme getrennt.

---

## Chat D – UI-Sicherheitsdialoge, Folgeintegration (02.11.2026)

- **Stack-Basis:** `a0a350fa534769c32293eaf8d7f91d3ab53c4c15` (PR #510, zuvor #508 und #507).
- **Quellen:** #506 Head `31fa78dd5008018acbb18c5be83d9d22bbd2f9c6`, zwei erfolgreiche vollständige GitHub-CIs; #509 Head `8f930fedeb36df943d63f9278115c7622ecc1d07`, vollständige GitHub-CI erfolgreich.
- **Umsetzung:** Wilder-Angreifer- und Sanfter-Fall-Dialoge bei 200 % Schrift/IME bedienbar, Auswahl- und Zustimmungsprüfungen; vier technische Original-Git-Blobs inklusive Tests übernommen. Beide produktiven UI-Basisdateien und Tests auf dem Stack gegenüber der Quellbasis unverändert.
- **Dokumentation:** Originale reine Hinzufügungen von README, CODEX und CHAT_C additiv übernommen. Kein vorhandener Fortschritt entfernt.
- **Historie:** Finale Quell-HEADs als zusätzliche Git-Eltern gespeichert. Kein Force-Push oder Löschen fremder Branches.
- **Offen:** Neue vollständige kombinierte CI auf dem finalen Integrationscommit; anschließend geordneter Merge #507 → #508 → #510 → dieses Paket, jeweilige Main-CI und abschließender Merge-Abgleich. Keine reale TalkBack-/IME-/Upgrade-Geräteabnahme, keine Spielstands-/SQLite-/JSON-Änderung.

---

## Chat D – manuelle Zugfolge: parallele Varianten konsolidieren (02.11.2026)

- **Stack-Basis:** `d879bff475ca5e64c19690fc142f2d24c0c5ff71` (#511, zuvor #510/#508/#507).
- **Quellen:** PR #481 final `7f543aee1f54fe2c55c79eee3f951f4f695523db`, PR #483 final `db05d02f78ed4f030525c270a897d7bd7f37c735`, beide vollständige CI grün.
- **Konflikt entschieden:** Produktive Dialogdateien unterscheiden sich ausschließlich in zwei Gleichstand-Tooltips (fünf Diffzeilen). #483 benennt den Figurennamen in beiden Tooltips; deshalb wird dessen Original-Codeblob übernommen und beide unterschiedlichen originalen Widget-Testdateien zusammen übernommen. UI-Ausgangsblob des Stacks entspricht exakt dem vorigen Quell-Main `88558020`.
- **Historie und Dokumentation:** Beide Original-Quellheads als zusätzliche Commit-Eltern erhalten; sämtliche reinen README-/CODEX-/CHAT_C-Einfügungen additiv zusammengeführt, keine bestehenden Dateien überschrieben.
- **Grenzen:** Keine Regel-/Speicher-/Versionsänderungen, keine eigenständige Kampfengine. Vollständige kombinierte CI dieser konkreten Testkombination vor jedem Merge erforderlich; danach geordnete Stack-/Main-Integration. Echte TalkBack-/Android-IME- und Altversionstests weiterhin offen.

---

---

## Chat D – Alpha-Release-APK-Quelle ohne symbolische Verknüpfung (02.11.2026)

- **Ausgangs-main:** `a2f22eaceb344aaced12d0ad548b813aa44d544f` (nach der vollständigen Abnahme und Integration von #508).
- **Branch:** `fix/chat-d/alpha-apk-source-symlink-20261102`.
- **Pull Request:** [#514](https://github.com/ManuEtt/Dnd/pull/514), Draft bis finaler CI-Abnahme.
- **Implementierungs- und Regressionstest-Commits:** `15c75c8e137e9bf86538463a89db735fcc399571`, `9085c3a2ad0a7eca90f821f5c965c23f56e7c146`, `a9b1c76c5a4701937e3c56d06785edf02de77e2b` (Schutz des externen APK-Byteinhalts in Regression bestätigt).
- **Problem:** `prepare_release` rief `Path.resolve()` bereits vor der APK-Validierung auf und verdeckte dadurch einen verlinkten Eingabepfad. Eine gültige APK aus einem unerwarteten externen Dateipfad konnte so als Release-Quelle akzeptiert werden.
- **Lösung:** Originalpfad für die Prüfung erhalten; direkte und geerbte Symlinks vor dem Lesen ablehnen, nach der Quell-ZIP-Erzeugung erneut prüfen, ehe ein Release-APK-Ziel kopiert wird. Kein Zugriff auf das Ziel eines erkannten Linkpfads.
- **Geänderte Dateien:** `scripts/prepare_alpha_release.py`, `scripts/tests/test_prepare_alpha_release.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Tests:** vier neue Regressionen für gültige direkte APK-Quelle, verlinkte Quelldatei, verlinktes Elternverzeichnis, Quellpfad-Austausch nach Quellarchiv-Staging mit Rollback des Release-Verzeichnisses.
- **GETESTET:** Änderung und Testfälle in GitHub auf eigenem Branch gespeichert. Vollständige GitHub-Actions-Abnahme auf finalem HEAD steht aus.
- **NICHT GETESTET:** vollständige Python-/Backend-/Flutter-/Android-CI auf finalem HEAD und echter Geräte-Release-Installationspfad.
- **Spielstände/Migration:** kein Schema-/Versionswechsel, kein Eingriff in Flutter, Story, SRD oder gespeicherte Kampagnen.
- **Konfliktprüfung:** beim Beginn offene PRs #452–#512 ändern nicht die beiden Python-Fachdateien dieses Arbeitspakets. Gemeinsam genutzte Dokumentation vor Integration additiv bewahren. Keine fremden PRs oder Branches überschreiben.
- **Nächster Schritt:** finale vollständige CI prüfen; bei erfolgreichen Checks Review-Freigabe und spätere konfliktgeprüfte Integration.

---

## Chat D – Sicherheit von KI-Story und Release-APK (03.11.2026)

- **Stackbasis:** PR #512 Commit `126ccea2c66e3c87390c1856df7dc2f78a0aa9f1`; davor #511, #510, #508 und #507.
- **Quellköpfe:** PR #513 `775bb246f60dca3d9736e058ab47a0f3a22ddd6f` mit zwei vollständig grünen CIs; PR #514 `47cb0c4ac2b137cfb63a6f6ef4857773ff591672` mit vollständig grüner Quell-CI.
- **Fachänderungen:** Gleiche Legacy-Unicode-Steuerzeichen im KI-Story-Vertrag Flutter/Backend zurückweisen; Alpha-APK-Ausgangspfade gegen direkte und geerbte Symlinks absichern, auch nach Staging erneut prüfen. Quell-Regressionen vollständig übernommen.
- **Kollisionskontrolle:** alle vier bereits vorhandenen technischen Fach-/Testdateien auf der Stackbasis entsprechen exakt den Git-Blobs des Quellmains `a2f22eaceb344aaced12d0ad548b813aa44d544f`; die neuen Story-Regressionstests liegen auf zuvor nicht vorhandenen Pfaden. Keine Änderung anderer Pakete.
- **Dokumentation:** reinen README-/CODEX-/CHAT_B-/CHAT_D-Hinzufügungen beider Quell-PRs zu erhalten, ohne alte Einträge zu löschen. Quellhistorien via zusätzliche Commit-Eltern bewahren; kein Force-Push.
- **Pflicht:** neue kombinierte CI auf exakt dem finalen Integrations-HEAD, ordentliche Hauptbranch-Integration erst nach #507 → #508 → #510 → #511 → #512 mit jeweils grüner Main-CI. Keine echte Android-TalkBack-/Upgrade-Abnahme und keine SQLite-/JSON-Schemaänderung.

---

## Chat D – Kurzrast auch ohne Trefferwürfel vor Ressourcenerholung prüfen (03.11.2026)

- **Stack-Basis:** `6a317501d58740875694d41440c5f6597565314b` (#517 nach #512/#511/#510/#508/#507).
- **Quelle:** PR #515, final `7343e91d4af143063b37027d22a8516a96c6c8c0`, vier erfolgreiche vollständige Quell-CIs auf dem finalen HEAD.
- **Bug:** Kurzrast-Sonderpfade bei vollen HP/fehlenden Trefferwürfeln konnten fingierte Pakt- oder Klassenressourcen ohne Vorprüfung zurücksetzen. Gemeinsame reine `RestRules.validateShortRestResources` prüft Klasse, Pakt, Würfelpools vor jedem Regenerationspfad.
- **Übernahme:** Drei unveränderte Original-Git-Blobs (zwei Fachdateien plus neuer Regressionstest) und Regelreferenz-Dokumentation. Beide existierenden Fach-Blobs auf Stack-Basis identisch mit Quell-Main `a2f22e` geprüft. README, zentraler CODEX und CHAT_A-Checkpoint additiv zusammengeführt, keine vorigen Beiträge gelöscht.
- **Historie:** finaler Quell-HEAD als zusätzlicher Commit-Elternknoten; kein Force-Push, keine Branch-Löschung.
- **Freigabe:** vollständig erfolgreiche kombinierte CI auf diesem HEAD, danach geordneter regulärer Merge erst nach früheren Integrations-PRs mit grüner Main-CI. Keine SQLite-/JSON-Schema- oder App-Versionsänderung. Reale Android-/Upgrade-Abnahme offen.

---

## Chat D – NPC-Identität bei Zero-Width-Unicode aus drei Quellen konsolidiert (03.11.2026)

- **Stack-Basis:** `036102c40426b804911470f164dad61f2974ba69` (#518 nach #517/#512/#511/#510/#508/#507).
- **Quellen:** #464 `f3db51cbae5690be22d93ce427bf6e8a355c1b67`, #470 `5b6aa9fbed930de0ad885c74c240f09255c6a947`, #477 `7f1d9051965c90e102cda16a7785c171f4138432`; exakte Quell-CI jedes HEAD erfolgreich.
- **Lösung:** Versteckte Zero-Width-/Bidi-/BOM-Zeichen dürfen NPC-Identitäten im narrativen Speicher, strukturierten Story-Payload und Bestätigungsleser weder fälschen noch Eindeutigkeit vortäuschen.
- **Konfliktfreiheit:** Alle drei Fachmodule auf der Stack-Basis enthielten die ursprünglichen Patch-Kontextstellen exakt jeweils einmal; nach präziser Anwendung aller Hunk-Änderungen entspricht jeder resultierende Git-Blob **bytegenau dem finalen Quellblob**. Keine aktuellen Fremdänderungen überschrieben; zusätzliche drei unveränderte Quell-Testblobs aufgenommen.
- **Dokumentation:** README, zentralen und CHAT_B-Checkpoint verlustfrei additiv zusammengeführt. Git-Geschichte durch drei zusätzliche finale Quell-HEAD-Eltern bewahrt; kein Force-Push oder Branchlöschen.
- **Gates:** Vollständige neue CI des endgültigen kombinierten HEADs sowie geordneter Main-Merge nach #518 und erfolgreicher Main-CI. Keine JSON-/SQLite-Migration, keine echte Android-Geräteabnahme.

---

## 03.11.2026 – Chat D: vier unabhängige aktuelle Fachpakete für die Folgeintegration vorbereitet

- **Stackbasis:** PR #522, HEAD `698cd697f6fdf3c934641ea1e33c79beed29fee5` (nach #518 → #517 → #512).
- **Quellpakete:** #519 (Legacy-Unicode im bestätigten NPC-Rückblick; `fdc7b269f67b63f0453484408e22dad86f6eb305`), #520 (sichere Material-IDs; `471bbad20b2b092bd93029c8fc2b6ef228cd8add`), #521 (Gelegenheitsbewegungs-Dialog bei hoher Schrift/IME; `d3213742022bf0779875cbef510b7d8667676eb0`) und #523 (SRD-Zauberkomponententexte; `5e93417329126a552f8cc893405ba27134ebb91a`).
- **Konfliktprüfung:** Die vier technischen Quelldateien sind an der jeweiligen ursprünglichen Quellbasis und auf dem Stack-HEAD #522 bytegleich; die vier neuen Testdateien haben getrennte Pfade. Originale Fach-/Test-Git-Blobs werden unverändert übernommen, die vier originalen Quell-HEADs als zusätzliche Commit-Eltern bewahrt.
- **Dokumentation:** Sämtliche ausschließlich additiven Abschnitte der vier PRs in README, zentralem CODEX-Checkpoint sowie den Checkpoints A, B und C werden ohne Löschung bestehender Einträge übernommen. Der Integrations-PR ist ein koordinierter Nachfolger, keine Ersetzung der Quellhistorie.
- **Quell-CI:** #519 ([41594258320](https://github.com/ManuEtt/Dnd/actions/runs/41594258320)), #520 ([41593663239](https://github.com/ManuEtt/Dnd/actions/runs/41593663239)), #521 ([41593830589](https://github.com/ManuEtt/Dnd/actions/runs/41593830589)) und #523 ([41595431832](https://github.com/ManuEtt/Dnd/actions/runs/41595431832)) jeweils `completed/success` auf dem angegebenen Quell-HEAD.
- **Noch nicht abgenommen:** Neue vollständig grüne kombinierte CI auf dem exakten Folgeintegrations-HEAD, reguläre Vorgänger-Merges mit grüner Main-CI, aktuelle Konfliktprüfung und reale Android-/TalkBack-/Upgrade-Tests.
- **Kompatibilität:** Keine beabsichtigte SQLite-/JSON-/Versionsmigration, keine automatische KI-/Regelzustandsänderung.
- **Nächster Schritt:** Kombinierte CI des Folgeintegrations-PRs abnehmen; erst nach geordneter Vorgängerintegration und grünem Main erneut mergen.

---

## 03.11.2026 – Chat D: drei bestätigte Story-Fortsetzungs-PRs nach #524 vorbereitet

- **Quell-PRs:** #452 (`23422a695ffeab2309b15dae4b973085226de40f`), #456 (`9ca638e3ee85fb7cba894a8c76ca5a90b2120b56`), #459 (`0a859b301dd4660bb19d0c21a8a9b46c2aecd574`).
- **Stackbasis:** `a1bcf9dd31ed46ad6865641d989c43cd8fc90063` (#524, nach #522).
- **Abgleich:** Die vier bestehenden Story-/Testdateien auf der Stackbasis sind Git-Blob-bytegleich mit den Ursprungsbasen der Quell-PRs; drei neue Test-/Fachdateien kommen hinzu. Alle sieben technischen Blobs der drei Quellheads werden ohne Umbau übernommen. Originalquell-HEADs bleiben zusätzliche Eltern.
- **Quell-CIs:** vollständige Android-Alpha-Workflows [41244723884](https://github.com/ManuEtt/Dnd/actions/runs/41244723884), [41246230660](https://github.com/ManuEtt/Dnd/actions/runs/41246230660) und [41282536339](https://github.com/ManuEtt/Dnd/actions/runs/41282536339) jeweils `completed/success`.
- **Dokumentation:** Drei PRs in README, CODEX-Checkpoint und Chat-B-Checkpoint ausschließlich additiv zusammengeführt.
- **Noch offen:** Neue kombinierte CI auf finalem Integrationshead, geordnete Vorgängerintegration und erneute Main-/Datei-/CI-Abnahme. Reale Android-/Upgrade-/TalkBack-Prüfung separat.
- **Kompatibilität:** Keine beabsichtigte SQLite-/JSON-Migration oder App-Versionsänderung. Aus Storytext folgen keine unbestätigten Regelzustandsänderungen.

---

## 03.11.2026 – Chat D: drei ältere SRD-Klassen- und Rettungswurfpakete vorbereitet

- **Quell-PRs:** #463 `6a110cf651fe45ada3cc00d026bef76a1a428ce8` (bestätigte klassengebundene Zaubervorbereitung), #468 `35c620e7e0ec173da73d1bb76c24a23703f78b0e` (Konzentrations-Klassenvorprüfung), #473 `77c172b34bb4c54eb188b659387b2981c1be44ca` (Rettungswurf-Klassenvorprüfung).
- **Basis:** koordinierter Story-Integrationsstack #525, Commit `e298fa5590a4d8a16af17f7d062a1dfacb4a0960`.
- **Technische Prüfung:** Alle fünf bereits vorhandenen geänderten Regeldateien auf dem Stack gegen ihre ursprünglichen Quellbasen verglichen: Git-Blobs bytegleich, keine zwischenzeitlichen Änderungen übersprungen. Originale Quell-Git-Blobs der drei PRs und sämtliche neuen Test-/Fachdokumente werden übernommen, Quell-HEADs als Commit-Eltern erhalten.
- **SRD-Register:** Die voneinander verschiedenen JSON-Hunks aus #468 und #473 wurden einzeln einmalig gegen die unberührte Ursprungsbasis angewandt; resultierendes JSON ist gültig. Keine Quellenbewertung aus einem unbestätigten Katalogstatus abgeleitet.
- **Version:** Beide PRs ändern `app/pubspec.yaml` von `0.8.49+99` zu `0.8.50+100` beziehungsweise `0.8.51+101`. Der Folgeintegrationsstand behält ausschließlich die neuere, bereits auf #473 erfolgreich gebaute Version `0.8.51+101`; niemals die ältere Versionsdatei von #468 zurückkopieren.
- **Quell-CIs:** #463 [41312950120](https://github.com/ManuEtt/Dnd/actions/runs/41312950120), #468 [41326319399](https://github.com/ManuEtt/Dnd/actions/runs/41326319399), #473 [41395941527](https://github.com/ManuEtt/Dnd/actions/runs/41395941527), alle auf dem jeweiligen Quellhead `completed/success`.
- **Gemeinsame Dokumentation:** README, zentraler CODEX-Checkpoint, Chat-A-Checkpoint, CHANGELOG, CHECKPOINT und DEVELOPMENT_STATUS jeweils additiv vereinigt; drei eigenständige SRD-/Chat-A-Nachweisdokumente unverändert.
- **Noch offen:** Vollständige CI der kombinierten Quelle, Vorgänger-PRs mit grünen Main-Builds geordnet mergen, neuer Main-/Fachabgleich und tatsächlicher Android-/Upgrade-Geräteabnahmetest.
- **Schema/Kompatibilität:** Keine absichtliche SQLite- oder JSON-Migration, keine Änderung der etablierten Regelschnittstellen außerhalb dokumentierter Preflight-Prüfungen.

---

## 03.11.2026 – Chat D: NPC-Notizvalidierung repariert; drei verwaiste Quellheads verlustfrei erhalten

- **Quelle #516:** `feat/chat-b/confirmed-npc-note-id-integrity-20261103`, letzter HEAD `bd777c59074ae2ee76747972dc0a1fa946257863`, [vollständige CI 41698378638](https://github.com/ManuEtt/Dnd/actions/runs/41698378638) `completed/success`.
- **CI-Fehlerbehebung:** Zwei Tests erwarteten irrtümlich, dass doppelte NPC-Notiz-IDs erst vom NPC-Leser nach JSON-Rekonstruktion oder SQLite-Neustart abgelehnt werden. Tatsächlich weist die bereits vorhandene Kampagnenvalidierung sie schon beim Import/Speichern ab. Die Tests prüfen jetzt sowohl den vorhandenen frühen Guard als auch die In-Memory-Leseansicht und den unveränderten alten SQLite-Spielstand nach zurückgewiesenem korruptem Schreibversuch; kein produktiver Validator abgeschwächt. Testdatei via offiziellem Dart-3.9.2-Formatter korrigiert, temporärer Diagnoseworkflow vollständig entfernt. PR-Fachdaten und neue Testdatei unverändert vom finalen erfolgreichen Quellhead übernommen. Der bestehende NPC-Identitäts-Fach-Git-Blob auf Stackbasis ist mit seiner Quellbasis bytegleich.
- **Historischer NPC-Kurzfassungsbranch:** `feat/chat-b/bounded-confirmed-npc-excerpt-20261102` @ `96339224b658072f57d50dea0dcde252b61c934e` (historisch geschlossener, ungemergter PR #484), [Quell-CI 41401806782](https://github.com/ManuEtt/Dnd/actions/runs/41401806782) erfolgreich. Die beiden ursprünglichen Fach-/Testdateien sind **bereits blob-identisch im Stack** enthalten, der README-Abschnitt ebenfalls vorhanden; fehlende Nachträge in CODEX und Chat B additiv übernommen. Der Quellhead wird ausschließlich zur Git-Ancestry-Archivierung als zusätzlicher Parent eingebunden.
- **Zwei ohne offenen PR verbliebene Flutter-Branches:** `feat/chat-c/manual-turn-queue-large-text-ime-20261102` @ `60f5a6341296eaa3bcced884501f9dd01f7dd779`; `feat/chat-c/material-inventory-large-text-ime-20261102` @ `c917b00ed873d374b83daefd0d847611ca92b2ac`.
  Die erste produktive Dialogfassung unterscheidet sich von der bereits integrierten Version aus #512 ausschließlich in zwei **weniger aussagekräftigen** Tooltips (die aktuelle Fassung nennt den jeweiligen Namen); der erste Widgettest unterscheidet sich nur durch Dart-Formatter-Umbrüche. Beim Materialinventar ist die produktive Dialogdatei **blobgleich**, die neue Testfassung auf dem aktuellen Stack nutzt für die Eingabe korrekt das verschachtelte `EditableText` statt die vorherige `TextField.controller`-Annahme. Die neueren getesteten technischen Blobs bleiben im Integrationsbaum erhalten.
- **Historie:** Alle vier ursprünglichen Quellheads (#516, #484 und die zwei verwaisten Chat-C-Branches) als zusätzliche Git-Commit-Eltern gesichert. Somit können die Branches nach einer tatsächlich erfolgreichen, geordneten Main-Integration und Main-CI als exakte Main-Ancestors sicher archiviert/gelöscht werden. Keine direkte Main-Bearbeitung und keine vorzeitige Löschung.
- **Gemeinsame Dokumentation:** README, CODEX und Chat-B-Checkpoint mit den fehlenden additiven #516/#484-Abschnitten erweitert. Keine andere Fachdatei oder App-Version geändert.
- **Noch offen:** Neue vollständige kombinierte CI auf exaktem Folge-HEAD, vollständige Main-Integration aller Vorgänger-PRs in Reihenfolge, grüne Main-CI, SHA-gesicherte Bereinigung, reale Android-/Upgrade-/TalkBack-Prüfung.

---

## Chat D – vier neue Sicherheits-/UI-Pakete koordiniert integrieren (03.11.2026)

- **Produkt-main-Basis:** `fad366d778de1ab69984dfcae1c139d72f976e77` (Gesamtmerge #527); vollständige Main-CI [41715899159](https://github.com/ManuEtt/Dnd/actions/runs/41715899159) `completed/success` und sichere automatische Bereinigung [41718580714](https://github.com/ManuEtt/Dnd/actions/runs/41718580714) `completed/success`.
- **Quell-PR #528:** `9aae43cedb654e9ff80cff3876d2118b652e3743`; Java-Properties-Zeilenenden gegen Unicode-Scheinumbrüche. Vollständige [Push-CI #41717031644](https://github.com/ManuEtt/Dnd/actions/runs/41717031644) erfolgreich auf genau diesem Commit; separater PR-Lauf #41717039953 beim letzten Abgleich noch in Arbeit.
- **Quell-PR #529:** `b672c1dbfc66fd5d2dd5cdb0bb586460a6fcda56`; Android-Porträtaktionen bei großer Schrift/IME; vollständige [Quell-CI 41716033182](https://github.com/ManuEtt/Dnd/actions/runs/41716033182) erfolgreich.
- **Quell-PR #530:** `76a848c9bcad79597ef80ef3d1e6c7c4096d7a29`; unsichtbare Unicode-Zeichen in bestätigten Konzentrationsschadensquellen; vollständige [Quell-CI 41715127740](https://github.com/ManuEtt/Dnd/actions/runs/41715127740) erfolgreich.
- **Quell-PR #531:** `055e780f48d4b015ea3a558ac5ac738cd1e29b1c`; Legacy-Formatzeichen nur in der bestätigten NPC-Kurzchronik-Darstellung bereinigen; vollständige [Quell-CI 41714679161](https://github.com/ManuEtt/Dnd/actions/runs/41714679161) erfolgreich.
- **Technische Konfliktprüfung:** Zwei Python-Fach-/Testdateien von #528 sind auf der aktuellen Main-Basis seit Erstellung unverändert. Je zwei unabhängige technische Fach-/Testdateien aus #529, #530 und #531 wurden gegen den letzten gemeinsamen Vorfahren `7be2135f` geprüft und sind auf aktuellem `main` bytegleich bzw. neue, bisher fehlende Testdateien. Die acht Quell-Git-Blobs werden bytegleich beibehalten.
- **Gemeinsame Dokumentation:** README und zentraler CODEX-Checkpoint aus #528 (mit allen aktuellen Main-Einträgen) mit den ausschließlich additiven Abschnitten von #529–#531 ergänzt; individuelle Chat-A-/B-/C-Checkpoints erhalten ihre jeweiligen additiven Quellnachträge. Chat-D-Checkpoint erhält diesen Integrationsnachtrag. Originalquell-HEADs sollen als zusätzliche Commit-Eltern erhalten bleiben.
- **Freigabegates:** Neue vollständige kombinierte CI auf dem exakten Integrations-HEAD, danach aktueller Main-/PR-/Konfliktvergleich, normaler Merge und erfolgreiche Main-CI. Erst danach Altbranches nach SHA-Archivierung und Main-Ancestry löschen. Quell-PRs nicht vorzeitig schließen oder verändern.
- **Kompatibilität:** Keine absichtliche SQLite-/Kampagnen-JSON-/App-Versionänderung; echte Android-/TalkBack-/Altupgrade-Abnahme weiterhin separat offen.

---

### Chat D – konkreter Folge-Integrations-PR #533 (03.11.2026)

- **Branch:** `chore/chat-d/integrate-nov03-regression-batch-20261103`; **PR:** [#533](https://github.com/ManuEtt/Dnd/pull/533).
- **Main-Start:** `fad366d778de1ab69984dfcae1c139d72f976e77`; **technischer Integrationscommit vor diesem Nachtrag:** `9b759cd3f8ae66055e527cc4002ec2d6e3e18648`.
- **Dateien:** acht technische Quell-/Testdateien und README, zentraler CODEX-Checkpoint, Checkpoints A/B/C/D. Fach-Git-Blobs aus den vier final vollständig erfolgreich geprüften Quellheads #528–#531 unverändert; nur gemeinsame Dokumentation additiv integriert. Alle Quellheads sind zusätzliche Eltern des Git-Commits.
- **Tests:** Die vier **Einzel-Quell-CIs** sind `completed/success`. Die neue **kombinierte** GitHub-CI auf dem finalen Stand ist nach diesem Dokumentationscommit neu nachzuweisen, nicht vorzeitig als erfolgreich melden.
- **Nächster Schritt:** Exakten finalen CI-HEAD und aktuelle Main-/PR-Konflikte abnehmen, regulär mergen, neue Main-CI prüfen und erst danach sichere, SHA-geprüfte Bereinigung. Kein Realgerätetest.


---

# CHAT D – Verschachtelte Quell-Symlinks in Story/Rules abweisen (03.11.2026)

- **Ausgangs-main-SHA:** `fad366d778de1ab69984dfcae1c139d72f976e77`.
- **Eigener Branch:** `fix/chat-d/domain-symlink-source-guard-20261103`.
- **Pull Request:** wird für diesen Branch erstellt; finalen Commit im GitHub-PR ablesen.
- **IMPLEMENTIERT:** Prüfer `scripts/check_domain_boundaries.py` scannt auch verschachtelte Einträge, lehnt symbolische Dateien/Ordner ab, liest keine Symlink-Dart-Ziele und belässt reguläre Dart-Grenzprüfung.
- **TESTS ERGÄNZT:** `scripts/tests/test_nested_domain_boundaries.py` mit drei negativen Symlink-Fällen; bestehende positive Fälle unverändert.
- **GETESTET:** Python-3.13-Minimalversuch zu `rglob`-Linkverhalten, GitHub-Schreibvorgang nach Bestätigung.
- **NICHT GETESTET:** Projekt-Python-/Backend-/Flutter-/Android-Tests, finaler Actions-Lauf, reales Android-Gerät.
- **BLOCKIERT:** keine lokale Repository-Kopie (GitHub-DNS im Container gesperrt); CI-Abnahme erforderlich.
- **Geänderte Dateien:** `scripts/check_domain_boundaries.py`, `scripts/tests/test_nested_domain_boundaries.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Migrationen:** keine. Alte Spielstände, SQLite/JSON, App-Version und Regel-/Storyzustand unverändert.
- **Nächster Schritt:** gesamte PR-CI auf finalem Commit prüfen und erst danach einen kontrollierten Main-Integrationsreview durchführen.

---

---

## Chat D – koordinierte Chat-B-Integration für KI-Angebotsvalidierung (05.11.2026)

- **Ursprungs-PR:** [#550](https://github.com/ManuEtt/Dnd/pull/550), geprüfter Fach-HEAD `4eb53f347f1ac4dd2dc5fa06d63ba2926e42cb0f`, CI-Lauf [42000537289](https://github.com/ManuEtt/Dnd/actions/runs/42000537289) vollständig grün.
- **Integrationsbasis:** Main `36ced64cd6b6b13888bee34f5dd33103edf04dcb` mit integriertem #552; kombinierte Main-CI nach #552 muss separat auf Erfolg kontrolliert werden.
- **Quelle und Herkunft:** Code und Test aus #550 werden mit unveränderten Git-Blobinhalten übernommen. Die historische PR-Commitkette bleibt als zweiter Elternzweig des Integrationscommits erhalten.
- **Gemeinsame Dateien:** Originale additive README-, zentrale und Chat-B-Checkpoint-Nachträge aus #550 wurden auf den aktuellen Main-Text aufgesetzt. Keine neueren Chat-D-Einträge werden überschrieben.
- **Fachwirkung:** Gegen nicht sichtbare Unicode-Formatierung in vier KI-generierten Angebots-/Questtextfeldern; keine automatische Änderung bestätigter Quests, Heldenwerte oder Ressourcen.
- **Akzeptanz:** kombinierte CI auf dem Integrations-HEAD muss inklusive Python, Backend, Dart, Flutter, Android-Debug/ABI-APKs und Release-Artefakten vollständig grün sein.
- **NICHT GETESTET:** Kombinations-CI auf neuem HEAD und reales Android-Gerät (zum Zeitpunkt der Vorbereitung). Keine JSON-/SQLite-/Version-Migration.
- **Nächster Schritt:** Nach grüner Kombinations-CI und Main-Konfliktprüfung regulär in main integrieren; ursprünglichen #550-Status anhand Git-Ancestry prüfen, nicht ungeprüft schließen.

## 2026-11-05 – Quellenhistorien im zentralen Integrationsbranch

Folgende Fach-PRs von Arbeitsbereich D sind im Branch `integration/open-prs-20261105-reviewed` als unveränderte Git-Merge-Vorfahren eingebunden, einschließlich ihrer fachlichen Dateien und Regressionstests:

- [PR #567](https://github.com/ManuEtt/Dnd/pull/567)
- [PR #573](https://github.com/ManuEtt/Dnd/pull/573)
- [PR #575](https://github.com/ManuEtt/Dnd/pull/575)

Geteilte Historien und Dokumentationskonflikte werden im neutralen, append-only README-Nachtrag sowie in `docs/parallel/ALL_BRANCHES_MIGRATION_20261105.md` nachvollziehbar dokumentiert. Die gemeinsame PR-CI, der endgültige Main-Merge und archivierte Branchlöschungen bleiben bis zu konkretem Nachweis offen.



## 2026-11-06 – Physische Android-SDK-Wurzel vor Cachebereinigung (PR #613)

- **Ausgangs-main-SHA:** `0a813df100aa649c2204018349b0db9af09fb83f`.
- **Eigener Branch:** `fix/chat-d/android-sdk-root-canonical-20261106`; **Fach-/Testcommits:** `e363c7c04c71ccf497bfd124ae86fcb14ec4cdfc` und `3508f83cae8e7a5bfb2297ab980cfa467ab10ca2`; **Pull Request:** [#613](https://github.com/ManuEtt/Dnd/pull/613) (Draft). Dokumentationscommit folgt diesen Commits.
- **Ausgangsproblem:** Absoluter Pfadstring `/..`, `/.` oder ein auf `/` zeigender Symlink war im CI-SDK-Installer zulässig, obwohl anschließend rekursiv Cache-/NDK-Pfade gelöscht werden.
- **IMPLEMENTIERT:** `scripts/install_android_sdk_packages.sh` normalisiert den tatsächlichen SDK-Ordner vor dem ersten `sdkmanager`-Aufruf; lehnt Root-/nicht existente Pfade vor jedem Löschversuch ab; nutzt für reguläre Bereinigung den physischen Pfad.
- **Tests ergänzt:** `scripts/tests/test_install_android_sdk_packages.py` lehnt Root-Aliasse und Symlink auf `/` vor Mock-`sdkmanager` ab, prüft nicht existente SDK-Verzeichnisse negativ und einen normalen Pfad mit `..` positiv.
- **GETESTET:** `bash -n`, fünf isolierte lokale Mock-Fälle (vier negative, einer positiv) mit dem manuell rekonstruierten Installer; GitHub-Main/PR-Fachdateikonflikte kontrolliert. Es handelt sich nicht um einen kompletten Python-Projekt-Testnachweis.
- **NICHT GETESTET:** neue Python-Unittests mit echtem Repo-Checkout, Projektverifikation, Backend, Flutter-/Dart-Analyse und Tests, APK-Build, finale Actions-Jobs, Android-Gerät, Upgrade.
- **BLOCKIERT:** GitHub-DNS im lokalen Container und fehlendes Dart/Flutter-SDK; GitHub-Actions-Ergebnisse der finalen PR-Fassung müssen abgenommen werden. Gemeinsame README-/Checkpoint-Dateien werden auch in #592, #608 und anderen offenen PRs append-only bearbeitet und benötigen koordinierte Integration.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge, keine Migration oder Spielstandänderung. App-Version/Buildcode bleiben unverändert.
- **NÄCHSTER SCHRITT:** CI auf dem finalen HEAD von PR #613 vollständig prüfen und Fehler beheben; danach aktuellen Main- und PR-Dateiabgleich vor einer ausdrücklich überprüften Integration wiederholen.


## 2026-11-07 – Optionalen Android-HOME-Cache vor unkontrollierter Löschung schützen

- **Basis-main:** `f580d4c40f6a29df0098f656094844bfca1ed573` (PR #613 regulär integriert); Main-CI `42361647524` war beim Start noch aktiv. Der vollständig erfolgreiche Vorgänger-PR-Lauf [#42287506256](https://github.com/ManuEtt/Dnd/actions/runs/42287506256) gehört zum Vorgänger-Code und ist kein Beleg für diese neuen Änderungen.
- **Branch:** `fix/chat-d/android-home-cache-safe-20261107`; **Code-/Testcommits:** `205a8b8daa6152efda67eef5d5c8b29b5b48e72e`, `34757df4d025a757ea7c08b8c093e93075ce3cd6`; **PR:** [#624](https://github.com/ManuEtt/Dnd/pull/624) (Draft, nicht gemergt). Folgende Dokumentationscommits ergänzen diese Quelle.
- **Ausgangsproblem:** Auf Fehler im CI-SDK-Download folgte unkontrollierte Bereinigung des optionalen `$HOME/.android/cache`; ein Root-Alias oder Symlink konnte dazu führen, dass ein fremdes Verzeichnis adressiert wird.
- **IMPLEMENTIERT:** Absolutheit, physische kanonische HOME-Auflösung, Root-Ausschluss, Link-Abwehr bei `.android` und `cache`; nur ein reales Verzeichnis wird gelöscht, sonst Warnung und Fortsetzung des SDK-Retry ohne Eingriff in fremde Dateien.
- **Geänderte Fachdateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`. Drei neue Python-Testmethoden prüfen vier HOME-Warnfälle via sicherem Mock-`rm`, zwei reale Sandbox-Symlinkfälle mit Sentinel und einen positiven HOME-Alias mit regulärer Cache-Bereinigung.
- **GETESTET:** Isoliertes `bash -n` und sieben Shell-Mock-/Sentinel-Proben im lokalen Container bestanden. Zur Prüfung wurde das vollständige betroffene Skript anhand des GitHub-Quelltextes rekonstruiert; die neue Python-Suite als Bestandteil des Git-Repositories war lokal nicht ausführbar.
- **NICHT GETESTET:** Finale vollständige Python-/Backend-/Flutter-/Android-Debug-/drei ABI-APK-/Release-Actions-CI, Realgerät, Systemwechsel/Upgrade und Produktivsignierung.
- **BLOCKIERT:** Fehlende GitHub-DNS-Auflösung für lokalen Checkout; gemeinsame README-/CODEX-Checkpoint-Dateien sind Gegenstand anderer offener PRs und dürfen bei späterer Integration nicht überschrieben werden. Kein aktueller CI-Erfolg für #624 behauptet.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge dieses PRs, keine SQLite-/JSON-Migration, keine Änderung an App-Version oder gespeicherten Kampagnen.
- **NÄCHSTER SCHRITT:** CI auf endgültigem #624-HEAD vollständig abnehmen und eventuelle Fehler im Branch beheben; vor Integration neuen Main- und PR-Stand auf Konflikte prüfen.


## 2026-11-07 – NDK-Symlink als übergeordnete Pfadkomponente bei Retry-Bereinigung (PR #626)

- **Ausgangs-main:** `1816115990cc7420ecfb2d1ba7c6babb557f76da` (PR #624 integriert). Letzte gesicherte vollständige Fach-CI des Vorgängers: [#42361998502](https://github.com/ManuEtt/Dnd/actions/runs/42361998502), Quell-HEAD `1e8be09c2ac8d96dd2970d1bf9bb51eb7f56597e`; das beweist den neuen Code ausdrücklich nicht.
- **Eigener Branch/PR:** `fix/chat-d/ndk-parent-symlink-20261107`; [#626](https://github.com/ManuEtt/Dnd/pull/626) (Draft). Fach-SHA `20d4e4fc390853e036dc4b3ee0a641ea49e82581`, Test-SHA `b707e215754c761139106dbf5c12ea93fe63d307`; Dokumentationscommit folgt.
- **Ausgangsproblem:** `rm -rf "$sdk_root/ndk/27.0.12077973"` traversiert einen symbolischen Link der Parent-Komponente `ndk` und kann dadurch Verzeichnisse außerhalb des SDK löschen. Isoliert in einem temporären Dateibaum reproduziert.
- **IMPLEMENTIERT:** Explizites Symlinkverbot nur für den NDK-Elternpfad vor der Löschung, sonst Warnung und Fortsetzung regulärer Retries. Keine Änderung an Paketliste, Backoff, bereits installiertem NDK, sicherem HOME-Cache oder SDK-Root-Prüfung.
- **Tests ergänzt:** Zwei neue Python-Regressionstestmethoden für transienten/persistenten Fehler mit äußerem Sentinel sowie den zulässigen Fall eines Symlinks als Endkomponente der zu entfernenden NDK-Version. Frühere positive reguläre NDK-Tests bleiben unverändert.
- **Geänderte Dateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **GETESTET:** Reproduktion des ursprünglichen Löschverhaltens im isolierten Sandbox-Dateisystem; echte GitHub-PR-/Main-Daten und Fachdateikonflikte geprüft. Kein erfolgreicher neuer GitHub-CI- oder vollständiger Python-Suite-Lauf behauptet.
- **NICHT GETESTET:** Neue Python-Unittests auf GitHub, vollständige Python-/Backend-/Flutter-/Android-/Release-Pipeline, Realgerät/Upgrade/Signatur.
- **BLOCKIERT:** GitHub-DNS für lokalen Checkout; neu gestartete PR-CI muss anhand des finalen SHA geprüft werden. README/Checkpoint werden auch in vielen anderen offenen PRs additiv ergänzt; diese Einträge bei Integration erhalten.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #626. Keine Datenmigration; App-Version `0.8.52+102`, SQLite-/JSON-Daten, Spielstände und Domänenverträge unverändert.
- **NÄCHSTER SCHRITT:** Vollständige Actions-Checks auf dem endgültigen PR-#626-HEAD abnehmen und danach aktuellen Main-/PR-Dateivergleich zur konfliktfreien Integration durchführen.


## 2026-11-07 – ZIP-Importressourcen im Grafikarchiv begrenzen (PR #629)

- **Ausgangs-main:** `5766d64880fee8e35d15ac39fc14dc7ef965ccba` nach grüner Integration von PR #626. Die Arbeit am NDK-Symlink-Risiko lag bereits in PR #626 und wurde daher nicht dupliziert; auf Grundlage aller sechs erfolgreichen CI-Jobs wurde dieser PR regulär integriert.
- **Eigenständiger Branch:** `fix/chat-d/fantasy-import-zip-limits-20261107`; **Pull Request:** [#629](https://github.com/ManuEtt/Dnd/pull/629) (Draft). **Fachcommit:** `f13a72634099eadfa79a845c22c5d7290321d91b`, **Testcommit:** `3854288ad951132706c074ef50b038688c4dec1d`.
- **Ausgangsproblem:** `import_complete_fantasy_assets.py` las ZIP-Manifest und Bilder sowie `ZipFile.testzip()` unbeschränkt; beliebig viele oder stark komprimierte fremde Einträge konnten vor der Grafikauswahl vollständig dekomprimiert werden.
- **IMPLEMENTIERT:** Maximal 256 Archiv-Einträge, 64 MiB deklarierte unkomprimierte Daten insgesamt; Manifest bis 512 KiB, je WebP maximal 8 MiB, doppelte Namen blockieren, JSON-Manifest muss Objekt sein; Größenpflichten werden vor `testzip()` geprüft. Danach begrenzte `read(limit+1)`-Operationen; Identität und Nicht-Überschreiben bestehender Assets bleiben gesichert.
- **Fachdateien:** `scripts/import_complete_fantasy_assets.py`, `scripts/tests/test_import_complete_fantasy_assets.py`; zusätzlich rein additive README- und Checkpoint-Nachträge.
- **TESTS ERGÄNZT:** Sechs deterministische Python-Regressionen für Eintragsanzahl, Dekompressionssumme, Manifest-/Asset-Grenzen, doppelte Namen und falschen Manifest-JSON-Wurzeltyp; Vorab-Ablehnungen verbieten im Mock den CRC-Scan.
- **GETESTET:** Live-Main-SHA, neueste offene PRs und CI des Vorgängerpakets geprüft. Für den neuen PR am Dokumentationszeitpunkt keine bestandene finale GitHub-Actions-Suite behauptet.
- **NICHT GETESTET:** Vollständige Python-Suite, Backend, Dart-/Flutter-Analyse/Tests, Android-Debug/ABI/Alpha-Release, Realgerät und Upgrade am finalen neuen Code. Keine lokalen Gesamttests bei fehlendem Repository-Checkout.
- **BLOCKIERT:** Ausstehende finale CI auf dem endgültigen Branch-HEAD, gemeinsame parallel ergänzte Dokumentationsdateien; kein Überschreiben fremder Beiträge.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge des neuen PR, keine Schemaänderung, keine Migration, keine Änderung an gespeichertem Nutzerzustand oder App-Version.
- **NÄCHSTER SCHRITT:** CI am finalen HEAD abnehmen, eventuelle Fehler auf dem eigenen Branch beheben und nur nach erneutem Integrationsabgleich regulär mergen.


## 2026-11-07 – Grafiken bei Schreibfehlern ohne Teil-Dateien veröffentlichen (PR #631)

- **Basis:** Main `bbe6ee0901f1873af67647bf54462e4a44821762` nach regulärer Integration von PR #629 mit nachgewiesener erfolgreicher sechsfacher GitHub-CI [#42398305255](https://github.com/ManuEtt/Dnd/actions/runs/42398305255). Das neu bearbeitete Paket ist unabhängig von offenen Regel-, Story-, UI- und Release-PRs.
- **Branch:** `fix/chat-d/fantasy-import-atomic-publication-20261107`; **PR:** [#631](https://github.com/ManuEtt/Dnd/pull/631) (Draft). **Code:** `bce63cd0c146d06b7f0045abae7961cb7a048622`, `e3b4c39b019c3733ccff2669a3c00eb06db0709f`; **Tests:** `aeeb26bad86c76554b6c03df4a599d906195f893`, `b7d36d4e0fbc1b4fb32213bf04ca452840404d4a`.
- **Problem:** Direkter `open("xb")`-Import konnte bei Datenträger-/Schreibfehler eine defekte Originalgrafik mit finalem Namen hinterlassen; nachfolgender Import durfte sie nicht überschreiben und brach ebenfalls ab. Ein unmittelbar nach Preflight vorhandener Fremdinhalt konnte ohne erneuten Byte-Vergleich übersprungen werden.
- **IMPLEMENTIERT:** Schreibe nur im Zielverzeichnis unter zufälligem temporärem Namen, abschließender `flush()/fsync()`, exklusive Veröffentlichung per `os.link()`; Staging-Datei nach Erfolg und Fehler löschen; vorhandene Assets beim Publizieren erneut gegen validierte Bytes prüfen.
- **Tests ergänzt:** Vier Python-Regressionen mit Mock-Ausfall in `os.fsync` und `os.link`, simuliertem konkurrierendem Ziel sowie Änderung nach ZIP-Preflight. Fortsetzung nach teils erfolgreich veröffentlichten Dateien wird positiv geprüft.
- **GETESTET:** Quellcode und bestehende Tests über GitHub gelesen, CI des unmittelbaren Vorgänger-PR #629 bestätigt. Die neue Suite von #631 ist vor der tatsächlichen GitHub-Abnahme noch nicht als erfolgreich bewertet.
- **NICHT GETESTET:** Vollständige neue Python-/Backend-/Flutter-/APK-/Release-Pipeline auf finalem Branch-HEAD, Realgerät, Upgrade, produktive Signierung.
- **BLOCKIERT:** GitHub-DNS für vollständigen lokalen Checkout; abschließende Actions-CI, frischer Main-/PR-Review und Schutz anderer append-only-Checkpoint-Nachträge stehen noch aus.
- **NOCH NICHT IMPLEMENTIERT:** Kein Merge, keine 13-Dateien-Transaktion (jedes Bild einzeln atomar und wiederholbar), keine SQLite-/JSON-/Spielstandmigration und keine Änderung der App-Version.
- **NÄCHSTER SCHRITT:** Vollständige CI auf endgültigem #631-HEAD auswerten, Testfehler im Branch beheben, bei Erfolg mit frischem Konfliktcheck regulär in Main integrieren.


## 2026-11-07 – COM/LPT-Hochziffern als Windows-Reserved-Namen blockieren (PR #637)

- **Main-Herkunft:** Ausgangs-`bbe6ee0901f1873af67647bf54462e4a44821762` nach PR #629. PR #631 wurde zwischenzeitlich auf Main `6623e4d61b664a066352068500959cf2988133fb` integriert; alle sechs Jobs auf [Run #42410645141](https://github.com/ManuEtt/Dnd/actions/runs/42410645141) waren erfolgreich. Die neuen Main-Dokumentationsabschnitte aus #631 wurden vor diesem Nachtrag in allen drei gemeinsamen Dateien vollständig übernommen.
- **Arbeitsbranch/PR:** `fix/chat-d/windows-device-superscript-20261107`, [#637](https://github.com/ManuEtt/Dnd/pull/637) (Draft, offen). Code `db7cb684ab0ff7af90dad28bf53a209559602ff0`; Tests `163c4ea0d05b40761775b543eeb875251e147aa3`, `f99e061d40e1e12e700888dfd1b6e73622271b45`, `b0b9c7dad58c6dc4ca9ddccabe300072ebe39f00`.
- **Ausgangsproblem:** Quell-ZIP-Exporter und Wrapper-JAR-Validator erkennen Windows-Gerätenamen mit normalen Ziffern, jedoch nicht `COM¹/²/³` und `LPT¹/²/³`, obwohl diese unter Windows ebenfalls reserviert sind.
- **IMPLEMENTIERT:** `WINDOWS_RESERVED_STEMS` um sechs genaue Namen ergänzt; keine separate zweite Prüfroutine. Archive und JAR-Uploads werden vor Freigabe portabilitätskonform geprüft.
- **Tests:** Vier neue Python-Testmethoden, Datei-/Unterordnerfälle, Archivschutz bei gescheiterter Portabilitätsprüfung, JAR-Ablehnung vor CRC und erlaubte Vergleichsnamen. Frühere GitHub-Python-Stufe erfolgreich; finaler CI-Nachweis muss nach Dokumentationscommits neu eingeholt werden.
- **GETESTET:** Isolierter lokaler Vergleich der Portabilitäts-Prädikate, auf GitHub die frühen Python-Regressionen bestanden. Unveränderte Fach-PRs auf Codepfad-Konflikte überprüft; Story/Regeln/UI/Release andere Fachpfade.
- **NICHT GETESTET:** Finale vollständige GitHub-Actions-Matrix inklusive Android-/Alpha-Release, Windows-Dateisystem, Android-Gerät, Upgrade und Signierung.
- **BLOCKIERT:** Kein lokaler vollständiger Checkout wegen DNS; mögliche aufeinanderfolgende README-/Checkpoint-Nachträge anderer PRs beim Merge müssen erhalten bleiben.
- **NOCH NICHT IMPLEMENTIERT:** #637 nicht gemergt, keine Änderung an SQLite, JSON, Spielständen, App-Version oder Spielmechanik.
- **NÄCHSTER SCHRITT:** Nach finaler CI alle sechs Jobs und exakten Head prüfen, Main-Stand mit Dokumentations-Historie vergleichen, gegebenenfalls konfliktfreies Neusetzen auf neuem Main; dann Review und reguläre Integration.


## 2026-11-07 – Eindeutige Originalgrafik-Manifestdaten vor Import erzwingen (PR #638)

- **Main-Abgleich:** Branch begann auf `6623e4d61b664a066352068500959cf2988133fb`; PR #637 wurde inzwischen regulär in Main `1efb5e219dc0b00965e3be2dfb4b2b52d621d362` übernommen. Dessen PR-README-/Checkpoint-Nachträge wurden bei der Zusammenführung ohne Kürzung übernommen. [CI #42412398499](https://github.com/ManuEtt/Dnd/actions/runs/42412398499) für #637 vollständig grün.
- **Branch/PR:** `fix/chat-d/fantasy-manifest-unique-json-20261107`, [#638](https://github.com/ManuEtt/Dnd/pull/638) (Draft). Fachcommit `42871dbea42d81fbc4d5abc81339f32e83762784`, Testcommit `9b025bbd6931f41840183b3aab52626110a33b94`.
- **Problem:** `json.loads` akzeptiert doppelte Objekt-Eigenschaften (letzter Wert gewinnt) und ungültige JSON-Zahlen. Diese Mehrdeutigkeit passt nicht zu einem SHA256-/Dateigrößen-Freigabemanifest für Originalgrafiken.
- **IMPLEMENTIERT:** Strikter `object_pairs_hook` gegen doppelte JSON-Eigenschaften auf jeder Objektebene, `parse_constant` gegen `NaN`, `Infinity`, `-Infinity`. Kein Import oder CRC-Scan vor eindeutiger Manifestprüfung; alle 13 WebP-Hash-/Format-/Größenchecks sowie atomare Veröffentlichungen bleiben.
- **Tests ergänzt:** Vier Regressionen zu doppeltem Assetpfad, doppelter geschachtelter `bytes`-Angabe (vor CRC), drei ungültigen Zahlkonstanten und gültigen Originaldaten. Die erste GitHub-Python-Stufe bestand auf dem vorläufigen Fach-HEAD; finaler dokumentierter HEAD benötigt vollständige CI.
- **GETESTET:** Live-GitHub-Stand und offene PRs geprüft, Fachtests dem neuen Commit hinzugefügt; keine behauptete abgeschlossene finale Actions-Abnahme.
- **NICHT GETESTET:** Vollständiger finaler GitHub-Pipeline-Durchlauf bis Android-Debug, drei ABI-APKs und Alpha-Release; Realgerät, Updates, Produktivsignierung.
- **BLOCKIERT:** GitHub-DNS im lokalen Container; abschließende Actions-CI und frischer Merge-/Dokumentationscheck.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von #638, keine Spielstands-/SQLite-/JSON-Migration, keine Story-/Regel-/UI-Änderung.
- **NÄCHSTER SCHRITT:** Finalen CI-Commit abnehmen und nur bei konfliktfreiem Stand und sechs grünen Jobs regulär mergen.


## 2026-11-08 – Eltern-Symlinks beim Originalgrafik-Import ablehnen (PR #640)

- **Main-Basis:** `0ce0ad86e9eddf8302e495561d12a889008de49a` nach Merge von #638, dessen [CI #42414029366](https://github.com/ManuEtt/Dnd/actions/runs/42414029366) sechsfach erfolgreich war. Bereits bestehende Historie und Nachträge wurden nicht verändert.
- **Branch/PR:** `fix/chat-d/fantasy-target-ancestor-symlink-20261108`, [#640](https://github.com/ManuEtt/Dnd/pull/640) (Draft). Codecommit `9a0f3bf5bed866371bdf380fadc0455995c6a8f2`, zwei Testfälle in Commit `45806225eb87563e70c7d907802618221f50da89`.
- **Problem:** `ensure_safe_destination()` verwarf Symlinks in `--target` selbst und darunter, jedoch nicht in dessen Vorfahren. Dadurch konnte `--target=/basis/alias/projekt` über `alias` in einen anderen Verzeichnisbaum weisen.
- **IMPLEMENTIERT:** Vor der relativen Assetpfad-Prüfung und in der Veröffentlichung jeden Zielordner-Vorfahren zusätzlich auf Symlinks prüfen, auch wenn `--target` selbst kein Symlink und noch nicht vorhanden ist.
- **Tests:** Zwei neue POSIX-Regressionen für schon symlinkte Vorfahren (inkl. Verify-Only) und späten Austausch des Elternordners nach der ZIP-Vorabprüfung; außerhalb liegende Ordner bleiben unverändert. Frühere positive 13-Dateien-Import-/Reimport-Tests unverändert.
- **GETESTET:** GitHub-Dateien, unabhängige Fachpfade und Branchzustand geprüft. Vollständig grüne CI gilt nur für #638, nicht für #640.
- **NICHT GETESTET:** Komplette CI auf finalem #640-Commit sowie Realgerät, Windows-Reparse-Points und Thread-/Prozess-Race während des Schreibens.
- **BLOCKIERT:** Ausstehende finale GitHub-CI, vor Integration frische Konfliktprüfung und Main-Abgleich.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge, keine descriptorbasierte atomare Absicherung der gesamten Verzeichniskette. Keine SQLite-/JSON-Spielstand-/App-Version-/Domain-/UI-Änderungen.
- **NÄCHSTER SCHRITT:** GitHub-CI auf finalem Branch-HEAD kontrollieren, dann mit aktualisiertem Main und laufenden PRs verlustfrei integrieren, nur wenn alle sechs Jobs erfolgreich sind.

## 2026-11-08 – Raw-Dart-URI-Prüfung der Modulgrenzen geschlossen (PR #649)

- **Ausgangs-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276` (Main-Android-CI `42514079690`: success).
- **Branch:** `fix/chat-d/raw-dart-uri-boundary-20261108`; **PR:** [#649](https://github.com/ManuEtt/Dnd/pull/649) (Draft, nicht integriert). **Code-Commit:** `ed09317a6fadaa04ecc6f9e3fa2b917d733ab248`; **Test-Commit:** `ca860df1e97775fbae5155623ca05c0c77815944`.
- **Ausgangsproblem:** Gültige Dart-URI-Literale mit Raw-Präfix `r` wurden in `scripts/check_domain_boundaries.py` nicht als Import-/Export-/Part-/bedingte URI erkannt. Dadurch war der Importgrenzen-Prüfer bei diesen Zeichenfolgen umgehbar.
- **IMPLEMENTIERT:** Der Direktivenparser erkennt Raw-Präfixe im Primär- und Alternativ-URI. Bestehende Domänen-/Story-Whitelist, Pfadkanonisierung, Kommentar- und Stringmaskierung bleiben unverändert.
- **Tests ergänzt:** drei Testmethoden mit insgesamt sieben verbotenen einfachen, drei verbotenen bedingten und vier zulässigen Beispielgruppen; erfasst `import`, `export`, `part`, `part of`, Kommentare, Multiline-Strings und Legacy-Fassade.
- **Konfliktprüfung:** 56 zum Arbeitsbeginn offene PRs und sämtliche Fachdateipfade geprüft; kein fremder PR verändert `scripts/check_domain_boundaries.py` oder `scripts/tests/test_domain_boundaries.py`. README und zentrale Checkpoints sind gemeinsame Anhänge, daher kein automatischer Merge.
- **GETESTET:** Prüfer-/Testcode auf eigenem GitHub-Branch gesichert und gegen die GitHub-Quelldateien kontrolliert; Main-CI auf Baseline erfolgreich (nicht als neuer Test ausgegeben).
- **NICHT GETESTET:** neuer Python-`unittest`-Gesamtlauf, `verify_project`, `srd_coverage`, Backend-Typecheck/Tests, Flutter-Formatierung/Analyse/Tests, Android-APK/ABI-Release auf finalem PR-HEAD; lokaler Checkout scheitert an GitHub-DNS und Flutter/Dart-SDK fehlen.
- **BLOCKIERT:** CI des finalen dokumentierten PR-HEADs sowie abschließender Main-/PR-Abgleich stehen aus. Draft verbleibt offen.
- **NOCH NICHT IMPLEMENTIERT:** Kein vollständiger Dart-Parser und keine automatische Main-Integration. Keine Änderung an Spielständen, SQLite, JSON, Backups, App-Version, Story/UI/Regeln; keine Migration.
- **Nächster Schritt:** vollständige GitHub-Actions-Abnahme für PR #649 auf finalem HEAD, etwaige echte Fehler korrigieren, danach erneute konfliktfreie Integrationsprüfung.


## 2026-11-08 – Quell-ZIPs ohne privilegierte Unix-Dateirechte (PR #650)

- **Ausgangs-main:** `8bfaa22cded60e7731f5a3dc95684949bad49276`. Vorhandene Main-CI `42514079690` erfolgreich, kein Test der neuen Änderung.
- **Branch:** `fix/chat-d/source-zip-safe-modes-20261108`; **PR:** [#650](https://github.com/ManuEtt/Dnd/pull/650) (Draft, nicht gemerged).
- **Code-Commit:** `4d7bb9a0a9c8ff208b3b799cafeb7f42af811470`; **Test-Commit:** `3ea18bde7fd75794e7f6f15c8d797e3d211e56e6`; **Fixture-Korrektur:** `48342a3033990a0833351cddcc7bac5a4a7badf1`.
- **Problem:** `scripts/package_project.py` übernahm in ZIP-External-Attributes mit `stat.S_IMODE` auch Setuid-/Setgid-/Sticky-Modusbits lokaler Quellfiles.
- **IMPLEMENTIERT:** Nur reguläre rwx-Rechte (`0o777`) plus `S_IFREG` exportieren, keine speziellen Bits. Die reguläre Ausführbarkeit bleibt erhalten; keine Änderung an ZIP-Inhalt, Hashformat oder Pfaden.
- **Geänderte Fachdateien:** `scripts/package_project.py`, `scripts/tests/test_package_project.py`.
- **Regressionen:** Ein POSIX-Test mit drei unterschiedlichen Sonderbit-Kombinationen (4755, 2750, 1755) prüft je den regulären ZIP-Dateityp, entfernte Sonderbits, unveränderte normale rwx-Rechte und den unveränderten Dateiinhalt. Bestehende Quell-ZIP-Tests unverändert.
- **Konfliktabgleich:** 57 bei Paketstart offene PRs einschließlich #649 mit Fachdateilisten abgeglichen; keiner bearbeitet die beiden Archiv-Fachdateien. Gemeinsame README-/Checkpoint-Änderungen ausschließlich append-only und nicht automatisch zusammenführen.
- **GETESTET:** Code/Test und PR auf eigenem GitHub-Branch gesichert, finalen Code-/Test-Diff geprüft; bestehende grüne Main-CI beweist nur die Ausgangsbasis.
- **NICHT GETESTET:** neuer Python-Unittest-/Projektsuite-Lauf und vollständige Backend-/Flutter-/Android-/ABI-/Release-CI auf finalem Dokumentations-HEAD; echtes Android-Gerät.
- **BLOCKIERT:** Finale neue CI und erneuter Main-/PR-Konfliktabgleich. PR verbleibt bis zur Abnahme als Draft.
- **Migrationen:** Keine: SQLite/JSON, Spielstände, Backupformat, App-/Build-Version, Domain-, UI- und Storycode unverändert.
- **NÄCHSTER SCHRITT:** Alle CI-Jobs auf finalem PR #650 Commit erfolgreich abnehmen; bei Fehlern in diesem Branch korrigieren und danach kontrollierte Integration prüfen.

## 2026-11-08 – Qualitätspakete #649 und #650 in Integrations-PR #652 historienwahrend vereinigt

- **Ausgangs-main:** `404e9a5fc9b7d1c231b7bdd52c61319d4eb57752` (Main-CI `42518852945`: vollständig erfolgreich).
- **Branch/PR:** `fix/chat-d/integrate-reviewed-quality-20261108`, [#652](https://github.com/ManuEtt/Dnd/pull/652) (Draft). Fach-Integrationscommit `c9cda978ea5cc5dc3d6526d436b909769dc593f1`, drei Git-Eltern einschließlich beider ursprünglicher Quell-Heads.
- **Implementiert:** unveränderte Python-Sicherheitsänderungen und Regressionstests aus PR #649 (Raw-Dart-URIs) und PR #650 (Quell-ZIP-Modusbits) auf aktuellem Main. Dokumentation auf vollständigem Main-Präfix ohne Löschungen nachgetragen, separater `docs/parallel/INTEGRATION_20261108_QUALITY.md`-Bericht.
- **Geänderte Dateien:** `scripts/check_domain_boundaries.py`, `scripts/tests/test_domain_boundaries.py`, `scripts/package_project.py`, `scripts/tests/test_package_project.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`, `docs/parallel/INTEGRATION_20261108_QUALITY.md`.
- **GETESTET:** beide unveränderten Quell-Heads in GitHub Actions je mit sechs erfolgreichen Jobs; aktuelle Main-CI erfolgreich; Main-Pfad-SHAs, Git-Vorfahren und ausschließlich angehängte README-/Checkpoint-Dokumentation verifiziert.
- **NICHT GETESTET:** neue kombinierte Integrations-CI auf endgültigem Dokumentationsstand, reales Android-Gerät, Altspielstandupgrade.
- **BLOCKIERT:** bis sechs grüne integrierte Jobs vorliegen und erneute Main-/PR-Abgrenzung durchgeführt ist, weder auto-merge noch Branchlöschung.
- **Migration:** Keine: SQLite-/JSON-Schemata, persönlicher Datenstand, Backups, App-/Build-Version unverändert.
- **NÄCHSTER SCHRITT:** finalen GitHub-CI-Workflow von PR #652 vollständig prüfen, dann nur bei aktueller Konfliktfreiheit kontrolliert nach Main mergen und Main-CI abnehmen.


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


## 06.11.2026 – Kollisionssichere Historie der Quellcode-Checkpoints

- **Ausgangs-main:** `9a0fa855374a67805e531ad8574e048d99b33745` nach Integration von PR #587 (vollständige finale PR-CI [#42162161178](https://github.com/ManuEtt/Dnd/actions/runs/42162161178): erfolgreich).
- **Branch:** `fix/chat-d/checkpoint-history-normalized-name-collisions-20261106`.
- **Fach-/Testcommit:** `c80950bc7ad5d7576d7717aea4c2535d9aa3f240`; **Pull Request:** [#592](https://github.com/ManuEtt/Dnd/pull/592), Draft bis vollständiger CI.
- **Problem:** Bereits als Einzeldateien geprüfte historische ZIP-/Patch-/Manifestnamen konnten sich nach Unicode-NFC-/Casefold-Normalisierung überschneiden. Ein weiteres Checkpoint mit anders geschriebenem Label bei gleichem Zeitstempel oder eine alternative Schreibweise der stabilen Ausgabe-Aliase barg ein Kollisionsrisiko auf Windows/macOS.
- **Implementiert:** `scripts/create_checkpoint.py` vergleicht historische Namen vor der Hashbildung mit normalisierten NFC-/Casefold-Schlüsseln. Unter Ausgabe-Lock wird geprüft, dass neue versionierte Namen mit keinem bestehenden Namen identisch werden und dass keine Zweitnamen von `Wuerfelraunen_LATEST_Vollprojekt.zip` und `SHA256SUMS.txt` vorkommen. Kein Force-Push, keine Sicherung umbenannt oder gelöscht.
- **Regressionen:** Vier neue Methoden in `scripts/tests/test_create_checkpoint.py` für zwei Casefold-Zwillinge, zwei Unicode-NFC-Zwillinge, neu erzeugte identische Versions-/Zeitstempeleinträge mit abweichend geschriebenen Labels und beide Aliasnamen. Bestehende Sicherungen/Prüfsummen bleiben bytegenau erhalten, Lock wird bei Ablehnung freigegeben.
- **Geänderte Dateien:** `scripts/create_checkpoint.py`, `scripts/tests/test_create_checkpoint.py`, `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Konfliktkontrolle:** Offene PRs aus A/B/C (inklusive #591) ändern keine der zwei Checkpoint-Fachdateien; gemeinsame README-/CODEX-Änderungen bleiben additiv, README-Nachtrag nur am absoluten Dateiende mit neutralem Titel ohne redaktionelle Chat-Zuordnung.
- **GETESTET:** GitHub-Stand vor Branchstart und vor PR, Fachcode/Tests committed, isolierter PR angelegt. **NICHT GETESTET:** neue Python-/Backend-/Flutter-/Android-CI auf finalem PR-HEAD, lokaler kompletter Repo-Test, Android-Gerät und alte Gerätespielstände.
- **BLOCKIERT:** CI-Abnahme auf finalem Commit und erneute Main-/PR-Datei-/Ancestry-Prüfung vor Merge.
- **Migrationen:** keine. Alte Checkpoint- und Backupartefakte bleiben intakt; SQLite, JSON, Regel-/Storyzustand und Android-Version unverändert.
- **Nächster Schritt:** endgültige Python-, Backend-, Flutter-, Android-Debug-, ABI- und Release-CI prüfen, bei Fehlern branchlokal beheben und erst nach konfliktfreier CI integrieren.



## 2026-11-08 – Historische Checkpoint-Dateinamen gegen NFC-/Casefold-Kollisionen schützen (PR #592 aktualisiert)

- **Ausgangspunkt:** PR #592, ursprünglicher HEAD `8600c9b65ce5f851c030b6a099e65e1b0f8ad579`; nach erfolgreichem Merge von #640 aktueller Main `8bfaa22cded60e7731f5a3dc95684949bad49276`. Aktualisierung ohne Überschreiben anderer Änderungen über Merge-Commit `1f685bca92b7a55abeb857f5d88a52d5b11c683d` auf `fix/chat-d/checkpoint-history-normalized-name-collisions-20261106`.
- **IMPLEMENTIERT:** Historische versionierte Checkpoints werden vor Hashbildung und Veröffentlichung gegen NFC-/Casefold-Zwillinge geprüft; neue Versionsnamen und falsche Schreibweisen der beiden stabilen Alias-Dateien werden unter dem exklusiven Checkpoint-Lock abgewiesen.
- **TESTS:** Vier originale Python-Regressionen in `scripts/tests/test_create_checkpoint.py` bewahrt; Ausgangs-/Neustand der zwei Fachdateien differenziell verglichen und nur den alten, rein additiven Patch übernommen.
- **GETESTET:** GitHub-Branch, Main-Commit, Open-PR-Umfang und Herkunftshistorie kontrolliert; finale CI auf neuer Dokumentationsfassung läuft erst nach Commit.
- **NICHT GETESTET:** Alle sechs GitHub-Actions-Jobs auf endgültigem HEAD, reale Windows-/macOS-Dateinamen, Android-Realgerät.
- **BLOCKIERT:** Abnahme der neuen CI und erneuter Integrationscheck.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge von PR #592, keine gespeicherten Daten oder Backup-Dateien umbenannt oder gelöscht.
- **NÄCHSTER SCHRITT:** Vollständige GitHub-CI abwarten und nur nach sechs grünen Jobs und konfliktfreiem Main-Abgleich integrieren.


## 2026-11-08 – Reguläre Grafik-Ziele vor dem Lesen erzwingen (PR #645)

- **Main-Ausgangspunkt:** `8bfaa22cded60e7731f5a3dc95684949bad49276`; PR #640 nach sechsfach grünem [Actions-Lauf #42457990745](https://github.com/ManuEtt/Dnd/actions/runs/42457990745) regulär integriert.
- **Branch/PR:** `fix/chat-d/fantasy-import-nonregular-targets-20261108`, [#645](https://github.com/ManuEtt/Dnd/pull/645) (Draft). Fachcommit `aeb143ea2a41474e6a871d94b4f90a375a0bc862`, Testcommit `9c3ae1b9ec54ace10579f1665428727e38486b6e`.
- **Problem:** `Path.read_bytes()` auf einer als Bildziel angelegten FIFO kann unendlich auf einen Schreiber blockieren; Verzeichnisse sind keine zulässigen Originalgrafikdateien. Die bestehende Vorab-/Spätprüfung erkannte nur abweichende Inhalte, keinen ungeeigneten Dateityp.
- **IMPLEMENTIERT:** `verify_existing_asset(path, expected)` sperrt vorhandene nichtreguläre Dateitypen vor dem Lesen. Der gleiche Helfer wird während Import-Preflight und direkt vor atomarer Veröffentlichung eingesetzt. Passende reguläre Originaldateien bleiben idempotent, abweichende Dateien werden nie überschrieben.
- **Tests:** Drei neue Python-Regressionen für Verzeichnisziele (auch Verify-Only), POSIX-FIFO vor der Vorprüfung und POSIX-FIFO nach erfolgreichem Preflight; Verbot eines blockierenden `read_bytes` ist in den Regressionen explizit geprüft. Vorhandene positive Tests bleiben.
- **GETESTET:** Reale GitHub-Quelltexte und offene PRs geprüft; eigener Branch und PR erstellt. Vorläufiger CI-Lauf kann noch kein finaler Nachweis sein; frühere CI von #640 war vollständig grün.
- **NICHT GETESTET:** Finale vollständige CI auf dem letzten Dokumentations-Commit; Windows-Reparse-Points, Realgerät und exakt zeitgleiche Dateiaustausche.
- **BLOCKIERT:** Finale GitHub-CI/Release-Abnahme und frischer Konflikt-/Main-Abgleich.
- **NOCH NICHT IMPLEMENTIERT:** Kein Main-Merge, keine descriptorbasierte Vollabsicherung der Race-Condition, keine Migration oder Daten-/App-Versionsänderung.
- **NÄCHSTER SCHRITT:** Endgültigen PR-HEAD mit allen sechs Jobs abnehmen und anschließend nur bei konfliktfreiem aktualisiertem Main integrieren.

## 2026-11-09 – Historische Checkpoints, Alpha-Quell-ZIP und Grafik-Zieldateien integrationsreif

- **Main:** `1cb332437624b9440cf21d338da45aa680578d53`; **Integrationsbranch:** `fix/chat-d/integrate-storage-safety-20261109`.
- **Quell-PRs/Heads:** #608 `3f3f66948bd656156b636158997cb13622557a55`; #592 `5fae563fbc795adc84e9278c20ad4223d6b45654`; #645 `03169d4bcf229392d4b6e46de883253a4913b4a9`. Jeweils sechs vollständig erfolgreiche CI-Jobs auf den Original-Commits.
- **Implementiert:** Originale sechs Python-Fach- und Regressionstestblobs zusammengeführt. Zusammengehörige Einzelberichte aus allen drei Quellbranches vollständig und append-only erhalten, den im alten #608-Branch vorangestellten Bericht ohne Kürzung ans Ende verlegt. README-Inhalt unverändert als vollständiges Präfix beibehalten. Integrationsbericht folgt im Branch.
- **Konfliktprüfung:** bei aktuellem Main sechs Fachdateien gegenüber jeweiliger ursprünglicher Basis unverändert; übrige 51 offene PRs ohne Dateipfadüberschneidung mit den Fachmodulen. Keine Änderungen an fremden UI-, Story- oder Regeldateien.
- **GETESTET:** drei unabhängige Quell-CIs je sechs grüne Jobs; GitHub-Merge #652 bereits erfolgreich. Noch kein kombinierter CI-Nachweis dieses Pakets.
- **NICHT GETESTET:** finale kombinierte Python-/Backend-/Flutter-/Android-/Release-CI auf dem Integrations-HEAD, reale Android-Geräte- oder Upgrade-Tests.
- **BLOCKIERT:** Kombination zunächst Draft, vor Main-Merge vollständige CI, aktuelle Konflikt- und Main-Prüfung. Weder fremde Branches verändert noch direkt auf Main committed.
- **Migration:** Keine Datenbank-/JSON-/Spielstands-/Backup-, App-Versions-, UI- oder Storymigration.
- **NÄCHSTER SCHRITT:** GitHub-Actions-Lauf auf dem letzten Dokumentations-HEAD überprüfen, alle sechs Jobs erfolgreich abnehmen, erst dann regulär nach Main mergen und Main-CI nachziehen.


## 2026-11-09 – PR #655 zur Zusammenführung dreier getesteter Python-Qualitätspakete

- **Main-Basis:** `1cb332437624b9440cf21d338da45aa680578d53`, neuer Main-CI #42559588669 bei Erstellung noch nicht abgeschlossen.
- **Eigener Branch/PR:** `fix/chat-d/integrate-storage-safety-20261109`, [#655](https://github.com/ManuEtt/Dnd/pull/655) (Draft); Quell-Integrationscommit `cede85fd9006b0869cd72187529c58fc13e14a7a`.
- **IMPLEMENTIERT:** Quell-PRs #608 (Release-ZIP-Sidecar), #592 (kollisionssichere Checkpoint-Historie) und #645 (reguläre Ziel-Dateien) bytegleich in sechs Python-Fach-/Testdateien integriert. Vier Git-Eltern; zehn erwartete Pfade; vollständige README-/Checkpoint-Historie erhalten. Der alte vorangestellte #608-Checkpoint wurde vollständig ans Ende verlegt.
- **GETESTET:** Drei vollständige Quell-CIs erfolgreich auf den originalen Heads; 51 fremde offene PRs auf Überschneidung geprüft, keine Überschneidung mit den sechs Python-Dateien; Main-Stand bei PR-Erstellung unverändert und Mergefähigkeit `true`.
- **NICHT GETESTET:** neue kombinierte CI auf letztem Dokumentations-HEAD, Android-Upgrade/echte Geräte, Produktionssignierung.
- **BLOCKIERT:** kein Merge ohne sechs grüne Jobs und erfolgreiche Main-CI sowie erneute Kollisionsprüfung; PR Draft.
- **Migration:** Keine (Spielstände, SQLite/JSON, Backups, App-Version, Story/UI/Regel-Engine unverändert).
- **NÄCHSTER SCHRITT:** CI von PR #655 auf finalem SHA vollständig abnehmen und erst dann kontrolliert integrieren.


## 2026-11-09 – Kodierte Dart-Import-URIs müssen die Story-/Regelgrenzenprüfung bestehen

- **Ausgangs-main:** `b2e1a021067cec39b7c85bdad11aa98477cac14e` (vollständig gemergte Qualitätsintegration #655); die neue Main-CI `42594333535` war zu Paketbeginn noch `in_progress`.
- **Eigener Branch:** `fix/chat-d/encoded-dart-uri-boundary-20261109`. Code `2fbfd9e3034292f9fe8c35b8d5ceeacd7bd8cf71`; Tests `8ca581fc47d8b14d02010f3778e0919cb7883426`.
- **Problem:** Dart-Direktiven können gewöhnliche String-Escapes und URI-Prozentkodierungen enthalten. Der vorhandene Scanner prüft Textpräfixe und normalisiert `../story/` oder `package:...` lexikalisch, aber nicht potenziell anders aufgelöste Zeichen. Beispielsweise kann ein `../st\\u006fry/`-Literal den Story-Pfad beim reinen Textvergleich verschleiern.
- **IMPLEMENTIERT:** `scripts/check_domain_boundaries.py` verwirft im Story- wie im Domain-Bereich URI-Literale mit Backslash oder Prozentzeichen konservativ als `unverifiable encoded dependency URI` – auch in konfigurierbaren Alternativen sowie bei Imports, Exports, `part` und `part of`. Normale unveränderte URIs bleiben akzeptiert.
- **Regressionstests:** `scripts/tests/test_domain_boundaries.py` ergänzt vier Testmethoden mit 16 Direktiven-/URI-Kombinationen (Unicode-/Hex-Escape sowie Prozentkodierung), zwei bedingten Alternativen, Story-URI-Fällen und positiven unkodierten sowie ignorierten Kommentaren/String-Literalen.
- **Konflikte:** Alle 53 offenen PRs vor Paketstart auf die zwei Fachpfade geprüft; keine Überschneidung, keine Änderung an fremden UI-/Regel-/Story-Modulen.
- **GETESTET:** Quellcode und Tests auf eigenem Branch committed, Syntax und konkrete Testfälle beim Review kontrolliert; ältere grüne Projekt-CIs sind kein Nachweis dieser Änderung.
- **NICHT GETESTET:** Vollständiger Python-Unittest- und Projekt-Suite-Lauf, Backend-/Flutter-/Android-/ABI-/Release-CI auf dem endgültigen Dokumentations-HEAD; echtes Android-Gerät.
- **BLOCKIERT:** neue finale GitHub-Actions-CI und erneuter Main-/PR-Konfliktvergleich; kein ungeprüfter Main-Merge.
- **Migration:** Keine; Spielstand-, SQLite-/JSON- und Backupformate, Android-App-Version, UI, Regelmechanik und Story-Inhalte unverändert.
- **NÄCHSTER SCHRITT:** CI vollständig auf dem finalen PR-HEAD abnehmen, bei Fehlern im selben Branch korrigieren, danach Konfliktfreiheit und geregelten Main-Merge prüfen.

- **Zugehöriger PR:** [#657](https://github.com/ManuEtt/Dnd/pull/657), Draft. Finale CI auf diesem Dokumentationsstand steht noch aus.

## 2026-11-09 – Gradle-Wrapper-ZIP: mehrdeutige Verzeichnis-Endungen zurückweisen

- **Main-Basis:** `b2e1a021067cec39b7c85bdad11aa98477cac14e`.
- **Branch:** `fix/chat-d/wrapper-directory-separators-20261109`.
- **Problem:** Mehrere abschließende `/` wurden bei ZIP-Verzeichniseinträgen durch `rstrip('/')` stillschweigend normalisiert.
- **Änderung:** Fail-closed-Ablehnung von `name.endswith('//')`; Regressionstest stellt sicher, dass `testzip()` nicht erreicht wird.
- **Betroffene Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, dieser Checkpoint, zentraler Checkpoint, README.
- **GETESTET:** Quelländerung und Testfall angelegt; keine lokale Repo-Testausführung (kein lokaler Checkout). CI-Nachweis ausstehend.
- **NICHT GETESTET:** Vollständige Python-/Backend-/Flutter-/Android-/Release-CI.
- **Migration:** Keine. Keine Änderung an App-/Backend-Produktcode, Persistenz, Spielständen oder Backupformaten.
- **NÄCHSTER SCHRITT:** Finalen Branch veröffentlichen, sechs CI-Jobs vollständig abnehmen, Mergefähigkeit gegen dann aktuellen Main erneut prüfen.

## PR- und CI-Nachweis

- **Pull Request:** [#662](https://github.com/ManuEtt/Dnd/pull/662) (Draft).
- **Finaler Code-HEAD:** `f25c9bdbc371974fb8c9f2ea6283204df4845080`.
- **GitHub Actions:** nach Veröffentlichung gestartet; vollständige CI und Mergefähigkeit noch nicht bestätigt.
- **README-Nachtrag:** PR-Link ergänzt; kein Merge behauptet.

- **Finaler veröffentlichter Branch-HEAD:** `b90a900fdf0e2c1c09b89f89b08dee3fe7d66650` (reiner CI-Anstoß-Commit mit identischem Quellbaum wie der vorherige Dokumentations-HEAD).
- **CI-Hinweis:** Die beiden vorherigen Actions-Läufe wurden durch nachfolgende Branch-Commits abgebrochen; die Quell-History-Erhaltung blieb erfolgreich, vollständige finale Abnahme steht aus. Der PR bleibt Draft.

### 2026-11-10 – Importgrenzen gegen verlinkte Quellwurzel absichern

- **Problem:** Der Story/Rules-Scanner wies verlinkte Modulverzeichnisse zurück, aber ein symbolischer Link auf `app/` oder `app/lib/` konnte beide Module unbemerkt außerhalb des Checkouts verlagern.
- **Lösung:** `scripts/check_domain_boundaries.py` verweigert die Prüfung vor dem Lesen bei verlinkten übergeordneten Quellverzeichnissen; zwei neue Negativtests sichern beide Varianten ab. Unverlinkte Modulverzeichnisse bleiben unverändert erlaubt.
- **Branch:** `fix/chat-d/domain-boundary-ancestor-symlink-20261110`. **Tests:** Neue Python-Unittests ergänzt; GitHub-CI nach Veröffentlichung ausstehend. Keine Änderung an Spielständen, JSON, SQLite, Regeln oder Android-Laufzeit.

- Ausgangs-Main: `73f377ece91cb14a5074ddba16fbbc57b153026e`; PR/Commit und CI nach Erstellung zu ergänzen. Nächster Schritt: vollständige CI-Abnahme und getrennte Wiederherstellungs-Regressionen.

### 2026-11-10 – Wiederherstellungsversuche gegen Datenverlust absichern

- Zwei SQLite-Regressionstests prüfen den wiederholten Import einer älteren Sicherung nach App-Neustart und mehrere fehlerhafte JSON-Formate. Erwartet werden Konflikt- bzw. Validierungsfehler ohne Überschreiben bestätigter Kampagnen, ohne angelegte Teilkampagnen und ohne zusätzliche Revisionsstände.
- **Branch:** `test/chat-d/backup-import-retry-integrity-20261110`. Tests sind hinzugefügt, CI-Abnahme nach PR-Erstellung ausstehend. Keine Änderung an Datenbankschema, Importformat, App-Version oder produktivem Speicherverhalten.

- Ausgangs-Main `73f377ece91cb14a5074ddba16fbbc57b153026e`; keine Migration. Nächster Schritt: CI auf neuem Branch prüfen und fehlschlagende Testannahmen korrigieren.

### 2026-11-10 – Verlinkte Repositorywurzel beim Upload-Check zurückweisen

- Der Quellübertragungs-Validator `scripts/verify_project.py` lehnt nun eine symbolisch verlinkte Repositorywurzel vor Datei- und ZIP-Zugriffen ab. Ein Regressionstest stellt sicher, dass die externe Projektstruktur nicht gelesen oder ihr Pfad in der Fehlermeldung ausgegeben wird.
- **Branch:** `fix/chat-d/verify-project-root-symlink-20261110`. CI-Prüfung nach PR-Erstellung ausstehend; keine Änderungen an Spielständen, Datenbankschema, App-Laufzeit oder Buildversion.

- Ausgangs-Main `5fa4037450c955f9dd393472239e7b5de1aa7fc3`; nächster Schritt: CI-Ergebnis prüfen.




## 2026-11-09 – Android-SAF-Backupziele vor unbeabsichtigtem Überschreiben schützen

- **Ausgangs-main:** `f848cedef7787e2e89df7b63d93d04dfb06ed8ed`.
- **Branch:** `fix/chat-d/android-backup-existing-target-20261109`.
- **Problem:** Android `ACTION_CREATE_DOCUMENT` kann laut API-Referenz ein bestehendes Dokument zurückgeben. Die native Bridge öffnete diesen URI mit truncierendem Modus und löschte ihn bei Schreibfehlern/Abbruch.
- **Implementiert:** Vor dem Öffnen nur bestätigte 0-Byte-Ziele akzeptieren; fehlende, negative oder nichtleere Größen fail-closed ablehnen. Keine automatische Löschung eines zurückgegebenen URI nach Fehler/Abbruch. Fehlerhinweis nennt mögliche unvollständige Datei.
- **Geänderte Dateien:** `app/android/app/src/main/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupBridge.kt`, `JsonBackupIo.kt`, `app/android/app/src/test/kotlin/de/aetheria/lebendiger_spielleiter/JsonBackupIoTest.kt`, README und Checkpoints sowie Integrationsbericht.
- **Tests ergänzt:** Bestätigtes 0-Byte-Ziel akzeptiert; null, negative und nichtleere Größen abgelehnt. Vorhandene Stream-/Abbruchtests bleiben.
- **Nicht getestet:** Finaler CI-Workflow, echte SAF-Provider-/Geräteprüfung, atomare Absicherung gegen parallele externe Änderungen nach Metadatenabfrage.
- **Migration:** Keine. JSON, SQLite, Spielstände, Backups und App-Version bleiben unverändert.
- **Nächster Schritt:** Vollständige CI auf finalem PR-HEAD prüfen; Geräte-/Providerabnahme separat.




## 2026-11-10 – Eltern-Symlinks vor Dart-Modulprüfung sperren

- Basis: `73f377ece91cb14a5074ddba16fbbc57b153026e`; Branch: `fix/chat-d/boundary-parent-symlink-20261110`.
- Problem: Bei einem verlinkten `app/` oder `app/lib/` konnten reale Modulverzeichnisse außerhalb des Checkouts durchsucht werden; bisher wurden nur die Modulwurzeln selbst und gefundene Einträge kontrolliert.
- Implementiert: Prüfung jedes Pfadsegments vor dem Traversieren, sofortige Ablehnung mit neutraler Meldung; bestehende Modulgrenzen und erlaubte Importe unverändert.
- Positive Abdeckung: bestehende Repository- und Importtests. Negative Regressionen: verlinktes `app/` und verlinktes `app/lib/`.
- Noch nicht getestet: vollständiger neuer CI-Lauf auf finalem Commit, Android-Realgerät. Keine Datenmigration.
- Nächster Schritt: finale Python-/Backend-/Flutter-/Android-/Release-CI prüfen und bei Erfolg konfliktfrei integrieren.



### 2026-11-11 – Rabenwacht-Reiseverbprüfung auf aktueller Main-Basis integriert (CI offen)

- Übernahme des eigenständigen Wortgrenzen-Fixes aus PR #684 mit positivem Gegenbeispiel für Kapellenuntersuchung. Quellbranch-HEAD `b9836aecd8507cf0af96685643cc6e28801d988f` als zweiter Commit-Elternknoten erhalten.
- Konfliktfreie Konsolidierung der README ausschließlich am Dateiende; alle früheren Main-Nachträge und Story-Checkpoints bleiben erhalten.
- **Teststand:** Vorgänger-CI #42957164227 bestand 3.353 Flutter-Tests und scheiterte an einem inzwischen korrigierten Regressionstest. Finale CI auf Integrationsstand noch offen; keine Behauptung eines grünen APK-Builds, keine Speicher- oder Schemaänderung.


### 2026-11-13 – Strikte Backend-Paket-JSON-Prüfung (PR #736)

- **Main-Basis:** `184d93c2139b35cfbd4943da201ecef2f7e20dc7` und aktueller Branch `fix/chat-d/verify-backend-json-duplicate-keys-20261113`; **Code-Commit:** `c7d0f84f34d8845ab857b6e8609506ee2dd76413`; **PR:** [#736](https://github.com/ManuEtt/Dnd/pull/736).
- **Problem:** `json.loads` akzeptierte doppelte Objektschlüssel und entschied still nach dem letzten Wert. Paketmanifest und Lockdatei konnten bei einer unvollständigen Repositoryübertragung mehrdeutig sein.
- **IMPLEMENTIERT:** Der `object_pairs_hook` verwirft doppelte Schlüssel in jeder JSON-Objektebene. Vorhandene 16-MiB-Begrenzung und Symlink-Prüfung bleiben unverändert.
- **Dateien:** `scripts/verify_project.py`, `scripts/tests/test_verify_project.py`, additive README und zentrale/persönliche Checkpoints.
- **Positive/negative Tests ergänzt:** gültig gleiche Namen in unabhängigen Objekten; negativ doppelte Schlüssel auf oberster Ebene, tief verschachtelt und via Unicode-Escape in beiden Backend-Paketdateien. Fehlermeldungen verraten keine Metadaten.
- **GETESTET:** GitHub-Quellen und Teststruktur analysiert; offene PRs auf alle Fachdateien abgeglichen und eigenständigen Branch/PR angelegt.
- **NICHT GETESTET:** Lokale Python-, Backend-, Flutter- und Android-Prüfungen, da keine GitHub-DNS-Auflösung/kein Projektcheckout. Neue vollständige Actions-CI auf finalem Commit offen.
- **BLOCKIERT:** CI-Abnahme und integrationssicherer Append-only-Abgleich der gemeinsam genutzten Dokumente.
- **NOCH NICHT IMPLEMENTIERT:** Keine Änderungen an Spielstandimporten, SQLite, UI, Regelengine, Story oder Android-Prozess; keine Migration.
- **NÄCHSTER SCHRITT:** Finale CI für #736 auswerten und gegebenenfalls im eigenen Branch reparieren; danach abgestimmt integrieren.

### 2026-11-14 – Schutz-/HEAD-Revalidierung beim erlaubten Branch-Aufräumen (PR #754)

- **Ausgangs-main:** `e66e895175c72220aa4df56a8cbd3f449f7ccbd5`; **Arbeitsbranch:** `fix/chat-d/branch-retirement-revalidation-20261114`; **Code-/Testcommit:** `38a6d8a9eb440a6dfbc3fa6c13ea946cbe145389`; **PR:** [#754](https://github.com/ManuEtt/Dnd/pull/754) (Draft). Dokumentations-HEAD auf PR-Seite prüfen.
- **Problem:** Die letzte Löschfreigabe verwendete nach dem abschließenden Merge-Vergleich den früheren Schutzstatus und HEAD der Branch-Abfrage. Dadurch blieben Änderungen zwischen den beiden API-Zugriffen unerkannt.
- **IMPLEMENTIERT:** Nach der wiederholten Prüfung eines Zielbranches werden neu geschützte Branches schon im Dry-Run blockiert. Im `--execute`-Pfad werden nach Main- und Mergeprüfung der aktuelle Branch-HEAD und `protected` erneut geladen; nur unverändert ungeschützte, enthaltene Branches erreichen DELETE. Die bestehende feste Allowlist bleibt unverändert. Keine automatischen Löschungen durchgeführt.
- **Geänderte Dateien:** `scripts/retire_merged_branches.py`, `scripts/tests/test_retire_merged_branches.py`, append-only `README.md`, `docs/CODEX_CHECKPOINT.md`, `docs/parallel/CHAT_D_CHECKPOINT.md`.
- **Akzeptanztests ergänzt:** Positiv genau eine simulierte DELETE-Anfrage beim unveränderten, integrierten, ungeschützten Branch; negativ verspäteter neuer Schutz, neuer HEAD nach finalem Vergleich sowie neuer Schutz bereits beim Zwischencheck.
- **GETESTET:** Aktueller GitHub-main, 41 andere offene PRs und Fachdateiüberschneidungen analysiert; Vorgänger-Main-CI [#43448981760](https://github.com/ManuEtt/Dnd/actions/runs/43448981760) war erfolgreich auf `e66e895175c72220aa4df56a8cbd3f449f7ccbd5`, ist aber keine Abnahme des neuen Branches.
- **NICHT GETESTET:** Neue Python-Tests nicht lokal ausgeführt (GitHub-Checkout scheitert an DNS), kompletter Python-/Backend-/Flutter-/Android-/Release-Workflow auf finalem PR-HEAD offen, kein Realgerät.
- **BLOCKIERT:** Finale CI und sichere Docs-Integration; GitHub-API bietet kein atomisches bedingtes DELETE, ein Restzeitfenster verbleibt.
- **NOCH NICHT IMPLEMENTIERT:** Keine tatsächlichen Branchlöschungen und keine PR-Merges; **Migration:** keine; App `0.8.52+102`, SQLite-/JSON-Spielstände, Regeln und UI unverändert.
- **Nächster konkreter Schritt:** Aktionen für #754 auf dem finalen SHA prüfen, fehlerhafte Tests auf demselben Branch korrigieren und konfliktfreie Integration anhand eines neuen Main-/PR-Abgleichs entscheiden.


### 2026-11-17 – Android-SDK-Retry-Begrenzung (PR #765)

- **Main-Basis:** `fe220104f836e146275f1753d327290633b52326`; **Branch:** `fix/chat-d/android-sdk-retry-delay-bounds-20261117`; **PR:** [#765](https://github.com/ManuEtt/Dnd/pull/765); **Code-Commit:** `6dcfe983147f36dbb1ed516bb2b58665a35f3a64`.
- **Problem:** `ANDROID_SDK_RETRY_DELAY_SECONDS` akzeptierte unbegrenzt lange Ziffernfolgen und oktalartige Schreibweisen. Das kann die CI bei fehlgeschlagenen SDK-Downloads blockieren bzw. Shell-Arithmetik scheitern lassen.
- **IMPLEMENTIERT:** Gültig sind dezimale Sekundenwerte 0–30; ungültige Werte werden mit Exit 2 vor dem SDK-Aufruf verworfen. Bei fünf Versuchen bleiben maximal 300 Sekunden kumulierter Backoff. Bestehender Standard 5 bleibt gleich.
- **Dateien:** `scripts/install_android_sdk_packages.sh`, `scripts/tests/test_install_android_sdk_packages.py`, additive README und Checkpoints.
- **Regressionen:** Neun ungültige Schreibweisen ohne einzigen `sdkmanager`-Aufruf; Positivfall mit 30 Sekunden und Mock-`sleep` verifiziert zwei Wartezeiten und einen dritten erfolgreichen Versuch. Bestehende Tests zu SDK-/NDK-/Cache-Verzeichnis und Symlinks werden weiter ausgeführt.
- **GETESTET:** Code/PR-Trennung und GitHub-Main-HEAD analysiert; eigener Branch, Tests und PR veröffentlicht.
- **NICHT GETESTET:** Vollständiger lokaler Python-/Backend-/Flutter-/Android-Testlauf und finaler GitHub-Actions-Lauf auf dem Dokumentations-HEAD, reales Android-Gerät.
- **BLOCKIERT:** Abschließende CI-Abnahme und konfliktfreie Integration.
- **Migration:** Keine; keine Änderung an Android-/Backend-Laufzeit oder gespeicherten Kampagnen, JSON/SQLite, App-Version oder SDK-Paketliste.
- **NÄCHSTER SCHRITT:** Finalen PR #765 CI-HEAD prüfen und auftretende Fehler in eigenem Branch beheben; danach Mergefähigkeit gegen aktualisiertes main prüfen.

---

## 2026-11-17 – Release-Nachweise gegen gefälschte Metadaten absichern (PR #766)

- **Ausgangs-main:** `fe220104f836e146275f1753d327290633b52326` nach integriertem PR #754. Die offenen PRs wurden nach geänderten Dateien geprüft; keine Überschneidung mit dem Release-Notiz-Modul.
- **Branch:** `fix/chat-d/release-notes-provenance-20261117`; **Code-/Testcommits:** `69a000b485277328e4ed66a83a7d9b1852acaf3a`, `14dca5c14653587fd2a5327807919d39421f78e9`, `5b0a3fb6d49421b35f6be04c8412f56db5b5679f4`, `9d8b2f4c65b465fc7a1ce08a7156ee30f5dd7b47`, `1b04ecb75df3277fe7bf1dc1f3a8ebafc7862376`, `468fb80fb51f87b86cbfd7e89631cd2e71324953`, `814afef6c9b68983494e3286a0ae0a376387b251`; **PR:** [#766](https://github.com/ManuEtt/Dnd/pull/766), Draft.
- **Ausgangsproblem:** Ungeprüfte `commit`- und `run_url`-Argumente konnten in versionierten Release-Notizen neue Zeilen, täuschende CI-URLs, unsichtbare Formatierungszeichen oder Markdown-Elemente einschleusen.
- **Implementiert:** `validate_release_provenance` sperrt mehrzeilige/zu lange/nicht druckbare Commit-Kennungen und akzeptiert nur begrenzte, einzeilige HTTPS-CI-URLs ohne Benutzerinfo/Passwort und mit gültigem optionalem Port. Prüfung erfolgt vor jeder Release-Dateiausgabe; `lokal`/leere CI-URL bleiben gültig.
- **Tests:** `scripts/tests/test_prepare_alpha_release.py` erhält positive Probe für ein alternatives HTTPS-CI-System mit Port und drei negative/Bestandsintegritäts-Regressionsmethoden mit mehreren Unterfällen (Bidi, Newlines, Markdown, falsches Schema, Userinfo, kaputter Port und vorhandener unveränderter Release-Dateisatz). Existierende Release-/APK-Regressionen bleiben erhalten.
- **GETESTET:** Python-Regex und URL-Parser anhand der relevanten sicheren und unsicheren Werte isoliert geprüft; Code/Testdateien auf GitHub gesichert. **Kein vollständiger Python-/Backend-/Flutter-/Android-Testlauf für dieses Paket lokal oder auf dem finalen HEAD nachgewiesen.**
- **NICHT GETESTET:** PR-CI auf dem finalen README-/Checkpoint-Commit, reale Geräte, Upgrades, externe CI-URL-Verifikation.
- **Kompatibilität:** Keine App-, SQLite-, JSON-, Spielstands-, Regel-, Backend- oder Versionsänderung, keine Migration. Nicht-konsistente Release-Metadaten werden künftig vor der Dateierstellung abgewiesen.
- **Koordination:** PR #761 ist auf dem alten Main grün, benötigt nach dem Merge von PR #754 jedoch eine verlustfreie Dokumentations-Reintegration; nicht ungeprüft mergen. PR #766 berührt nicht dessen Quellpaketdateien.
- **Nächster Schritt:** Abschließende CI zu PR #766 prüfen und eventuelle Regressionen im eigenen Branch beheben; anschließend koordinierten Merge unter Erhalt aller README-Nachträge planen.

---

## 2026-11-17 – Quellpaket-Rollback respektiert zwischenzeitlich fremde Dateien

- **Ausgangs-main:** `e66e895175c72220aa4df56a8cbd3f449f7ccbd5`; geprüft gegen 48 offene PRs. PR #757 bearbeitet `scripts/create_checkpoint.py`, nicht die hier betroffene ZIP-Veröffentlichung.
- **Branch:** `fix/chat-d/archive-rollback-identity-20261117`; **Code-/Testcommits:** `40581a1ed962973a8d42848805766f4688d0371b`, `6ff9408f410d735a6478e9bfe08496b2c7412497`; **PR:** [#761](https://github.com/ManuEtt/Dnd/pull/761), Draft.
- **Ausgangsproblem:** Fehlschlag beim zweiten `os.replace` konnte mit einem ungeschützten Rollback eine von einem anderen Prozess neu veröffentlichte reguläre Datei oder einen Symlink entfernen/überschreiben. Der Export-Lock schützt nur kooperierende Exportaufrufe.
- **Implementiert:** `scripts/package_project.py` notiert vor dem ersten Rename die Dateigeräte-/Inode-Identität der eigenen Staging-ZIP. Im Fehlerpfad wird mit `lstat()` ohne Symlink-Follow geprüft, ob der Zielpfad noch diese eigene reguläre ZIP bezeichnet. Nur dann darf die alte ZIP zurückgeschrieben bzw. die neue entfernt werden.
- **Regressionen:** `scripts/tests/test_package_project.py`: erfolgreicher Schutz bei fehlgeschlagener Erstausgabe mit sauberem eigenem Rollback; fremde reguläre Ersetzung bei bestehender ZIP; fremder Symlink bei Erstausgabe. Vorhandene intakte Rollback-/Positivtests unverändert.
- **GETESTET:** Code und drei Regressionen als Commits an GitHub übergeben, offene PR-Pfade und `main` verglichen. Noch keine erfolgreichen Ausführungen der neuen Regressionen für diesen Commit nachgewiesen.
- **NICHT GETESTET/BLOCKIERT:** Finale GitHub-CI auf dem Dokumentations-HEAD sowie Android-/Flutter-/Backend-/Python-Gesamtlauf, Realgerät und Upgrade; lokaler Checkout/Flutter-SDK nicht verfügbar. CI-Resultate gesondert nachtragen.
- **Kompatibilität:** Keine SQLite-/JSON- oder Spielstandformatänderung, keine App-Version-/API-/Regeländerung, keine Datenmigration und keine Branchlöschungen. Kein CAS-atomarer Schutz gegen Austausch exakt zwischen letzter Identitätsprüfung und Rückschreiben.
- **Nächster Schritt:** GitHub Actions auf dem finalen PR-#761-HEAD komplett abnehmen; nur bei grünem Lauf und konfliktfreiem Main-Stand für koordinierte Integration freigeben.

### 2026-11-17 – SRD-Inventartypen strikt prüfen (PR #769)

- **Main-Basis:** `e8ef44ffddc169942eae1ac9d526bd69fafcf517`; **Branch:** `fix/chat-d/srd-inventory-integer-types-20261117`; **PR:** [#769](https://github.com/ManuEtt/Dnd/pull/769); **Code-Commit:** `9018c85567fd529c50c7445444a540809bc6902d`.
- **Problem:** `range`-/Ganzzahlvergleiche akzeptierten Bool- und ganzzahlige Float-Werte als validierte SRD-Klassenstufen oder Zaubergrade; Schema-Version `true` wurde als 1 behandelt.
- **IMPLEMENTIERT:** Explizit echte `int`-Typen und vorgegebene Wertebereiche in `validate_matrix`/`validate_entities`. Keine Änderung an den Inventarregistern.
- **Dateien:** `scripts/srd_coverage.py`, `scripts/tests/test_srd_requirements_matrix.py`, append-only README und zentrale/persönliche Checkpoints.
- **Regressionen:** Negativtests für bool/float/falsche Schema-Versionen, Klassenstufen und Zaubergrade; Positivtests für gültige SRD-Inventare.
- **GETESTET:** Hauptbranch, 54 weitere offene PRs und alle betroffenen Fachdateipfade verglichen; keine Überschneidung. Code und Tests auf eigenem Branch mit PR veröffentlicht.
- **NICHT GETESTET:** Lokale gesamte Python-/Backend-/Flutter-/Android-Suite und endgültige GitHub-CI/Release-APKs; echte Geräteprüfung.
- **BLOCKIERT:** Nachweis der vollständigen CI und koordinierter Main-Merge nach erneutem Main-/PR-Abgleich.
- **Migration:** Keine Änderungen an App/Regeln/Story, gespeicherten Kampagnen, JSON-/SQLite-Schema, Version oder Anbieter-Kosten.
- **NÄCHSTER SCHRITT:** Finale CI auf PR #769 abnehmen; danach Review und konfliktfrei zusammenführen.

### 2026-11-17 – ZIP-Dateitypen beim Fantasy-Grafikimport validieren

- **Basis-main:** `c52d7ded4a0764a7d0819495343c278b2cf2872e`, aktualisiert auf `06e7e678f8146a4926fab98def8b7cbc8e99d7ac` (verlustfreier Merge). **Branch:** `fix/chat-d/artwork-zip-regular-entry-validation-20261117`; **Code-Commit:** `45f48008a805e9ad8621c49fec8db5a36eabf55f`; **Sync-Commit:** `57b839db268b2d508203371846bbb8e640f96023`. PR folgt nach Dokumentationscommit.
- **Problem:** ZIP-Dateiheader konnten Symlinks, FIFOs oder als Datei maskierte Verzeichnisse deklarieren, ohne dass der Grafikimport den Typ vor Manifest-/Asset-Lesen und CRC-Scan ablehnte.
- **IMPLEMENTIERT:** Für Manifest und alle importierten Bilder werden ZIP-Verzeichnisse und Unix-Dateitypen außer regulärer Datei bzw. neutralem Typ zurückgewiesen; die Größen-/SHA256-/WebP-/Symlink-Zielprüfungen bleiben aktiv.
- **Dateien:** `scripts/import_complete_fantasy_assets.py`, `scripts/tests/test_import_complete_fantasy_assets.py` sowie additive README und Checkpoints.
- **Regressionen:** Negative ZIP-Metadaten-Fälle: Symlink, FIFO und Verzeichnis mit nicht-verzeichnisförmigem Namen, jeweils als Manifest oder Asset. Positiv: explizit als reguläre Unix-Datei markiertes Bild importierbar. Kein Teilimport vor Fehler.
- **GETESTET:** Quellen und bestehende Regressionen analysiert, synthetische ZIP-Metadaten mit Python geprüft, Fach-PR-Dateien auf Überschneidung kontrolliert; eigener Code-Branch mit GitHub-Commit gesichert.
- **NICHT GETESTET:** Vollständige Python-/Backend-/Flutter-/Android-/Release-CI und echtes Gerät.
- **BLOCKIERT:** Abschließende CI und Mergeprüfung gegen den dann aktuellen Main-Stand.
- **Migration:** Keine Änderung an SQLite, JSON-Spielständen, UI/Regel-/Story-Logik, Bildinhalten oder App-Version.
- **NÄCHSTER SCHRITT:** GitHub-CI auf finalem PR-HEAD auswerten, Fehler korrigieren und danach kontrolliert integrieren.

---

## 2026-11-20 – Gezielte Gradle-Netzwerk-Retries für Android-ABI-Builds (PR #785)

- **Ausgangs-main:** `06e7e678f8146a4926fab98def8b7cbc8e99d7ac`; zwischenzeitlich im Branch konfliktfrei mit Main `764d59feb978eb9b676b98d06a334d931388d623` kombiniert (Integrationscommit `01a7f2f84252d52f3993e0c88990d1a4b4e0e9d7`).
- **Branch:** `fix/chat-d/gradle-network-retry-20261120`; **PR:** [#785](https://github.com/ManuEtt/Dnd/pull/785), Draft. **Code-Commit:** `78eabc445ecdcf73872c09f98119b3ec387d5a80`; finaler Codefix `cbc4551e65a3d8426312ea7bec7ea1b7236c64f6`; **Test-Commit:** `a3ad14dbe659a2d5a2551c2599d2d327d534cf10`; **Workflow-Commit:** `84732a51c77e16ff3bc83bbde282fa5c519130ab`.
- **Reproduzierbarer CI-Fehler:** Main-GitHub-Actions [#44056627641](https://github.com/ManuEtt/Dnd/actions/runs/44056627641), ausschließlich ARM64-Release-APK-Job: Maven Central HTTP 429 beim Download von `org.jetbrains.kotlin`-Artefakten; alle Qualitäts-/Debug-Jobs erfolgreich. Ein Flutter-internes Retry mit 100 ms konnte die externe Rate-Limitierung nicht überwinden. Vorheriger/anderer Main-Workflow [#44029198222](https://github.com/ManuEtt/Dnd/actions/runs/44029198222) war vollständig erfolgreich.
- **Implementiert:** Neuer `scripts/retry_flutter_android_apk.sh` für `flutter build apk --release --target-platform ...` in allen drei Release-ABI-Jobs. Wiederholt nur explizite 429-/502-/503-/504-, DNS-, Download-/Timeout-/Reset-Fehler, niemals allgemeine Compile- oder Signing-Fehler. Default drei Versuche, validierte Grenze 1–4 Versuche, Verzögerung 0–30 s mit linearer Pause. Fehlgeschlagener Finalversuch liefert ursprünglichen Status; `tee` hält Log live sichtbar, Tempdatei wird aufgeräumt.
- **Dateien:** `.github/workflows/android-build.yml`, `scripts/retry_flutter_android_apk.sh`, `scripts/tests/test_retry_flutter_android_apk.py`; gemeinsame Checkpoints und ausschließlich README-Anhang.
- **GETESTET:** `python3 -m unittest discover -s scripts/tests -p 'test_retry_flutter_android_apk.py' -v` lokal: 7/7 erfolgreich, inklusive Positiv-Erfolg, echtem 429-Log, persistentem 429, 503/DNS/Timeout, Compilerfehler ohne Retry, irreführendem Testtext und unzulässigen Retry-Werten. `bash -n scripts/retry_flutter_android_apk.sh` ebenfalls erfolgreich.
- **NICHT GETESTET:** Vollständige Python-, Backend-, Flutter-, Android- und Alpha-Paket-CI des finalen Dokumentationscommits; keine echte reproduzierbare Maven-429-Umgebung und keine reale Geräte-/Upgrade-Abnahme. Github-Actions-Status bei dieser Dokumentation noch offen; die ältere grüne Main-CI gilt nicht als Nachweis für diesen PR.
- **Kompatibilität:** Keine Änderung von Kotlin-/Gradle-/Android-SDK-Version, APK-Namen, Signierung, Spielständen, SQLite, JSON, Backend, Regeln oder Datenmigration.
- **Nächster Schritt:** Finale GitHub-CI von PR #785 auf exakt der finalen Commit-SHA abnehmen, eventuelle Fehler im selben Branch beheben und bei erneut verschobenem `main` alle append-only Dokumentationsnachträge konfliktfrei integrieren.


---

## 2026-11-30 – Sicherer und größenbegrenzter Bestandsdatei-Abgleich beim Grafikimport

- **Ausgangs-main:** \`be011b52a7e785421387f47271876d67c6d12d5f\`; **Branch:** \`fix/chat-d/artwork-existing-file-safe-read-20261130\`; **PR:** [#790](https://github.com/ManuEtt/Dnd/pull/790) (Draft, Freigabe durch getrennten Test-/Integrations-Chat).
- **Problem:** Die bisherige Prüfung über \`Path.exists()\`, \`Path.is_file()\` und \`Path.read_bytes()\` war bei zeitgleich ausgetauschten Bestandsdateien nicht an den geöffneten Deskriptor gebunden und las eine beliebig große vorhandene Datei komplett ein.
- **Funktion:** \`verify_existing_asset\` öffnet vorhandene Dateien mit \`O_NONBLOCK\` und, soweit vorhanden, \`O_NOFOLLOW\`, prüft den tatsächlichen Dateityp und die erwartete Größe über \`os.fstat\`, liest erst danach begrenzt \`len(expected)+1\` Bytes und schließt Dateideskriptoren auch auf Fehlerpfaden. Vorhandene, identische Originalgrafiken werden nicht ersetzt; divergente Bilder bleiben unberührt.
- **Dateien:** \`scripts/import_complete_fantasy_assets.py\` (Funktionscommit \`db6968154cf4851a6deccdb4e34f2b36b1e7139e\`) und \`scripts/tests/test_import_complete_fantasy_assets.py\` (Testcommit \`fcd780f1c021442621cf8f2623624ef2ccbef7ee\`); vier zusätzliche Positiv-/Negativregressionen für Identität, abweichende Größe, abweichenden Inhalt und späten POSIX-Symlink.
- **GETESTET:** Noch nicht. Auftragsgemäß schreibt dieser Entwicklungs-Chat Tests, führt sie jedoch nicht aus; auch kein lokaler Build oder manuell angestoßener Workflow.
- **NICHT GETESTET:** \`python3 -m unittest discover -s scripts/tests -p 'test_import_complete_fantasy_assets.py' -v\`, komplette Python-Suite, \`verify_project.py\`, Backend-/Flutter-/APK-/Release-CI und Geräteabnahme. Main-CI \`44712986953\` auf der Ausgangsbasis war bereits fehlgeschlagen; die Ursachenprüfung übernimmt die Testkoordination.
- **Kompatibilität:** Keine Änderung an App, SQLite, JSON, Spielständen, Regeln, APK, Grafikdateiformat oder Versionsnummer; keine Migration.
- **Nächster Schritt:** Test-/Integrations-Chat führt die gezielten Tests und vollständige CI auf dem finalen PR-Head aus, prüft etwaige Main-CI-Fehler getrennt und entscheidet anschließend über die Integration. Keine eigenmächtige Freigabe oder Merge durch diesen Chat.
