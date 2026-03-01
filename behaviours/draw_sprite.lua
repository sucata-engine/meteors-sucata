DrawSprite = {}

function DrawSprite.init(state)
	state.x = state.x or 0
	state.y = state.y or 0
	state.width = state.width or 32
	state.height = state.height or 32
	state.texture = state.texture or ""
	state.atlas_x = state.atlas_x or 0
end

function DrawSprite.draw(state)
	sucata.graphic.draw_rect({
		x = state.x,
		y = state.y,
		width = state.width,
		height = state.height,
		texture = state.texture,
		origin = 0.5,
		atlas_size = state.atlas_size,
		atlas_x = state.atlas_x
	})
end
