-- Revon — onedarkpro theme definition.
--
-- onedarkpro resolves a colorscheme by name: it first tries
-- `require("onedarkpro.themes.<name>")`, and only then falls back to a file path
-- from `config.themes`. This module makes `:colorscheme revon` a real theme.
--
-- Colors are NOT defined here — they come from config.theme (the Revon variant
-- palette) through onedarkpro's `colors` override in lua/plugins/onedarkpro.lua.
-- We only reuse onedarkpro's base palette (onedark for dark, onelight for light)
-- for the derived groups (floats, menus, git/diff, statusline) and rename the
-- theme to "revon" so vim.g.colors_name is correct.
local base = require("config.theme").base or "onedark"
local theme = require("onedarkpro.themes." .. base)

return {
  meta = { name = "revon", background = theme.meta.background },
  palette = theme.palette,
  generated = theme.generated,
}
