---@type Behaviour
return {
	init = function(state)
		state.x = state.x or 0
		state.y = state.y or 0
		state.width = state.width or 0
		state.height = state.height or 0
		state.is_hover = false
	end,
	tick = function(state)
		state.is_hover = sucata.input.is_hover({
			id = state.id,
			x = state.x - (state.width / 2),
			y = state.y - (state.height / 2),
			width = state.width,
			height = state.height
		})

		if state.is_hover and sucata.input.is_pressed("mouse_left") and state.on_click then
			state.on_click()
		end
	end,
	draw = function(state)
		sucata.graphic.draw_rect({
			x = state.x,
			y = state.y,
			width = state.width,
			height = state.height,
			origin = 0.5,
			color = state.is_hover and { 0.2, 0.2, 0.2 } or { 0.3, 0.3, 0.3 },
			fixed = true,
		})
	end
}
