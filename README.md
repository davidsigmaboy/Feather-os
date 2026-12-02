# Feather OS

Удобная система на FreeBSD с KDE Plasma. Всё настраивается одной командой.

## Установка

1. Поставьте FreeBSD 14.2 (или Feather OS, когда образ будет готов).
2. Войдите под своим пользователем и подключитесь к интернету.
3. Запустите:

   ```
   doas sh setup.sh
   doas startwarm
   ```

4. Перезагрузитесь: `reboot`.

`startwarm` сам определит железо и поставит всё нужное:
- KDE Plasma и экран входа SDDM;
- `doas` вместо `sudo` (группа `wheel`);
- `fastfetch` с пером;
- драйверы NVIDIA (`nvidia-driver`) и Intel/AMD GPU (`drm-kmod`), если такие карты найдены.

Если интернета нет, `startwarm` подождёт и попробует снова при следующей загрузке.

## Версии

| Версия | Команда | Рабочий стол | Для какого железа |
|---|---|---|---|
| Feather OS (по умолчанию) | `doas startwarm` | KDE Plasma 6 | обычный ПК и ноутбук |
| Feather Light | `doas startwarm light` | LXQt | слабые машины, около 1 ГБ ОЗУ (цель, не измерено) |
| XFeather | `doas startwarm xfce` | XFCE | середина между KDE и Light |
| Feather Simple | `doas startwarm simple` | XFCE, крупный шрифт и курсор, Firefox | для новичков и пожилых пользователей |

Версия ядра у всех одна: FreeBSD с Linux ABI.

## Что уже есть в FreeBSD без установки

- USB: xhci, ehci, uhci, umass.
- Сеть: Intel (em, igb, ix, ixl) и Realtek (re).

## Что не работает автоматически

- **Intel Wi-Fi.** `startwarm` его находит, но драйвер пока не ставит. Нужна ручная настройка.
- **Snapdragon/Qualcomm Wi-Fi.** Во FreeBSD нет драйвера, Wi-Fi может не работать.

## Если что-то пошло не так

- Повторить настройку: `doas startwarm`.
- Посмотреть ошибки: `grep feather /var/log/messages`.

## Честно о ограничениях

- Linux-приложения работают не все. Графика и звук могут требовать настройки.
- Пакеты Arch и Fedora собраны под glibc и systemd, часть из них не заработает.
- Драйверы NVIDIA не вшиты в ядро, а ставятся пакетом при первом запуске `startwarm`.
