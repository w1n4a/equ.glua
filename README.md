## Equ for lua

Equ-lua is rust package (original - <https://github.com/w1n4a/equ>) but for lua.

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
local file = {
    ["Hello!"] = "Hi!!!"
}
file:write(file)
```

## add
Adds table to file as text

```lua
local file = EquFile.new("test.dat")
local file = {
    ["Hello!"] = "Hi!!!"
}
file:add(file)
```

## rem
Removes table in file

```lua
local file = EquFile.new("test.dat")
local file = {"Hello!"}
file:rem(file)
```

## License
Project uses **MIT** license
