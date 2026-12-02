#!/bin/sh
# Установка рабочего стола Feather OS из зеркала FreeBSD.
# Использование: doas sh scripts/install-desktop.sh [kde|light|xfce]
#   kde   — KDE Plasma 6 (по умолчанию)
#   light — LXQt: лёгкий, рассчитан примерно на 1 ГБ ОЗУ
#   xfce  — XFCE
#   simple — XFCE с крупным шрифтом, курсором и Firefox (для новичков)
# Имена пакетов проверьте: pkg search <имя>
set -eu

FLAVOR=${1:-kde}

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root (doas)." >&2
    exit 1
fi

case "$FLAVOR" in
    kde)   PKGS="kde6 sddm" ;;
    light) PKGS="lxqt sddm" ;;
    xfce)  PKGS="xfce sddm" ;;
    simple) PKGS="xfce firefox sddm" ;;
    *)     echo "Неизвестная версия: $FLAVOR (kde, light, xfce, simple)" >&2; exit 1 ;;
esac

echo ">> Ставлю $FLAVOR: $PKGS"
pkg install -y $PKGS

echo ">> Включаю SDDM и D-Bus"
sysrc sddm_enable=YES dbus_enable=YES

# Для simple: крупные шрифт и курсор у всех пользователей.
if [ "$FLAVOR" = simple ]; then
    install -m 0644 "$(dirname "$0")/../flavors/simple/Xresources" /usr/local/etc/X11/Xresources.feather 2>/dev/null || true
    echo "Крупный шрифт: подключите Xresources.feather в ~/.Xresources (см. README)."
fi

mkdir -p /var/db
echo "$FLAVOR" > /var/db/feather-flavor
echo ">> Готово: $FLAVOR"
