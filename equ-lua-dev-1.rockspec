package = "equ-lua"
version = "dev-1"
source = {
   url = "git+https://github.com/w1n4a/equ-lua/"
}
description = {
   homepage = "https://github.com/w1n4a/equ-lua/",
   license = "*** please specify a license ***"
}
dependencies = {
   queries = {}
}
build_dependencies = {
   queries = {}
}
build = {
   type = "builtin",
   modules = {
      main = "src/main.lua"
   }
}
test_dependencies = {
   queries = {}
}
