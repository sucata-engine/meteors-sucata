local screen = require("commons.screen")
local game_manager = require("entities.game_manager")
local player = require("entities.player")

local function game()
	return {
		game_manager,
		player(screen.WIDTH / 2, screen.HEIGHT - 40)
	}
end

return game
