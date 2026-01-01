return {
	'nvim-neo-tree/neo-tree.nvim',
	version = '*',
	dependencies = {
		'nvim-lua/plenary.nvim',
		'nvim-tree/nvim-web-devicons',
		'MunifTanjim/nui.nvim',
	},
	cmd = 'Neotree',
	keys = {
		{ 
		  _G.etho.binds.neo_tree.toggle, 
		  '<cmd>Neotree toggle<cr>', 
		  desc = 'NeoTree Toggle' 
		},
		{ 
			_G.etho.binds.neo_tree.toggle_cwd, 
			function()
				vim.cmd("cd %:p:h")
				require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
			end, 
			desc = "NeoTree (CWD)" 
    	},
	},
	opts = {
		sync_root_with_cwd = true,
		respect_buf_cwd = true,
		update_cwd = true,
		root_strategy = "no_strategy",
		filesystem = {
			bind_to_cwd = true,
			hijack_netrw_behavior = "open_default",
			use_libuv_file_watcher = true,
			follow_current_file = {
				enabled = false,
			},
			cwd_target = {
				sidebar = "global",
				current = "window",
			},
			window = {
				mappings = {
					[_G.etho.binds.neo_tree.close_tree] = 'close_window',
				},
			},
		},
		event_handlers = {
			{
			event = "file_opened",
			handler = function(file_path)
			  vim.cmd("normal! m'")
			  require("neo-tree.command").execute({ action = "close" })
			end
			},
		},
	},
}
