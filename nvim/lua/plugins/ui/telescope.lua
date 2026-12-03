local make_command = vim.fn.has("freebsd") == 1 and "gmake" or "make"
return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    cmd = "Telescope",

    dependencies = {
      "nvim-lua/plenary.nvim",

      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = make_command,
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
    },

    keys = {
      {
        "<leader>ff",
        function()
          require("telescope.builtin").find_files()
        end,
        desc = "Rechercher des fichiers",
      },

      {
        "<leader>fF",
        function()
          require("telescope.builtin").find_files({
            hidden = true,
            no_ignore = true,
          })
        end,
        desc = "Rechercher tous les fichiers",
      },

      {
        "<leader>fg",
        function()
          require("telescope.builtin").live_grep()
        end,
        desc = "Rechercher du texte",
      },

      {
        "<leader>fw",
        function()
          require("telescope.builtin").grep_string()
        end,
        desc = "Rechercher le mot courant",
      },

      {
        "<leader>fb",
        function()
          require("telescope.builtin").buffers()
        end,
        desc = "Rechercher un buffer",
      },

      {
        "<leader>fr",
        function()
          require("telescope.builtin").oldfiles()
        end,
        desc = "Fichiers récents",
      },

      {
        "<leader>fh",
        function()
          require("telescope.builtin").help_tags()
        end,
        desc = "Rechercher dans l'aide",
      },

      {
        "<leader>fk",
        function()
          require("telescope.builtin").keymaps()
        end,
        desc = "Rechercher un raccourci",
      },

      {
        "<leader>fc",
        function()
          require("telescope.builtin").commands()
        end,
        desc = "Rechercher une commande",
      },

      {
        "<leader>fd",
        function()
          require("telescope.builtin").diagnostics()
        end,
        desc = "Rechercher un diagnostic",
      },
    },

    opts = function()
      local actions = require("telescope.actions")

      return {
        defaults = {
          prompt_prefix = "> ",
          selection_caret = "> ",

          path_display = {
            "smart",
          },

          sorting_strategy = "ascending",

          layout_config = {
            prompt_position = "top",

            horizontal = {
              preview_width = 0.55,
            },

            vertical = {
              mirror = false,
            },

            width = 0.90,
            height = 0.85,
          },

          mappings = {
            i = {
              ["<Esc>"] = actions.close,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_selected_to_qflist
                + actions.open_qflist,
            },

            n = {
              ["q"] = actions.close,
              ["j"] = actions.move_selection_next,
              ["k"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_selected_to_qflist
                + actions.open_qflist,
            },
          },
        },

        pickers = {
          find_files = {
            hidden = true,
          },

          buffers = {
            sort_mru = true,
            ignore_current_buffer = true,

            mappings = {
              i = {
                ["<C-d>"] = actions.delete_buffer,
              },

              n = {
                ["dd"] = actions.delete_buffer,
              },
            },
          },
        },

        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
      }
    end,

    config = function(_, opts)
      local telescope = require("telescope")

      telescope.setup(opts)

      pcall(telescope.load_extension, "fzf")
    end,
  },
}
