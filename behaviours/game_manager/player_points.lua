local mutators = require("mutators")

---@type Behaviour
return {
	init = function(state)
		state.points = 0

		-- "meteor_destroyed" is emitted by behaviours.bullet.hit_meteor
		sucata.events.on(state, "meteor_destroyed", function(_)
			mutators.points.add(state, 5)
		end)
	end
}
