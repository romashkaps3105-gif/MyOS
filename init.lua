local component = require("component")
local computer = require("computer")
local shell = require("shell")

local gpu = component.gpu
gpu.setResolution(gpu.maxResolution())

dofile("/myos/shell.lua")
