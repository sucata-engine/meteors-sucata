local behaviours = require("behaviours")

local function music()
	---@type Entity
	return {
		state = {
			music = "src://sounds/music.ogg"
		},
		behaviours = {
			behaviours.music,
		}
	}
end

return music
