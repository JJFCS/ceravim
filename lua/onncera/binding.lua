
--** TODO
-- this comes from other files .. neovide binds , telescope binds , nvim tree binds , clearing multicursor binds
--**


-- emulating emacs bindings into neovim
-- ============================================================
local bf = require("onncera.bespoke")  -- no longer needed but just keeping in case (bf == bespoke functions)


-- INSERT MODE
vim.keymap.set("i", "<C-c>", "<Esc>")


-- NORMAL MODE
vim.keymap.set("n", "<C-b>", "h") ; vim.keymap.set("n", "<C-n>", "j") ; vim.keymap.set("n", "<C-p>", "k") ; vim.keymap.set("n", "<C-f>", "l")
vim.keymap.set("n", "<C-Space>", "v")  -- like setting a mark in emacs
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "prev half page and recenter" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "next half page and recenter" })
vim.keymap.set("n", "<C-a>", bf.onncera_beg_of_line, { expr = true, desc = "toggle beg of line" })
vim.keymap.set("n", "<C-e>", "$")


-- VISUAL MODE
vim.keymap.set("x", "<C-b>", "h") ; vim.keymap.set("x", "<C-n>", "j") ; vim.keymap.set("x", "<C-p>", "k") ; vim.keymap.set("x", "<C-f>", "l")
vim.keymap.set("x", "<C-Space>", "<C-\\><C-n>", { desc = "end the selection" })
vim.keymap.set("x", "<C-u>", "<C-u>zz", { desc = "extend up   half a page" })
vim.keymap.set("x", "<C-d>", "<C-d>zz", { desc = "extend down half a page" })
vim.keymap.set("x", "<C-a>", bf.onncera_beg_of_line, { expr = true, desc = "toggle beg of line" })
vim.keymap.set("x", "<C-e>", "$")


-- CUT + COPY + PASTE
vim.keymap.set("n", "<M-Backspace>", "db", { desc = "delete backward a word" })
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("x", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+y')
vim.keymap.set("x", "<leader>Y", '"+y')
vim.keymap.set("n", "<leader>p", '"+p')
vim.keymap.set("x", "<leader>p", '"+P')
vim.keymap.set("n", "<leader>P", '"+P')

-- UNDO/REDO
vim.keymap.set("n", "<C-/>", "<Cmd>undo<CR>", { desc = "undo" })
vim.keymap.set("x", "<C-/>", "<Cmd>undo<CR>", { desc = "undo" })
vim.keymap.set("n", "<C-?>", "<Cmd>redo<CR>", { desc = "redo" })
vim.keymap.set("x", "<C-?>", "<Cmd>redo<CR>", { desc = "redo" })


-- CLEAR MULTICURSOR
vim.keymap.set('n', '<C-q>', function()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace 'nvim.multicursor', 0, -1)
end, { desc = 'clear multicursors' })


-- non emacs binds
-- ============================================================
vim.keymap.set("n", "J", "mzJ`z")  -- join lines . taken from theprimeagen
vim.keymap.set("n", "n", "nzzzv")  -- isearch but allows you to stay in the center of the screen
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>bn", "<Cmd>bnext<CR>")
vim.keymap.set("n", "<leader>bp", "<Cmd>bprevious<CR>")
vim.keymap.set("n", "<leader><leader>", "<Cmd>source<CR>") -- sources the current file

vim.keymap.set("v", "<", "<gv", { desc = "indent lefts and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "indent right and reselect" })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")  -- like emacs move text
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")  -- from theprimeagen

vim.keymap.set("n", "<leader>vv", "v",     { desc = "visual chars mode" })
vim.keymap.set("x", "<leader>vv", "v",     { desc = "visual chars mode" })
vim.keymap.set("n", "<leader>vl", "V",     { desc = "visual lines mode" })
vim.keymap.set("x", "<leader>vl", "V",     { desc = "visual lines mode" })
vim.keymap.set("n", "<leader>vb", "<C-v>", { desc = "visual block mode" })
vim.keymap.set("x", "<leader>vb", "<C-v>", { desc = "visual block mode" })

