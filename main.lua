require("config")

Behaviours = require("behaviours")

local music = require("entities.music")
sucata.scene.load_global("music", music())

local game_scene = require("scenes.game")
sucata.scene.load_scene(game_scene())
