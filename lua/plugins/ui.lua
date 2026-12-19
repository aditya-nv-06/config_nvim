return {
  {
    "MarcusSanchez/crease.nvim",
    event = "VeryLazy",
    opts = {},
  },

  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("hlchunk").setup({
        chunk = {
          enable = true,
          use_treesitter = true,
          style = {
            { fg = "#806d9c" },
            { fg = "#c21f30" },
          },
        },
        indent = { enable = false },
        line_num = { enable = false },
        blank = { enable = false },
      })
    end,
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
      "hrsh7th/nvim-cmp",
    },

    opts = {
      cmdline = {
        enabled = true,
        view = "cmdline",
      },

      messages = {
        enabled = true,
      },

      popupmenu = {
        enabled = true,
        backend = "cmp",
      },

      notify = {
        enabled = true,
      },

      lsp = {
        progress = {
          enabled = true,
        },
        hover = {
          enabled = false,
        },
        signature = {
          enabled = false,
        },
      },

      presets = {
        command_palette = false,
        long_message_to_split = true,
      },
    },

    config = function(_, opts)
      require("notify").setup({
        timeout = 2500,
        render = "compact",
        stages = "fade_in_slide_out",
        max_width = 60,
        max_height = 8,
        top_down = true,
        background_colour = "#1b1d2b",
      })
      vim.notify = require("notify")

      require("noice").setup(opts)
    end,
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
      { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP Definitions / references / ... (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },

    config = function()
      require("lualine").setup({
        options = {
          icons_enabled = true,
          theme = "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          globalstatus = true,
          refresh = { statusline = 1000 },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " " } } },
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location", function() return os.date("%Y-%m-%d %H:%M") end },
        },
      })
    end,
  },

  { "nvim-tree/nvim-web-devicons" },

  {
    "akinsho/bufferline.nvim",
    lazy = false,
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        separator_style = "slant",
        always_show_bufferline = true,
        show_close_icon = false,
        offsets = {
          { filetype = "NvimTree", text = "Explorer", highlight = "Directory", separator = true },
        },
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },

    opts = {
      view = {
        width = 20,
        side = "left",
        preserve_window_proportions = true,
      },
    },
  },

  {
    "sphamba/smear-cursor.nvim",
    lazy = false,

    opts = {
      stiffness = 0.8,
      trailing_stiffness = 0.6,
      stiffness_insert_mode = 0.7,
      trailing_stiffness_insert_mode = 0.7,
      damping = 0.95,
      damping_insert_mode = 0.95,
      min_movement = 0.5,
    },
  },
}
