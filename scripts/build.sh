#!/bin/sh
# Сборка мира и ядра Feather OS. Запускать на FreeBSD от root.
#
# Переменные окружения:
#   SRC=/usr/src        путь к исходникам FreeBSD
#   JOBS=$(nproc)       число параллельных задач

set -eu

SRC=${SRC:-/usr/src}
KERNCONF=FEATHER
HERE=$(cd "$(dirname "$0")/.." && pwd)
JOBS=${JOBS:-$(sysctl -n hw.ncpu)}

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root." >&2
    exit 1
fi

if [ ! -d "$SRC/sys" ]; then
    echo "Не найдены исходники FreeBSD в $SRC (git clone https://git.freebsd.org/src.git)" >&2
    exit 1
fi

echo ">> Копирую конфиг ядра $KERNCONF"
cp "$HERE/kernel/FEATHER" "$SRC/sys/amd64/conf/$KERNCONF"

cd "$SRC"

echo ">> buildworld (-j$JOBS)"
make -j"$JOBS" buildworld

echo ">> buildkernel KERNCONF=$KERNCONF"
make -j"$JOBS" buildkernel KERNCONF="$KERNCONF"

echo ">> Готово. Установка: make installkernel KERNCONF=$KERNCONF && make installworld"
