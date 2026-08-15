local mutators = require("mutators")
local screen = require("commons.screen")

local BOUND = 20

---@type Behaviour
return {
	init = function(state)
		state.speed = state.speed or 200 -- Movement speed, in pixels per second
	end,
	tick = function(state)
		local direction = 0

		if sucata.input.is_held("left", "a") and state.x > BOUND then
			direction = -1
		elseif sucata.input.is_held("right", "d") and state.x < screen.WIDTH - BOUND then
			direction = 1
		end

		-- Named force: the `forces` behaviour integrates it, and setting it to zero
		-- stops the player without touching whatever else is pushing the entity.
		mutators.forces.set_force(state, "movement", {
			x = direction * state.speed,
			y = 0,
		})
	end,
}
