return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",

    opts = {
      preset = "modern",

      delay = 300,

      icons = {
        breadcrumb = "»",
        separator = "➜",
        group = "+",
      },

      win = {
        border = "rounded",
      },

      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Code" },
        { "<leader>f", group = "Recherche" },
        { "<leader>g", group = "Git" },
        { "<leader>n", group = "Notes" },
        { "<leader>r", group = "Rust" },
        { "<leader>t", group = "Tests" },
        { "<leader>w", group = "Fenêtres" },
      },
    },
  },
}
