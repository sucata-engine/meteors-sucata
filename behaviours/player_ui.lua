PlayerUI = {}

function PlayerUI.draw(state)
	sucata.graphic.draw_text({
		text = "Life: " .. state.life,
		x = 500,
		y = 10,
		font_size = 24,
		align = "right",
	})
	sucata.graphic.draw_text({
		text = "Points: " .. state.points,
		x = 500,
		y = 40,
		font_size = 24,
		align = "right",
	})
end
