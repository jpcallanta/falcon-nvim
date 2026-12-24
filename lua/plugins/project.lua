return {
	"DrKJeff16/project.nvim",
	cond = vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1,
	dependencies = { -- OPTIONAL. Choose any of the following
		"nvim-telescope/telescope.nvim",
		"nvim-telescope/telescope-file-browser.nvim",
		"wsdjeg/picker.nvim",
		"folke/snacks.nvim",
		"ibhagwan/fzf-lua",
		"xieyonn/spinner.nvim",
	},
	opts = {},
}
