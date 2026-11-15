local config_path = vim.fn.stdpath("config") .. "/config.json"
local config_file = io.open(config_path, "r")

local config = {}
if config_file then
  local content = config_file:read("*a")
  config_file:close()

  local ok, data = pcall(vim.json.decode, content)
  if ok and type(data) == "table" then
    config = data
  end
end

require("yuki").setup(config)
