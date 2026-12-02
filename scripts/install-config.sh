#!/bin/sh
# Установка конфигов Feather OS. Запускать на FreeBSD от root.
# Использование: scripts/install-config.sh имя_пользователя

set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Запустите от root." >&2
    exit 1
fi

USER_NAME=${1:?"укажите имя пользователя"}
HERE=$(cd "$(dirname "$0")/.." && pwd)
USER_HOME=$(getent passwd "$USER_NAME" 2>/dev/null | cut -d: -f6 || true)
[ -n "$USER_HOME" ] || USER_HOME=$(pw usershow -n "$USER_NAME" | cut -d: -f9)

echo ">> doas"
install -m 0600 -o root -g wheel "$HERE/etc/doas.conf" /usr/local/etc/doas.conf

echo ">> Группа wheel: добавляю $USER_NAME"
pw groupmod wheel -m "$USER_NAME"

echo ">> rc.conf и sysctl.conf (добавляю в конец, если ещё нет)"
grep -q 'Feather OS' /etc/rc.conf 2>/dev/null || cat "$HERE/etc/rc.conf.snippet" >> /etc/rc.conf
grep -q 'compat.linux.osrelease' /etc/sysctl.conf 2>/dev/null || cat "$HERE/etc/sysctl.conf.snippet" >> /etc/sysctl.conf

echo ">> motd (баннер при входе)"
install -m 0644 -o root -g wheel "$HERE/etc/motd" /etc/motd

echo ">> os-release"
install -m 0644 -o root -g wheel "$HERE/etc/os-release" /etc/os-release

echo ">> fastfetch для $USER_NAME"
FF_DIR="$USER_HOME/.config/fastfetch"
mkdir -p "$FF_DIR"
install -m 0644 "$HERE/fastfetch/config.jsonc" "$FF_DIR/config.jsonc"
install -m 0644 "$HERE/fastfetch/feather.txt" "$FF_DIR/feather.txt"
chown -R "$USER_NAME" "$FF_DIR"

echo ">> Готово."
