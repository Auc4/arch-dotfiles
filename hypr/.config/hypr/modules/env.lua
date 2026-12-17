-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/


local env = {
    XCURSOR_SIZE = "24",
    HYPRCURSOR_SIZE = "24",

    -- Toolkit Backend
    GDK_BACKEND = "wayland,x11,*",
    SDL_VIDEODRIVER = "wayland",
    CLUTTER_BACKEND = "wayland",

    -- XDG
    XDG_CURRENT_DESKTOP = "Hyprland",
    XDG_SESSION_TYPE = "wayland",
    XDG_SESSION_DESKTOP = "Hyprland",

    -- QT
    QT_AUTO_SCREEN_SCALE_FACTOR = "1",
    QT_QPA_PLATFORM = "wayland;xcb",
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1",
    QT_QPA_PLATFORMTHEME = "qt6ct",
    
    -- NVIDIA
    GBM_BACKEND = "nvidia-drm",
    __GLX_VENDOR_LIBRARY_NAME = "nvidia"
}

for k, v in pairs(env) do
    hl.env(k, v)
end
