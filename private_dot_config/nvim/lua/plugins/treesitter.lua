local treesitter = require("nvim-treesitter")

treesitter.setup()

local parsers = {
    "c",
    "go",
    "javascript",
    "lua",
    "markdown",
    "python",
    "rust",
    "typescript",
    "yaml",
    "zig",
}

vim.api.nvim_create_user_command("TSInstallConfigured", function()
    treesitter.install(parsers)
end, { desc = "Install configured treesitter parsers" })

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("TreesitterHighlighting", { clear = true }),
    desc = "Start treesitter highlighting",
    callback = function(event)
        pcall(vim.treesitter.start, event.buf)
    end,
})
