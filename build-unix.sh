#!/bin/sh
# ------------------------------------------------------------------
# hATARI - lokaler Bau unter Unix (OpenBSD, auch Linux und FreeBSD)
#
# Aufruf im Hauptordner des Quellbaums (dort, wo LIESMICH.md liegt):
#
#   sh build-unix.sh
#
# Umgebungsvariablen (optional):
#   PREFIX   Zielordner der Installation   (Vorgabe: ./dist/hatari-unix)
#   JOBS     parallele Bauprozesse         (Vorgabe: Anzahl CPUs)
#   BUILD    Bauordner                     (Vorgabe: ./build-unix)
#
# Ergebnis: $PREFIX/bin/hatari und $PREFIX/bin/prn2pdf
# Ablauf wie .github/workflows/build-linux.yml.
# ------------------------------------------------------------------
set -eu

TOP=$(cd "$(dirname "$0")" && pwd)
cd "$TOP"
PREFIX=${PREFIX:-"$TOP/dist/hatari-unix"}
BUILD=${BUILD:-"$TOP/build-unix"}
OS=$(uname -s)

say()  { printf '\n=== %s\n' "$*"; }
fail() { printf '\nFEHLER: %s\n' "$*" >&2; exit 1; }

[ -f "$TOP/src/includes/version.h" ] && [ -d "$TOP/src/pe" ] ||
	fail "Bitte im Hauptordner des Quellbaums starten (src/pe fehlt)."
VER=$(sed -n 's/^#define PROG_NAME "\(.*\)"/\1/p' "$TOP/src/includes/version.h")
say "$VER auf $OS bauen"

# --- Werkzeuge ------------------------------------------------------
command -v cmake >/dev/null 2>&1 || fail "cmake fehlt (OpenBSD: doas pkg_add cmake)"
CC=${CC:-cc}
command -v "$CC" >/dev/null 2>&1 || fail "C-Compiler '$CC' fehlt"

if [ -z "${JOBS:-}" ]; then
	JOBS=$(sysctl -n hw.ncpuonline 2>/dev/null || nproc 2>/dev/null ||
	       getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)
fi

# Pakete unter /usr/local (OpenBSD, FreeBSD) fuer cmake und Compiler sichtbar machen
EXTRA_CMAKE=""
case "$OS" in
OpenBSD|FreeBSD|NetBSD|DragonFly)
	EXTRA_CMAKE="-DCMAKE_PREFIX_PATH=/usr/local"
	export CFLAGS="${CFLAGS:-} -I/usr/local/include"
	export LDFLAGS="${LDFLAGS:-} -L/usr/local/lib"
	;;
esac

# --- Konfigurieren und bauen ----------------------------------------
say "1 - Konfigurieren (cmake)"
# shellcheck disable=SC2086
cmake -S "$TOP" -B "$BUILD" -DCMAKE_BUILD_TYPE=Release \
	-DCMAKE_INSTALL_PREFIX="$PREFIX" $EXTRA_CMAKE
say "2 - Bauen (make -j$JOBS)"
(cd "$BUILD" && make -j"$JOBS" 2>&1 | tee make.log)
[ -x "$BUILD/src/hatari" ] || fail "hatari wurde nicht gebaut, siehe $BUILD/make.log"

# --- prn2pdf --------------------------------------------------------
say "3 - prn2pdf bauen"
PRN2PDF="$BUILD/prn2pdf"
# shellcheck disable=SC2086
"$CC" -std=gnu99 -O2 -DPE_HAVE_ZLIB ${CFLAGS:-} \
	-I"$TOP/src/pe/include" -I"$TOP/src/pe/src" -I"$TOP/src/pe/src/drivers" \
	"$TOP"/src/pe/src/*.c "$TOP"/src/pe/src/drivers/*.c "$TOP"/src/pe/src/fonts/*.c \
	"$TOP/src/pe/tools/prn2pdf.c" ${LDFLAGS:-} -lz -lm -o "$PRN2PDF"

# --- Installieren ---------------------------------------------------
say "4 - Installieren nach $PREFIX"
cmake --install "$BUILD" --prefix "$PREFIX"
cp "$PRN2PDF" "$PREFIX/bin/"
cp "$TOP/gpl.txt" "$TOP/readme.txt" "$TOP/LIESMICH.md" "$PREFIX/"
rm -rf "$PREFIX/doku" "$PREFIX/Atari-Treiber"
cp -R "$TOP/doku" "$PREFIX/doku"
cp -R "$TOP/Atari-Treiber" "$PREFIX/Atari-Treiber"

say "Fertig: $PREFIX/bin/hatari ($("$PREFIX/bin/hatari" --version 2>/dev/null | head -1 || echo "$VER"))"
