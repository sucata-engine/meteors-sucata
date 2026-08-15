local function remove(state, amount)
	if not state.health then -- Safe state modification
		return
	end

	state.health = state.health - (amount or 1)
end

local function is_dead(state)
	return (state.health or 0) <= 0
end

return {
	remove = remove,
	is_dead = is_dead,
}
