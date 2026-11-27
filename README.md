# Homebrew tap для Mikra

[Mikra](https://github.com/RUdolf1517/Mikra) озвучивает введённый текст через виртуальный микрофон. Формула устанавливает готовый бинарник для macOS 15 и новее на Apple Silicon и словари русского и английского языков.

```sh
brew tap RUdolf1517/mikra
brew trust --formula RUdolf1517/mikra/mikra
brew install RUdolf1517/mikra/mikra
```

Команда `brew trust` нужна в версиях Homebrew с проверкой доверия к сторонним формулам. Она добавляет доверие только к формуле Mikra.

Для виртуального микрофона установите BlackHole 2ch:

```sh
brew install --cask blackhole-2ch
mikra check
mikra
```

Выберите **BlackHole 2ch** как микрофон в приложении связи. `Ctrl+Option+Space` открывает окно Mikra, `F2` — настройки, `F3` — прослушивание виртуального микрофона.

Пример конфига находится в `$(brew --prefix mikra)/share/mikra/config.conf.example`. Чтобы изменить настройки, скопируйте его в `~/.config/mikra/config.conf`. Mikra подхватит пользовательские словари из `~/.local/share/mikra`, если этот каталог создан. Поддерживаются `XDG_CONFIG_HOME` и `XDG_DATA_HOME`.

Инструкции по сборке для Fedora и настройке Mikra находятся в [основном репозитории](https://github.com/RUdolf1517/Mikra#install).
