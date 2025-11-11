require("rose-pine").setup({
	styles = {
		bold = false,
		italic = true,
		transparency = true,
	},
})

vim.cmd("colorscheme rose-pine")
vim.api.nvim_set_hl(0, "LspInlayHint", { bg = "none", fg = "#6e6a86", italic = true })
