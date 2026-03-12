local function text(x, y, text)
	return {
		state = {
			x = x,
			y = y,
			text = text
		},
		behaviours = {
			Behaviours.Text
		}
	}
end

return text
