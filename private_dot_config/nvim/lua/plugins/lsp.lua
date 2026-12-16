return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.enable({ "gopls", "lua_ls", "rust_analyzer", "jsonls", "zls", })
        end,
    },
}
