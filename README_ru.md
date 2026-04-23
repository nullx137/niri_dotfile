# Niri Dotfiles

Персональные конфигурационные файлы для оконного композитора Niri

## Rice

![rice](./rice.png)

## Компоненты

- **niri/** - Конфигурация оконного менеджера Niri
- **waybar/** - Конфигурация статус-бара
- **foot/** - Конфигурация эмулятора терминала
- **fuzzel/** - Конфигурация лаунчера приложений
- **fastfetch/** - Конфигурация инструмента информации о системе

## Установка

Запустите скрипт установки:

```bash
./installer.sh
```

Ручная установка:

```bash
mkdir -p ~/.config/niri
cp niri/config.kdl ~/.config/niri/config.kdl
cp niri/space.png ~/.config/niri/space.png

mkdir -p ~/.config/waybar
cp waybar/config ~/.config/waybar/config
cp waybar/style.css ~/.config/waybar/style.css

mkdir -p ~/.config/foot
cp foot/foot.ini ~/.config/foot/foot.ini

mkdir -p ~/.config/fuzzel
cp fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini

mkdir -p ~/.config/fastfetch
cp fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

## Горячие клавиши

| Сочетание | Действие |
|-----------|----------|
| `Mod+RETURN` / `Mod+T` | Открыть терминал |
| `Mod+D` | Открыть лаунчер приложений |
| `Mod+O` | Переключить обзор |
| `Mod+Q` | Закрыть окно |
| `Mod+H/J/K/L` | Навигация по окнам |
| `Mod+Ctrl+H/J/K/L` | Перемещение окон |
| `Mod+[1-9]` | Переключение рабочего пространства |
| `Mod+F` | Максимизировать колонку |
| `Mod+Shift+F` | Полноэкранный режим |
| `Print` | Скриншот |
| `Mod+Shift+E` | Выйти из Niri |

Дополнительные клавиши управления медиа и яркостью/громкостью через F-клавиши.

Требуется: niri, waybar, foot, fuzzel, brightnessctl, playerctl, swaylock