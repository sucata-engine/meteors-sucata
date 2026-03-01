Bullet = {}

function Bullet.init(state)
	state.speed = state.speed or 300
	state.width = state.width or 16
	state.height = state.height or 16
	sucata.audio.play({
		sound = "src://sounds/shoot.ogg",
		group = "sfx",
	})
end

function Bullet.tick(state)
	state.y = state.y - state.speed * sucata.time.get_delta()
	if state.y < -16 then
		sucata.scene.destroy(state)
	end

	local meteors = sucata.scene.get_entities_by_tag("meteor")
	for _, id in ipairs(meteors) do
		local meteor = sucata.scene.find_by_id(id)
		if meteor and sucata.math.overlapping({
					x = state.x - 8,
					y = state.y - 8,
					width = 16,
					height = 16
				}, {
					x = meteor.x - 16,
					y = meteor.y - 16,
					width = 32,
					height = 32
				}) then
			meteor.health = meteor.health - 1
			if meteor.health <= 0 then
				sucata.events.emit("meteor_destroyed", meteor)
				sucata.scene.destroy(meteor)
			end
			sucata.scene.destroy(state)
			break
		end
	end
end
