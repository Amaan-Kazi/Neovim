return {
  ---@module 'custom.types.formatter'
  ---@type formatter_config[]
  configs = require 'custom.packages.formatters.configs',

  ---@module 'custom.types.formatter'
  ---@type table<string, formatters_for_ft>
  by_ft = require 'custom.packages.formatters.by_ft',
}
