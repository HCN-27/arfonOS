# arfonOS
Мобильная Linux-среда на базе Arch Linux ARM (PRoot/Termux) в стиле Frutiger Aero.

## Компоненты:
- **DE:** LXQt + Openbox
- **App Drawer:** Rofi (тема `aero.rasi`)
- **Compositor:** Picom (xrender: тени, размытие, скругления)
- **Разрешение:** 720x1600 (Portrait)

## Установка конфигов
```sh
cd packages/arfonos-config
makepkg -si
```
Пакет ставит:
- темы rofi в `/usr/share/rofi/themes/` (`arfonos-aero`, `arfonos-drawer`);
- системные конфиги picom, панели LXQt и автозапуска в `/usr/share/arfonos/xdg/`;
- `/etc/profile.d/arfonos.sh`, который добавляет этот каталог в `XDG_CONFIG_DIRS`.

Пользовательские файлы в `~/.config` по-прежнему имеют приоритет.
После установки перезайдите в сессию (или выполните `. /etc/profile.d/arfonos.sh`).

Запуск меню приложений:
```sh
rofi -show drun -theme arfonos-aero
```

## Структура
Скрипты находятся в папке `scripts/`. Конфиги в `configs/`.
