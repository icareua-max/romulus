# Romulus

## Herdr на любом «обычном» компьютере — без сборки, без интернета, без лишних шагов

Официальный установщик Herdr говорит Intel Mac: *«not supported, build from source»*. Официальный Windows-установщик требует интернет и свежую версию системы. **Romulus** — это готовые офлайн-пакеты, в которых уже всё собрано, проверено и упаковано: скачал, распаковал, запустил установщик — и работаешь.

🌐 **Сайт проекта:** https://icareua-max.github.io/romulus/
📦 **Скачивание:** https://github.com/icareua-max/romulus/releases/latest

---

## Готовые продукты Romulus

| Продукт | Платформа | Файл | Состав |
|---|---|---|---|
| **Romulus для macOS Intel** | macOS 10.15+, x86_64 | `Herdr-Intel-offline-installer.dmg` / `.tar.gz` | Herdr.app 0.1.18 + Herdr TUI 0.9.5 + herdr-core 0.1.22 |
| **Romulus для Windows** | Windows 11 / 10 (1803+), x86_64 | `Romulus-Windows-x86_64-offline-installer.zip` | Herdr App 0.1.18 + Herdr TUI 0.9.5 + herdr-core 0.1.22 + `install.ps1` / `install.cmd` |

Внутри каждого пакета — полноценный «зверинец» агентов: графический клиент, терминальный клиент и фоновый движок, в котором терминалы продолжают жить после закрытия окна.

---

## Почему Romulus — это удобно

- **Один файл вместо дня сборки.** Никаких Rust, Zig, Xcode Command Line Tools, Homebrew и двадцати зависимостей.
- **Работает офлайн.** Можно установить Herdr на Маке или ПК без интернета — например, в цехе, в офисе без Wi‑Fi или на удалённом хосте.
- **Нативные бинарники.** На Intel Mac — настоящий `x86_64`, не Rosetta. На Windows — нативный `AMD64`.
- **Без прав администратора.** Установщик пишет только в домашнюю папку пользователя.
- **Всё сразу.** GUI для красивой работы, TUI для работы в терминале, `hc` для автоматизации агентов — в одном архиве.
- **Агенты не исчезают.** Закрыл окно — терминалы и агенты продолжают работать в ядре; открыл заново — всё на месте.
- **Проверено на реальной машине.** macOS-сборка установлена и запущена на MacBook Pro с Intel, Windows-пакет собран из официальных релизов Herdr с сохранением лицензий и уведомлений.

---

## Установка: macOS Intel

Скачай `Herdr-Intel-offline-installer.dmg` (или `.tar.gz`), открой архив и в папке с файлами выполни:

```sh
sh ./install.sh
```

Установщик поставит `Herdr.app` в `~/Applications`, положит `herdr-app`, `herdr`, `hc` в `~/.local/bin` и добавит эту папку в PATH.

Если macOS ругается на «неизвестного разработчика» после переноса через интернет:

```sh
xattr -dr com.apple.quarantine ~/Applications/Herdr.app
```

> GUI собран из исходников и подписан ad-hoc — поэтому обновляется вручную, зато работает на Intel без Rosetta.

---

## Установка: Windows 11 и Windows 10

Скачай `Romulus-Windows-x86_64-offline-installer.zip`, распакуй **в любую папку** и:

- дважды щёлкни `install.cmd`, **или**
- открой PowerShell в этой папке и выполни:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1
```

Установщик:

- ставит Herdr App в `%LOCALAPPDATA%\Programs\herdr-app`;
- ставит Herdr TUI (вместе с `conpty/`) в `%LOCALAPPDATA%\Programs\herdr`;
- ставит herdr-core в `%LOCALAPPDATA%\Programs\herdr-core`;
- добавляет все три папки в PATH пользователя;
- создаёт ярлыки **Herdr** и **Herdr TUI** в меню «Пуск».

Права администратора не нужны. Перезапусти терминал, чтобы подхватить PATH. Запуск: `herdr-app`, `herdr`, `herdr-core` / `hc` или ярлык в «Пуске».

### Windows 8 / 8.1 — честно

Установщик скопирует файлы и выведет предупреждение. Сами программы Herdr официально требуют **Windows 10 1803+** (современные API и ConPTY), поэтому на Windows 8/8.1 GUI и TUI **могут не запуститься**. Мы не обещаем чуда: для Windows 8 это «попробовать на свой страх и риск», а не гарантированная поддержка. Windows 11 и Windows 10 — полностью рабочие платформы.

---

## Что можно делать после установки

```sh
herdr-app status          # состояние открытого окна Herdr
herdr                     # терминальный интерфейс
hc run --bg claude        # запустить агента в фоновом терминале
hc ls                     # список живых терминалов
hc read t1                # прочитать экран терминала
hc send t1 "продолжай"    # дать задание агенту
```

Herdr работает с Claude Code, Codex, opencode и другими CLI-агентами: он не заменяет их, а даёт им терминалы, которые не умирают при закрытии окна.

---

## Обновление

Оба пакета — офлайн-сборки и **не обновляются сами**. Чтобы обновить, скачай свежий релиз Romulus и запусти установщик повторно: он аккуратно заменит установленную версию.

Для пересборки GUI из исходников:

```sh
git clone --recurse-submodules https://github.com/herdrdev/herdr-app.git
cd herdr-app
# Rust 1.95.0, Zig 0.16.0, Xcode Command Line Tools
cargo build --locked --release
bash scripts/install-macos
```

---

## Лицензия и происхождение

Компоненты Herdr — открытые проекты [herdrdev/herdr-app](https://github.com/herdrdev/herdr-app) и [herdrdev/herdr](https://github.com/herdrdev/herdr), лицензия **Apache 2.0**. Romulus содержит только готовые артефакты, скрипты установки и описание; код upstream не изменён. Сторонние уведомления (включая лицензии ConPTY) лежат внутри каждого пакета.
