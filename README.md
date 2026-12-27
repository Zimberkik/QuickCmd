# Quick Command 1.0.0

Клиентский Fabric-мод для Minecraft **1.21.11**: по нажатию клавиши отправляет заданную команду напрямую серверу.

## Что делает

- Клавиша по умолчанию — **G** (меняется в Настройки → Управление → Quick Command).
- Отправляет команду из константы `COMMAND` в `QuickCmdClient.java` через `sendChatCommand`, то есть как обычную команду в чате (слэш не нужен, но если поставишь — код его уберёт).
- Работает только когда игрок в мире и есть соединение с сервером.
- Для одиночного мира с включёнными читами (или для сервера, где у тебя есть права на эту команду).

## Где менять команду

`src\main\java\com\zim\quickcmd\QuickCmdClient.java`

```java
private static final String COMMAND = "say привет";
```

Примеры: `give @s minecraft:diamond 64`, `time set day`, `tp @s ~ ~10 ~`.

## Сборка

```powershell
cd "C:\ERA 3.6\QuickCmd"
$env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-21.0.12.101-hotspot"
.\tools\gradle-8.11.1\bin\gradle.bat build --no-daemon --console=plain
```

Готовый мод: `build\libs\quickcmd-1.0.0.jar` (рядом `-sources.jar`).
Jar уже ремапнут Loom'ом в intermediary — кидать в `mods` можно как есть.

Требования сборки:

- **Gradle 8.11+** (Loom 1.9-SNAPSHOT не заводится на 8.5 — лежит в `tools\gradle-8.11.1`).
- **JDK 21** (`--release 21`).
- Первая сборка тянет fabric-loom и fabric-api из сети, дальше — из кэша.

## Установка

Кинуть `quickcmd-1.0.0.jar` в `mods` нужного инстанса (Fabric 1.21.11 + Fabric API).

## Структура

```
QuickCmd\
  build.gradle, settings.gradle, gradle.properties
  src\main\java\com\zim\quickcmd\QuickCmdClient.java
  src\main\resources\fabric.mod.json
  src\main\resources\assets\quickcmd\lang\{en_us,ru_ru}.json
  tools\gradle-8.11.1\
```
## Лицензия

MIT — делай что хочешь, только сохраняй копирайт. См. [LICENSE](LICENSE).
