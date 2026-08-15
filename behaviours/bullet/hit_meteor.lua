local mutators = require("mutators")

---@type Behaviour
return {
	tick = function(state)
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
				mutators.health.remove(meteor)

				if mutators.health.is_dead(meteor) then
					sucata.events.emit("meteor_destroyed", meteor)
					sucata.scene.destroy(meteor)
				end

				sucata.audio.play({
					sound = "src://sounds/explosion.ogg",
				})

				sucata.scene.destroy(state) -- Destroy the bullet
				break
			end
		end
	end
}
