local group = vim.api.nvim_create_augroup(
  "user_lsp_attach",
  { clear = true }
)

vim.api.nvim_create_autocmd("LspAttach", {
  group = group,

  callback = function(args)
    local buffer = args.buf

    local function map(mode, lhs, rhs, description)
      vim.keymap.set(mode, lhs, rhs, {
        buffer = buffer,
        desc = description,
        silent = true,
      })
    end

    -- Documentation et signatures
    map("n", "K", vim.lsp.buf.hover, "Afficher la documentation")

    map(
      "i",
      "<C-k>",
      vim.lsp.buf.signature_help,
      "Afficher la signature"
    )

    -- Navigation
    if vim.bo[buffer].filetype == "markdown" then
      map(
        "n",
        "gd",
        "gf",
        "Suivre le lien Markdown"
      )
    else
      map(
        "n",
        "gd",
        vim.lsp.buf.definition,
        "Aller à la définition"
      )
    end

    map(
      "n",
      "gD",
      vim.lsp.buf.declaration,
      "Aller à la déclaration"
    )

    map(
      "n",
      "gi",
      vim.lsp.buf.implementation,
      "Aller à l'implémentation"
    )

    map(
      "n",
      "gt",
      vim.lsp.buf.type_definition,
      "Aller à la définition du type"
    )

    -- Actions
    map(
      { "n", "x" },
      "<leader>ca",
      vim.lsp.buf.code_action,
      "Action de code"
    )

    map(
      "n",
      "<leader>cr",
      vim.lsp.buf.rename,
      "Renommer le symbole"
    )

    map(
      "n",
      "<leader>cf",
      function()
        vim.lsp.buf.format({
          async = true,
        })
      end,
      "Formater le fichier"
    )

    -- Diagnostics
    map(
      "n",
      "<leader>cd",
      vim.diagnostic.open_float,
      "Afficher le diagnostic"
    )

    map(
      "n",
      "[d",
      function()
        vim.diagnostic.jump({
          count = -1,
          float = true,
        })
      end,
      "Diagnostic précédent"
    )

    map(
      "n",
      "]d",
      function()
        vim.diagnostic.jump({
          count = 1,
          float = true,
        })
      end,
      "Diagnostic suivant"
    )

    map(
      "n",
      "<leader>cq",
      vim.diagnostic.setloclist,
      "Diagnostics dans la location list"
    )

    -- Inlay hints
    if vim.lsp.inlay_hint then
      map(
        "n",
        "<leader>ch",
        function()
          local enabled = vim.lsp.inlay_hint.is_enabled({
            bufnr = buffer,
          })

          vim.lsp.inlay_hint.enable(not enabled, {
            bufnr = buffer,
          })
        end,
        "Activer ou désactiver les inlay hints"
      )
    end
  end,
})
