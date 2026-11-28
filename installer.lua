local repo = "https://raw.githubusercontent.com/romaskaps3105-gif/MyOS/main/"

local files = {
  {src = "init.lua",  dst = "/init.lua"},
  {src = "net.lua",   dst = "/net.lua"},
  {src = "shell.lua", dst = "/shell.lua"}
}

local fs = require("filesystem")
fs.makeDirectory("/tmp")

for _, f in ipairs(files) do
  print("Загрузка " .. f.src .. " ...")
  local ok, err = pcall(function()
    local internet = require("internet")
    local handle = internet.request(repo .. f.src)
    local data = ""
    for chunk in handle do data = data .. chunk end
    local file = io.open(f.dst, "w")
    file:write(data)
    file:close()
  end)
  if ok then
    print("  успешно")
  else
    print("  ОШИБКА: " .. tostring(err))
  end
end

print("Установка завершена. Введи reboot.")

