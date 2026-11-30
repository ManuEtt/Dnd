# Regelwerk-Übergabe: Todesrettungswürfe mit Vorteil und Nachteil

**Datum:** 2026-11-30 (Europe/Berlin)  
**Arbeitsbereich:** Regelwerk / Spielmechanik  
**Ausgangs-`main`:** `be011b52a7e785421387f47271876d67c6d12d5f`  
**Branch:** `feat/chat-a/death-save-advantage-odds-20261130`  
**Fach-Commit:** `aa151bde7cfe016d90ba8ca2b0dba382da2b7176`  
**Test-Commit:** `59662cc1f43232cb9db12c7b552b692425ad2643` (inklusive nachfolgender Formatkorrekturen)  
**PR:** siehe Pull Request aus diesem Branch gegen `main` (wird bei Veröffentlichung ergänzt).

## Ausgangsproblem

`SrdDeathSaveOutcomeRules.preview` enumerierte nur 20 natürliche Ergebnisse eines normalen W20, obwohl bestätigter Vorteil und Nachteil die Wahrscheinlichkeiten von Erfolg, Tod, Stabilisierung und Heilung beim nächsten Todesrettungswurf verändern können.

## Implementiert

- Optionaler, ausdrücklich bestätigter Vorteil oder Nachteil: vollständige Enumerierung aller 400 geordneten Würfelpaare mit Auswahl des höheren bzw. niedrigeren Naturwurfs.
- Bei gleichzeitig bestätigtem Vorteil und Nachteil normale 20 Ergebnisse, ohne automatischen zusätzlichen Würfel.
- Die vorhandene `DeathSavingThrowRules.resolve` bleibt maßgeblich: natürliche 1, natürliche 20, Klassenboni, Erschöpfung, Zähler und Ausnahmesituationen werden **nicht** nachgebaut.
- `possibleOutcomes` liefert den korrekten Nenner 20 oder 400; die bestehende statische `totalRolls = 20` bleibt für Bestandsaufrufer erhalten.
- Ohne Wurfumstandsfreigabe werden angeforderter Vorteil/Nachteil abgelehnt. Keine RNG-Aufrufe, keine Ressourcenbuchung, kein Spielstands-Commit.

## Akzeptanzkriterien und Regressionen (geschrieben, nicht ausgeführt)

1. Normaler W20 weiterhin elf Erfolge und neun Misserfolge, 20 Möglichkeiten.
2. Vorteil: 319 von 400 Erfolgen und 39 von 400 natürlichen 20; Nachteil: 121 von 400 Erfolgen und 1 von 400 natürlichen 20.
3. Bei zwei Erfolgen bisher 280 von 400 Stabilisierungen mit Vorteil und 120 mit Nachteil; ein Naturwurf 20 führt separat zur Heilung.
4. Bei einem bisherigen Fehlschlag wird die natürliche 1 tödlich (Vorteil 1/400, Nachteil 39/400); bei zwei bisherigen Fehlschlägen alle misslungenen Würfe.
5. Mönchsstufe 14 berücksichtigt Übungsbonus genau einmal; kein Klassen-Reroll wird automatisch angenommen.
6. Unbestätigte Umstände und ungültige Helden werden abgelehnt; wiederholte Vorschau verändert JSON, Trefferpunkte, Zustände und Zähler nicht.

## Betroffene Dateien

- `app/lib/domain/srd_death_save_outcome_rules.dart`
- `app/test/srd_death_save_outcome_rules_test.dart`
- Diese eigenständige Übergabedokumentation.

## Getestet / nicht getestet

**GETESTET:** GitHub-Quelle und veröffentlichte File-Blob-Hashes eingesehen, Branch und Commits durch GitHub bestätigt; alle vor Paketstart offenen PR-Dateilisten auf Fachkollisionen verglichen.

**NICHT GETESTET:** Dart-Format, Flutter-Tests, Flutter-Analyse, Python-/Backend-Tests, Android-APK, reale Geräte und GitHub-CI des finalen Branch-Heads. Dart und Flutter stehen in der hier verfügbaren Ausführungsumgebung nicht bereit. Die Testausführung und koordinierte Integration übernimmt nach Auftrag ein anderer Chat; kein Testerfolg wird behauptet.

**BLOCKIERT/KOORDINATION:** Die bestehenden offenen PRs (insbesondere #783) ändern README, zentralen Checkpoint und `docs/parallel/CHAT_A_CHECKPOINT.md`. Um deren Historie nicht zu überschreiben, werden diese gemeinsamen Dokumente im koordinierten Integrationsschritt verlustfrei ergänzt. Kein Merge, kein Force-Push, keine fremde PR-Änderung.

**NOCH NICHT IMPLEMENTIERT:** UI-/Controller-Anbindung dieser read-only Vorschau und Wahrscheinlichkeiten für ausdrücklich gesondert autorisierte Klassen-Wiederholungen.

## SRD-Quelle, Kompatibilität und nächster Schritt

- Wizards of the Coast LLC, *System Reference Document 5.2.1*, *Playing the Game / Death Saving Throws* (S. 17–18), *D20 Tests / Advantage/Disadvantage* (S. 6–8), CC BY 4.0: <https://www.dndbeyond.com/srd>.
- Requirement: `RULE-CORE-RULES-DEATH-SAVING-THROWS` bleibt `partial`, da neue Dart-Tests noch nicht ausgeführt und nicht alle Mechaniken integriert sind.
- **Keine Migration:** app-Version, JSON/SQLite-Schema und gespeicherte Kampagnen bleiben unverändert. Die Methodensignatur ist additiv; Bestandsaufrufe ohne optionale Argumente bleiben gültig.
- **Nächster Schritt:** Durch den Integrationschat `cd app && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test test/srd_death_save_outcome_rules_test.dart` plus vollständige CI auf dem endgültigen PR-HEAD ausführen; erst bei Erfolg und Konfliktfreiheit gegen `main` integrieren.
