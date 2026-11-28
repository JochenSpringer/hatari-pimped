# Hatari mit PDF-Drucker und PC-Tastaturbelegung – Überblick aller Versionen

**Aktueller Stand: Version 2.7.37** (Update v37, Fenstertitel und About-Dialog: Hatari v2.7.37)
Basis: Hatari 2.6.1, Druckerengine 2.6.
Repository: https://github.com/JochenSpringer/hatari-pimped, Branch `pimped`
(Fork von https://github.com/hatari/hatari). Das frühere Repository `hatari-pdf` ist archiviert.

Diese Datei enthält die Anmerkungen **aller bekannten Versionen**, neueste zuerst.
Bei jeder neuen Version wird sie ergänzt und komplett ausgeliefert.
Zählweise: Der Zähler x steigt mit jedem Update um 1; die Versionsnummer lautet **2.7.x**
(Update v29 = 2.7.29, Update v30 = 2.7.30, … Update v36 = 2.7.36, Update v37 = 2.7.37).
Sie steht seit 2.7.37 in `src/includes/version.h` (`PROG_NAME`) und erscheint im Fenstertitel,
im About-Dialog und in `hatari --version` als „Hatari v2.7.x“.
Die nächste Version ist **2.7.38** (Update v38). Dafür in `src/includes/version.h` die Zeile
`#define PROG_NAME "Hatari v2.7.37"` ändern.
(Die älteren Abschnitte unten behalten ihre damaligen Bezeichnungen 2.5 … 2.9 und beschreiben
den damaligen Bau über `tools/VERSION`, `patch_keymap.py` und `set_version.py`.)

---

## Aufbau des Repositorys

Das Repository ist der vollständige Hatari-Quellbaum (Stand 2.6.1) mit allen Änderungen als
einzelne, nachvollziehbare Commits im Branch `pimped`. Alle Änderungen gegenüber Hatari 2.6.1 zeigt
`git diff hatari-2.6.1 pimped` bzw. auf GitHub „Compare“ `hatari-2.6.1...pimped`
(der Branch `hatari-2.6.1` zeigt auf den unveränderten Release-Stand v2.6.1 des Originals).

```
.github/workflows/build.yml        Bau Windows (GitHub Actions: hatari.exe, prn2pdf.exe)
.github/workflows/build-linux.yml  Bau Linux (GitHub Actions: hatari-linux64.tar.gz)
Atari-Treiber/                     Druckertreiber-Dateien für den Atari (NLQ401 D/INT, Star)
doku/                              Dokumentation (Tastatur-PC-Layout.md, Bauen-Unix.md)
src/pe/                            Druckerengine (Treiber, Zeichensätze, PDF-Ausgabe)
src/pe/tools/                      prn2pdf.c, pngfont.py, binfont.py
src/pe/fonts/src/                  Zeichensatzbild des NLQ401
src/printer.c, src/printer_*.c     Anbindung des PDF-Druckers, Druckgeräusch
src/keymap_pc.c                    PC-Tastaturbelegung
src/includes/version.h             Versionsnummer
build-unix.sh                      lokaler Bau unter OpenBSD/Linux/FreeBSD (siehe doku/Bauen-Unix.md)
LIESMICH.md                        diese Datei
```

Alle übrigen Dateien sind die unveränderten Quellen von Hatari 2.6.1.
Gebaut wird wie bei Hatari üblich mit CMake (`cmake -S . -B build && make -C build`);
`prn2pdf` wird von den Workflows und von `build-unix.sh` zusätzlich gebaut.

---

## Alle Tastenkombinationen

### A. „Rollen“ aus (Hatari wie bisher, plus drei Atari-Tasten)

| PC-Taste | Atari |
|---|---|
| **Pos1** | Clr/Home |
| **Bild hoch** | Help |
| **Bild runter** | Undo |
| alle übrigen Tasten | Hatari-Standard (Tastaturzuordnung aus dem Setup) |
| AltGr + Taste | Hatari-eigene Kürzel (Beenden, Vollbild, Reset …) |

Pos1/Bild hoch/Bild runter gelten in diesem Modus auch zusammen mit Shift
(Shift + Pos1 = Clr). Mit gedrückter Windows-Taste gehen sie an Hatari.

### B. „Rollen“ ein (PC-Tastaturbelegung)

Einschalten im Setup (F12 → Keyboard → „PC keyboard layout“) oder mit der Taste **Rollen** (Scroll Lock), Meldung „PC-Tastaturbelegung EIN/AUS“
in der Statusleiste und im Protokoll. Die Einstellung steht auch in der `hatari.cfg`
(`bPcLayoutMapping`).

**Die vier Ebenen des Atari**

| Ebene | PC | Ergebnis am Atari |
|---|---|---|
| 1 normal | Taste | Zeichen der Taste |
| 2 Shift | Shift + Taste | Shift ist im Zeichen enthalten, wird bei Bedarf automatisch gesetzt |
| 3 Control | Strg + Taste | Control + Atari-Taste des Zeichens (Strg+C = Control+C) |
| 4 Alternate | **linke** Alt + Taste | Alternate + Atari-Taste des Zeichens |
| AltGr (PC-Zeichen) | **rechtes** Alt (AltGr) + Taste | das PC-Zeichen, siehe unten |

**AltGr-Zeichen der deutschen PC-Tastatur**

| PC | Zeichen | am Atari erzeugt durch |
|---|---|---|
| AltGr + Q | `@` | Alternate + Ü |
| AltGr + 8 | `[` | Alternate + Ö |
| AltGr + 9 | `]` | Alternate + Ä |
| AltGr + 7 | `{` | Alternate + Shift + Ö |
| AltGr + 0 | `}` | Alternate + Shift + Ä |
| AltGr + ß | `\` | Alternate + Shift + Ü |
| AltGr + + | `~` | Atari-Taste laut TOS-Tabelle (Taste rechts neben Return, 0x2B) |
| AltGr + < | `\|` | Atari-Taste laut TOS-Tabelle (Shift + Taste rechts neben Return, 0x2B) |
| AltGr + 2 | `²` | keine Atari-Taste: unter TOS 1.x unbelegt, ab TOS 2.06/EmuTOS Alternate + Ziffernblock 2 5 3 |
| AltGr + 3 | `³` | keine Atari-Taste: unter TOS 1.x unbelegt, ab TOS 2.06/EmuTOS Alternate + Ziffernblock 2 5 4 |
| AltGr + M | `µ` | keine Atari-Taste: unter TOS 1.x unbelegt, ab TOS 2.06/EmuTOS Alternate + Ziffernblock 2 3 0 |
| AltGr + E | `€` | gibt es am Atari nicht: unbelegt |

Die sechs Zeichen `@ [ ] { } \` kommen seit 2.7.32 wie auf der echten deutschen Atari-Tastatur
über **Alternate (+ Shift) + Ü/Ö/Ä**. Das gilt, wenn das TOS eine deutsche Tastentabelle hat
(TOS 1.04 DE, EmuTOS DE) oder die eingebaute deutsche Tabelle benutzt wird; sonst wie bisher über
Alternate + Ziffernblock (64, 91, 93, 123, 125, 92; nur TOS 2.06/EmuTOS). Mit gedrückter Strg- oder linker Alt-Taste
bleiben diese AltGr-Zeichen unbelegt.

Die Ziffernblock-Eingabe (Alternate + ASCII-Code) beherrscht erst TOS 2.06 und EmuTOS. Unter TOS 1.x
(z. B. 1.04) erschienen sonst die Ziffern selbst; dort bleiben diese Zeichen seit 2.7.33 unbelegt.
Alle anderen AltGr-Kombinationen ohne PC-Zeichen sind unbelegt – **Hatari-eigene AltGr-Kürzel
sind abgeschaltet**, solange „Rollen“ aktiv ist.

**Weitere Zeichen** (ohne AltGr): die Taste für ein Zeichen wird aus der Tastentabelle des
geladenen TOS gesucht, z. B. `#` `'` `^` `<` `>` `;` `:` `_` `+` `*` `ß` `ä ö ü`. Dadurch
stimmt das Zeichen, auch wenn die Taste am Atari an anderer Stelle liegt. Totzeichen (`^`, `` ` ``)
erscheinen sofort. `§` kommt über Shift + 3 (Atari-Taste 3). `°` hat keine Atari-Taste: unter TOS 1.x unbelegt, ab TOS 2.06/EmuTOS
Alternate + Ziffernblock 2 4 8. Die Taste `´` liefert seit 2.7.34 wie im normalen Betrieb den Apostroph `'`.

**Tasten ohne Zeichen**

| PC | Atari |
|---|---|
| Esc, Rück, Tab, Enter | Esc, Backspace, Tab, Return |
| Entf, Einfg | Delete, Insert |
| **Pos1** | Clr/Home |
| **Bild hoch / Bild runter** | seitenweise blättern: Shift + Cursor hoch / Shift + Cursor runter |
| **Druck** | **Help** |
| **Ende** | **Undo** |
| Pfeiltasten | Pfeiltasten |
| F1 … F10 | F1 … F10 (Shift + F1…F10 = F11…F20 des Atari) |
| Ziffernblock 0–9 , . + − * / Enter | Ziffernblock des Atari (immer Ziffern, Num-Lock egal) |
| Num | Ziffernblock `(` |
| Menütaste (neben rechter Strg) | Ziffernblock `)` |
| Feststelltaste | wie bisher (Caps Lock des Atari) |
| Rollen | Umschalter der PC-Tastaturbelegung |
| Shift / Strg / linke Alt | Shift / Control / Alternate des Atari |

**Hatari-Kürzel bei aktiver PC-Tastaturbelegung**

| PC | Wirkung |
|---|---|
| **Windows-Taste + Taste** | ersetzt AltGr + Taste: dieselben Hatari-Kürzel wie sonst mit AltGr (z. B. Windows+Q beenden) |
| F11, F12, Pause | wie bisher direkt an Hatari |
| Tasten der Tastatur-Joystick-Emulation | gehen an Hatari |

Die vollständige Liste der Hatari-Kürzel steht im Setup (F12 → Keyboard) und in `doc/manual.html`.

### Diagnose, falls Zeichen nicht ankommen

Vor dem Start von hatari.exe in der Eingabeaufforderung `set HATARI_PCKEYS_DEBUG=1`
setzen und Hatari mit `hatari.exe --log-file pckeys.log` starten. Für jede Taste steht dann in
`pckeys.log` (Zeilen „PCKEYS: …“), ob sie ankommt und was daraus wird. Beim Bau zeigt Schritt 5a
zusätzlich im Protokoll, an welchen Stellen Hatari AltGr und Tasten behandelt.

---

## Version 2.7.37 – Update v37: Umzug in den Hatari-Fork „hatari-pimped“

**Neu**
- Alle Änderungen stehen jetzt direkt in den Hatari-Quellen, im Fork
  `JochenSpringer/hatari-pimped`, Branch `pimped` (Standardbranch), aufgebaut auf dem Release
  v2.6.1 von Hatari (im Fork als Branch `hatari-2.6.1`). Jede Änderung ist ein eigener Commit: Druckerengine, PDF-Drucker, PC-Tastaturbelegung,
  Version, Doku, Workflows, Unix-Bau. Der Branch `main` bleibt ein Abbild des Originals.
- Der Bau lädt kein Hatari 2.6.1 mehr, kopiert nichts mehr ein und patcht nichts mehr:
  `tools/patch_keymap.py`, `tools/set_version.py`, `tools/VERSION` und die Prüfschritte 3/3b/3c
  der Workflows entfallen. Die Versionsnummer steht in `src/includes/version.h`.
- Workflows `build.yml` (Windows) und `build-linux.yml` (Linux) bauen direkt aus dem Quellbaum,
  auch bei Pull Requests. Ergebnis wie bisher: Artefakte `hatari-win64` und `hatari-linux64`.
- `build-unix.sh` baut direkt im Quellbaum (`git clone` / `git pull`, dann `sh build-unix.sh`).
- Hilfsprogramme `prn2pdf.c`, `pngfont.py`, `binfont.py` und das NLQ401-Zeichensatzbild liegen bei der
  Druckerengine unter `src/pe/`; die Ausgabepfade von `pngfont.py`/`binfont.py` zeigen jetzt auf
  `src/pe/src/fonts`.
- Programmcode unverändert gegenüber 2.7.36. Version: Hatari v2.7.37.

**Geänderte Dateien:** `src/includes/version.h`, `src/includes/keymap_pc_cfg.h` (nur Kommentar),
`src/pe/tools/pngfont.py`, `src/pe/tools/binfont.py`, `.github/workflows/build.yml`,
`.github/workflows/build-linux.yml`, `build-unix.sh`, `doku/Bauen-Unix.md`,
`doku/Tastatur-PC-Layout.md`, `.gitignore`, `LIESMICH.md`.
**Entfallen:** `tools/patch_keymap.py`, `tools/set_version.py`, `tools/VERSION`, `build.yml` (Kopie im Hauptordner).

**Geprüft:** Windows- und Linux-Build über GitHub Actions im Fork; der Quellstand 2.7.36 im Fork
ist identisch mit dem, was die alten Workflows aus `hatari-pdf` gebaut haben.

---

## Version 2.7.36 – Update v36: Windows-Start „Failed loading SDL3 library“

**Behoben**
- Die Windows-Version startete nicht: Meldung „Failed loading SDL3 library“. Ursache: MSYS2 liefert als
  `SDL2.dll` inzwischen **sdl2-compat**, eine SDL2-Schicht über SDL3. Sie lädt `SDL3.dll` erst beim Start;
  das Packen per `ldd` hat diese Datei deshalb nicht erkannt und nicht beigelegt.
- `build.yml`: installiert `mingw-w64-x86_64-sdl3` ausdrücklich, legt `SDL3.dll` samt ihren DLLs in den
  Auslieferungsordner und bricht mit Fehlermeldung ab, wenn `SDL2.dll` eine fehlende `SDL3.dll` bräuchte.
- Sofort-Abhilfe für schon gebaute Versionen: `SDL3.dll` (64 Bit) neben `hatari.exe` legen.
- Linux/OpenBSD sind nicht betroffen (dort kümmert sich die Paketverwaltung um SDL).
- Programmcode unverändert. Version: Hatari v2.7.36.

**Geänderte Dateien:** `.github/workflows/build.yml`, `tools/VERSION`, `LIESMICH.md`.

**Geprüft:** YAML-Syntax. Noch nicht über GitHub Actions gebaut.

---

## Version 2.7.35 – Update v35: Lokaler Bau unter Unix (OpenBSD)

**Neu**
- `build-unix.sh` im Hauptordner: baut hATARI ohne GitHub direkt unter OpenBSD (auch Linux, FreeBSD).
  Lädt Hatari 2.6.1 (oder nimmt einen vorhandenen Quellordner), spielt `src/` ein, wendet
  `patch_keymap.py` und `set_version.py` an, baut mit cmake/make, baut `prn2pdf` und installiert nach
  `dist/hatari-unix/`. Ablauf wie der Linux-Workflow; jedes Mal frische Arbeitskopie in `work/`.
- `doku/Bauen-Unix.md`: Pakete (OpenBSD: `pkg_add cmake sdl2 png python3 curl`), Aufruf, Varianten, Hinweise.
- Programmcode unverändert gegenüber 2.7.34.
- Version: Hatari v2.7.35.

**Neue/geänderte Dateien:** `build-unix.sh`, `doku/Bauen-Unix.md`, `tools/VERSION`, `LIESMICH.md`.

**Geprüft:** Skript-Syntax (sh, dash); `prn2pdf` und Druckerengine übersetzen unter Unix ohne Fehler.
Der komplette Hatari-Bau mit dem Skript wurde hier nicht ausgeführt (keine SDL2-Umgebung) und auf
OpenBSD noch nicht getestet.

---

## Version 2.7.34 – Update v34: Taste ´ liefert Apostroph

**Geändert**
- Mit PC-Tastaturbelegung gab die Taste `´` (ohne Shift/AltGr) unter TOS 1.04 kein Zeichen aus. Jetzt sendet sie
  wie im normalen Betrieb die Atari-Taste 0x0D und liefert den Apostroph `'` (bei jedem TOS).
  Shift + `´` liefert weiter `` ` ``.
- Version: Hatari v2.7.34.

**Geänderte Dateien:** `src/keymap_pc.c`, `tools/VERSION`, `doku/Tastatur-PC-Layout.md`, `LIESMICH.md`.

**Geprüft:** `keymap_pc.c` übersetzt ohne Fehler und Warnungen. Noch nicht über GitHub Actions gebaut.

---

## Version 2.7.33 – Update v33: AltGr+2/3 unter TOS 1.04

**Behoben**
- Mit PC-Tastaturbelegung ergab AltGr + 2 „253“ und AltGr + 3 „254“ statt `²`/`³`. Ursache: Die Eingabe
  „Alternate + Ziffernblock“ gibt es erst ab TOS 2.06 (und EmuTOS); TOS 1.04 tippt die Ziffern einfach.
- Jetzt: Zeichen ohne eigene Atari-Taste (`² ³ µ ° ´`) bleiben unter TOS 1.x **unbelegt** (Referenz ist der Atari).
  Unter TOS 2.06+ und EmuTOS kommen sie wie bisher über Alternate + Ziffernblock.
- `tools/patch_keymap.py` erkennt dafür `TosVersion`/`bIsEmuTOS` in `tos.h` (neuer Eintrag
  `KEYMAPPC_HAVE_TOSVERSION` in `keymap_pc_cfg.h`, Meldung „TOS-Version : ja“ im Bauprotokoll).
  Fehlt das, ist die Ziffernblock-Eingabe immer aus.
- Version: Hatari v2.7.33.

**Geänderte Dateien:** `src/keymap_pc.c`, `src/includes/keymap_pc_cfg.h`, `tools/patch_keymap.py`, `tools/VERSION`,
`doku/Tastatur-PC-Layout.md`, `LIESMICH.md`.

**Geprüft:** `keymap_pc.c` übersetzt ohne Fehler und Warnungen (alle Schalterkombinationen), `patch_keymap.py` syntaktisch.
Noch nicht über GitHub Actions gebaut.

---

## Version 2.7.32 – Update v32: Alternate-Ebene der deutschen Atari-Tastatur

**Geändert**
- PC-Tastaturbelegung („Rollen“ ein): `@ [ ] { } \` (AltGr am PC) werden jetzt wie auf der deutschen
  Atari-Tastatur erzeugt – Alternate + Ü = `@`, Alternate + Shift + Ü = `\`, Alternate + Ö = `[`,
  Alternate + Shift + Ö = `{`, Alternate + Ä = `]`, Alternate + Shift + Ä = `}` (Scancodes 0x1A, 0x27, 0x28).
  Bisher kamen sie über Alternate + Ziffernblock. Vorteil: Auch Programme, die die Tastatur direkt
  abfragen, sehen die echten Atari-Tasten.
- Gilt nur bei deutscher Atari-Tastentabelle (aus dem TOS-Image oder eingebaut). Bei anderen TOS-Sprachen
  bleibt Alternate + Ziffernblock.
- Grundlage: Tastaturbild „German layout“ (Atari ST, Scancodes) des Nutzers vom 27.11.2026.
- Doku: Taste für `~` und `|` richtig beschrieben (rechts neben Return, Scancode 0x2B, nicht „rechts neben Ä“).
- Version: Hatari v2.7.32 (`tools/VERSION`).

**Geänderte Dateien:** `src/keymap_pc.c`, `tools/VERSION`, `doku/Tastatur-PC-Layout.md`, `LIESMICH.md`.

**Geprüft:** `keymap_pc.c` übersetzt fehlerfrei und ohne Warnungen (gcc, mit und ohne TOS-Image-Auslesen).
Diese Version wurde noch nicht über GitHub Actions gebaut.

---

## Version 2.7.31 – Update v31: Kontrollkästchen direkt im Keyboard-Dialog

**Geändert**
- Die zwei Kontrollkästchen sitzen jetzt **direkt im Dialog „Keyboard“** (F12 → Keyboard), unter „Use key repeat in
  fast forward mode“, statt in einem vorgeschalteten Dialog:
  - **PC keyboard layout (Scroll Lock key)** – PC-Tastaturbelegung ein/aus
  - **Home/PgUp/PgDn = Clr Home/Help/Undo** – Atari-Tasten auf Pos1/Bild hoch/Bild runter (bei ausgeschalteter PC-Belegung)
  Der Dialog wurde dafür etwas höher (28 statt 24 Zeilen); alles andere ist unverändert.
- `patch_keymap.py` kennt jetzt den Originaltext von `dlgKeyboard.c` (Hatari 2.6.1) und baut die Einträge exakt dort ein.
  Weicht die Datei ab (andere Hatari-Version), setzt er wie in 2.7.30 einen eigenen Dialog davor (Meldung „HINWEIS“ im Protokoll).
- `tools/prn2pdf.c` ist im Gesamtpaket enthalten.
- Version: Hatari v2.7.31.

**Geprüft:** Einbau gegen die echte `dlgKeyboard.c` (Differenz und Objektindizes: Back-Schaltfläche = 25, SGSTOP = 26).
Beide Builds (Windows, Linux) liefen mit Version 2.7.30 fehlerfrei; diese Version wurde noch nicht gebaut.

---

## Version 2.7.30 – Update v30: Kontrollkästchen im Setup, Versionsanzeige

**Neu**
- **Setup-Dialog „Keyboard“** (F12 → Keyboard) zeigt jetzt zuerst einen Dialog mit zwei Kontrollkästchen:
  - **PC keyboard layout (Scroll Lock)** – schaltet die PC-Tastaturbelegung ein/aus; die Taste **Rollen**
    bleibt als Abkürzung, ist aber nicht mehr nötig (Notebooks ohne Rollen-Taste).
  - **Home/PgUp/PgDn = Clr/Help/Undo** – schaltet die Atari-Tasten auf Pos1, Bild hoch, Bild runter
    (bei ausgeschalteter PC-Tastaturbelegung) ein oder aus. Vorgabe: ein.
  - Die Schaltfläche **Key mapping and key repeat...** öffnet den bisherigen Keyboard-Dialog von Hatari
    (Tastaturzuordnung, Wiederholung) unverändert.
- Beide Einstellungen werden in der `hatari.cfg` gespeichert (`bPcLayoutMapping`, `bAtariNavKeys`).
- **Versionsanzeige:** Fenstertitel, About-Dialog und `--version` zeigen „Hatari v2.7.30“ statt „Hatari v2.6.1“.
  Die Nummer kommt aus `tools/VERSION`; neues Skript `tools/set_version.py` (Bauschritte 5b und 6b)
  ersetzt sie im Quelltext und in den von cmake erzeugten Headern und listet alle Fundstellen im Bauprotokoll.
  Ursache der alten Anzeige: Die frühere Ersetzung griff nur in `dlgAbout.c`, nicht beim Fenstertitel.

**Technik**
- `patch_keymap.py` setzt den neuen Dialog in `dlgKeyboard.c` vor den bisherigen (der alte heißt intern
  `Dialog_KeyboardDlgOrig`). Findet er die Funktion nicht, steht „WARNUNG dlgKeyboard.c“ im Protokoll;
  die Rollen-Taste funktioniert dann weiter.
- Neue Einstellung `bAtariNavKeys` (configuration.h/.c, per patch_keymap.py ergänzt).

**Offen**
- Der Bau mit den Hatari-Quellen wurde noch nicht ausgeführt; ich hatte `dlgKeyboard.c` und `dlgAbout.c`
  nicht im Zugriff und habe die Einhängung gegen Attrappen getestet. Bitte Bauprotokoll von 5a/5b/6b ansehen.
- Der Fenstertitel kann je nach Hatari-Version zusätzlich aus einer anderen Stelle gefüllt werden; steht
  dort noch „2.6.1“, zeigt der Abschnitt „Restfundstellen“ im Protokoll von 5b/6b, wo.

---

## Version 2.9 – Update v29: Linux-Build

**Neu**
- `.github/workflows/build-linux.yml`: baut dieselben Quellen als **Linux-Programm** (64 Bit, Ubuntu).
  Gleiche Schritte wie der Windows-Build (Dateien prüfen, PDF-Drucker einbauen, Schritt 5a/5b,
  cmake, make), aber mit `apt` statt MSYS2 und ohne `.exe`. Ergebnis (Artefakt `hatari-linux64`):
  `hatari-linux64.tar.gz` mit `hatari-linux/bin/hatari` (und `prn2pdf`, falls `tools/prn2pdf.c`
  vorhanden), den Hatari-Datendateien, `doku/` und `LIESMICH.md`.
- Starten: `tar xzf hatari-linux64.tar.gz`, dann `hatari-linux/bin/hatari`. Auf dem Zielrechner
  müssen SDL2, libpng, zlib und readline installiert sein (`sudo apt install libsdl2-2.0-0 libpng16-16 zlib1g libreadline8`).
- Beide Workflows laufen bei jedem Hochladen und lassen sich unter „Actions“ von Hand starten.
- About-Dialog: „Hatari v2.9“.

**Hinweis zur PC-Tastaturbelegung unter Linux:** Die Zeichen der PC-Tastatur werden dort mit der
eingebauten deutschen PC-Belegung bestimmt (eine Abfrage der Betriebssystem-Belegung gibt es nur
unter Windows). Mit einer anderen Tastaturbelegung am Rechner stimmen die Zeichen daher nicht.
Die Tastenkombinationen sind sonst wie unter Windows; die Windows-Taste heißt dort
„Super-/Meta-Taste“ (unter Linux nicht in jedem Desktop für Hatari verfügbar).
Der Linux-Bau wurde noch nicht ausgeführt.

---

## Version 2.8 – Update v28: AltGr-Zeichen, Pos1/Bild-Tasten, Tastenübersicht

**Geändert**
- **Hatari-eigene AltGr-Kürzel sind abgeschaltet, solange „Rollen“ aktiv ist.** Dadurch
  liefert AltGr die PC-Zeichen (`@ [ ] { } \ ~ | ² ³ µ`). `ShortCut_CheckKeys()` in
  `shortcut.c` bekommt beim Bau einen Aufruf von `KeymapPc_ShortcutModifier()`; die
  **Windows-Taste ersetzt AltGr** für die Hatari-Kürzel (Windows+Taste statt AltGr+Taste).
  Auch die Ausnahme AltGr+M (Maus fangen) entfällt: AltGr+M ergibt `µ`.
- **Atari-Tasten Clr/Home, Help, Undo:** bei „Rollen“ **aus** liegen sie auf **Pos1**,
  **Bild hoch** und **Bild runter**. Bei „Rollen“ **ein** gelten die typischen PC-Funktionen:
  Pos1 = Clr/Home, Bild hoch/runter = Shift+Cursor hoch/runter (seitenweise blättern);
  Help und Undo liegen dann auf **Druck** und **Ende**.
- **Diagnose:** mit `set HATARI_PCKEYS_DEBUG=1` und `hatari.exe --log-file pckeys.log` wird
  für jede Taste protokolliert, was damit geschieht. Bauschritt 5a listet im Protokoll,
  wo Hatari AltGr/Tasten behandelt („Diagnose“).
- Version: About-Dialog „Hatari v2.8“; neue Prüfmarken für die Dateien in Schritt 3c.
- Bau: Python wird jetzt in der Bauumgebung installiert (`mingw-w64-x86_64-python`); die Schritte 5a und 5b
  rufen `python3` bzw. `python` robust auf. Ursache des Abbruchs mit Exit-Code 127 war
  „python3: command not found“ in Schritt 5a (Version 2.8 wurde dadurch erst mit diesem Stand baubar).
- Bau: Schritt 8 (`prn2pdf.exe`) überspringt sich mit Hinweis, wenn `tools/prn2pdf.c` fehlt, statt den
  ganzen Bau abzubrechen. Hatari selbst baut fehlerfrei (Schritt 7 geprüft am Bauprotokoll).

**Hinweis:** Ursache für das Nichtfunktionieren der AltGr-Zeichen in 2.7 war nicht
nachweisbar (ohne die Hatari-Quellen im Zugriff); 2.8 sperrt die AltGr-Kürzel an der
Stelle, an der Hatari sie auswertet, und liefert Diagnosedaten für den Fall, dass es weiter hakt.

---

## Version 2.7 – Update v27: PC-Tastaturbelegung

**Neu**
- Zuschaltbare PC-Tastaturbelegung: Man tippt am PC, der Atari bekommt die Tastenfolge,
  die auf der Atari-Tastatur dasselbe Zeichen erzeugt. Referenz ist der Atari, Zeichen
  ohne Atari-Entsprechung (z. B. `€`) bleiben unbelegt.
- Ein-/Ausschalten mit der Taste **Rollen** (Scroll Lock) oder in der `hatari.cfg`,
  Abschnitt `[Keyboard]`: `bPcLayoutMapping` (Vorgabe aus) und `nPcLayoutSource`
  (0 = Belegung des Betriebssystems unter Windows, sonst Deutsch; 1 = Deutsch fest).
- Ebenen: Shift = Shift, Control = Strg, Alternate = **linke** Alt-Taste; rechtes Alt = AltGr
  für PC-Zeichen (`@ [ ] { } \ ~ |` …).
- Die Atari-Tastentabelle wird aus dem geladenen TOS-Image gelesen (sonst eingebaute
  deutsche Tabelle). Zeichen ohne eigene Atari-Taste kommen über Alternate + Ziffernblock
  (TOS ab 1.04, EmuTOS).
- Hatari-Kürzel: Windows-Taste + Taste, F11, F12, Pause und AltGr-Kombinationen ohne PC-Zeichen
  bleiben bei Hatari. **AltGr+Q ergibt jetzt `@`** (Beenden: Windows-Taste+Q oder Menü);
  AltGr+M (Maus fangen) bleibt erhalten.
- Einzelheiten, Tastenzuordnung und Selbsttest: `doku/Tastatur-PC-Layout.md`.

**Technik / Bau**
- Neu: `src/keymap_pc.c`, `src/includes/keymap_pc.h`, `src/includes/keymap_pc_cfg.h`,
  `tools/patch_keymap.py`.
- Neuer Bauschritt 5a: `patch_keymap.py` ergänzt `keymap.c`, `configuration.h/.c` und
  `src/CMakeLists.txt` in den Hatari-Quellen (bricht mit klarer Meldung ab, wenn eine
  Stelle nicht gefunden wird). `configuration.c/.h` und `CMakeLists.txt` im Repository
  bleiben unverändert.
- Neue Prüfzeilen in Schritt 3c; `doku` und `LIESMICH.md` kommen in den Auslieferungsordner.

**Offen**
- Kontrollkästchen im Setup-Dialog „Keyboard“ (benötigt `dlgKeyboard.c` aus Hatari v2.6.1).
- Funktion noch nicht gegen die echten Hatari-Quellen gebaut und im Atari getestet.

---

## Version 2.6 – Update v26: ESC J / ESC j / ESC 3 bei 24 Nadeln (Druckerengine 2.6)

**ESC J, ESC j und ESC 3 rechneten bei 24-Nadel-Druckern in 1/216 Zoll statt in 1/180 Zoll.**
Epson/NEC/Star 24-Nadel: n/180 Zoll; nur 9-Nadel-Drucker (FX-80, NLQ401): n/216 Zoll.
TeX druckt die Seite als Bänder aus je 24 Punktzeilen (ESC * 39) und schiebt mit ESC J 24
genau ein Band weiter. Mit 1/216 überlappten die Bänder um 4 Punktzeilen (Zeilen
„gequetscht“), nur Zeilen mit ESC J 30 waren in Ordnung – das ergab die unregelmäßigen
Verzerrungen (NEC P6, TeX-Ausdrucke). Neue Hilfsfunktion `vunit()` in `escp.c`.

- Geändert: `src/pe/src/drivers/escp.c`, `src/pe/src/pdf.c` (Marker „pe printer engine 2.6“),
  `build.yml` (Marker `vunit`, About: Hatari v2.7.2.6).
- `WinApe/escp_vunit.patch`: derselbe Eingriff als Patch für das WinApe-Projekt
  (nur `escp.c`; Amstrad-CPC-Projekt, nutzt dieselbe Engine).

---

## Version 2.5 – Update v25: NLQ401-Draft, Endlospapier (Druckerengine 2.5)

1. **NLQ401, Draft-Schrift: Null (und alle runden Zeichen) korrekt.**
   Im Zeichensatzbild des Druckers (`fonts/src/NLQ401_Charset.png`) liegen die Draft-Punkte
   auf einem Raster von einer halben Spalte (4 Pixel). `tools/pngfont.py` hat sie bisher auf
   ganze Spalten (7,86 Pixel) gerundet; die Eckpunkte der Rundungen rutschten auf ihre
   Nachbarn, die 0 sah offen aus wie „( )“. Der Generator rechnet jetzt auf dem
   Halbspaltenraster (`fit_lattice`); die Schrift hat 14 statt 7 Spalten je Zeichenzelle und
   stimmt Punkt für Punkt mit dem Original überein (die 0 ist ein geschlossenes Achteck).
   Zeilenbreiten ändern sich in allen Modi um höchstens 0,3 %. Die NLQ-Schrift ist nicht
   betroffen (bitgleich wie zuvor).
2. **Endlospapier: NLQ401-Schrift 1 mm tiefer.**
   Neues Feld `fanfold_dy` in `pe_driver` (Einheit 1/2160 Zoll, 85 = 1 mm) und `text_dy` in
   `pe_config`. Bei Endlospapier (grün-weiß und weiß) setzt die Engine die Punkte um diesen
   Betrag tiefer; Zeilenvorschub, Seitenlänge und Lesestreifen bleiben auf ihrem Raster.
   Eingetragen ist 85 für beide NLQ401-Treiber (Intl und DE). Andere Drucker unverändert
   (beim 24-Nadel-Block würde 1 mm die Unterlängen auf die untere Streifenkante setzen);
   bei Bedarf `.fanfold_dy = <Einheiten>` im Treiber eintragen.
3. `src/pe/src/pdf.c`: Version 2.5 (2026-11-10), Makro `PE_CREATOR`
   (Standard „Hatari PDF printer emulation“), gemeinsamer Stand mit dem WinApe-Projekt.
4. `build.yml`: Reparaturschritt 3c suchte in `pdf.c` den Marker `pe printer engine 1.8`;
   jetzt `pe printer engine 2.5`. Neue Prüfmarker: `text_dy`, `fanfold_dy`, `9, 13, 14, 6`
   (neue Draft-Schrift), `fit_lattice`.

Geprüft im WinApe-Projekt (dieselbe Engine): für alle 8 Drucker × 3 Papiersorten stimmen die
Seiteninhalte mit der Referenzausgabe überein. Hatari selbst wurde nicht gebaut.

---

## Version 2.4 und früher – Ausgangsstand (update-v24.zip)

Für diese Stände liegt mir keine eigene LIESMICH vor. Der Stand 2.4 (About: Hatari v2.7.2.4)
enthielt den PDF-Drucker für Hatari 2.6.1 mit der Druckerengine unter `src/pe`:
- Treiber: NEC P6, Epson LQ, LQ-800, FX-80, Panasonic KX-P2023, Star LC24-10, Schneider NLQ401
  (International und Deutsch als eigene Treiber)
- Papierarten Einzelblatt und Endlos (grün-weiß, weiß), Druckgeräusch (`printer_sound*.c`),
  Fertig-Meldung, Einstellungen im Dialog „Devices“ (`dlgDevice.c`)
- Atari-Druckertreiber-Dateien in `Atari-Treiber/`: NLQ401_D_v3.cfg, NLQ401_INT_v3.cfg,
  PRINTER_Star_Einzelblatt.CFG, PRINTER_Star_Endlos.CFG
- Hilfswerkzeuge `tools/pngfont.py`, `tools/binfont.py`, `tools/prn2pdf.c` (eigenständiges
  Programm zum Umwandeln von .prn-Dateien in PDF)

Weitere Einzelheiten früherer Versionen (v1 bis v23) sind hier nicht bekannt; bitte bei
Bedarf aus den alten LIESMICH-Dateien ergänzen.
