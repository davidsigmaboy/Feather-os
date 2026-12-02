#!/bin/sh
# Feather OS: установка одной командой.
#
#   doas sh setup.sh
#
# Ставит всё, что нужно, и сама настраивает систему при следующей загрузке.
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Нужны права администратора. Запустите так:"
    echo "  doas sh setup.sh"
    exit 1
fi

HERE=$(cd "$(dirname "$0")" && pwd)
sh "$HERE/scripts/install-firstboot.sh"

echo ""
echo "Почти готово. Перезагрузите систему:"
echo "  reboot"
echo "При первом входе с интернетом Feather OS сама поставит KDE Plasma."
echo "Это может занять 20–60 минут, зависит от скорости сети."
