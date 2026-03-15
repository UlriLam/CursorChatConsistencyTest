# CursorChatConsistencyTest

## Projektzweck

Testumgebung für den **Chat/Code-Konsistenz-Test** in Cursor.

Cursor speichert beim Chat-Export den aktuellen Git-Commit-Hash.
Beim Import prüft Cursor, ob dieser Hash mit dem aktuellen HEAD übereinstimmt.
Dieses Projekt stellt zwei definierte Commits bereit, um alle drei Szenarien
reproduzierbar zu testen.

**Erstellt:** 2026-03-15

---

## Schnellstart

Alle Informationen und Testschritte stehen in:

```
docs\TEST-LOG.md
```

---

## Commit-Übersicht

| Commit | Hash | Inhalt |
|---|---|---|
| **A** | `bd1ce5cc06068d1320f91dfaad591ed0d645fc51` | README + `Get-Greeting` |
| **B** | `7016e1b730c00f25439651a099c5e10a3908c85e` | `Get-Farewell` + Mehrsprachigkeit + TEST-LOG |

Aktueller Stand: **Commit B** (master HEAD)

---

## Testszenarien (Kurzübersicht)

| Fall | Situation | Erwartetes Verhalten |
|---|---|---|
| 1 | Chat-Export und Repo auf gleichem Commit | Chat öffnet direkt, kein Dialog |
| 2 | Chat-Export auf Commit A, Repo auf Commit B | Dialog: „Ohne Chat weiter / Abbrechen" |
| 3 | Chat-Datei manuell defekt gemacht | Dialog: „Ohne Chat weiter / Abbrechen" |

---

## Dateistruktur

```
CursorChatConsistencyTest\
├── README.md          ← diese Datei
├── src\
│   └── app.ps1        ← PowerShell-Testfunktionen (Get-Greeting, Get-Farewell)
└── docs\
    └── TEST-LOG.md    ← vollständige Testanleitung + Protokolltabelle
```

---

## Git-Schnellbefehle

```powershell
# Git-PATH setzen (falls nötig)
$env:PATH = "C:\Program Files\Git\cmd;" + $env:PATH

# Auf Commit A wechseln
git checkout bd1ce5cc

# Zurück auf Commit B (master)
git checkout master

# Aktuellen Stand prüfen
git log --oneline
```
