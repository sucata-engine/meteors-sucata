local game_manager = require("entities.game_manager")
local player = require("entities.player")

local function game()
	return {
		game_manager,
		player(480, 500)
	}
end

return game
