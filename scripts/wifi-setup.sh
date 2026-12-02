#!/bin/sh
# Настройка Wi-Fi: спрашивает сеть и пароль, сохраняет подключение.
# Запускать от root: doas sh scripts/wifi-setup.sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "Нужны права администратора: doas sh scripts/wifi-setup.sh"
    exit 1
fi

IFACE=$(ifconfig -l | tr ' ' '\n' | grep -E '^(iwx|iwm|ath|iwn|rtw)[0-9]+$' | head -1 || true)
if [ -z "$IFACE" ]; then
    echo "Wi-Fi адаптер не найден. Проверьте драйвер: kldstat"
    exit 1
fi
echo "Нашёл Wi-Fi адаптер: $IFACE"

printf "Название сети (SSID): "
read -r SSID
printf "Пароль: "
stty -echo; read -r PASS; stty echo; echo ""

umask 077
wpa_passphrase "$SSID" "$PASS" > /etc/wpa_supplicant.conf

sysrc wlans_"$IFACE"="wlan0"
sysrc ifconfig_wlan0="WPA DHCP"
sysrc wpa_supplicant_conf=/etc/wpa_supplicant.conf
sysrc wpa_supplicant_enable=YES

service netif restart wlan0 >/dev/null 2>&1 || true
echo "Готово. Проверка связи через несколько секунд:"
sleep 8
ping -c 2 -t 10 1.1.1.1 >/dev/null 2>&1 && echo "Интернет есть." || echo "Связи пока нет. Проверьте пароль и повторите."
