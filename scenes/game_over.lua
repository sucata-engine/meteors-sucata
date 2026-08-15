local screen = require("commons.screen")
local button = require("entities.button")
local text = require("entities.text")
local game_scene = require("scenes.game")

local function game_over()
	return {
		text(screen.WIDTH / 2, 100, "Game Over!"),
		button(screen.WIDTH / 2, 300, "Play again", function()
			sucata.scene.load_scene(game_scene())
		end)
	}
end

return game_over
