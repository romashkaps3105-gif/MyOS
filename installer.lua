local repo = "https://raw.githubusercontent.com/romaskaps3105-gif/MyOS/main/"

local files = {
  {src = "init.lua",  dst = "/myos/init.lua"},
  {src = "net.lua",   dst = "/myos/net.lua"},
  {src = "shell.lua", dst = "/myos/shell.lua"}
}

local fs = require("filesystem")
local internet = require("internet")
fs.makeDirectory("/myos")

for _, f in ipairs(files) do
  print("Загрузка " .. f.src .. " ...")
  local ok, data = pcall(function()
    local handle = internet.request(repo .. f.src)
    local buf = ""
    for chunk in handle do buf = buf .. chunk end
    return buf
  end)
  if ok then
    local file = io.open(f.dst, "w")
    file:write(data)
    file:close()
    print("  успешно")
  else
    print("  ОШИБКА: " .. tostring(data))
  end
end

fs.makeDirectory("/autorun")
local autorun = io.open("/autorun/99-myos.lua", "w")
autorun:write('dofile("/myos/init.lua")\n')
autorun:close()

print("Готово. Введи reboot.")
