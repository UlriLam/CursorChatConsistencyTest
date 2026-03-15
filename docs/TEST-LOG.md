# TEST-LOG – CursorChatConsistencyTest

Dieses Dokument enthält alle Informationen, um den Chat/Code-Konsistenz-Test
in Cursor vollständig und ohne Rückgriff auf einen früheren Chat durchführen
zu können.

---

## 1. Commit-Referenzen

| Bezeichnung | Vollständiger Hash | Kurz |
|---|---|---|
| **Commit A** | `bd1ce5cc06068d1320f91dfaad591ed0d645fc51` | `bd1ce5c` |
| **Commit B** | `7016e1b730c00f25439651a099c5e10a3908c85e` | `7016e1b` |

Aktueller HEAD beim Anlegen dieser Datei: **Commit B** (`master`).

Prüfen mit:
```powershell
git log --oneline
```

---

## 2. Was wurde in den Commits gemacht?

### Commit A – Basis
- `README.md`: Projektzweck und Datum
- `src/app.ps1`: Funktion `Get-Greeting` (einfache Begrüßung, Parameter `$Name`)

### Commit B – Erweiterung
- `src/app.ps1`:
  - `Get-Greeting` um Parameter `$Language` (de/en/default) erweitert
  - Neue Funktion `Get-Farewell` (Verabschiedung, mehrsprachig)
- `docs/TEST-LOG.md`: Diese Datei angelegt

---

## 3. Testszenarien – Schritt für Schritt

### Voraussetzungen
- Cursor ist installiert und geöffnet
- Dieses Projekt (`C:\DEV\CursorChatConsistencyTest`) ist in Cursor geöffnet
- Git ist installiert (`C:\Program Files\Git\cmd\git.exe`)
- In einem neuen PowerShell-Terminal den PATH setzen, falls git nicht erkannt wird:
  ```powershell
  $env:PATH = "C:\Program Files\Git\cmd;" + $env:PATH
  ```

---

### Fall 1 – Commit passt → Chat öffnet sich direkt

**Ziel:** Chat wurde bei Commit B exportiert, Repo ist noch auf Commit B.

**Schritte:**
1. Stelle sicher, dass du auf Commit B bist:
   ```powershell
   cd C:\DEV\CursorChatConsistencyTest
   git checkout master
   git log --oneline   # HEAD muss 7016e1b zeigen
   ```
2. Öffne in Cursor einen neuen Chat (`Strg+L`), schreib z. B.: `Testchat bei Commit B`
3. Exportiere den Chat:
   - Im Chat-Fenster oben rechts auf `...` klicken → „Export" oder „Chat speichern"
   - Datei speichern als: `chat-commit-b.json` (Ort merken)
4. Cursor schließen und neu öffnen
5. Importiere `chat-commit-b.json`:
   - Chat-Liste → `...` → „Import Chat"
6. **Erwartetes Ergebnis:** Chat öffnet sich sofort, **kein** Dialog.

---

### Fall 2 – Commit passt nicht → Dialog erscheint

**Ziel:** Chat wurde bei Commit A exportiert, Repo ist auf Commit B.

**Schritte:**
1. Wechsle auf Commit A:
   ```powershell
   cd C:\DEV\CursorChatConsistencyTest
   git checkout bd1ce5cc
   git log --oneline   # HEAD muss bd1ce5c zeigen
   ```
2. Öffne in Cursor einen neuen Chat, schreib z. B.: `Testchat bei Commit A`
3. Exportiere den Chat als `chat-commit-a.json`
4. Wechsle zurück auf Commit B:
   ```powershell
   git checkout master
   git log --oneline   # HEAD muss 7016e1b zeigen
   ```
5. Importiere jetzt `chat-commit-a.json` in Cursor
6. **Erwartetes Ergebnis:** Dialog erscheint:
   > **„Ohne Chat weiter machen"** | **„Abbrechen"**

---

### Fall 3 – Defekte Chat-Datei → Dialog erscheint

**Ziel:** Ungültige/kaputte Chat-Datei wird importiert.

**Schritte:**
1. Exportiere irgendeinen Chat als `chat-defekt.json`
2. Öffne `chat-defekt.json` im Editor (z. B. `notepad chat-defekt.json`)
3. Lösche den gesamten Inhalt und ersetze ihn durch:
   ```json
   { "broken": true }
   ```
4. Speichern und schließen
5. Importiere `chat-defekt.json` in Cursor
6. **Erwartetes Ergebnis:** Gleicher Dialog wie Fall 2:
   > **„Ohne Chat weiter machen"** | **„Abbrechen"**

---

## 4. Protokoll (auszufüllen)

| Datum | Fall | Erwartetes Ergebnis | Tatsächliches Ergebnis | OK? |
|---|---|---|---|---|
| | Fall 1 – Commit passt | Kein Dialog | | |
| | Fall 2 – Commit passt nicht | Dialog erscheint | | |
| | Fall 3 – Defekte Datei | Dialog erscheint | | |

---

## 5. Schnellreferenz – nützliche Befehle

```powershell
# Git-PATH setzen (falls nötig)
$env:PATH = "C:\Program Files\Git\cmd;" + $env:PATH

# Projektordner öffnen
cd C:\DEV\CursorChatConsistencyTest

# Auf Commit A wechseln
git checkout bd1ce5cc

# Auf Commit B / master wechseln
git checkout master

# Aktuellen Stand prüfen
git log --oneline
git status
```
