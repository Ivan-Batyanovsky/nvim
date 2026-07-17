-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "x", '"_x')

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- save file with ctrl-s
map("n", "<C-s>", ":w<CR>", { noremap = true })

map("n", "<leader>cl", "<cmd>LspInfo<cr>", { desc = "Lsp Info" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Goto Declaration" })
map("n", "<leader>sr", vim.lsp.buf.references, { desc = "References", nowait = true })
map("n", "<leader>si", vim.lsp.buf.implementation, { desc = "Goto Implementation" })
map("n", "<leader>st", vim.lsp.buf.type_definition, { desc = "Goto T[y]pe Definition" })
map("n", "K", function()
    return vim.lsp.buf.hover()
end, { desc = "Hover" })
map({ "n", "i" }, "<C-space>", function()
    return vim.lsp.buf.signature_help()
end, { desc = "Signature Help" })
map({ "n", "v" }, "<leader>vca", vim.lsp.buf.code_action, { desc = "Code Action" })
map({ "n", "v" }, "<leader>cc", vim.lsp.codelens.run, { desc = "Run Codelens" })
map("n", "<leader>cA", LazyVim.lsp.action.source, { desc = "Source Action" })

-- hexdump view
map("n", "<leader>ux", "<cmd>%!xxd<CR>", { desc = "hexdump view on" })
map("n", "<leader>uX", "<cmd>%!xxd -r<CR>", { desc = "hexdump view off" })

-- reminder
-- { "<leader>sk", "<cmd>FzfLua keymaps<cr>", desc = "Key Maps" }
