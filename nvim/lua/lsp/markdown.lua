local M = {}

function M.setup(capabilities)
  capabilities = vim.tbl_deep_extend(
    "force",
    capabilities,
    {
      workspace = {
        didChangeWatchedFiles = {
          dynamicRegistration = true,
        },
      },
    }
  )

  local publish_diagnostics =
    vim.lsp.handlers["textDocument/publishDiagnostics"]

  vim.lsp.config("markdown_oxide", {
    capabilities = capabilities,

    handlers = {
      ["textDocument/publishDiagnostics"] = function(
        err,
        result,
        ctx,
        config
      )
        if result and result.diagnostics then
          result.diagnostics = vim.tbl_filter(
            function(diagnostic)
              return diagnostic.message
                ~= "Unresolved Reference"
            end,
            result.diagnostics
          )
        end

        publish_diagnostics(err, result, ctx, config)
      end,
    },
  })

  vim.lsp.enable("markdown_oxide")
end

return M
