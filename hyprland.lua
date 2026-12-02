-- Urushi: a border of gold leaf and vermilion lacquer that slowly turns
-- around the focused window, and windows that settle like a brushstroke.
-- Appearance > Animations still turns every bit of this off.

local leaf = { "rgba(f0cd88ff)", "rgba(e2b25cff)", "rgba(e5583bff)", "rgba(a8321cff)", "rgba(e2b25cff)", "rgba(f0cd88ff)" }
local active_border_color = { colors = leaf, angle = 45 }
local inactive_border_color = { colors = { "rgba(3a2a26cc)", "rgba(221816cc)" }, angle = 45 }

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    -- A warm halo of gold dust around the focused window, turning with its border.
    shadow = {
      enabled = true,
      range = 20,
      render_power = 3,
      color = {
        colors = { "rgba(f0cd8833)", "rgba(e2b25c33)", "rgba(e5583b40)", "rgba(a8321c40)", "rgba(e2b25c33)", "rgba(f0cd8833)" },
        angle = 45,
      },
      color_inactive = "rgba(0a070699)",
    },

    -- A thin inner sheen, light on polished lacquer.
    glow = {
      enabled = true,
      range = 4,
      render_power = 4,
      color = {
        colors = { "rgba(f0cd8820)", "rgba(e5583b1c)", "rgba(f0cd8820)" },
        angle = 45,
      },
      color_inactive = "rgba(00000000)",
    },
  },
})

-- A brushstroke: a quick sweep that slows into place, never overshooting.
hl.curve("urushiStroke", { type = "bezier", points = { { 0.12, 0.8 }, { 0.2, 1 } } })
hl.curve("urushiSettle", { type = "bezier", points = { { 0.25, 1 }, { 0.4, 1 } } })
hl.curve("urushiFade", { type = "bezier", points = { { 0.5, 0 }, { 0.75, 0.4 } } })
hl.curve("urushiTurn", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.8, bezier = "urushiStroke", style = "slide bottom" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.8, bezier = "urushiFade", style = "popin 92%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.4, bezier = "urushiSettle" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3.2, bezier = "urushiSettle" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 2.8, bezier = "urushiSettle", style = "popin 95%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.6, bezier = "urushiSettle", style = "slidefadevert 15%" })

-- The leaf turns once every ten seconds: slow enough to feel alive, never busy.
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "urushiSettle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "urushiTurn", style = "loop" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 100, bezier = "urushiTurn", style = "loop" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 100, bezier = "urushiTurn", style = "loop" })
