return {
    {
        'saghen/blink.cmp',
        version = '1.*',

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            keymap = {
                preset = 'default',
                ['<C-space>'] = { 'select_and_accept', 'show' },
            },
            completion = {
                list = { selection = { preselect = false, auto_insert = false } },
                documentation = { auto_show = true },
            },
            cmdline = { enabled = false },
            appearance = { nerd_font_variant = 'mono' },
            fuzzy = { implementation = "rust" },
        },
        opts_extend = { "sources.default" },
    },
}
