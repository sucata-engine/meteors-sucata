local button = require("entities.button")
local text = require("entities.text")
local game_scene = require("scenes.game")

local function game_over()
	return {
		text(480, 100, "Game Over!"),
		button(480, 300, "Play again", function()
			sucata.scene.load_scene(game_scene())
		end)
	}
end

return game_over
