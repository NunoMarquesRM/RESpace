local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")

-- Use the base cliff's orientations and removal mechanics until the mineral art is ready.
local cliff = table.deepcopy(data.raw.cliff.cliff)
cliff.name = "cliff-caerulea"
cliff.map_color = {52, 59, 70}
cliff.deconstruction_alternative = "cliff"
cliff.factoriopedia_simulation = nil

-- Cool the rock faces while preserving the original shadow layers.
for _, orientation in pairs(cliff.orientations) do
    for _, variants in ipairs({orientation.pictures, orientation.pictures_lower}) do
        for _, sprite in ipairs(variants) do
            sprite.layers[1].tint = {0.72, 0.85, 1}
        end
    end
end

data:extend({
    cliff,
    {
        type = "noise-expression",
        name = "caerulea_cliff_elevation",
        -- Contours close around local peaks, with more ridges in the highlands.
        expression = "10 + 20 * (caerulea_relief + valley_rims - contour)",
        local_expressions = {
            contour = terrain.cliff_contour,
            valley_rims = "0.28 * caerulea_valleys * (1 - caerulea_districts)"
        }
    },
    {
        type = "noise-expression",
        name = "caerulea_cliffiness",
        -- Break up plateau rims and leave access to the bank, exits and future mines.
        expression = [[
            10 * (cliffiness_basic > gap_threshold)
               * (distance > protected_radius + 6)
               * (caerulea_corridor < -8)
               * (caerulea_site_clearance > 56)
               * (caerulea_starting_bank > 24)
               * (caerulea_lake_height > 0.16)
        ]],
        local_expressions = {
            protected_radius = terrain.cliff_free_radius,
            gap_threshold = terrain.cliff_gap_threshold
        }
    }
})
