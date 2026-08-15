local behaviours = require("behaviours")

local function player(x, y)
	---@type Entity
	return {
		state = {
			x = x,
			y = y,
			texture = "src://sprites/ship.png",
			atlas_size = 8,
		},
		behaviours = {
			behaviours.forces,             -- First: creates state.forces, integrates it every frame
			behaviours.player.controller,  -- Reads input and pushes the "movement" force
			behaviours.player.inclination, -- Picks the atlas frame from the movement
			behaviours.player.shooter,     -- Spawns bullets
			behaviours.draw_sprite,        -- Rendering last
		}
	}
end

return player
