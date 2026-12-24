hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("GDK_USE_PORTAL", "1")
hl.env("GDK_SCALE", "2")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
-- Gives Qt apps, like qBittorrent, the wallpaper's colors. Matugen writes its settings,
-- and Qt 5 apps understand it as qt5ct
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

hl.env("SDL_VIDEODRIVER", "wayland")

hl.env("CLUTTER_BACKEND", "wayland")

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
