-- SPDX-License-Identifier: LGPL-3.0-only

---@type MLavenderOpts
local config = require("mlavender.config")
---@type Highlights
local theme = require("mlavender.theme")
local colors = require("mlavender.colors")
---@type Palette
local hexcolors = require("mlavender.colors.hex")
local util = require("mlavender.util")

local M = {}

function M.load()
  -- Clear existing highlights only if a colorscheme has been set
  if vim.g.colors_name then
    if vim.g.colors_name == "mlavender" then
      return
    end

    vim.cmd("highlight clear")
    -- FIX: possibly remove
    vim.cmd("colorscheme vim")
    -- FIX: ?
    -- vim.cmd("syntax reset")
    -- if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "mlavender"

  -- Load terminal colours
  util.hl_terminal(hexcolors)
  -- Load main highlights
  util.apply_theme(theme, colors)
  -- Load diagnostic signs
  if config.signs then
    util.diagnostic_signs()
  end
  -- Define autocommands
  util.autocmds()
end

return M
