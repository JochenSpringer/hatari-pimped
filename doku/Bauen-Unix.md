# hATARI lokal unter Unix bauen (OpenBSD, auch Linux/FreeBSD)

Mit `build-unix.sh` im Hauptordner des Quellbaums baut man die jeweils aktuelle Version
ohne GitHub direkt auf dem eigenen Rechner. Der Ablauf entspricht dem Linux-Workflow
(`.github/workflows/build-linux.yml`). Seit Version 2.7.37 liegen alle Änderungen direkt in den
Hatari-Quellen (Repository `hatari-pimped`); es wird nichts mehr geladen, kopiert oder gepatcht.

## 1. Pakete installieren (einmalig)

**OpenBSD** (als root bzw. mit `doas`):

```sh
doas pkg_add cmake sdl2 png git
```

zlib, readline, `make` und der C-Compiler (clang als `cc`) sind im Grundsystem enthalten.

**Linux (Debian/Ubuntu):** `sudo apt-get install build-essential cmake git libsdl2-dev zlib1g-dev libpng-dev libreadline-dev`

**FreeBSD:** `pkg install cmake sdl2 png git`

## 2. Quellen holen und bauen

```sh
git clone https://github.com/JochenSpringer/hatari-pimped.git
cd hatari-pimped
sh build-unix.sh
```

Das Skript

1. konfiguriert mit `cmake` in den Ordner `build-unix/`,
2. baut Hatari mit `make` sowie das Hilfsprogramm `prn2pdf`,
3. installiert alles nach `dist/hatari-unix/` (samt LIESMICH.md, doku/ und Atari-Treiber/).

Starten:

```sh
./dist/hatari-unix/bin/hatari
./dist/hatari-unix/bin/prn2pdf      # Kommandozeilen-Umwandlung .prn -> PDF
```

## Varianten

| Aufruf | Wirkung |
|---|---|
| `PREFIX=$HOME/hatari sh build-unix.sh` | anderer Installationsordner |
| `JOBS=2 sh build-unix.sh` | weniger parallele Bauprozesse (wenig Speicher) |
| `BUILD=/tmp/hb sh build-unix.sh` | anderer Bauordner |
| `PREFIX=/usr/local doas sh build-unix.sh` | systemweit installieren |

Wer das Skript nicht nutzen will, baut wie jedes CMake-Projekt:
`cmake -S . -B build && make -C build`.

## Neue Version einspielen

```sh
git pull
sh build-unix.sh
```

Der Bauordner `build-unix/` wird weiterverwendet; es werden nur geänderte Dateien neu übersetzt.
Bei Problemen `build-unix/` löschen und neu bauen.

## Hinweise zu Unix

* **Tastatur:** Unter Unix gibt es keine Windows-Tastaturbelegung zum Auslesen. Die PC-Tastaturbelegung
  („Rollen“) nimmt immer die eingebaute Belegung der **deutschen PC-Tastatur** an (nach Tastenposition,
  unabhängig von der Einstellung in X11). Die Tastatur selbst muss also eine deutsche sein.
* **AltGr:** Unter X11 meldet AltGr nicht Strg+Alt wie unter Windows, sondern nur die rechte Alt-Taste.
  Das wird vom Programm gleich behandelt.
* **Fehler beim Bau:** Das Protokoll steht in `build-unix/make.log`.
