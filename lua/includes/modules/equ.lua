EquFile = {}
EquFile.__index = EquFile

function EquFile.new(path_str)
  local t = setmetatable({}, EquFile)
  t.path = path_str
  return t
end

function EquFile:load()
  if self.path then
    local file, err = file.Read(self.path)
    local data = {}

    if file then
        for _,i in ipairs(string.Split(file, "\n")) do
            if string.find(i, "=") then
                local kv = string.Split(i, "=")
                local k = string.Trim(kv[1])
                local v = string.Trim(kv[2])
                local num = tonumber(v)
                if num then
                    data[k] = num
                elseif string.StartsWith(v, "[") and string.EndsWith(v, "]") then
                    local strw = string.sub(v, 2, -2)
                    local strw2 = string.Split(strw, ",")
                    local vec = {}

                    for _,val in ipairs(strw2) do
                        table.insert(vec,string.Trim(val))
                    end

                    data[k] = vec
                else
                    data[k] = v
                end
            end
        end
      return data
    else
      error(err)
    end
  end
end

function EquFile:write(tmap)
  if self.path then
    local data = ""

    for k, v in pairs(tmap) do
        if type(v) == "table" then
            data = data..k .. " = " .. "#["..table.concat(v, ",").."]\n")
        else
            data = data .. k .. "=" .. v .. "\n"
        end
    end

    file.Write(self.path, data)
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
