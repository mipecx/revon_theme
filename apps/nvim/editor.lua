-- Revon editor profile (tabs / indent / rulers / whitespace) — static, no variants.
-- Source of truth: ~/Projects/revon_theme/fonts/editor.conf
local opt = vim.opt

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.colorcolumn = "120"
opt.list = true
opt.listchars = { tab = "▸ ", trail = "·", nbsp = "␣" }
