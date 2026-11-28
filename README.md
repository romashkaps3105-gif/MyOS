# MyOS — своя операционная система для OpenComputers

Минимальная ОС для мода OpenComputers с выходом в интернет через интернет-карту.

## Установка

1. Соберите компьютер 3 уровня: CPU 3, RAM 3.5 x2, видеокарта 3, жёсткий диск,
   **интернет-карта**, EEPROM, монитор и клавиатура.
2. Поставьте дискету OpenOS, введите `install` и подтвердите установку.
3. После перезагрузки выполните одну команду (замените ТвойНик на свой):

```
wget -f https://raw.githubusercontent.com/romashkaps3105-gif/MyOS/main/installer/installer.lua /tmp/inst.lua && /tmp/inst.lua
```

4. Компьютер перезагрузится и загрузится уже в MyOS.

## Структура

```
installer/installer.lua   установщик (запускается из OpenOS)
system/init.lua           точка входа ОС (главный цикл)
system/net.lua            обёртка интернет-карты (HTTP + TCP)
system/shell.lua          простая консоль: help, net, ping, exit
BIOS.lua                  опциональный BIOS для EEPROM (сетевая загрузка)
```

## Проверка сети из OpenOS (до установки)

```
lua
> print(component.isAvailable("internet"))
```

Должно вывести `true`. Если `false` — карта не вставлена или HTTP отключён
в конфиге сервера.
