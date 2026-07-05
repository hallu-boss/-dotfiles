-- VIMRC

require("vim._core.ui2").enable({})

vim.o.number = true
vim.o.relativenumber = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.signcolumn = "yes"
vim.o.winborder = "single"
vim.o.inccommand = 'split'

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/dmtrKovalenko/fff.nvim",
  {
    src = "https://github.com/kylechui/nvim-surround",
    version = vim.version.range("4.x"),
  }
})

require("mason").setup()
vim.lsp.enable({ "lua_ls" })

require("oil").setup({
	columns = {
		"icon"
	}
})

require("nvim-surround").setup()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>")
vim.keymap.set("n", "<leader>f", function() require('fff').find_files() end)
vim.keymap.set("n", "<leader>/", function() require('fff').live_grep() end)
vim.keymap.set({ "n", "x" }, "<leader>w", function() require('fff').live_grep_under_cursor() end)

vim.keymap.set("n", "<leader>a", function()
  vim.cmd("argadd %")
  vim.cmd("argdedup")
end)
vim.keymap.set("n", "<C-h>", function()
  vim.cmd("silent! 1argument")
end)
vim.keymap.set("n", "<C-j>", function()
  vim.cmd("silent! 2argument")
end)
vim.keymap.set("n", "<C-k>", function()
  vim.cmd("silent! 3argument")
end)
vim.keymap.set("n", "<C-l>", function()
  vim.cmd("silent! 4argument")
end)

vim.keymap.set("t", "", "<C-\\><C-n>")

vim.keymap.set({ "n", "x" }, "<leader>y", '"+y')

