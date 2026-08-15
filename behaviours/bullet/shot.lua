local mutators = require("mutators")

---@type Behaviour
return {
	init = function(state)
		state.speed = state.speed or 400

		mutators.forces.set_force(state, "shot", { x = 0, y = -state.speed })

		sucata.audio.play({
			sound = "src://sounds/shoot.ogg",
		})
	end,
	tick = function(state)
		if state.y < -16 then -- Destroy the bullet once it is offscreen
			sucata.scene.destroy(state)
		end
	end
}
