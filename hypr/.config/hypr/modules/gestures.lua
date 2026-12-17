hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "vertical", action = "special", workspace_name = "magic" })

-- Swipe to the next number, also if that workspace is empty.
hl.config({ gestures = { workspace_swipe_use_r = true } })
