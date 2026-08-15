local function add(state, points)
	if not state.points then -- Safe state modification
		return
	end

	state.points = state.points + points
end

return {
	add = add,
}
