local mini_pairs = require("mini.pairs")
local mini_surround = require("mini.surround")
local mini_ai = require("mini.ai")

mini_pairs.setup()

mini_surround.setup({
    mappings = {
        add = "Sa",
        delete = "Sd",
        replace = "Sr",
        find = "",
        find_left = "",
        highlight = "",
        suffix_last = "",
        suffix_next = "",
    },
})

mini_ai.setup({
    custom_textobjects = {
        F = mini_ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
        k = mini_ai.gen_spec.treesitter({
            a = { "@conditional.outer", "@loop.outer", "@function.outer" },
            i = { "@conditional.inner", "@loop.inner", "@function.inner" },
        }),
    },
    mappings = {
        -- Keep Neovim's incremental selection mappings.
        around_next = "",
        inside_next = "",
        around_last = "",
        inside_last = "",
    },
    n_lines = 150,
})

vim.keymap.set("x", "<A-j>", "ak", { remap = true, desc = "Expand block selection" })
