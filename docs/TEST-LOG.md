# TEST-LOG

## Testablauf-Protokoll

| Datum | Szenario | Commit | Ergebnis |
|---|---|---|---|
| 2026-03-15 | Commit A angelegt | bd1ce5cc | Basis bereit |
| 2026-03-15 | Commit B angelegt | (siehe unten) | Erweiterung bereit |

---

## Erwartete Testergebnisse

### Fall 1 – Commit stimmt überein
- Chat-Datei wurde beim Stand von Commit B exportiert.
- Repo ist auf Commit B.
- **Erwartet:** Chat öffnet sich ohne Dialog.

### Fall 2 – Commit stimmt nicht
- Chat-Datei wurde beim Stand von Commit A exportiert.
- Repo ist auf Commit B (oder umgekehrt).
- **Erwartet:** Dialog „Ohne Chat weiter machen / Abbrechen" erscheint.

### Fall 3 – Defekte Chat-Datei
- Chat-Datei wurde manuell editiert oder ist leer/ungültig.
- **Erwartet:** Dialog „Ohne Chat weiter machen / Abbrechen" erscheint.
