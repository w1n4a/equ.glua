local stx = require("pl.stringx")

local EquFile = {}
EquFile.__index = EquFile

function EquFile.new(path_str)
  local t = setmetatable({}, EquFile)
  t.path = path_str
  return t
end

function EquFile:load()
  if self.path then
    local file, err = io.open(self.path, "r")
    local data = {}

    if file then
      for i in file:lines() do
        local kv = stx.split(i, "=")
        local num = tonumber(kv[2])
        if num then
          data[kv[1]] = num
        else
          data[kv[1]] = kv[2]
        end
      end
      file:close()
      return data
    else
      err("Cant read this file")
    end
  end
end

function EquFile:write(tmap)
  if self.path then
    local file, err = io.open(self.path, "w")
    local data = ""

    if file then
      for k, v in pairs(tmap) do
        data = data .. k .. "=" .. v .. "\n"
      end

      file:write(data)
      file:close()
    end
  end
end

function EquFile:add(tmap)
  local old = self:load()
  for k, v in pairs(tmap) do
    old[k] = v
  end
  self:write(old)
end

function EquFile:rem(tlist)
  local old = self:load()
  for _, k in ipairs(tlist) do
    old[k] = nil
  end
  self:write(old)
end

function EquFile:print()
  local data = self:load()
  for k, v in pairs(data) do
    print(k .. "=" .. v)
  end
end

local a = EquFile.new("test.dat")
a:rem({ "old" })
a:print()
