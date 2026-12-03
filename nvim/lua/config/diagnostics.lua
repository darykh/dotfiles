vim.diagnostic.config({
  severity_sort = true,

  underline = true,

  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },

  virtual_text = {
    spacing = 4,
    source = "if_many",
    prefix = "●",
  },

  float = {
    border = "rounded",
    source = true,
    header = "",
    prefix = "",
  },

  update_in_insert = false,
})
