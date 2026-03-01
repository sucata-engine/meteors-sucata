require("config")
require("behaviours")

local player = require("entities.player")
local game_manager = require("entities.game_manager")
local meteor = require("entities.meteor")

Points = 0
Life = 5

function SpawnMeteor()
	sucata.scene.spawn(meteor)
end

sucata.time.create_timer(SpawnMeteor, {
	time = 3.0,
	loop = true,
	auto_start = true
})

sucata.scene.spawn(player)
sucata.scene.spawn(game_manager)
