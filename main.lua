require("config")

Behaviours = require("behaviours")

local music = require("entities.music")
sucata.scene.load_global(music())

local game_scene = require("scenes.game")
local game_over_scene = require("scenes.game_over")
sucata.scene.load_scene(game_over_scene())
