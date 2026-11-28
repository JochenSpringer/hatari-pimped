# hATARI lokal unter Unix bauen (OpenBSD, auch Linux/FreeBSD)

Mit `build-unix.sh` im Hauptordner des Gesamtstands baut man die jeweils aktuelle Version
ohne GitHub direkt auf dem eigenen Rechner. Der Ablauf entspricht dem Linux-Workflow
(`.github/workflows/build-linux.yml`).

## 1. Pakete installieren (einmalig)

**OpenBSD** (als root bzw. mit `doas`):

```sh
doas pkg_add cmake sdl2 png python3 curl
```

zlib, readline, `make` und der C-Compiler (clang als `cc`) sind im Grundsystem enthalten.
`curl` ist nur nötig, wenn das Skript Hatari selbst laden soll; sonst nimmt es `ftp`.

**Linux (Debian/Ubuntu):** `sudo apt-get install build-essential cmake python3 libsdl2-dev zlib1g-dev libpng-dev libreadline-dev curl`

**FreeBSD:** `pkg install cmake sdl2 png python3 curl`

## 2. Bauen

```sh
unzip Hatari_Gesamtstand_v35.zip -d hatari-gesamt
cd hatari-gesamt
sh build-unix.sh
```

Das Skript

1. lädt die Quellen von Hatari 2.6.1 von GitHub nach `work/` (nur beim ersten Mal),
2. legt davon jedes Mal eine frische Arbeitskopie `work/hatari-src` an,
3. kopiert `src/` hinein, hängt die PC-Tastaturbelegung ein (`tools/patch_keymap.py`)
   und setzt die Versionsnummer (`tools/set_version.py`),
4. baut mit `cmake` und `make` sowie `prn2pdf`,
5. installiert alles nach `dist/hatari-unix/`.

Starten:

```sh
./dist/hatari-unix/bin/hatari
./dist/hatari-unix/bin/prn2pdf      # Kommandozeilen-Umwandlung .prn -> PDF
```

## Varianten

| Aufruf | Wirkung |
|---|---|
| `sh build-unix.sh /pfad/zu/hatari-2.6.1` | vorhandene Hatari-Quellen statt Download |
| `PREFIX=$HOME/hatari sh build-unix.sh` | anderer Installationsordner |
| `JOBS=2 sh build-unix.sh` | weniger parallele Bauprozesse (wenig Speicher) |
| `PREFIX=/usr/local doas sh build-unix.sh` | systemweit installieren |

Ohne Internetzugang: `https://github.com/hatari/hatari/archive/refs/tags/v2.6.1.tar.gz`
von Hand nach `work/hatari-2.6.1.tar.gz` legen, das Skript entpackt es dann selbst.

## Neue Version einspielen

Neuen Gesamtstand entpacken (oder ein Update-ZIP über den alten Stand kopieren) und erneut
`sh build-unix.sh` aufrufen. Der Download in `work/` wird wiederverwendet; die Arbeitskopie wird
jedes Mal neu angelegt, damit die Patches nicht doppelt angewendet werden.

## Hinweise zu Unix

* **Tastatur:** Unter Unix gibt es keine Windows-Tastaturbelegung zum Auslesen. Die PC-Tastaturbelegung
  („Rollen“) nimmt immer die eingebaute Belegung der **deutschen PC-Tastatur** an (nach Tastenposition,
  unabhängig von der Einstellung in X11). Die Tastatur selbst muss also eine deutsche sein.
* **AltGr:** Unter X11 meldet AltGr nicht Strg+Alt wie unter Windows, sondern nur die rechte Alt-Taste.
  Das wird vom Programm gleich behandelt.
* **Fehler beim Bau:** Das Protokoll steht in `work/hatari-src/build/make.log`.
