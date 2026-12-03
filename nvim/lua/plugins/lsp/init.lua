return {
  {
    "neovim/nvim-lspconfig",

    event = {
      "BufReadPre",
      "BufNewFile",
    },

    dependencies = {
      "saghen/blink.cmp",
    },

    config = function()
      local capabilities =
        require("blink.cmp").get_lsp_capabilities()

      require("lsp.rust").setup(capabilities)
      require("lsp.markdown").setup(capabilities)
    end,
  },
}
