#!/bin/sh
# Кладёт файлы Feather OS в систему и включает первичную настройку.
# Запускать один раз от root в установленной системе (из папки проекта).
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root (doas)." >&2
    exit 1
fi

HERE=$(cd "$(dirname "$0")/.." && pwd)
SHARE=/usr/local/share/feather-os

mkdir -p "$SHARE"
cp -R "$HERE/scripts" "$HERE/etc" "$HERE/fastfetch" "$SHARE/"
install -m 0555 "$HERE/etc/rc.d/feather_firstboot" /usr/local/etc/rc.d/feather_firstboot
sysrc feather_firstboot_enable=YES
echo "Готово. При следующей загрузке с сетью система настроится сама."
