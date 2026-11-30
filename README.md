# Romulus

**Herdr для Intel Mac — собрано, упаковано и готово к установке.**

Официальный установщик Herdr отказывается работать на Intel (`Intel Macs aren't supported; build from source`), а готовые сборки `Herdr.app` выпускаются только под Apple Silicon. Romulus — это готовая офлайн-сборка для **macOS x86_64**, которую можно перенести на другой такой же Мак и установить без сборки.

🌐 **Страница проекта:** https://icareua-max.github.io/romulus/

## Что входит

| Компонент | Версия | Что это |
|---|---|---|
| `Herdr.app` | 0.1.18 | Графическое приложение, собрано из исходников `herdrdev/herdr-app` |
| `herdr` (TUI) | 0.9.5 | Терминальный клиент Herdr |
| `herdr-core` / `hc` | 0.1.22 | Фоновый движок, в котором живут терминалы и агенты |

Все бинарники нативные **x86_64** (не Rosetta).

## Скачать

Смотри [последний релиз](https://github.com/icareua-max/romulus/releases/latest):

- `Herdr-Intel-offline-installer.dmg` — образ для переноса на другой Мак
- `Herdr-Intel-offline-installer.tar.gz` — архив для `scp`/флешки

## Установка

```sh
# распакуй архив (или открой DMG), затем в папке с файлами:
sh ./install.sh
```

Установщик:

- ставит `Herdr.app` в `~/Applications/Herdr.app`;
- переподписывает приложение ad-hoc и регистрирует в LaunchServices;
- кладёт `herdr`, `hc`, `herdr-core` и `herdr-app` в `~/.local/bin`;
- добавляет `~/.local/bin` в PATH;
- сохраняет уже установленный `herdr-core`, если он есть.

Если macOS блокирует приложение после переноса через интернет:

```sh
xattr -dr com.apple.quarantine ~/Applications/Herdr.app
```

## Как пользоваться

- `Herdr` в Launchpad / `~/Applications/Herdr.app` — графическое приложение.
- `herdr-app` — CLI-управление окном (`herdr-app status`, `herdr-app ls`).
- `herdr` — терминальный интерфейс.
- `hc` — ядро: `hc run`, `hc ls`, `hc attach`, `hc send`, `hc read`.

## Обновление GUI

GUI собран из исходников и **не обновляется сам**. Чтобы обновить:

```sh
git clone --recurse-submodules https://github.com/herdrdev/herdr-app.git
cd herdr-app
# Rust 1.95.0, Zig 0.16.0, Xcode Command Line Tools
cargo build --locked --release
bash scripts/install-macos
```

## Происхождение и лицензия

Компоненты Herdr — открытый проект [herdrdev/herdr-app](https://github.com/herdrdev/herdr-app) и [herdrdev/herdr](https://github.com/herdrdev/herdr), лицензия **Apache-2.0**. Romulus содержит только сборочные артефакты и скрипт установки; исходный код upstream не изменён.
