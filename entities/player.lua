local player = {
	state = {
		texture = "src://sprites/ship.png",
		atlas_size = 8,
		x = 32,
		y = 480
	},
	behaviours = {
		Player,
		DrawSprite
	}
}

return player
