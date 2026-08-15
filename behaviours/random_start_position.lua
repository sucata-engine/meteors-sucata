local screen = require("commons.screen")

---@type Behaviour
return {
	init = function(state)
		-- When x/y are missing, pick a random point inside the screen bounds
		state.x = state.x or math.random(screen.MARGIN, screen.WIDTH - screen.MARGIN)
		state.y = state.y or math.random(screen.MARGIN, screen.HEIGHT - screen.MARGIN)
	end
}
