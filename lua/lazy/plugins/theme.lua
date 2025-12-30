return {
  'olivercederborg/poimandres.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('poimandres').setup {
      --
      --

      transparent_background = true,
      -- leave this setup function empty for default config
      -- or refer to the configuration section
      -- for configuration options
    }
  end,

  -- optionally set the colorscheme within lazy config
  init = function()
    vim.cmd 'colorscheme poimandres'
    vim.cmd [[ highlight Normal ctermbg=none guibg=none ]]
    vim.cmd [[ highlight NormalFloat ctermbg=none guibg=none ]]

    vim.cmd [[ highlight CursorLine ctermbg=none guibg=none ]]
    vim.cmd [[ highlight CursorLineNr ctermbg=none guibg=none ]]
  end,
}
