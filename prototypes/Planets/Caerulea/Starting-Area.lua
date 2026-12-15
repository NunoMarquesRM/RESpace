local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")
local starts = terrain.starts

local function start_field(name, expression, values)
    return {
        type = "noise-expression",
        name = "caerulea_" .. name,
        expression = expression,
        local_expressions = values
    }
end

local function coordinate(key)
    return string.format("if(caerulea_layout == 0, %d, if(caerulea_layout == 1, %d, %d))",
        starts.plains[key], starts.basin[key], starts.border[key])
end

local function site_distance(material)
    return start_field(material .. "_distance", [[
        sqrt((caerulea_start_x - site_x)^2 + (caerulea_start_y - site_y)^2)
    ]], {site_x = coordinate(material .. "_x"), site_y = coordinate(material .. "_y")})
end

data:extend({
    -- Lakeside Plains, Crystalline Basin and Highland Border respectively.
    start_field("layout", "map_seed_small - 3 * floor(map_seed_small / 3)"),
    start_field("rotation", "90 * (floor(map_seed_small / 3) & 3)"),
    start_field("start_x", "rotate_x(x, y, caerulea_rotation) * (1 - 2 * (floor(map_seed_small / 12) & 1))"),
    start_field("start_y", "rotate_y(x, y, caerulea_rotation)"),

    -- B3 can reuse these anchors. Keep the sites and their approaches clear.
    site_distance("quartz"),
    site_distance("azurium"),
    start_field("site_clearance", "min(caerulea_quartz_distance, caerulea_azurium_distance)"),
    -- Reserve gravel and crystalline ground for later rock and forest placement.
    start_field("rock_distance", "sqrt((caerulea_start_x - 84)^2 + (caerulea_start_y + 76)^2)"),
    start_field("forest_distance", "sqrt((caerulea_start_x + 165)^2 + (caerulea_start_y + 135)^2)"),
    -- Round the ends of the expansion routes and vary their edges beyond the clear strip.
    start_field("corridor", [[
        width - sqrt(caerulea_start_y^2 + max(0, abs(caerulea_start_x) - reach)^2)
    ]], {width = terrain.corridor_half_width, reach = terrain.corridor_length}),

    -- A rounded basin with a straight inner bank. The outer banks follow local noise.
    start_field("starting_bank", [[
        sqrt(max(0, abs(dx) - 18)^2 + dy^2) - radius + distortion
    ]], {
        dx = "caerulea_start_x - (" .. coordinate("lake_x") .. ")",
        dy = "caerulea_start_y - " .. terrain.lake_distance,
        radius = terrain.lake_radius,
        distortion = [[
            12 * clamp(caerulea_local_minerals, -1, 1)
              * clamp(max(abs(dx) - 18, dy + 36) / 32, 0, 1)
        ]]
    }),
    start_field("lake_height", [[
        min(caerulea_starting_bank / 32, max(caerulea_regional_height, dry_ground))
    ]], {
        -- Blend the mainland and both exits back into the regional basins.
        dry_ground = [[
            max((extent - distance) / 50 + clamp(caerulea_local_relief, -0.4, 1),
                (26 - caerulea_starting_bank) / 24,
                (12 + caerulea_corridor) / 36 + clamp(caerulea_local_minerals, -0.25, 1))
        ]],
        extent = terrain.starting_radius
    }),

    -- Ease the regional rock pattern into an open landing pad with a rocky
    -- Azurium outcrop and a mineral-rich Quartz site beside the lake.
    start_field("landing_blend", "clamp((distance - inner) / (outer - inner), 0, 1)", {
        inner = terrain.landing_radius,
        outer = terrain.industrial_radius
    }),
    start_field("relief", [[
        lerp(0.28 * caerulea_local_relief, caerulea_regional_relief, caerulea_landing_blend)
        + outcrop * clamp((reach - caerulea_azurium_distance) / reach, 0, 1)
    ]], {
        outcrop = "if(caerulea_layout == 0, 0.9, 1.6)",
        reach = "if(caerulea_layout == 2, 118, 64)"
    }),
    start_field("minerals", [[
        lerp(0.26 * caerulea_local_minerals, caerulea_regional_minerals, caerulea_landing_blend)
        + strength * clamp((70 - caerulea_quartz_distance) / 70, 0, 1)
        + 1.8 * clamp(1 - caerulea_forest_distance / 45, 0, 1)
        - 1.4 * clamp(1 - caerulea_rock_distance / 24, 0, 1)
    ]], {strength = "if(caerulea_layout == 1, 2.2, 1.7)"})
})
