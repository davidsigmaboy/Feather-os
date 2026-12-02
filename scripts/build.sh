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
OUT="$SRC/sys/amd64/conf/$KERNCONF"

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root." >&2
    exit 1
fi

if [ ! -d "$SRC/sys" ]; then
    echo "Не найдены исходники FreeBSD в $SRC" >&2
    exit 1
fi

echo ">> Готовлю конфиг ядра $KERNCONF (пропускаю опции, которых нет в этой версии)"
: > "$OUT"
while IFS= read -r line; do
    case "$line" in
        "options "*)
            opt=$(echo "$line" | awk '{print $2}')
            if grep -q "^$opt[[:space:]]" "$SRC/sys/conf/options" 2>/dev/null; then
                echo "$line" >> "$OUT"
            else
                echo "!! опция $opt не найдена в $SRC/sys/conf/options, пропущена" >&2
            fi
            ;;
        *)
            echo "$line" >> "$OUT"
            ;;
    esac
done < "$HERE/kernel/FEATHER"

cd "$SRC"

echo ">> buildworld (-j$JOBS)"
make -j"$JOBS" buildworld

echo ">> buildkernel KERNCONF=$KERNCONF"
make -j"$JOBS" buildkernel KERNCONF="$KERNCONF"

echo ">> Готово. Установка: make installkernel KERNCONF=$KERNCONF && make installworld"
