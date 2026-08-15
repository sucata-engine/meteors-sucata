local meteor = require("entities.meteor")

return {
	init = function(state)
		state.spawner_time = state.spawner_time or 5 -- Time to spawn meteors

		state.spawner_timer_id = sucata.time.create_timer(function ()
			sucata.scene.spawn(meteor()) -- Spawns Meteor
		end, {
			time = state.spawner_time,
			loop = true,
			auto_start = true
		})
	end,
	free = function(state)
		if state.spawner_timer_id then
			sucata.time.stop_timer(state.spawner_timer_id) -- Stop spawning meteors once the game manager is gone (e.g. game over)
		end
	end
}