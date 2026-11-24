return {

  { "junegunn/goyo.vim",
    dependencies = { "junegunn/limelight.vim" },
    keys = {
      { "<leader>ps", "<cmd>Goyo<cr><cmd>Limelight!!<cr>", desc = "Turn on prose mode" },
    }
  },

  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      "nvim-lua/plenary.nvim",         -- required
      "sindrets/diffview.nvim",        -- optional - Diff integration

      -- Only one of these is needed.
      "nvim-telescope/telescope.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" }
    }
  },

  { 'nvim-telescope/telescope.nvim', tag = 'v0.2.2',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function() 
      require 'config.telescope'
    end
  },

  { 'neovim/nvim-lspconfig',
    config = function()
      require 'config.lspconfig'
    end
  },

  { 'hrsh7th/nvim-cmp',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-vsnip',
      'hrsh7th/vim-vsnip'
    },
    config = function()
      require 'config.cmp'
    end
  },

  { 'scalameta/nvim-metals',
    config = function() require 'config.metals' end,
    dependencies = {
      'nvim-lua/plenary.nvim',
      'hrsh7th/nvim-cmp',
      'j-hui/fidget.nvim'
    }
  },

  { 'lewis6991/gitsigns.nvim',
    tag = 'release',
    config = function() 
      require('gitsigns').setup { current_line_blame = true }
    end
  },

  { 'nvim-treesitter/nvim-treesitter',
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require 'config.treesitter'
    end
  },

  { "nvim-tree/nvim-tree.lua",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup {}
    end,
  },

};
