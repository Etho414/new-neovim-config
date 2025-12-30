return {
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    opts = {
      persist_size = true,
	  direction = "float",
	  float_opts = {
		border = "none",
		winblend = 8,
	  },
      size = 16,
      open_mapping = _G.etho.binds.toggle_term.toggle_term,
      shade_terminals = true,
    },
  },
}
