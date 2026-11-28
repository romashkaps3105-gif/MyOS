local computer = require("computer")

local commands = {}

commands.help = function()
  print("MyOS commands:")
  print("  help          - this list")
  print("  ls            - list files in /myos")
  print("  cat <file>    - show file contents")
  print("  net <url>     - download text from url")
  print("  ping          - check internet card")
  print("  exit          - back to OpenOS")
end

commands.ls = function()
  local fs = require("filesystem")
  for name in fs.list("/myos") do
    print(name)
  end
end

commands.cat = function(args)
  if not args[1] then print("Usage: cat <file>") return end
  local path = "/myos/" .. args[1]
  local file = io.open(path, "r")
  if not file then print("File not found: " .. path) return end
  for line in file:lines() do print(line) end
  file:close()
end

commands.net = function(args)
  if not args[1] then print("Usage: net <url>") return end
  local ok, data = pcall(function()
    local net = dofile("/myos/net.lua")
    return net.get(args[1])
  end)
  if ok then print(data:sub(1, 500)) else print("ERROR: " .. tostring(data)) end
end

commands.ping = function()
  local component = require("component")
  if component.isAvailable("internet") then
    print("Internet card: OK")
  else
    print("Internet card: NOT FOUND")
  end
end

commands.exit = function()
  os.exit()
end

print("MyOS v0.2 loaded. Type 'help' for commands.")

while true do
  io.write("MyOS> ")
  io.flush()
  local input = io.read()
  if not input then break end
  local args = {}
  for arg in input:gmatch("%S+") do
    args[#args + 1] = arg
  end
  if #args > 0 then
    local cmd = table.remove(args, 1)
    if commands[cmd] then
      local ok, err = pcall(commands[cmd], args)
      if not ok then print("ERROR: " .. tostring(err)) end
    else
      print("Unknown command: " .. cmd)
    end
  end
end
