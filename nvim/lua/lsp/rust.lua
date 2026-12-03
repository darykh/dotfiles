local M = {}

function M.setup(capabilities)
  vim.lsp.config("rust_analyzer", {
    capabilities = capabilities,

    settings = {
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = true,
        },

        check = {
          command = "clippy",
        },

        completion = {
          callable = {
            snippets = "add_parentheses",
          },
        },

        diagnostics = {
          enable = true,
        },

        inlayHints = {
          bindingModeHints = {
            enable = false,
          },

          chainingHints = {
            enable = true,
          },

          closingBraceHints = {
            enable = true,
            minLines = 20,
          },

          closureReturnTypeHints = {
            enable = "never",
          },

          lifetimeElisionHints = {
            enable = "never",
            useParameterNames = false,
          },

          parameterHints = {
            enable = true,
          },

          typeHints = {
            enable = true,
            hideClosureInitialization = false,
            hideNamedConstructor = false,
          },
        },

        procMacro = {
          enable = true,
        },
      },
    },
  })

  vim.lsp.enable("rust_analyzer")
end

return M
