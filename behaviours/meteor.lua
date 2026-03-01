Meteor = {}

function Meteor.init(state)
	sucata.scene.add_tag(state, "meteor")
	state.x = math.random(16, 496)
	state.y = -16
	state.speed = math.random(100, 200)
	state.health = math.random(1, 5)
end

function Meteor.tick(state)
	local dt = sucata.time.get_delta()
	state.y = state.y + state.speed * dt
	if state.y > 528 then
		sucata.events.emit("meteor_reached", state)
		sucata.scene.destroy(state)
	end
	state.atlas_x = state.health - 1
end
