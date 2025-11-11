require("gitsigns").setup({
	current_line_blame = true,
})

vim.keymap.set("n", "<leader>gsd", "<cmd>Gitsigns diffthis main<CR>")
