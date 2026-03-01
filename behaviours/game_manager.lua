GameManager = {}

function GameManager.init(state)
	state.life = state.life or 5
	state.points = state.points or 0

	sucata.events.on(state, "meteor_destroyed", function(_)
		state.points = state.points + 10
	end)

	sucata.events.on(state, "meteor_reached", function(_)
		state.life = state.life - 1
	end)
end
