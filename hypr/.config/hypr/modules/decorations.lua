-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 1,

        col = {
            active_border   = { 
                colors = { "rgba(9bb9dbff)", "rgba(df9eb2ff)" }, 
                angle = 45 
            },
            inactive_border = "rgba(1f212a99)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false
    },

    decoration = {
        rounding       = 8,
        rounding_power = 8,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.95,

        shadow = {
            enabled      = true,
            range        = 1,
            render_power = 1,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 4,
            passes    = 1,
            vibrancy  = 0.5,
            new_optimizations = true,
            ignore_opacity = true,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Curvas personalizadas
hl.curve("easeOutQuint",  { type = "bezier", points = { {0.23, 1},   {0.32, 1}   } })
hl.curve("easeOutExpo",   { type = "bezier", points = { {0.16, 1},   {0.3, 1}    } }) -- foco de borde más marcado
hl.curve("easeOutCubic",  { type = "bezier", points = { {0.33, 1},   {0.68, 1}   } }) -- workspaces ágiles
hl.curve("linear",        { type = "bezier", points = { {0, 0},      {1, 1}      } })
hl.curve("almostLinear",  { type = "bezier", points = { {0.5, 0.5},  {0.75, 1}   } })
hl.curve("quick",         { type = "bezier", points = { {0.15, 0},   {0.1, 1}    } })

-- Springs
hl.curve("smooth",  { type = "spring", mass = 1, stiffness = 170,    dampening = 26 })   -- casi crítico, sin rebote (macOS-like)
hl.curve("genie",   { type = "spring", mass = 1, stiffness = 120,    dampening = 20 })   -- rebote sutil, para popin de ventanas nuevas

-- Animaciones
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 4.5,  bezier = "easeOutExpo" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.2,  spring = "smooth" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 3.6,  spring = "genie",        style = "popin 85%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 2.2,  bezier = "easeOutCubic", style = "popin 90%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 2.0,  bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.6,  bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.4,  bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 3.6,  bezier = "easeOutExpo",  style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 2.0,  bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 2.0,  bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 2.0,  bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })