-- spec/paint_spec.lua
-- Tests for lua/paint/init.lua
-- Run with: make test   or   busted spec/paint_spec.lua

require("spec.support.init")

-- ── helpers ──────────────────────────────────────────────────────────────────

local function fresh()
  package.loaded["paint"] = nil
  return require("paint")
end

-- ─────────────────────────────────────────────────────────────────────────────
describe("paint module", function()
  it("loads without error", function()
    assert.has_no.errors(function() fresh() end)
  end)

  it("returns a table with setup function", function()
    local paint = fresh()
    assert.is_table(paint)
    assert.is_function(paint.setup)
  end)

  it("exposes highlight_colors function", function()
    local paint = fresh()
    assert.is_function(paint.highlight_colors)
  end)
end)

-- ─────────────────────────────────────────────────────────────────────────────
describe("setup", function()
  it("runs without error with no args", function()
    local paint = fresh()
    assert.has_no.errors(function() paint.setup() end)
  end)

  it("runs without error with empty opts", function()
    local paint = fresh()
    assert.has_no.errors(function() paint.setup({}) end)
  end)

  it("accepts custom symbol", function()
    local paint = fresh()
    assert.has_no.errors(function()
      paint.setup({ symbol = "● " })
    end)
  end)

  it("accepts custom filetypes", function()
    local paint = fresh()
    assert.has_no.errors(function()
      paint.setup({ filetypes = { "css", "html", "tsx" } })
    end)
  end)

  it("accepts auto_trigger = false", function()
    local paint = fresh()
    assert.has_no.errors(function()
      paint.setup({ auto_trigger = false })
    end)
  end)
end)

