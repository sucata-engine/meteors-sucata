local behaviours = require("behaviours")

---@type Entity
return {
	state = {},
	behaviours = {
		behaviours.game_manager.player_health,
		behaviours.game_manager.player_points,
		behaviours.game_manager.meteor_spawner,
		behaviours.game_manager.draw_ui, -- Rendering last
	}
}
