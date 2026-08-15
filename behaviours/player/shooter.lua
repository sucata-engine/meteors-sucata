-- Required lazily: entities require the behaviours aggregator, so requiring an entity
-- while `behaviours/init.lua` is still running would re-enter it.
local bullet

---@type Behaviour
return {
	tick = function(state)
		if sucata.input.is_pressed("space", "enter") then
			bullet = bullet or require("entities.bullet")
			sucata.scene.spawn(bullet(state.x, state.y - 16))
		end
	end
}
