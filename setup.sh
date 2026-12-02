#!/bin/sh
# Feather OS: установка одной командой.
#
#   doas sh setup.sh
#   doas startwarm
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Нужны права администратора: doas sh setup.sh"
    exit 1
fi

HERE=$(cd "$(dirname "$0")" && pwd)
sh "$HERE/scripts/install-firstboot.sh"

echo ""
echo "Теперь запустите: doas startwarm"
echo "Или перезагрузитесь: при первом входе с сетью настройка запустится сама."
