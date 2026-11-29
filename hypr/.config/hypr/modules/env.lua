hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("GDK_USE_PORTAL", "1")
hl.env("GDK_SCALE", "2")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
-- Makes Qt apps, like qBittorrent, dark or light together with the GTK ones
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

hl.env("SDL_VIDEODRIVER", "wayland")

hl.env("CLUTTER_BACKEND", "wayland")

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
