local game_manager = require("entities.game_manager")
local player = require("entities.player")
local music = require("entities.music")

local function game()
	return {
		music(),
		game_manager,
		player(480, 500)
	}
end

return game
