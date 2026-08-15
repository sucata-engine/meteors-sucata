local behaviours = require("behaviours")

local function meteor()
	---@type Entity
	return {
		state = {
			y = -16, -- Starts offscreen, above the top edge
			texture = "src://sprites/meteor.png",
			atlas_size = 8,
		},
		behaviours = {
			behaviours.random_start_position, -- Random x
			behaviours.forces,                -- Before meteor.fall, which pushes a force on init
			behaviours.meteor.fall,           -- Tag, fall speed, reaching the ground
			behaviours.meteor.damage,         -- Health and the matching atlas frame
			behaviours.draw_sprite,
		}
	}
end

return meteor
