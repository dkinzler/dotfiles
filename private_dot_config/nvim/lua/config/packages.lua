vim.api.nvim_create_autocmd("PackChanged", {
    desc = "Run package-specific hooks after changes",
    callback = function(event)
        local data = event.data

        -- Update treesitter parsers after installation/update.
        if data.spec.name == "nvim-treesitter" and (data.kind == "install" or data.kind == "update") then
            if not data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            local treesitter = require("nvim-treesitter")
            treesitter.update()
            return
        end
    end,
})

vim.pack.add({
    "https://github.com/folke/tokyonight.nvim.git",
    "https://github.com/nvim-tree/nvim-web-devicons.git",
    "https://github.com/nvim-mini/mini.ai.git",
    "https://github.com/nvim-mini/mini.pairs.git",
    "https://github.com/nvim-mini/mini.surround.git",
    { src = "https://github.com/nvim-treesitter/nvim-treesitter.git",             version = "main" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects.git", version = "main" },
    "https://github.com/neovim/nvim-lspconfig.git",
    { src = "https://github.com/saghen/blink.cmp.git", version = vim.version.range("1") },
    "https://github.com/ibhagwan/fzf-lua.git",
    "https://github.com/christoomey/vim-tmux-navigator.git",
})
