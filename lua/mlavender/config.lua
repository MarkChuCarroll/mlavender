-- SPDX-License-Identifier: LGPL-3.0-only
---@mod mlavender.config plugin configuration

---@class (exact) MLavenderOpts
---@field transparent? MLavenderTransparentOpts
---@field contrast? boolean colour the sidebar and floating windows differently to the main background
---@field italic? MLavenderItalicOpts
---@field signs? boolean use icon (patched font) diagnostic sign text
---@field overrides? MLavenderOverrides

---@class (exact) MLavenderTransparentOpts
---@field background? boolean do not render the main background
---@field float? boolean do not render the background in floating windows
---@field popup? boolean do not render the background in popup menus
---@field sidebar? boolean do not render the background in sidebars

---@class (exact) MLavenderItalicOpts
---@field comments? boolean italic comments
---@field functions? boolean italic function names
---@field keywords? boolean italic keywords
---@field variables? boolean italic variables

---@class (exact) MLavenderOverrides
---@field theme? Highlights highlight group overrides - see theme.lua
---@field colors? MLavenderColorOverrides

---@class (exact) MLavenderColorOverrides
---@field cterm? ANSIPalette cterm colour overrides - see colors/cterm.lua
---@field hex? Palette hex (true) colour overrides - see colors/hex.lua

---@type MLavenderOpts
local M = {
  transparent = {
    background = false,
    float = false,
    popup = false,
    sidebar = false,
  },
  contrast = true,

  italic = {
    comments = true,
    functions = false,
    keywords = true,
    variables = false,
  },

  signs = false,

  overrides = {
    theme = {},
    colors = {
      cterm = {},
      hex = {},
    },
  },
}

-- Merge user-defined config
-- FIX: need to validate config!!
M = vim.tbl_deep_extend("force", M, vim.g.mlavender or {})

return M
