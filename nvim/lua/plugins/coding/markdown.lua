local notes_root =
  vim.fn.expand("~/Documents/second-brain")

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",

    ft = {
      "markdown",
    },

    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },

    keys = {
      {
        "<leader>nr",
        "<cmd>RenderMarkdown toggle<cr>",
        desc = "Basculer le rendu Markdown",
      },

      {
        "<leader>nR",
        "<cmd>RenderMarkdown preview<cr>",
        desc = "Prévisualiser Markdown dans Neovim",
      },
    },

    opts = {
      file_types = {
        "markdown",
      },

      render_modes = {
        "n",
        "c",
        "t",
      },

      completions = {
        lsp = {
          enabled = true,
        },
      },

      heading = {
        enabled = true,
        sign = true,
        position = "overlay",
      },

      code = {
        enabled = true,
        sign = true,
        border = "thin",
        width = "block",
        right_pad = 1,
      },

      checkbox = {
        enabled = true,
      },

      pipe_table = {
        enabled = true,
        preset = "round",
      },

      link = {
        enabled = true,
      },
    },
  },

  {
    "nvim-telescope/telescope.nvim",

    keys = {
      {
        "<leader>nf",
        function()
          require("telescope.builtin").find_files({
            cwd = notes_root,
            prompt_title = "Notes",
          })
        end,
        desc = "Rechercher une note",
      },

      {
        "<leader>ng",
        function()
          require("telescope.builtin").live_grep({
            cwd = notes_root,
            prompt_title = "Contenu des notes",
          })
        end,
        desc = "Rechercher dans les notes",
      },

      {
        "<leader>nw",
        function()
          require("telescope.builtin").grep_string({
            cwd = notes_root,
            prompt_title = "Mot dans les notes",
          })
        end,
        desc = "Rechercher le mot dans les notes",
      },

      {
        "<leader>ns",
        function()
          require("telescope.builtin").lsp_document_symbols({
            symbols = {
              "String",
            },
          })
        end,
        desc = "Rechercher un titre dans la note",
      },

      {
        "<leader>nb",
        function()
          require("telescope.builtin").lsp_references({
            include_declaration = false,
          })
        end,
        desc = "Afficher les liens entrants",
      },
    },
  },
}
