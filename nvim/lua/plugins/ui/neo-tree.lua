return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },

    cmd = "Neotree",

    keys = {
      {
        "<leader>e",
        "<cmd>Neotree toggle reveal left<cr>",
        desc = "Afficher ou masquer l'explorateur",
      },
    },

    opts = {
      close_if_last_window = false,

      popup_border_style = "rounded",

      enable_git_status = true,
      enable_diagnostics = true,

      filesystem = {
        bind_to_cwd = false,
        follow_current_file = {
          enabled = true,
        },

        filtered_items = {
          visible = false,
          hide_dotfiles = false,
          hide_gitignored = true,
        },

        window = {
          position = "left",
          width = 32,

          mappings = {
            ["<space>"] = "none",
            ["l"] = "open",
            ["h"] = "close_node",
            ["q"] = "close_window",
          },
        },
      },

      default_component_configs = {
        indent = {
          with_expanders = true,
          expander_collapsed = ">",
          expander_expanded = "v",
        },

        icon = {
          folder_closed = "[+]",
          folder_open = "[-]",
          folder_empty = "[ ]",
          default = " ",
        },

        git_status = {
          symbols = {
            added = "A",
            modified = "M",
            deleted = "D",
            renamed = "R",
            untracked = "?",
            ignored = "!",
            unstaged = "U",
            staged = "S",
            conflict = "C",
          },
        },
      },
    },
  },
}
