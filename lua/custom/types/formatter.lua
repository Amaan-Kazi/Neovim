---@meta

---@module 'conform'
---@class (exact)    formatter_config
---@field name       string                           Formatter name
---@field mason_name string?                          Mason package name
---@field config     conform.FormatterConfigOverride?

---@module 'conform'
---@class (exact)           formatters_for_ft
---@field formatters        conform.FiletypeFormatter
---@field format_on_save    boolean?                  Run the formatters on file save
---@field format_after_save boolean?                  Run the formatters after file save
