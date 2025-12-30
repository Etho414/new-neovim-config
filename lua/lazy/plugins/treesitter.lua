return {
	{
		'nvim-treesitter/nvim-treesitter',
		branch = 'main',
		build = ':TSUpdate',
		opts = {
			ensure_installed = {
			'c', 'lua', 'vim', 'vimdoc', 'query', 'markdown', 'markdown_inline', 'java', 'javascript', 'go', 'python', 'html', 'css' 
			},
			sync_install = false,
			auto_install = true,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
		},
		config = function(_, opts)
			require('nvim-treesitter').setup(opts)
			require('nvim-treesitter.install').prefer_git = true

		  vim.api.nvim_create_autocmd("FileType", {
			callback = function()
			  pcall(vim.treesitter.start)
			end,
		  })
		end,
	},

}

