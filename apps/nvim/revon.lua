-- Revon colorscheme entry point.
-- Keeps the plugin (onedarkpro) as the engine but exposes the theme under the
-- Revon name. `colorscheme revon` -> onedarkpro.load({ theme = "revon" }).
return require("onedarkpro").load({ theme = "revon" })
