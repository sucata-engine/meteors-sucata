-- Required lazily: entities require the behaviours aggregator, so requiring an entity
-- while `behaviours/init.lua` is still running would re-enter it.
local meteor

---@type Behaviour
return {
	init = function(state)
		state.spawner_time = state.spawner_time or 5 -- Seconds between meteors

		state.spawner_timer_id = sucata.time.create_timer(function()
			meteor = meteor or require("entities.meteor")
			sucata.scene.spawn(meteor())
		end, {
			time = state.spawner_time,
			loop = true,
			auto_start = true
		})
	end,
	free = function(state)
		if state.spawner_timer_id then
			-- Stop spawning meteors once the game manager is gone (e.g. game over)
			sucata.time.stop_timer(state.spawner_timer_id)
		end
	end
}
