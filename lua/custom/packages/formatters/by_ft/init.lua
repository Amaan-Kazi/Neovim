---@module 'custom.types.formatter'
---@type table<string, formatters_for_ft>
return {
  lua = {
    format_on_save = true,
    format_after_save = false,

    formatters = { 'stylua' },
  },

  c = {
    format_on_save = false,
    format_after_save = false,

    formatters = { lsp_format = 'never' },
  },
  cpp = {
    format_on_save = false,
    format_after_save = false,

    formatters = { lsp_format = 'never' },
  },

  html = {
    format_on_save = false,
    format_after_save = false,

    formatters = { lsp_format = 'never' },
  },
}

-- Conform can also run multiple formatters sequentially
-- python = { "isort", "black" },
--
-- You can use 'stop_after_first' to run the first available formatter from the list
-- javascript = { "prettierd", "prettier", stop_after_first = true },
--
-- You can use 'lsp_format' and other options to override defaults
