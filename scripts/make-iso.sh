#!/bin/sh
# Сборка установочного ISO/DVD Feather OS средствами release-системы FreeBSD.
# Запускать на FreeBSD от root, после scripts/build.sh.
#
# Результат: /usr/obj/usr/src/amd64.amd64/release/ (файлы *.iso)

set -eu

SRC=${SRC:-/usr/src}
KERNCONF=FEATHER
HERE=$(cd "$(dirname "$0")/.." && pwd)
JOBS=${JOBS:-$(sysctl -n hw.ncpu)}

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root." >&2
    exit 1
fi

if [ ! -d "$SRC/release" ]; then
    echo "Нет $SRC/release. Проверьте исходники FreeBSD." >&2
    exit 1
fi

if [ ! -f "$SRC/sys/amd64/conf/$KERNCONF" ]; then
    cp "$HERE/kernel/FEATHER" "$SRC/sys/amd64/conf/$KERNCONF"
fi

echo ">> Сборка release (KERNCONF=$KERNCONF, -j$JOBS)"
cd "$SRC/release"
make -j"$JOBS" release KERNCONF="$KERNCONF" TARGET=amd64 TARGET_ARCH=amd64

echo ">> Готово. Образы:"
find /usr/obj -name '*.iso' -path '*release*' 2>/dev/null || true
