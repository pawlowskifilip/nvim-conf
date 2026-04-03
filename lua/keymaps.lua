local keymap = vim.keymap.set
local s = { silent = true }

vim.g.mapleader = " "

keymap("n", "<space>", "<Nop>")
keymap("n", "j", function()
	return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "j" or "gj"
end, { expr = true, silent = true }) -- Move down, but use 'gj' if no count is given
keymap("n", "k", function()
	return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "k" or "gk"
end, { expr = true, silent = true }) -- Move up, but use 'gk' if no count is given

keymap("n", "<C-d>", "<C-d>zz") -- Scroll down and center the cursor
keymap("n", "<C-u>", "<C-u>zz") -- Scroll up and center the cursor
keymap("n", "<Leader>w", "<cmd>w!<CR>", s) -- Save the current file
keymap("n", "<Leader>re", "<cmd>restart<CR>", s) -- Save the current file
keymap("n", "<Leader>q", "<cmd>q<CR>", s) -- Quit Neovim
keymap("n", "<Leader>te", "<cmd>tabnew<CR>", s) -- Open a new tab
keymap("n", "<Leader>_", "<cmd>vsplit<CR>", s) -- Split the window vertically
keymap("n", "<Leader>-", "<cmd>split<CR>", s) -- Split the window horizontally
keymap("n", "<Leader>fo", function()
	require("conform").format({ async = true })
end, s)
-- keymap("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", s) -- Format the current buffer using LSP
-- keymap("v", "<Leader>p", '"_dP')
keymap("x", "y", [["+y]], s) -- Yank to the system clipboard in visual mode
keymap("t", "<Esc>", "<C-\\><C-N>") -- Exit terminal mode
keymap("n", "<leader>cd", '<cmd>lua vim.fn.chdir(vim.fn.expand("%:p:h"))<CR>')
keymap("n", "<leader>ps", "<cmd>lua vim.pack.update()<CR>") -- Update vim.pack packages
keymap("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" }) -- open oil.nvim

--- fzf keymaps
keymap("n", "<leader>ff", "<cmd>FzfLua files<CR>")
keymap("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>")
keymap("n", "<leader>fb", "<cmd>FzfLua grep_curbuf<CR>")
keymap("n", "<leader>fr", "<cmd>FzfLua lsp_references<CR>")
keymap("n", "<leader>od", "<cmd>FzfLua diagnostics_document<CR>")
keymap("n", "<leader>gd", "<cmd>FzfLua lsp_definitions<CR>")
keymap("n", "<leader>fn", function()
	require("fzf-lua").files({
		cwd = vim.fn.expand("~/.config/nvim"),
	})
end)

keymap("n", "<leader>sr", function()
	require("grug-far").open()
end, { desc = "Open grug-far" })

local opts = { noremap = true, silent = true }
