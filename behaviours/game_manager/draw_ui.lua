local screen = require("commons.screen")

---@type Behaviour
return {
	draw = function(state)
		sucata.graphic.draw_text({
			text = "Health: " .. state.health,
			x = screen.WIDTH - screen.MARGIN,
			y = 10,
			size = 16,
			align = "right",
			fixed = true,
		})

		sucata.graphic.draw_text({
			text = "Points: " .. state.points,
			x = screen.WIDTH - screen.MARGIN,
			y = 40,
			size = 16,
			align = "right",
			fixed = true,
		})
	end
}
