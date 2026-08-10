local function button(x, y, text, on_click)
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
			Behaviours.Button,
			Behaviours.Text,
		}
	}
end

return button
