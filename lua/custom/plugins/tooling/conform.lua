local formatters = require 'custom.packages.formatters'

local formatters_config = {}
for _, formatter in ipairs(formatters.configs) do
  formatters_config[formatter.name] = formatter.config
end

local formatters_by_ft = {}
for ft, formatter in pairs(formatters.by_ft) do
  formatters_by_ft[ft] = formatter.formatters
end

---@module 'lazy'
---@type LazySpec
return {
  'stevearc/conform.nvim',

  lazy = true,
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },

  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true }
      end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },

  init = function()
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,

  ---@module 'conform'
  ---@type conform.setupOpts
  opts = {
    notify_on_error = true,
    notify_no_formatters = true,

    -- Order of overriding format options
    --
    -- default_format_opts
    -- formatters_by_ft[ft].formatters[option]
    -- conform.format() / format_on_save / format_after_save
    --
    -- the conform.format() function is called by format_on_save and format_after_save as well
    -- but they also allow overriding options statically or dynamically via function
    -- the only difference is they are triggered on respective autocmds

    default_format_opts = {
      timeout_ms = 1000,
      lsp_format = 'fallback',
    },

    -- returning nil disables format_on_save or format_after_save
    -- returning a table with missing or nil fields doesnt override those fields and uses default_format_opts then formatters_by_ft config
    format_on_save = function(bufnr)
      if formatters.by_ft[vim.bo[bufnr].filetype] == nil then
        return nil
      end

      if formatters.by_ft[vim.bo[bufnr].filetype].format_on_save then
        return {}
      else
        return nil
      end
    end,

    format_after_save = function(bufnr)
      if formatters.by_ft[vim.bo[bufnr].filetype] == nil then
        return nil
      end

      if formatters.by_ft[vim.bo[bufnr].filetype].format_after_save then
        return {}
      else
        return nil
      end
    end,

    formatters = formatters_config,
    formatters_by_ft = formatters_by_ft,
  },
}
