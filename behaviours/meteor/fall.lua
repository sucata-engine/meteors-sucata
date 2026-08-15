local mutators = require("mutators")
local screen = require("commons.screen")

---@type Behaviour
return {
	init = function(state)
		sucata.scene.add_tag(state, "meteor")              -- Tag it so bullets can query for it
		state.speed = state.speed or math.random(100, 200) -- Random fall speed

		mutators.forces.set_force(state, "gravity", { x = 0, y = state.speed })
	end,
	tick = function(state)
		if state.y > screen.HEIGHT then -- Reached the ground
			sucata.events.emit("meteor_reached", state)

			sucata.audio.play({
				sound = "src://sounds/lose.ogg",
			})

			sucata.scene.destroy(state)
		end
	end
}
