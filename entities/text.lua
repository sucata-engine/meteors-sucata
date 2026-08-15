local behaviours = require("behaviours")

local function text(x, y, content)
	---@type Entity
	return {
		state = {
			x = x,
			y = y,
			text = content
		},
		behaviours = {
			behaviours.text,
		}
	}
end

return text
