local screen = require("commons.screen")

sucata.window.set_window_size(screen.WIDTH, screen.HEIGHT) -- Game window size, in pixels
sucata.window.set_keep_aspect(1)         -- 0 = off, 1 = keep aspect with bars, 2 = keep aspect with crop
sucata.window.set_window_title("My First Game")
sucata.window.set_max_fps(0)             -- 0 = uncapped
sucata.window.set_vsync(1)               -- 0 = off, 1 = on, higher values for specific intervals
sucata.window.show_debug_info(true)      -- FPS and engine stats, disable before shipping
sucata.window.set_fullscreen(false)
