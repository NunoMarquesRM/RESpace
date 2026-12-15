local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")
local tiles = {
    [terrain.shallow.name] = {},
    [terrain.deep.name] = {}
}
for _, tile in ipairs(terrain.land) do
    tiles[tile.name] = {}
end

return {
    property_expression_names = {
        elevation = "caerulea_lake_height",
        cliff_elevation = "caerulea_cliff_elevation",
        cliffiness = "caerulea_cliffiness"
    },
    cliff_settings = {
        name = "cliff-caerulea",
        cliff_elevation_0 = 10,
        cliff_elevation_interval = 100,
        cliff_smoothing = 0
    },
    autoplace_settings = {
        tile = {treat_missing_as_default = false, settings = tiles},
        entity = {treat_missing_as_default = false, settings = {}},
        decorative = {treat_missing_as_default = false, settings = {}}
    }
}
