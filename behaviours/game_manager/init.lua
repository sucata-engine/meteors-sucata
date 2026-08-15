-- Behaviours only the game manager uses.
return {
	draw_ui        = require("behaviours.game_manager.draw_ui"),
	meteor_spawner = require("behaviours.game_manager.meteor_spawner"),
	player_health  = require("behaviours.game_manager.player_health"),
	player_points  = require("behaviours.game_manager.player_points"),
}
