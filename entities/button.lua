local behaviours = require("behaviours")

local function button(x, y, text, on_click)
	---@type Entity
	return {
		state = {
			x = x,
			y = y,
			width = 200,
			height = 150,
			text = text,
			on_click = on_click
		},
		behaviours = {
			behaviours.button,
			behaviours.text,
		}
	}
end

return button
