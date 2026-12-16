vim.g.mapleader = " "

vim.keymap.set({ "n", "v" }, "<C-d>", "<C-d>zz")
vim.keymap.set({ "n", "v" }, "<C-u>", "<C-u>zz")

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

vim.keymap.set("i", "<A-h>", "<C-o>I", { desc = "First non-blank character" })
vim.keymap.set("i", "<A-l>", "<End>", { desc = "End of line" })

-- Buffers
vim.keymap.set("n", "<A-j>", "<Cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<A-k>", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<A-d>", "<Cmd>bdelete<CR>", { desc = "Close buffer" })

-- Diagnostics
vim.keymap.set("n", "<leader>ee", vim.diagnostic.open_float, { desc = "Show diagnostics in floating window" })
vim.keymap.set("n", "<leader>ep", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Go to previous diagnostic message" })
vim.keymap.set("n", "<leader>en", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Go to next diagnostic message" })

-- Quickfix
vim.keymap.set("n", "<leader>qn", "<Cmd>cnext<CR>zz", { desc = "Quickfix next" })
vim.keymap.set("n", "<leader>qp", "<Cmd>cprev<CR>zz", { desc = "Quickfix prev" })

-- Toggle spell check
vim.keymap.set("n", "<leader>sp", "<Cmd>set spell!<CR>", { desc = "Toggle spell check" })

-- Control size of splits
vim.keymap.set("n", "<M-,>", "<C-w>5<")
vim.keymap.set("n", "<M-.>", "<C-w>5>")
vim.keymap.set("n", "<M-+>", "<C-W>+")
vim.keymap.set("n", "<M-->", "<C-W>-")
