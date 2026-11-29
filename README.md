# Homebrew tap для Mikra

[Mikra](https://github.com/RUdolf1517/Mikra) озвучивает введённый текст через виртуальный микрофон. Формула устанавливает готовый бинарник для macOS 15 и новее на Apple Silicon и словари русского и английского языков; иврит и другие языки ставятся отдельно.

```sh
brew tap RUdolf1517/mikra
brew trust --formula RUdolf1517/mikra/mikra
brew install RUdolf1517/mikra/mikra
```

Команда `brew trust` нужна в версиях Homebrew с проверкой доверия к сторонним формулам. Она добавляет доверие только к формуле Mikra.

Для виртуального микрофона установите BlackHole 2ch и загрузите голоса по умолчанию (Yuri и Daniel):

```sh
brew install --cask blackhole-2ch
mikra voices install
mikra check
mikra
```

Выберите **BlackHole 2ch** как микрофон в приложении связи. `Ctrl+Option+Space` открывает окно Mikra, `Cmd+,` (или `mikra settings`) — настройки в редакторе, `F3` — прослушивание виртуального микрофона.

При первом открытии настроек Mikra создаёт `~/.config/mikra/config.conf` из шаблона `$(brew --prefix mikra)/share/mikra/config.conf.example`. В нём же задаются готовые фразы `phrase.*` и триггеры `trigger.*`. Mikra подхватит пользовательские словари из `~/.local/share/mikra`, если этот каталог создан.

Дополнительные словари ставятся командой `mikra languages`. Для иврита:

```sh
mikra languages install he
mikra voices install Carmit
```

Префикс `>ru`, `>en`, `>he` (а также `>de`, `>es`, `>fr`) в начале строки выбирает язык и голос, сам префикс не произносится. Сетевой перевод выключен по умолчанию: согласие включается командой `mikra translate enable`, состояние показывает `mikra translate`. Синтезированная речь кэшируется в `$XDG_CACHE_HOME/mikra` (по умолчанию `~/.cache/mikra`), управление — `mikra cache`. Команда `mikra typing enable` включает тихий сигнал в виртуальном микрофоне во время набора, чтобы собеседники видели, что вы печатаете; `mikra typing test` проигрывает его, `mikra typing disable` выключает (в `config.conf` — `typing_sound` и `typing_interval_secs`). Поддерживаются `XDG_CONFIG_HOME`, `XDG_DATA_HOME` и `XDG_CACHE_HOME`.

Инструкции для Fedora x86_64 и подробная настройка Mikra находятся в [основном репозитории](https://github.com/RUdolf1517/Mikra#install).
