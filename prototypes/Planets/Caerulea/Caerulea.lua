-- Temporary icon until the planetary artwork is ready.
local azurium_icon = "__RExtended__/graphics/icons/CR/Azurium-Crystal-R1.png"

data:extend({
    {
        type = "planet",
        name = "caerulea",
        subgroup = "planets",
        order = "f[caerulea]",
        icon = azurium_icon,
        icon_size = 256,
        starmap_icon = azurium_icon,
        starmap_icon_size = 256,

        -- Provisional star map position and scale for testing.
        distance = 20,
        orientation = 0.35,
        magnitude = 1,

        map_gen_settings = require("prototypes.Planets.Caerulea.Map-Gen"),
        surface_properties = {
            ["solar-power"] = 90,
            pressure = 1500,
            gravity = 15,
            ["day-night-cycle"] = 8 * minute,
            ["mineral-resonance"] = 100
        }
    }
})
