---@type Behaviour
return {
	init = function(state) -- Called once, when the entity enters the scene
		-- Try to get the value from the state, fallback to a default when missing
		state.x = state.x or 0
		state.y = state.y or 0
		state.width = state.width or 32
		state.height = state.height or 32
		state.texture = state.texture or ""
		state.atlas_x = state.atlas_x or 0
	end,
	draw = function(state) -- Called every frame, during rendering
		sucata.graphic.draw_rect({
			x = state.x,
			y = state.y,
			width = state.width,
			height = state.height,
			z_index = state.z_index or 0,
			origin = 0.5, -- Center the sprite on x,y instead of the top-left corner
			texture = state.texture,
			atlas_size = state.atlas_size,
			atlas_x = state.atlas_x,
			atlas_y = state.atlas_y,
			opacity = state.opacity,
			fixed = state.fixed,
		})
	end
}
