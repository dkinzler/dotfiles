local blink = require("blink.cmp")

blink.setup({
    keymap = {
        preset = "default",
        ["<C-space>"] = { "select_and_accept", "show" },
    },
    completion = {
        list = { selection = { preselect = false, auto_insert = false } },
        documentation = { auto_show = true },
    },
    cmdline = { enabled = false },
    appearance = { nerd_font_variant = "mono" },
    fuzzy = { implementation = "rust" },
})
