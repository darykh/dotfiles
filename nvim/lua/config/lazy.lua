local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"

  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })

  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Impossible d'installer lazy.nvim:\n", "ErrorMsg" },
      { output, "WarningMsg" },
      { "\nAppuie sur une touche pour quitter.", "MoreMsg" },
    }, true, {})

    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.runtimepath:prepend(lazypath)

require("lazy").setup({
  spec = {
    {
      import = "plugins.ui",
    },
    {  
      import = "plugins.coding",
    },
    {
      import = "plugins.lsp",
    },
    {
      import = "plugins.tools",
    },
  },

  install = {
    colorscheme = { "habamax" },
  },

  checker = {
    enabled = false,
  },

  change_detection = {
    notify = false,
  },

  ui = {
    border = "rounded",
  },
})
