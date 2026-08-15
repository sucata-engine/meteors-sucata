-- Integrates every named force in `state.forces` once per frame.
-- Behaviours never write state.x/state.y directly, they push a named force
-- through `mutators.forces` and let this behaviour move the entity.
---@type Behaviour
return {
	init = function(state)
		state.x = state.x or 0
		state.y = state.y or 0
		state.forces = state.forces or {}
		state.velocity_x = 0
		state.velocity_y = 0
	end,
	tick = function(state)
		local delta = sucata.time.get_delta()
		local velocity_x, velocity_y = 0, 0

		for _, force in pairs(state.forces) do
			velocity_x = velocity_x + force.x
			velocity_y = velocity_y + force.y
		end

		state.velocity_x = velocity_x
		state.velocity_y = velocity_y

		state.x = state.x + (velocity_x * delta)
		state.y = state.y + (velocity_y * delta)
	end
}
