local parsers = {
  -- Développement principal
  "rust",
  "toml",

  -- Configuration Neovim
  "lua",
  "vim",
  "vimdoc",

  -- Prise de notes
  "markdown",
  "markdown_inline",

  -- Administration et configuration
  "bash",
  "json",
  "yaml",

  -- Outils usuels
  "git_config",
  "git_rebase",
  "gitcommit",
  "gitignore",
  "diff",
  "regex",
}

local enabled_filetypes = {
  "rust",
  "toml",
  "lua",
  "vim",
  "help",
  "markdown",
  "bash",
  "sh",
  "json",
  "yaml",
  "gitconfig",
  "gitrebase",
  "gitcommit",
  "gitignore",
  "diff",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",

    -- La nouvelle version ne supporte pas le lazy-loading.
    lazy = false,

    -- Maintient les parseurs synchronisés avec le plugin.
    build = ":TSUpdate",

    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- L'installation est asynchrone et ne fait rien si les parseurs
      -- demandés sont déjà installés.
      treesitter.install(parsers)

      local group = vim.api.nvim_create_augroup(
        "user_treesitter",
        { clear = true }
      )

      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = enabled_filetypes,

        callback = function(args)
          -- Active la coloration syntaxique Treesitter.
          pcall(vim.treesitter.start, args.buf)

          -- Active l'indentation Treesitter.
          -- Cette fonctionnalité reste considérée comme expérimentale.
          vim.bo[args.buf].indentexpr =
            "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
