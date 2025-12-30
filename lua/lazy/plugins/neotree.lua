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
  },
  opts = {
    filesystem = {
      window = {
        mappings = {
          [_G.etho.binds.neo_tree.close_tree] = 'close_window',
        },
      },
      follow_current_file = { enabled = true },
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
