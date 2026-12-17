require("modules/animations")
require("modules/binds")
require("modules/dwindle")
require("modules/env")
require("modules/exec")
require("modules/gestures")
require("modules/monitors")
require("modules/windowRules")
require("modules/workspaceRules")

-- Written by matugen. Without it, use these colors.
local found, colors = pcall(require, "modules/colors")
if not found then
  colors = { active_border = "rgba(c4b5fdff)", inactive_border = "rgba(363641ff)" }
end

hl.config({
  general = {
    border_size = 2,
    gaps_in = 4,
    gaps_out = 10,
    col = {
      active_border = colors.active_border,
      inactive_border = colors.inactive_border,
    },

    resize_on_border = false,
    allow_tearing = false,
  },

  decoration = {
    rounding = 10,
    rounding_power = 2,
    dim_special = 0.5,
    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      noise = 0,
      contrast = 1,
      brightness = 1,
      vibrancy = 1,
    },
    shadow = {
      enabled = false,
    },
  },

  input = {
    kb_layout = "us, us",
    kb_variant = " , intl",
    kb_options = "grp:alt_shift_toggle",
    accel_profile = "flat",
    touchpad = {
      natural_scroll = true,
      disable_while_typing = false,
    },
  },

  xwayland = {
    force_zero_scaling = true,
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    mouse_move_enables_dpms = false,
    key_press_enables_dpms = false,
    allow_session_lock_restore = true, -- if the lock screen crashes, another one can take over
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
    enforce_permissions = false,
  },
})
