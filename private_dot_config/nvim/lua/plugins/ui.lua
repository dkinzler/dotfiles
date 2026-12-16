return {

    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require('tokyonight').setup({
                style = 'night',
                transparent = true,
                on_colors = function(colors)
                    colors.bg = "#0f0f0f"
                    colors.bg_float = "#0c0c0c"
                    colors.bg_popup = "#0c0c0c"
                    colors.bg_sidebar = "#0c0c0c"
                    colors.bg_statusline = "#0b0b0b"
                    colors.comment = "#efefef"
                end,
                on_highlights = function(hl, colors)
                    -- highlight group names can be found in the tokyonight theme files
                    hl.WinSeparator = {
                        bold = true,
                        fg = colors.fg_dark,
                    }
                end
            })
            vim.cmd([[colorscheme tokyonight]])
        end,
    },

    {
        'nvim-tree/nvim-web-devicons',
    },

}
