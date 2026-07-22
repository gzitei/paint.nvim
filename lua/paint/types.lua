---@meta paint

---@class PaintConfig
---@field symbol string Inline symbol rendered next to each color value (default: "󱓻 ")
---@field filetypes string[] List of filetypes to auto-highlight (default: { "css", "scss", "sass", "less", "stylus" })
---@field auto_trigger boolean Whether to auto-highlight on buffer events (default: true)

---@class PaintPattern
---@field pattern string Lua pattern string to match color values
---@field type "hex"|"rgb"|"hsl"|"named"|"color_fn" Color format type

---@class PaintProcessedRange
---@field start integer Start column (1-indexed)
---@field finish integer End column (1-indexed)

---@class Paint
---@field setup fun(opts?: PaintConfig) Configure and initialize paint.nvim
---@field highlight_colors fun() Manually trigger color highlighting on the current buffer
