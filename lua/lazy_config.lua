local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- Plugins
    {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons", -- optional, but recommended
      },
      lazy = false, -- neo-tree will lazily load itself
    },
    {
      "akinsho/bufferline.nvim",
      version = "*",
      dependencies = 'nvim-tree/nvim-web-devicons'
    },
    {
      "nvim-treesitter/nvim-treesitter",
    },
    {
      "powerman/jinja.nvim",
      lazy = false,
      opts = {}, -- Must not be lazy-loaded so filetype detection works
    },
    {
      "neovim/nvim-lspconfig",
      dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
    },
    
    -- Themes
    {
      "mcncl/alabaster.nvim",
      lazy = false,
      priority = 1000,
    },
    {
      "projekt0n/github-nvim-theme",
      lazy = false,
      priority = 1000,
    },
  },

  install = {colorscheme = {"catppuccin", "alabaster"}},
  checker = {enabled = true},
})
