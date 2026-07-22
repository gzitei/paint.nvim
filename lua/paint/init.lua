require("paint.types")

---@type Paint
local M = {}

-- ── Default configuration ─────────────────────────────────────────────────────

---@type PaintConfig
local default_config = {
    symbol      = '󱓻 ',
    filetypes   = { 'css', 'scss', 'sass', 'less', 'stylus' },
    auto_trigger = true,
}

---@type PaintConfig
local config = {}

-- ── Named CSS colors ──────────────────────────────────────────────────────────

---@type table<string, string>
local color_names = {
    aliceblue            = '#F0F8FF',
    antiquewhite         = '#FAEBD7',
    aqua                 = '#00FFFF',
    aquamarine           = '#7FFFD4',
    azure                = '#F0FFFF',
    beige                = '#F5F5DC',
    bisque               = '#FFE4C4',
    black                = '#000000',
    blanchedalmond       = '#FFEBCD',
    blue                 = '#0000FF',
    blueviolet           = '#8A2BE2',
    brown                = '#A52A2A',
    burlywood            = '#DEB887',
    cadetblue            = '#5F9EA0',
    chartreuse           = '#7FFF00',
    chocolate            = '#D2691E',
    coral                = '#FF7F50',
    cornflowerblue       = '#6495ED',
    cornsilk             = '#FFF8DC',
    crimson              = '#DC143C',
    cyan                 = '#00FFFF',
    darkblue             = '#00008B',
    darkcyan             = '#008B8B',
    darkgoldenrod        = '#B8860B',
    darkgray             = '#A9A9A9',
    darkgreen            = '#006400',
    darkkhaki            = '#BDB76B',
    darkmagenta          = '#8B008B',
    darkolivegreen       = '#556B2F',
    darkorange           = '#FF8C00',
    darkorchid           = '#9932CC',
    darkred              = '#8B0000',
    darksalmon           = '#E9967A',
    darkseagreen         = '#8FBC8F',
    darkslateblue        = '#483D8B',
    darkslategray        = '#2F4F4F',
    darkturquoise        = '#00CED1',
    darkviolet           = '#9400D3',
    deeppink             = '#FF1493',
    deepskyblue          = '#00BFFF',
    dimgray              = '#696969',
    dodgerblue           = '#1E90FF',
    firebrick            = '#B22222',
    floralwhite          = '#FFFAF0',
    forestgreen          = '#228B22',
    fuchsia              = '#FF00FF',
    gainsboro            = '#DCDCDC',
    ghostwhite           = '#F8F8FF',
    gold                 = '#FFD700',
    goldenrod            = '#DAA520',
    gray                 = '#808080',
    green                = '#008000',
    greenyellow          = '#ADFF2F',
    honeydew             = '#F0FFF0',
    hotpink              = '#FF69B4',
    indianred            = '#CD5C5C',
    indigo               = '#4B0082',
    ivory                = '#FFFFF0',
    khaki                = '#F0E68C',
    lavender             = '#E6E6FA',
    lavenderblush        = '#FFF0F5',
    lawngreen            = '#7CFC00',
    lemonchiffon         = '#FFFACD',
    lightblue            = '#ADD8E6',
    lightcoral           = '#F08080',
    lightcyan            = '#E0FFFF',
    lightgoldenrodyellow = '#FAFAD2',
    lightgray            = '#D3D3D3',
    lightgreen           = '#90EE90',
    lightpink            = '#FFB6C1',
    lightsalmon          = '#FFA07A',
    lightseagreen        = '#20B2AA',
    lightskyblue         = '#87CEFA',
    lightslategray       = '#778899',
    lightsteelblue       = '#B0C4DE',
    lightyellow          = '#FFFFE0',
    lime                 = '#00FF00',
    limegreen            = '#32CD32',
    linen                = '#FAF0E6',
    magenta              = '#FF00FF',
    maroon               = '#800000',
    mediumaquamarine     = '#66CDAA',
    mediumblue           = '#0000CD',
    mediumorchid         = '#BA55D3',
    mediumpurple         = '#9370DB',
    mediumseagreen       = '#3CB371',
    mediumslateblue      = '#7B68EE',
    mediumspringgreen    = '#00FA9A',
    mediumturquoise      = '#48D1CC',
    mediumvioletred      = '#C71585',
    midnightblue         = '#191970',
    mintcream            = '#F5FFFA',
    mistyrose            = '#FFE4E1',
    moccasin             = '#FFE4B5',
    navajowhite          = '#FFDEAD',
    navy                 = '#000080',
    oldlace              = '#FDF5E6',
    olive                = '#808000',
    olivedrab            = '#6B8E23',
    orange               = '#FFA500',
    orangered            = '#FF4500',
    orchid               = '#DA70D6',
    palegoldenrod        = '#EEE8AA',
    palegreen            = '#98FB98',
    paleturquoise        = '#AFEEEE',
    palevioletred        = '#DB7093',
    papayawhip           = '#FFEFD5',
    peachpuff            = '#FFDAB9',
    peru                 = '#CD853F',
    pink                 = '#FFC0CB',
    plum                 = '#DDA0DD',
    powderblue           = '#B0E0E6',
    purple               = '#800080',
    red                  = '#FF0000',
    rosybrown            = '#BC8F8F',
    royalblue            = '#4169E1',
    saddlebrown          = '#8B4513',
    salmon               = '#FA8072',
    sandybrown           = '#F4A460',
    seagreen             = '#2E8B57',
    seashell             = '#FFF5EE',
    sienna               = '#A0522D',
    silver               = '#C0C0C0',
    skyblue              = '#87CEEB',
    slateblue            = '#6A5ACD',
    slategray            = '#708090',
    snow                 = '#FFFAFA',
    springgreen          = '#00FF7F',
    steelblue            = '#4682B4',
    tan                  = '#D2B48C',
    teal                 = '#008080',
    thistle              = '#D8BFD8',
    tomato               = '#FF6347',
    turquoise            = '#40E0D0',
    violet               = '#EE82EE',
    wheat                = '#F5DEB3',
    white                = '#FFFFFF',
    whitesmoke           = '#F5F5F5',
    yellow               = '#FFFF00',
    yellowgreen          = '#9ACD32',
}

