local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")
local landfill = data.raw.item.landfill.place_as_tile.tile_condition
local foundation = data.raw.item.foundation.place_as_tile.tile_condition

table.insert(landfill, terrain.shallow.name)
table.insert(foundation, terrain.shallow.name)
table.insert(foundation, terrain.deep.name)
