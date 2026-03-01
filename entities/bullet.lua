local function bullet(x, y)
	return {
		state = {
			texture = "src://sprites/bullet.png",
			atlas_size = nil,
			x = x,
			y = y,
			width = 16,
			height = 16
		},
		behaviours = {
			Bullet,
			DrawSprite
		}
	}
end

return bullet
