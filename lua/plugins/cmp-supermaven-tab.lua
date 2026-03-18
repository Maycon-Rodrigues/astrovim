return {
  "hrsh7th/nvim-cmp",
  opts = function(_, opts)
    local cmp = require("cmp")
    local feedkey = function(key)
      vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(key, true, false, true), "n", false)
    end

    -- API do supermaven
    local ok, sm = pcall(require, "supermaven-nvim.api")
    if not ok then return opts end

    -- helper p/ checar palavra antes do cursor
    local has_words_before = function()
      local line, col = unpack(vim.api.nvim_win_get_cursor(0))
      if col == 0 then return false end
      local text = vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]
      return text:sub(col, col):match("%s") == nil
    end

    opts.mapping = opts.mapping or {}
    opts.mapping["<Tab>"] = cmp.mapping(function(fallback)
      if sm.has_suggestion and sm.has_suggestion() then
        sm.accept_suggestion()
      elseif cmp.visible() then
        cmp.select_next_item()
      elseif has_words_before() then
        cmp.complete()
      else
        feedkey("<Tab>")
      end
    end, { "i", "s" })

    opts.mapping["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      else
        feedkey("<S-Tab>")
      end
    end, { "i", "s" })

    return opts
  end,
}
