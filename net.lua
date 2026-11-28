local internet = require("internet")

local net = {}

function net.get(url)
  local handle = internet.request(url)
  local data = ""
  for chunk in handle do data = data .. chunk end
  return data
end

function net.socket(host, port)
  return internet.socket(host, port)
end

return net
