# MyOS

Моя операционная система для OpenComputers (Minecraft).

## Установка

1. Установи OpenOS на жёсткий диск игрового компьютера (стандартный установщик OpenComputers).
2. Убедись, что в компьютере есть интернет-карта.
3. В консоли OpenOS введи:

```
wget -f https://raw.githubusercontent.com/romaskaps3105-gif/MyOS/main/installer.lua /tmp/inst.lua
/tmp/inst.lua
reboot
```

4. После перезагрузки загрузится MyOS.

## Файлы

- `installer.lua` — установщик: скачивает файлы системы в папку /myos и прописывает автозапуск
- `init.lua` — точка входа системы
- `net.lua` — обёртка интернет-карты (HTTP-запросы, TCP-сокеты)
- `shell.lua` — консоль с командами help, ls, cat, net, ping, exit

## Обновление системы

Правишь любой файл на GitHub — в игре просто запусти установщик снова:
`/tmp/inst.lua`, затем `reboot`.
