-- Minimal lazy.nvim spec
return {
  {
    "williamboman/mason.nvim",
    opts = {
      -- This ensures Mason binaries are available to Neovim
      PATH = "prepend", 
    },
    config = function(_, opts)
      require("mason").setup(opts)
    end
  },
  {
    "neovim/nvim-lspconfig",
    -- No complex setup here, just the plugin itself
  }
}
