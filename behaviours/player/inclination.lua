---@type Behaviour
return {
	init = function(state)
		state.inclination = 2 -- Middle frame of the ship atlas
	end,
	tick = function(state)
		local delta = sucata.time.get_delta()

		if sucata.input.is_held("left", "a") then
			state.inclination = sucata.math.clamp(state.inclination - (15 * delta), 0, 4)
		elseif sucata.input.is_held("right", "d") then
			state.inclination = sucata.math.clamp(state.inclination + (15 * delta), 0, 4)
		else
			state.inclination = sucata.math.lerp(state.inclination, 2, delta * 10)
		end

		state.atlas_x = math.floor(state.inclination) -- Frame of the texture atlas
	end,
}
