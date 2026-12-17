# Hyprland dotfiles

Моя конфигурация Wayland-окружения: Hyprland (конфиг на Lua), Waybar, Kitty, Fuzzel, экран блокировки, смена обоев и курсора по времени суток.

## Что внутри

| Компонент | Файлы | Что делает |
|---|---|---|
| Hyprland | `hyprland.lua` | Композитор: layout `scrolling`, 5 рабочих столов, блюр и прозрачность, бинды |
| Waybar | `config.jsonc`, `style.css`, `colors.css` | Верхняя панель с цветными «плашками» по категориям |
| Kitty | `kitty.conf`, `current-theme.conf` | Терминал с темой 1984 Dark, прозрачностью и фоновой картинкой |
| Fuzzel | `fuzzel.ini` | Запуск приложений (`SUPER + Space`) |
| Hypridle | `hypridle.conf` | Блокировка через 30 минут, выключение экрана через 33 |
| Hyprlock | `hyprlock.conf` | Экран блокировки: gif-фон, время, дата, поле пароля |
| Hyprsunset | `hyprsunset.conf` | Ночной режим: 6000K днём, 4500K с 21:00 |
| Скрипты | `wallpapper.sh`, `workspace5.sh`, `cycle-ws.sh` | Обои/курсор по времени, автозапуск программ, переключение столов |

## Особенности

- **Монитор:** `HDMI-A-1`, 1920x1080 @ 100 Гц, VRR включён.
- **Внешний вид:** без рамок, отступы 2 px, скругление 10, прозрачность окон 0.85 / 0.66, блюр.
- **Раскладка:** `us,ru`, переключение `Alt + Shift`.
- **Рабочие столы:** 1-5 в Waybar, на 5-м столе layout `dwindle`. При старте на нём запускаются Neovim, терминал и Firefox.
- **День/ночь:** с 07:00 до 21:00 дневные обои и курсор `Bibata-Modern-Ice`, в остальное время ночные и `Bibata-Modern-Classic`.
- **Палитра Waybar** (`colors.css`): тёплая тёмная, фон `#16161D`, текст `#DCD7BA`. Акценты: рабочие столы синий, часы золотой, звук бирюзовый, раскладка фиолетовый, железо зелёный.
- **Waybar:** слева рабочие столы и название окна, по центру часы, справа приватность, раскладка, звук, CPU/RAM/диск.

## Основные бинды

`SUPER` = главный модификатор.

| Клавиши | Действие |
|---|---|
| `SUPER + Return` | Терминал (kitty) |
| `SUPER + Space` | Меню приложений (fuzzel) |
| `SUPER + E` / `F` / `T` / `O` | Dolphin / Firefox / Telegram / OBS |
| `SUPER + V` | Neovim в терминале |
| `SUPER + F1` | Открыть `hyprland.lua` в nano |
| `SUPER + Q` | Закрыть окно |
| `SUPER + M` | Выход из сессии |
| `SUPER + Shift + F` | Полный экран |
| `SUPER + стрелки` | Фокус между окнами |
| `SUPER + J` / `P` | Ширина колонки / promote (scrolling layout) |
| `SUPER + Tab` / `Shift + Tab` | Следующий / предыдущий стол (1-5 по кругу) |
| `SUPER + 1-0` | Перейти на стол |
| `SUPER + Shift + 1-0` | Переместить окно на стол |
| `SUPER + S` / `Shift + S` | Показать special-стол `magic` / отправить окно в него |
| `SUPER + ЛКМ` / `ПКМ` | Перетаскивание / изменение размера окна |
| Мультимедиа-клавиши | Управление плеером через `playerctl` |

## Зависимости

- `hyprland`, `waybar`, `kitty`, `fuzzel`, `hypridle`, `hyprlock`, `hyprsunset`, `awww`
- `playerctl`, `wireplumber` (`wpctl`), `pavucontrol`
- `dolphin`, `firefox`, `telegram`, `obs`, `neovim`
- Шрифты и темы: JetBrains Mono Nerd Font, Papirus, Bibata Cursor
- Необязательно: `hyprshutdown` (корректное завершение сессии)

## Установка

Пути ниже стандартные, при необходимости поправь под себя. Скрипты и конфиги, на которые ссылается `hyprland.lua`, лежат в `~/.config/hypr`.

```bash
cp hyprland.lua hypridle.conf hyprlock.conf hyprsunset.conf ~/.config/hypr/
cp wallpapper.sh workspace5.sh cycle-ws.sh ~/.config/hypr/
chmod +x ~/.config/hypr/*.sh

mkdir -p ~/.config/waybar ~/.config/kitty ~/.config/fuzzel
cp config.jsonc style.css colors.css ~/.config/waybar/
cp kitty.conf current-theme.conf ~/.config/kitty/
cp fuzzel.ini ~/.config/fuzzel/
```

Для обоев и фона терминала нужны файлы в `~/mysys/`: `totoro-day.gif`, `totoro-night.gif`, `lock-screen.gif`.