-- lazy load
vim.api.nvim_create_autocmd("VimEnter", {
	group = vim.api.nvim_create_augroup("SnacksConfig", { clear = true }),
	pattern = "*",
	once = true,
	callback = function()
		local get_custom_layout = function(height)
			---@type snacks.picker.layout.Config
			return {
				reverse = true,

				layout = {
					box = "vertical",
					backdrop = false,
					row = -1,
					width = 0,
					height = height or 0.4,
					border = "none",
					{
						box = "horizontal",
						{ win = "list", title = "{title}", title_pos = "center", border = "rounded" },
						{ win = "preview", title = "{preview}", width = 0.6, border = "rounded" },
					},
					{ win = "input", height = 1, border = "none" },
				},
			}
		end

		require("snacks").setup({
			gh = {},
			notifier = {
				top_down = false,
				style = "minimal",
			},
			lazygit = {},
			terminal = {},
			picker = {
				win = {
					input = {
						keys = {
							["p"] = { "focus_preview", mode = { "n", "x" } },
						},
					},
				},
				matcher = {
					frecency = true,
				},
				layout = "custom",
				layouts = {
					custom = get_custom_layout(),
					select = {
						hidden = { "preview" },
						layout = get_custom_layout().layout,
					},
				},
				sources = {
					gh_issue = {
						layouts = {
							custom = get_custom_layout(0.99),
						},
					},
					gh_pr = {
						layouts = {
							custom = get_custom_layout(0.99),
						},
					},
					gh_diff = {
						layouts = {
							custom = get_custom_layout(0.99),
						},
					},
					smart = {},
					grep = {},
				},
			},
		})

		vim.keymap.set("n", "<leader>sf", function()
			Snacks.picker.files({ hidden = true })
		end)

		vim.keymap.set("n", "<leader>ss", function()
			Snacks.picker.smart({ hidden = true })
		end)

		vim.keymap.set("n", "<leader>sg", function()
			Snacks.picker.grep({ hidden = true })
		end)

		vim.keymap.set("n", "<leader>sh", function()
			Snacks.picker.help()
		end)

		vim.keymap.set("n", "<leader>sb", function()
			Snacks.picker.buffers()
		end)

		vim.keymap.set("n", "<leader>gi", function()
			Snacks.picker.gh_issue()
		end)

		vim.keymap.set("n", "<leader>gI", function()
			Snacks.picker.gh_issue({ state = "all" })
		end)

		vim.keymap.set("n", "<leader>gp", function()
			Snacks.picker.gh_pr()
		end)

		vim.keymap.set("n", "<leader>lg", function()
			Snacks.lazygit()
		end)
	end,
})
