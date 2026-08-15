local behaviours = require("behaviours")

local function bullet(x, y)
	---@type Entity
	return {
		state = {
			x = x,
			y = y,
			texture = "src://sprites/bullet.png",
			width = 16,
			height = 16
		},
		behaviours = {
			behaviours.forces,            -- Before bullet.shot, which pushes a force on init
			behaviours.bullet.shot,       -- Upward force, shoot sound, offscreen cleanup
			behaviours.bullet.hit_meteor, -- Collision against every meteor
			behaviours.draw_sprite,
		}
	}
end

return bullet
