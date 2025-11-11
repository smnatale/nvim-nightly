vim.keymap.set({ "n", "x", "o" }, "<leader>f", function()
	require("flash").jump()
end)

vim.keymap.set({ "n", "x", "o" }, "<leader>F", function()
	require("flash").treesitter()
end)
