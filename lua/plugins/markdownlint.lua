-- return {
--   "stevearc/conform.nvim",
--   opts = {
--     formatters_by_ft = {
--       markdown = { "markdownlint-cli2-fix" }, -- usa o "fix" ao salvar
--     },
--     format_on_save = {
--       lsp_fallback = true,
--       timeout_ms = 5000,
--     }
--   },
-- }
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      markdown = { "markdownlint-cli2" },
    },
    format_on_save = {
      lsp_fallback = true,
      timeout_ms = 5000,
    },
    formatters = {
      ["markdownlint-cli2"] = {
        command = "markdownlint-cli2",
        args = { "--fix" }, -- AQUI ativa a correção automática
        stdin = false,
      },
    },
  },
}
