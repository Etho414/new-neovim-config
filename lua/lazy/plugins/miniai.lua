return {
  {
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }

      require('mini.surround').setup()

      --local statusline = require('mini.statusline')
      --statusline.setup({ use_icons = vim.g.have_nerd_font })

      -- statusline.section_location = function()
      --   return '%2l:%-2v'
      -- end

      require('mini.pairs').setup()

      local miniclue = require('mini.clue')
      miniclue.setup({
        triggers = {
          { mode = 'n', keys = '<Leader>' },
          { mode = 'x', keys = '<Leader>' },
          { mode = 'i', keys = '<C-x>' },
          { mode = 'n', keys = 'g' },
          { mode = 'x', keys = 'g' },
        },
        clues = {
          miniclue.gen_clues.builtin_completion(),
          miniclue.gen_clues.g(),
        },
      })
    end, 
  },   
}      
