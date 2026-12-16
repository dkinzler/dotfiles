vim.opt.autowrite = true -- Automatically write when changing buffers and other events
vim.opt.confirm = true   -- Confirm to save changes e.g. when trying to exit buffer with unsaved buffer, would otherwise just fail
vim.opt.mouse = "a"      -- Enable mouse support
vim.opt.undofile = true  -- Save undo history to file
vim.opt.timeoutlen = 500 -- How long to wait for mapped sequence to complete in ms, default 1000
vim.opt.updatetime = 250 -- If nothing is typed for this many ms, swap file will be written to disk
vim.opt.termguicolors = true
vim.opt.guicursor = ""
vim.opt.number = true     -- Print line numbers
vim.opt.relativenumber = true
vim.opt.wrap = false      -- Don't wrap lines longer than width of window
vim.opt.scrolloff = 4     -- Min number of lines above/below cursor
vim.opt.showmode = false  -- Don't show extra line with mode, already in status bar
vim.opt.signcolumn = "yes"
vim.opt.splitbelow = true -- Put new window below current
vim.opt.splitright = true -- Put new window right of current
vim.opt.ignorecase = true -- Ignore case in search patterns
vim.opt.smartcase = true  -- Don't ignore case if serach pattern contains upper case characters
vim.opt.hlsearch = false
vim.opt.expandtab = true  -- Replace tabs with spaces, also applies to indent commands
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4                          -- Number of spaces for indents
vim.diagnostic.config({ virtual_lines = true }) -- Show diagnostics as virtual text on extra lines

-- Command-line completion
vim.opt.wildoptions:append("fuzzy")
vim.opt.wildmode = "full:lastused"

-- Statusline
local mode_names = {
    n = "Normal",
    i = "Insert",
    v = "Visual",
    V = "Visual",
    ["\22"] = "Visual",
    s = "Select",
    S = "Select",
    ["\19"] = "Select",
    R = "Replace",
    c = "Command",
    t = "Terminal",
}

function _G.statusline_mode()
    local mode = vim.fn.mode()
    return mode_names[mode] or mode
end

vim.opt.laststatus = 3
vim.opt.statusline = "%f%m%= %p%%  %l,%c  %{v:lua.statusline_mode()}"
