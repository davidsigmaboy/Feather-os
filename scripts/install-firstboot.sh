#!/bin/sh
# Кладёт файлы Feather OS в систему и включает автозапуск startwarm при первой загрузке.
# Запускать один раз от root из папки проекта.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root (doas)." >&2
    exit 1
fi

HERE=$(cd "$(dirname "$0")/.." && pwd)
SHARE=/usr/local/share/feather-os

mkdir -p "$SHARE"
cp -R "$HERE/scripts" "$HERE/etc" "$HERE/fastfetch" "$SHARE/"
chmod 0755 "$SHARE/scripts/startwarm"
install -m 0755 "$SHARE/scripts/startwarm" /usr/local/bin/startwarm
install -m 0555 "$HERE/etc/rc.d/feather_firstboot" /usr/local/etc/rc.d/feather_firstboot
sysrc feather_firstboot_enable=YES
echo "Команда startwarm установлена. Запустите её: doas startwarm"
