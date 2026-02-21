# paint.nvim

**paint.nvim** renders a tiny colored inline symbol next to every CSS color value
in your buffer — giving you an instant visual preview without replacing the text.

<!-- demo gif placeholder -->

## ✨ Features

- 🎨 Inline color preview using virtual text (no text replacement)
- 🔢 Supports all CSS color formats:
  - Hex: `#RGB`, `#RRGGBB`, `#RGBA`, `#RRGGBBAA`
  - Functions: `rgb()`, `rgba()`, `hsl()`, `hsla()`
  - Percentage-based `rgb()` values
  - All **148 named CSS colors** (e.g. `coral`, `dodgerblue`, `tomato`)
- ⚙️ Fully configurable: symbol, filetypes, auto-trigger
- 🦺 Typed with [LuaLS](https://github.com/LuaLS/lua-language-server) annotations
- 🧪 Unit-tested with [busted](https://lunarmodules.github.io/busted/)

## 📦 Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "gzitei/paint.nvim",
  ft = { "css", "scss", "sass", "less", "stylus" },
  opts = {},
}
```

Pass `opts = {}` to use the defaults, or override any values you like
(see [Configuration](#-configuration) below).

## 🚀 Usage

paint.nvim activates automatically for supported file types.
You can also trigger it or inspect it manually:

| Command        | Description                            |
|----------------|----------------------------------------|
| `:Paint`       | Refresh color highlights in the buffer |
| `:PaintDebug [color]` | Debug a specific color value    |
| `:PaintList`   | List all active highlight groups       |

## ⚙️ Configuration

All options and their defaults:

```lua
require("paint").setup({
  -- Symbol rendered inline next to each color value.
  -- Any string works; Nerd Font icons look great.
  symbol = "󱓻 ",

  -- File types that trigger automatic highlighting.
  filetypes = { "css", "scss", "sass", "less", "stylus" },

  -- When true, highlights update on BufEnter, BufWritePost,
  -- TextChanged, TextChangedI, and FileType events.
  auto_trigger = true,
})
```

### Example: extend filetypes

```lua
require("paint").setup({
  symbol      = " ",
  filetypes   = {
    "css", "scss", "sass", "less", "stylus",
    "html", "typescript", "typescriptreact",
    "javascript", "javascriptreact", "dart",
  },
  auto_trigger = true,
})
```

## 🧪 Development

### Running tests

```bash
make test
```

Requires [busted](https://lunarmodules.github.io/busted/):

```bash
luarocks install busted
```

## 📄 License

MIT
