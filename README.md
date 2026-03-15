# CursorChatConsistencyTest

## Projektzweck

Dieses Projekt dient als Testumgebung für den **Chat/Code-Konsistenz-Test** in Cursor.

Ziel: Überprüfen, ob ein importierter Chat-Verlauf zu dem tatsächlich vorliegenden
Code-Stand (Git-Commit) passt. Cursor vergleicht dabei den im Chat gespeicherten
Commit-Hash mit dem aktuellen HEAD des Repositories.

## Datum

Erstellt: 2026-03-15

## Szenarien

| Szenario | Erwartetes Verhalten |
|---|---|
| Commit stimmt überein | Chat-Import läuft durch |
| Commit stimmt nicht | Dialog: „Ohne Chat weiter machen / Abbrechen" |
| Defekte Chat-Datei | Gleicher Dialog erscheint |

## Dateien

- `src/app.ps1` – PowerShell-Funktionen (Testlogik)
- `docs/TEST-LOG.md` – Protokoll der Testabläufe
