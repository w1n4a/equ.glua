## Equ for Glua

equ.glua is rust package (original - <https://github.com/w1n4a/equ>) but for Glua.

## new
Creates new EquFile

```lua
local file = EquFile.new("test.dat")
```

## print
Prints all item in EquFile

```lua
local file = EquFile.new("test.dat")
file:print()
```

## load
Loads text and return it as table

```lua
local file = EquFile.new("test.dat")
local map = file:load()
```

## write
Writes table to file as text

```lua
local file = EquFile.new("test.dat")
local data = {
    ["Hello!"] = "Hi!!!"
}
file:write(data)
```

## add
Adds table to file as text

```lua
local file = EquFile.new("test.dat")
local data = {
    ["Hello!"] = "Hi!!!"
}
file:add(data)
```

## rem
Removes table in file

```lua
local file = EquFile.new("test.dat")
local data = {"Hello!"}
file:rem(data)
```

## License
Project uses **MIT** license
