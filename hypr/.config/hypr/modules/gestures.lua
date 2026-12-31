hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })
hl.gesture({ fingers = 3, direction = "vertical", action = "workspace" })
hl.gesture({ fingers = 4, direction = "pinch", action = "special", workspace_name = "magic" })

-- Swipe to the next number, even if that workspace is empty.
hl.config({ gestures = { workspace_swipe_use_r = true } })
