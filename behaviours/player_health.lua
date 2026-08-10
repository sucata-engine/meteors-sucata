local health = require("states.health")

return {
	init = function(state) 
		state.health = state.health or 3 -- life value or fallback 3
		
		sucata.events.on(state, "meteor_reached", function(_) -- Getting the event "meteor_reached", that is triggered when meteor reach the end of the screen
			health.remove(state) -- remove health
			if state.health <= 0 then
				-- required lazily: entities.game_manager depends on the global Behaviours table,
				-- which isn't fully built yet if this were required at module load time
				local game_over_scene = require("scenes.game_over")
				sucata.scene.load_scene(game_over_scene())
			end
		end)
	end
}