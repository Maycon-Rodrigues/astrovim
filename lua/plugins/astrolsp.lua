return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = function(_, opts)
    local lspconfig = require("lspconfig")

    ---------------------------------------------------------------------------
    -- 🔧 Corrige conflito de encoding entre Pyright (UTF-16) e Ruff (UTF-8)
    ---------------------------------------------------------------------------
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.positionEncodings = { "utf-16" }

    -- Reconfigura manualmente os LSPs
    lspconfig.pyright.setup({ capabilities = capabilities })
    lspconfig.ruff.setup({ capabilities = capabilities })

    ---------------------------------------------------------------------------
    -- ⚙️ Configurações padrões do AstroLSP
    ---------------------------------------------------------------------------
    opts.features = {
      codelens = true,        -- enable/disable codelens refresh on start
      inlay_hints = true,     -- enable/disable inlay hints on start
      semantic_tokens = true, -- enable/disable semantic token highlighting
    }

    opts.formatting = {
      format_on_save = {
        enabled = true, -- enable or disable format on save globally
        allow_filetypes = { "python" },
        ignore_filetypes = {},
      },
      disabled = {},
      timeout_ms = 1000,
    }

    opts.servers = {
      -- "pyright"
    }

    opts.config = {
      -- clangd example
      -- clangd = { capabilities = { offsetEncoding = "utf-8" } },
      rust_analyzer = {
        capabilities = {
          offsetEncoding = { "utf-8" },
        },
        settings = {
          ["rust-analyzer"] = {
            check = { command = "check", extraArgs = {} },
            cargo = {
              extraEnv = { CARGO_PROFILE_RUST_ANALYZER_INHERITS = "dev" },
              extraArgs = { "--profile", "rust-analyzer" },
            },
          },
        },
        signatureInfo = { detail = "full", documentation = true },
      },
      pyright = {
        capabilities = {
          positionEncodings = { "utf-16" },
        },
      },
      ruff = {
        capabilities = {
          positionEncodings = { "utf-16" },
        },
      },
    }

    opts.handlers = {}

    opts.autocmds = {
      lsp_codelens_refresh = {
        cond = "textDocument/codeLens",
        {
          event = { "InsertLeave", "BufEnter" },
          desc = "Refresh codelens (buffer)",
          callback = function(args)
            if require("astrolsp").config.features.codelens then
              vim.lsp.codelens.refresh { bufnr = args.buf }
            end
          end,
        },
      },
    }

    -- Mescla mappings customizados com os padrão do AstroNvim
    -- Usa extend ao invés de substituir para preservar mappings padrão como "gd"
    if not opts.mappings then opts.mappings = {} end
    if not opts.mappings.n then opts.mappings.n = {} end
    if not opts.mappings.i then opts.mappings.i = {} end
    
    -- Adiciona apenas os mappings customizados (os padrão serão preservados)
    opts.mappings.n["<Leader>uY"] = {
      function() require("astrolsp.toggles").buffer_semantic_tokens() end,
      desc = "Toggle LSP semantic highlight (buffer)",
      cond = function(client)
        return client.supports_method "textDocument/semanticTokens/full"
          and vim.lsp.semantic_tokens ~= nil
      end,
    }
    opts.mappings.n["<Leader>lh"] = {
      function() vim.lsp.buf.signature_help() end,
      desc = "Signature help",
      cond = "textDocument/signatureHelp",
    }
    opts.mappings.n["<C-k>"] = {
      function() vim.lsp.buf.signature_help() end,
      desc = "Signature help",
      cond = "textDocument/signatureHelp",
    }
    opts.mappings.i["<C-k>"] = {
      function() vim.lsp.buf.signature_help() end,
      desc = "Signature help",
      cond = "textDocument/signatureHelp",
    }

    opts.on_attach = function(client, bufnr)
      if client.server_capabilities.signatureHelpProvider then
        vim.keymap.set("n", "<Leader>lh", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature help" })
        vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature help" })
        vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature help" })
      end
    end

    return opts
  end,
}
