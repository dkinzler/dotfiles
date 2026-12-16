local fzf = require("fzf-lua")

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function(event)
        local function map(m, l, r, desc, opts)
            opts = opts or {}
            opts.buffer = event.buf
            opts.desc = desc
            vim.keymap.set(m, l, r, opts)
        end

        local function nmap(l, r, desc, opts)
            map('n', l, r, desc, opts)
        end

        nmap('gd', vim.lsp.buf.definition, 'Goto definition')
        nmap('gs', function()
            fzf.lsp_document_symbols()
        end, 'List Document Symbols')
        nmap('gws', function()
            fzf.lsp_live_workspace_symbols()
        end, 'List Workspace Symbols')
        nmap('grr', function()
            fzf.lsp_references()
        end, 'Goto references')

        -- These are already default LSP bindings.
        -- nmap('K', vim.lsp.buf.hover, 'Hover')
        -- nmap('grn', vim.lsp.buf.rename, 'Rename symbol')
        -- nmap('gra', vim.lsp.buf.code_action, 'Code action')

        nmap('<leader>ih', function()
            local filter = { bufnr = event.buf }
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
        end, 'Toggle inlay hints')

        -- In visual mode the default is to format the selected region.
        map({ 'n', 'v' }, 'grf', function()
            vim.lsp.buf.format({ bufnr = event.buf, async = false, timeout_ms = 2000 })
        end, 'Format')
    end,
})

vim.api.nvim_create_autocmd('BufWritePre', {
    group = vim.api.nvim_create_augroup('LspFormatOnSave', { clear = true }),
    desc = 'LSP format on save',
    callback = function(args)
        local clients = vim.lsp.get_clients({
            bufnr = args.buf,
            method = 'textDocument/formatting',
        })

        -- Prefer the earliest-started client when multiple formatters are attached.
        local formatter
        for _, client in ipairs(clients) do
            if not formatter or client.id < formatter.id then
                formatter = client
            end
        end

        if formatter then
            vim.lsp.buf.format({ bufnr = args.buf, id = formatter.id, async = false, timeout_ms = 5000 })
        end
    end,
})

vim.lsp.enable({
    "gopls",
    "lua_ls",
    "rust_analyzer",
    "jsonls",
    "zls",
})
