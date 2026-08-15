local mutators = require("mutators")

---@type Behaviour
return {
	init = function(state)
		state.health = state.health or 3

		-- "meteor_reached" is emitted by behaviours.meteor.fall when a meteor hits the ground
		sucata.events.on(state, "meteor_reached", function(_)
			mutators.health.remove(state)

			if mutators.health.is_dead(state) then
				-- Required lazily: the scene pulls in entities, which require the
				-- behaviours aggregator this file is part of.
				local game_over_scene = require("scenes.game_over")
				sucata.scene.load_scene(game_over_scene())
			end
		end)
	end
}
