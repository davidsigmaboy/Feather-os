#!/bin/sh
# Установка KDE Plasma и SDDM из зеркала FreeBSD (pkg.freebsd.org).
# Запускать уже в установленной системе, с интернетом, от root (doas).
#
# Имена пакетов проверьте перед запуском: pkg search kde
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root (doas)." >&2
    exit 1
fi

echo ">> Обновляю каталог пакетов"
pkg update -f

echo ">> Ставлю KDE Plasma и SDDM"
pkg install -y kde6 sddm

echo ">> Включаю SDDM и D-Bus"
sysrc sddm_enable=YES dbus_enable=YES

echo ">> Готово. Перезагрузите систему: в SDDM выберите сессию Plasma."
