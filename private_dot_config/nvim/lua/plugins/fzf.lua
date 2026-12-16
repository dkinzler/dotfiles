return {
    {
        "ibhagwan/fzf-lua",
        config = function()
            local fzf = require("fzf-lua")
            fzf.setup({
                defaults = { previewer = false },
                grep = { previewer = true },
                diagnostics = { previewer = true },
                quickfix = { previewer = true },
                lsp = {
                    -- indent children by 1 space
                    document_symbols = { child_prefix = " " },
                },
            })
            fzf.register_ui_select()

            vim.keymap.set("n", "<C-p>", function()
                fzf.files({ hidden = true, no_ignore = true })
            end, { desc = "List files in cwd" })
            vim.keymap.set("n", "<leader>fw", function()
                fzf.grep({ search = vim.fn.expand("<cword>") })
            end, { desc = "Search current word" })
            vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Live grep in cwd" })
            vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "Help tags" })
            vim.keymap.set("n", "<leader>fc", function()
                fzf.files({ cwd = vim.fn.stdpath("config") })
            end, { desc = "List config files" })
            vim.keymap.set("n", "<leader>ff", fzf.buffers, { desc = "List buffers" })
            vim.keymap.set("n", "<leader>fd", fzf.diagnostics_document, { desc = "List buffer diagnostics" })
            vim.keymap.set("n", "<leader>fq", fzf.quickfix, { desc = "Search quickfix list" })
            vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "Search keymaps" })
        end,
    },
}