-- ─────────────────────────────────────────────────────────────────────────────
describe("color detection via highlight_colors", function()
  local paint

  before_each(function()
    paint = fresh()
    paint.setup()
    vim._hl = {}
  end)

  it("detects hex colors in buffer lines", function()
    vim.api.nvim_buf_get_lines = function() return { "color: #FF0000;" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects rgb() colors", function()
    vim.api.nvim_buf_get_lines = function() return { "color: rgb(255, 128, 0);" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects rgba() colors", function()
    vim.api.nvim_buf_get_lines = function() return { "color: rgba(255, 128, 0, 0.5);" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects hsl() colors", function()
    vim.api.nvim_buf_get_lines = function() return { "color: hsl(120, 100%, 50%);" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects named CSS colors", function()
    vim.api.nvim_buf_get_lines = function() return { "color: red;" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects 3-digit hex shorthand", function()
    vim.api.nvim_buf_get_lines = function() return { "color: #F00;" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects 8-digit hex (RRGGBBAA)", function()
    vim.api.nvim_buf_get_lines = function() return { "color: #FF000080;" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)

  it("detects multiple colors on the same line", function()
    vim.api.nvim_buf_get_lines = function()
      return { "border: 1px solid #FF0000; background: #00FF00;" }
    end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.equal(2, #extmarks)
  end)

  it("creates highlight groups with correct naming", function()
    vim.api.nvim_buf_get_lines = function() return { "color: #FF0000;" } end
    vim.api.nvim_buf_set_extmark = function() end

    paint.highlight_colors()
    assert.is_table(vim._hl["PaintColor_FF0000"])
  end)

  it("produces no extmarks for lines without colors", function()
    vim.api.nvim_buf_get_lines = function() return { "font-size: 16px;" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.equal(0, #extmarks)
  end)

  it("handles empty buffer", function()
    vim.api.nvim_buf_get_lines = function() return {} end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    assert.has_no.errors(function() paint.highlight_colors() end)
    assert.equal(0, #extmarks)
  end)

  it("handles percentage-based rgb values", function()
    vim.api.nvim_buf_get_lines = function() return { "color: rgb(100%, 50%, 0%);" } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
  end)
end)

-- ─────────────────────────────────────────────────────────────────────────────
describe("Color() function format (Android/Material Design)", function()
  local paint

  before_each(function()
    paint = fresh()
    paint.setup()
    vim._hl = {}
  end)

  it("detects Color(0xAARRGGBB) format (strips alpha)", function()
    vim.api.nvim_buf_get_lines = function() return { "primary = Color(0xFFF3A712)," } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
    assert.is_table(vim._hl["PaintColor_F3A712"])
  end)

  it("detects Color(0xRRGGBB) format (6-digit, no alpha)", function()
    vim.api.nvim_buf_get_lines = function() return { "color = Color(0xFF0000)," } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
    assert.is_table(vim._hl["PaintColor_FF0000"])
  end)

  it("detects Color(0xAARRGGBB) format dropping alpha", function()
    vim.api.nvim_buf_get_lines = function() return { "primary = Color(0x80F3A712)," } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
    assert.is_table(vim._hl["PaintColor_F3A712"])
  end)

  it("detects multiple Color() values on one line", function()
    vim.api.nvim_buf_get_lines = function()
      return { "primary = Color(0xFFF3A712), onPrimary = Color(0xFF1C1B1F)," }
    end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.equal(2, #extmarks)
  end)

  it("detects full Material Design color palette", function()
    vim.api.nvim_buf_get_lines = function()
      return {
        "primary = Color(0xFFF3A712),",
        "onPrimary = Color(0xFF1C1B1F),",
        "primaryContainer = Color(0xFF6B2A1E),",
        "onPrimaryContainer = Color(0xFFFFF0D0),",
        "secondary = Color(0xFFAF3B2A),",
        "surface = Color(0xFF141218),",
        "onSurface = Color(0xFFE6E1E5),",
        "surfaceVariant = Color(0xFF2B2930),",
        "onSurfaceVariant = Color(0xFFCAC4D0),",
        "outline = Color(0xFF938F99),",
        "background = Color(0xFF0F0D13),",
        "onBackground = Color(0xFFE6E1E5),",
        "error = Color(0xFFF2B8B5),",
        "inverseSurface = Color(0xFFE6E1E5),",
        "inverseOnSurface = Color(0xFF313033),",
      }
    end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.equal(15, #extmarks)
  end)

  it("produces no extmarks for Color() without valid hex", function()
    vim.api.nvim_buf_get_lines = function() return { "foo = Color(0xZZZZZZ)," } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.equal(0, #extmarks)
  end)

  it("supports lowercase 0x prefix", function()
    vim.api.nvim_buf_get_lines = function() return { "color = Color(0xff0000)," } end

    local extmarks = {}
    vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
      table.insert(extmarks, { line = line, col = col, opts = opts })
    end

    paint.highlight_colors()
    assert.is_true(#extmarks > 0)
    assert.is_table(vim._hl["PaintColor_FF0000"])
  end)
end)

-- ─────────────────────────────────────────────────────────────────────────────
describe("named colors coverage", function()
  local paint

  before_each(function()
    paint = fresh()
    paint.setup()
    vim._hl = {}
  end)

  local test_colors = {
    { name = "aliceblue",   hex = "F0F8FF" },
    { name = "coral",       hex = "FF7F50" },
    { name = "gold",        hex = "FFD700" },
    { name = "indigo",      hex = "4B0082" },
    { name = "tomato",      hex = "FF6347" },
    { name = "yellowgreen", hex = "9ACD32" },
  }

  for _, tc in ipairs(test_colors) do
    it("detects named color: " .. tc.name, function()
      vim.api.nvim_buf_get_lines = function() return { "color: " .. tc.name .. ";" } end

      local extmarks = {}
      vim.api.nvim_buf_set_extmark = function(buf, ns, line, col, opts)
        table.insert(extmarks, { line = line, col = col, opts = opts })
      end

      paint.highlight_colors()
      assert.is_true(#extmarks > 0, "Expected extmark for color: " .. tc.name)
      assert.is_table(vim._hl["PaintColor_" .. tc.hex])
    end)
  end
end)