-- ── Internal helpers ──────────────────────────────────────────────────────────

---@param word string
---@return boolean
local function is_named_color(word)
    return color_names[word:lower()] ~= nil
end

-- Namespace for virtual text extmarks
local ns_id = vim.api.nvim_create_namespace('paint_nvim')

---@type PaintPattern[]
local color_patterns = {
    -- Function-based (most specific first)
    { pattern = 'Color%s*%([^%)]+%)',                                                                                  type = 'color_fn' },
    { pattern = 'rgba%s*%([^%)]+%)',                                                                                   type = 'rgb' },
    { pattern = 'rgb%s*%([^%)]+%)',                                                                                    type = 'rgb' },
    { pattern = 'hsla%s*%([^%)]+%)',                                                                                   type = 'hsl' },
    { pattern = 'hsl%s*%([^%)]+%)',                                                                                    type = 'hsl' },
    -- Hex (8-digit → 6-digit → 4-digit → 3-digit)
    { pattern = '#[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]%f[%W]', type = 'hex' },
    { pattern = '#[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]%f[%W]',                        type = 'hex' },
    { pattern = '#[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]%f[%W]',                                               type = 'hex' },
    { pattern = '#[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]%f[%W]',                                                          type = 'hex' },
    -- Named colors are handled separately via word-by-word scanning
    { pattern = '',                                                                                                    type = 'named' },
}

---@param color_str string
---@param color_type "hex"|"rgb"|"hsl"|"named"|"color_fn"
---@return string|nil  -- normalized #RRGGBB or nil
local function color_to_hex(color_str, color_type)
    if color_type == 'hex' then
        local hex = color_str:gsub('#', ''):upper()
        if #hex == 3 then
            hex = hex:gsub('(.)', '%1%1')
        elseif #hex == 4 then
            hex = hex:gsub('(.)', '%1%1')
            hex = hex:sub(1, 6)
        elseif #hex == 8 then
            hex = hex:sub(1, 6)
        end
        if #hex == 6 then return '#' .. hex end

    elseif color_type == 'named' then
        return color_names[color_str:lower()]

    elseif color_type == 'rgb' then
        local r, g, b = color_str:match('rgba?%s*%((%d+)%s*,%s*(%d+)%s*,%s*(%d+)')
        if r and g and b then
            return string.format('#%02X%02X%02X',
                math.min(255, tonumber(r)),
                math.min(255, tonumber(g)),
                math.min(255, tonumber(b)))
        end
        -- Percentage form
        r, g, b = color_str:match('rgba?%s*%((%d+)%%%s*,%s*(%d+)%%%s*,%s*(%d+)%%')
        if r and g and b then
            return string.format('#%02X%02X%02X',
                math.floor(math.min(100, tonumber(r)) * 255 / 100),
                math.floor(math.min(100, tonumber(g)) * 255 / 100),
                math.floor(math.min(100, tonumber(b)) * 255 / 100))
        end

    elseif color_type == 'color_fn' then
        local hex = color_str:match('Color%s*%(%s*0[xX]([0-9a-fA-F]+)%s*%)')
        if hex then
            hex = hex:upper()
            if #hex == 8 then
                -- AARRGGBB -> RRGGBB (drop alpha)
                hex = hex:sub(3, 8)
            end
            if #hex == 6 then
                return '#' .. hex
            end
        end

    elseif color_type == 'hsl' then
        local h, s, l = color_str:match('hsla?%s*%((%d+)%s*,%s*(%d+)%%%s*,%s*(%d+)%%')
        if h and s and l then
            h, s, l = tonumber(h) / 360, tonumber(s) / 100, tonumber(l) / 100

            local function hue_to_rgb(p, q, t)
                if t < 0 then t = t + 1 end
                if t > 1 then t = t - 1 end
                if t < 1 / 6 then return p + (q - p) * 6 * t end
                if t < 1 / 2 then return q end
                if t < 2 / 3 then return p + (q - p) * (2 / 3 - t) * 6 end
                return p
            end

            local r, g, b
            if s == 0 then
                r, g, b = l, l, l
            else
                local q = l < 0.5 and l * (1 + s) or l + s - l * s
                local p = 2 * l - q
                r = hue_to_rgb(p, q, h + 1 / 3)
                g = hue_to_rgb(p, q, h)
                b = hue_to_rgb(p, q, h - 1 / 3)
            end

            return string.format('#%02X%02X%02X',
                math.floor(r * 255),
                math.floor(g * 255),
                math.floor(b * 255))
        end
    end

    return nil
