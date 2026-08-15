require("config")

local music = require("entities.music")
local game_scene = require("scenes.game")

sucata.scene.load_global("music", music()) -- Survives scene reloads

sucata.scene.load_scene(game_scene())
