local function button(x, y, text)
	return {
		state = {
			x = x,
			y = y,
			width = 200,
			height = 150,
			text = text
		},
		behaviours = {
			Behaviours.Button,
			Behaviours.Text,
		}
	}
end

return button
