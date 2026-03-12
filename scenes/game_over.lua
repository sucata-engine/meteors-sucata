local button = require("entities.button")
local text = require("entities.text")

local function game()
	return {
		text(480, 100, "Game Over!"),
		button(480, 300, "Play again")
	}
end

return game
