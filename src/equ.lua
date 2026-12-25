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
            if not stx.lfind(i, "=") then
                goto continue
            end
            local kv = stx.split(i, "=")
            local k = stx.strip(kv[1])
            local v = stx.strip(kv[2])
            local num = tonumber(v)
            if num then
                data[k] = num
            elseif stx.startswith(v, "[") and stx.endswith(v, "]") then
                local strw = string.sub(v, 2, -2)
                local strw2 = stx.split(strw, ",")
                local vec = {}

                for _,val in ipairs(strw2) do
                    table.insert(vec,stx.strip(val))
                end

                data[k] = vec
            else
                data[k] = v
            end
            ::continue::
        end
      file:close()
      return data
    else
      error(err)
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
        if type(v) == "table" then
            print(k .. " = " .. "#["..table.concat(v, ",").."]")
        else
            print(k .. " = " .. v)
        end
  end
end

return EquFile
