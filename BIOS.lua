-- BIOS.lua: опциональный BIOS для EEPROM.
-- Качает init.lua с GitHub и запускает. Без интернета компьютер не загрузится!
local addr = component.list("internet")()
local gpu = component.proxy(component.list("gpu")())
gpu.bind(component.list("screen")())
gpu.set(1, 1, "MyOS: загрузка с GitHub...")

if not addr then
  gpu.set(1, 2, "Нет интернет-карты!")
  repeat
    local e = computer.pullSignal(0.5)
  until e == "interrupted"
  computer.shutdown()
end

local inet = component.proxy(addr)
local chunks = {}
for chunk in inet.request(
  "https://raw.githubusercontent.com/romaskaps3105-gif/MyOS/main/system/init.lua"
) do
  table.insert(chunks, chunk)
end

local code = load(table.concat(chunks), "=init.lua", "t", _G)
if code then
  code()
else
  gpu.set(1, 2, "Ошибка загрузки init.lua")
end
