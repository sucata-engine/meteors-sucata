---@type Behaviour
return {
	init = function(state)
		state.health = state.health or math.random(1, 5) -- Random meteor health
	end,
	tick = function(state)
		state.atlas_x = state.health - 1 -- Pick the atlas frame from the remaining health
	end
}