end

---@param hex_color string  -- e.g. "#FF0000"
---@return string           -- highlight group name
local function create_color_highlight(hex_color)
    local hl_name     = 'PaintColor_' .. hex_color:gsub('#', ''):upper()
    local decimal_col = tonumber(hex_color:gsub('#', ''), 16)
    vim.api.nvim_set_hl(0, hl_name, { fg = decimal_col })
    return hl_name
end

-- ── Core highlight logic ──────────────────────────────────────────────────────

function M.highlight_colors()
    local bufnr = vim.api.nvim_get_current_buf()
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    vim.api.nvim_buf_clear_namespace(bufnr, ns_id, 0, -1)

    for line_num, line in ipairs(lines) do
        ---@type PaintProcessedRange[]
        local processed = {}

        local function already_done(pos)
            for _, r in ipairs(processed) do
                if pos >= r.start and pos <= r.finish then return true end
            end
            return false
        end

        local function place_mark(col_start, col_end, hex)
            local hl = create_color_highlight(hex)
            vim.api.nvim_buf_set_extmark(bufnr, ns_id, line_num - 1, col_start - 1, {
                virt_text     = { { config.symbol, hl } },
                virt_text_pos = 'inline',
            })
            processed[#processed + 1] = { start = col_start, finish = col_end }
        end

        -- 1. Pattern-based colors (function forms + hex)
        for _, pi in ipairs(color_patterns) do
            if pi.type ~= 'named' then
                local s = 1
                while s <= #line do
                    local ms, me = line:find(pi.pattern, s)
                    if not ms then break end
                    if not already_done(ms) then
                        local hex = color_to_hex(line:sub(ms, me), pi.type)
                        if hex then place_mark(ms, me, hex) end
                    end
                    s = me + 1
                end
            end
        end

        -- 2. Named color scan (word-by-word)
        local ws = 1
        while ws <= #line do
            local wms, wme = line:find('%w+', ws)
            if not wms then break end
            if not already_done(wms) then
                local word = line:sub(wms, wme)
                if is_named_color(word) then
                    local hex = color_to_hex(word, 'named')
                    if hex then place_mark(wms, wme, hex) end
                end
            end
            ws = wme + 1
        end
    end
end

-- ── Setup ─────────────────────────────────────────────────────────────────────

---@param opts? PaintConfig
function M.setup(opts)
    config = vim.tbl_deep_extend('force', default_config, opts or {})

    local group = vim.api.nvim_create_augroup('Paint', { clear = true })

    if config.auto_trigger then
        local glob_patterns = {}
        for _, ft in ipairs(config.filetypes) do
            glob_patterns[#glob_patterns + 1] = '*.' .. ft
        end

        vim.api.nvim_create_autocmd(
            { 'BufEnter', 'BufWritePost', 'TextChanged', 'TextChangedI' },
            {
                group    = group,
                pattern  = glob_patterns,
                callback = function() vim.defer_fn(M.highlight_colors, 100) end,
            }
        )

        vim.api.nvim_create_autocmd('FileType', {
            group    = group,
            pattern  = config.filetypes,
            callback = function() vim.defer_fn(M.highlight_colors, 100) end,
        })
    end

    -- User commands
    vim.api.nvim_create_user_command('Paint',
        M.highlight_colors,
        { desc = 'Refresh paint.nvim color highlights' })

    vim.api.nvim_create_user_command('PaintDebug', function(args)
        local test = args.args ~= '' and args.args or '#ddd'
        local hex  = color_to_hex(test, 'hex')
        print('Input:', test, '→', hex)
        if hex then
            local hl = create_color_highlight(hex)
            print('Highlight group:', hl, vim.inspect(vim.api.nvim_get_hl(0, { name = hl })))
        end
    end, { desc = 'Debug paint.nvim color parsing', nargs = '?' })

    vim.api.nvim_create_user_command('PaintList', function()
        local hls = vim.api.nvim_get_hl(0, {})
        print('paint.nvim highlight groups:')
        for name, def in pairs(hls) do
            if name:match('^PaintColor_') then
                print(name, ':', vim.inspect(def))
            end
        end
    end, { desc = 'List all paint.nvim highlight groups' })
end

return M
