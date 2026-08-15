-- Aggregator: generic behaviours by file name + one key per entity subfolder.
-- Always reach a behaviour through this table, never with a direct require of the file:
-- Sucata reuses behaviours that share the same Lua table pointer.
return {
	button                = require("behaviours.button"),
	draw_sprite           = require("behaviours.draw_sprite"),
	forces                = require("behaviours.forces"),
	music                 = require("behaviours.music"),
	random_start_position = require("behaviours.random_start_position"),
	text                  = require("behaviours.text"),

	bullet       = require("behaviours.bullet"),
	game_manager = require("behaviours.game_manager"),
	meteor       = require("behaviours.meteor"),
	player       = require("behaviours.player"),
}
