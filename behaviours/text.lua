---@type Behaviour
return {
	init = function(state)
		state.x = state.x or 0
		state.y = state.y or 0
	end,
	draw = function(state)
		if state.text then
			sucata.graphic.draw_text({
				text = state.text,
				align = "center",
				scale = 2,
				fixed = true,
				z_index = 1,
				x = state.x,
				y = state.y
			})
		end
	end
}
