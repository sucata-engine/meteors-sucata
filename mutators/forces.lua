-- Reads and mutates `state.forces`, the named-force table the `forces` behaviour integrates.
-- Every force is keyed by a name ("gravity", "shot", "movement"), so different behaviours
-- can push the same entity around without overwriting each other.

local function get_force(state, force_type)
	if not state.forces then
		return { x = 0, y = 0 }
	end

	return state.forces[force_type] or { x = 0, y = 0 }
end

local function set_force(state, force_type, value)
	if not state.forces then -- Safe state modification
		return
	end

	state.forces[force_type] = value
end

local function add_force(state, force_type, value)
	local force = get_force(state, force_type)

	set_force(state, force_type, {
		x = force.x + (value.x or 0),
		y = force.y + (value.y or 0),
	})
end

local function clear_force(state, force_type)
	set_force(state, force_type, { x = 0, y = 0 })
end

return {
	get_force = get_force,
	set_force = set_force,
	add_force = add_force,
	clear_force = clear_force,
}
