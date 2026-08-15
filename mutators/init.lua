-- Aggregator: every mutator module, under a key equal to its file name.
return {
	forces = require("mutators.forces"),
	health = require("mutators.health"),
	points = require("mutators.points"),
}
