return {
  {
    "saghen/blink.cmp",

    version = "1.*",

    dependencies = {
      "rafamadriz/friendly-snippets",
    },

    opts = {
      keymap = {
        preset = "none",

        ["<C-Space>"] = {
          "show",
          "show_documentation",
          "hide_documentation",
        },

        ["<C-e>"] = {
          "hide",
        },

        ["<C-n>"] = {
          "select_next",
          "fallback",
        },

        ["<C-p>"] = {
          "select_prev",
          "fallback",
        },

        ["<C-y>"] = {
          "select_and_accept",
        },

        ["<CR>"] = {
          "accept",
          "fallback",
        },

        ["<Tab>"] = {
          "snippet_forward",
          "fallback",
        },

        ["<S-Tab>"] = {
          "snippet_backward",
          "fallback",
        },
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        accept = {
          auto_brackets = {
            enabled = true,
          },
        },

        menu = {
          border = "rounded",

          draw = {
            treesitter = {
              "lsp",
            },

            columns = {
              {
                "label",
                "label_description",
                gap = 1,
              },

              {
                "kind",
                "source_name",
                gap = 1,
              },
            },
          },
        },

        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,

          window = {
            border = "rounded",
          },
        },

        ghost_text = {
          enabled = false,
        },
      },

      signature = {
        enabled = true,

        window = {
          border = "rounded",
        },
      },

      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
        },
      },

      snippets = {
        preset = "default",
      },

      fuzzy = {
        implementation = "lua",
      },
    },

    opts_extend = {
      "sources.default",
    },
  },
}
