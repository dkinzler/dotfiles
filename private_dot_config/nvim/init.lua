-- Enable Lua bytecode cache.
vim.loader.enable()

-- Explicitly define in which order setup code is loaded.
-- Alternatively could have placed all plugin files in the
-- "plugin" dir and they would be loaded automatically in
-- alphabetic order.
require("config.options")
require("config.keymaps")

require("config.packages")

require("plugins.ui")
require("plugins.treesitter")
require("plugins.editing")
require("plugins.blink")
require("plugins.fzf")

-- Keybinds depend on fzf, so load it after.
require("config.lsp")
