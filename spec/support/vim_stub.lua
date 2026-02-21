-- spec/support/vim_stub.lua
-- Minimal vim-API stub for running paint.nvim tests outside Neovim.

local function deepcopy(orig)
  local copy = {}
  for k, v in pairs(orig) do
    copy[k] = type(v) == "table" and deepcopy(v) or v
  end
  return copy
end

local vim_stub = {
  tbl_deep_extend = function(mode, ...)
    local result = {}
    local function deep_extend(t)
      for k, v in pairs(t) do
        if type(v) == "table" and type(result[k]) == "table" then
          local sub = {}
          for kk, vv in pairs(result[k]) do sub[kk] = vv end
          for kk, vv in pairs(v) do
            if type(vv) == "table" and type(sub[kk]) == "table" then
              local subsub = {}
              for kkk, vvv in pairs(sub[kk]) do subsub[kkk] = vvv end
              for kkk, vvv in pairs(vv) do subsub[kkk] = vvv end
              sub[kk] = subsub
            else
              sub[kk] = vv
            end
          end
          result[k] = sub
        else
          result[k] = v
        end
      end
    end
    for i = 1, select("#", ...) do
      local t = select(i, ...)
      if t then deep_extend(t) end
    end
    return result
  end,

  deepcopy = deepcopy,

  fn = {
    stdpath = function(what) return "/tmp/paint_nvim_test_" .. what end,
  },

  api = {
    nvim_create_namespace    = function() return 1 end,
    nvim_create_augroup      = function() return 1 end,
    nvim_create_autocmd      = function() end,
    nvim_create_user_command = function() end,
    nvim_get_current_buf     = function() return 1 end,
    nvim_buf_get_lines       = function() return {} end,
    nvim_buf_clear_namespace = function() end,
    nvim_buf_set_extmark     = function() end,
  },

  inspect  = function(v) return tostring(v) end,
  defer_fn = function(fn, ms) fn() end,

  _hl = {},
}

vim_stub.api.nvim_set_hl = function(ns, name, opts)
  vim_stub._hl[name] = opts
end

vim_stub.api.nvim_get_hl = function(ns, opts)
  if opts and opts.name then
    return vim_stub._hl[opts.name] or {}
  end
  return vim_stub._hl
end

return vim_stub
