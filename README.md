# Feather OS 0.1

Экспериментальная сборка на базе FreeBSD с KDE Plasma.

## Состав

| Компонент | Что сделано | Файл |
|---|---|---|
| Ядро | Конфиг `FEATHER`: GENERIC + Linux ABI (`COMPAT_LINUX`) и LinuxKPI вшиты в ядро | `kernel/FEATHER` |
| Сборка | Скрипт buildworld + buildkernel | `scripts/build.sh` |
| Привилегии | `doas` вместо `sudo`, группа `sys` | `etc/doas.conf` |
| Пакеты | Обёртка `feather-pkg`: нативный pkg, Arch (pacman), Fedora (dnf) через chroot | `pkgs/feather-pkg` |
| Fastfetch | Конфиг и логотип-перо | `fastfetch/` |
| Система | rc.conf, sysctl, os-release | `etc/` |

## Порядок действий (на FreeBSD, от root)

1. Исходники: `git clone https://git.freebsd.org/src.git /usr/src`
2. Сборка: `scripts/build.sh`
3. Установка ядра и мира: `make installkernel KERNCONF=FEATHER && make installworld` (в `/usr/src`), затем `mergemaster` или `etcupdate`, и перезагрузка
4. Конфиги: `scripts/install-config.sh имя_пользователя`
5. KDE: `pkg install kde6 sddm`
6. ISO-образ: `scripts/make-iso.sh` (сборка через `make release` в `/usr/src/release`).
7. Для Arch и Fedora: положить rootfs в `/compat/arch` и `/compat/fedora`, смонтировать `/proc` и `/dev` внутрь chroot.

## Ограничения (честно)

- **Linux-приложения.** Linuxulator запускает большинство программ, но не все. Графика и аудио требуют отдельной настройки. Программы, зависящие от systemd, не заработают.
- **Пакеты Arch и Fedora.** Они собраны под glibc и systemd. В chroot работают в основном консольные программы и простые GUI. Совместимость со всеми пакетами не гарантирована.
- **Драйверы.** Всё, что есть в FreeBSD, будет работать. Драйверы без открытой поддержки (часть Wi-Fi и GPU) останутся нерабочими. Для GPU AMD и Intel нужен `drm-kmod`.
- **doas и sudo.** doas проще sudo: нет плагинов и части возможностей. Для ежедневных задач этого хватает.
- **Группа `sys`.** В FreeBSD `sys` — системная группа с правами на некоторые устройства. Если это нежелательно, замените `:sys` на `:wheel` в `etc/doas.conf`.
- **Сборка не проверялась.** Файлы написаны, но не запускались на реальной FreeBSD. Перед использованием проверьте сборку на виртуальной машине.
