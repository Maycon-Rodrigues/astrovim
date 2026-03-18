return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "User AstroFile",
  opts = { suggestion = { auto_trigger = true, debounce = 150 }, server_opts_overrides = { enabled = false } },
}

-- Configuração do Copilot para resolver conflito de encoding
-- return {
--   "zbirenbaum/copilot.lua",
--   opts = {
--     server_opts_overrides = {
--       capabilities = {
--         offsetEncoding = "utf-8",
--       },
--     },
--   },
-- }
