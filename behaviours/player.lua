local bullet = require("entities.bullet")
Player = {}

function Player.init(state)
	state.speed = state.speed or 200
	state.inclination = 2
end

function Player.fire(state)
	local x, y = state.x, state.y
	sucata.scene.spawn(bullet(x, y - 16))
end

function Player.tick(state)
	local dt = sucata.time.get_delta()
	local moving = false

	if sucata.input.is_pressed("space", "enter") then
		Player.fire(state)
	end

	if sucata.input.is_held("left", "a") and state.x > 20 then
		state.x = state.x - state.speed * dt
		state.inclination = math.max(0, state.inclination - (25 * dt))
		moving = true
	elseif sucata.input.is_held("right", "d") and state.x < 492 then
		state.x = state.x + state.speed * dt
		state.inclination = math.min(4, state.inclination + (25 * dt))
		moving = true
	end

	if not moving then
		if state.inclination < 2 then
			state.inclination = math.min(2, state.inclination + (25 * dt))
		elseif state.inclination > 2 then
			state.inclination = math.max(2, state.inclination - (25 * dt))
		end
	end

	state.atlas_x = math.floor(state.inclination)
end
