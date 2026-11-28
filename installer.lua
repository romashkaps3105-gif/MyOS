-- installer.lua: запускается из OpenOS, качает MyOS с GitHub на диск
local internet = require("internet")
local fs = require("filesystem")

local repo = "https://raw.githubusercontent.com/romashkaps3105-gif/MyOS/main"

-- список файлов: путь в репозитории
local files = {
  "system/init.lua",
  "system/net.lua",
  "system/shell.lua",
}

local failed = {}

print("Установка MyOS...")

for _, path in ipairs(files) do
  local url = repo .. "/" .. path
  io.write("Загрузка " .. path .. " ... ")

  local ok, handle = pcall(internet.request, url)
  if not ok or not handle then
    print("ОШИБКА соединения")
    table.insert(failed, path)
  else
    local body = {}
    for chunk in handle do
      table.insert(body, chunk)
    end
    body = table.concat(body)

    if body:find("404: Not Found") then
      print("не найден (404)")
      table.insert(failed, path)
    else
      local dest = "/" .. path
      fs.makeDirectory(fs.path(dest))
      local f = io.open(dest, "w")
      f:write(body)
      f:close()
      print("OK (" .. #body .. " байт)")
    end
  end
end

if #failed > 0 then
  print("Не удалось скачать: " .. table.concat(failed, ", "))
  return
end

print("Готово! Перезагрузка...")
os.sleep(1)
computer.shutdown(true) -- true = перезагрузка
