local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")
local regions = terrain.regions

local function terrain_noise(name, seed, scale)
    return {
        type = "noise-expression",
        name = name,
        expression = string.format([[
            multioctave_noise{
                x = x, y = y, seed0 = map_seed, seed1 = %d,
                octaves = 5, persistence = 0.55, input_scale = 1 / %d
            }
        ]], seed, scale)
    }
end

-- Each threshold is the midpoint of a continuous transition between regions.
local function region_weight(name, field, threshold)
    return {
        type = "noise-expression",
        name = name,
        expression = string.format("clamp(0.5 + (%s - (%s)) / %s, 0, 1)",
            field, threshold, regions.blend_width)
    }
end

-- Geology distinguishes inland plains, highlands and valleys. Wetness blends
-- that terrain into lake districts and finally into the archipelagos.
local function regional_field(name, property, local_noise)
    return {
        type = "noise-expression",
        name = name,
        local_expressions = {
            detail = local_noise,
            plains = regions.plains[property],
            highlands = regions.highlands[property],
            valleys = regions.valleys[property],
            districts = regions.districts[property],
            archipelagos = regions.archipelagos[property],
            inland = "lerp(lerp(plains, highlands, caerulea_highlands), valleys, caerulea_valleys)",
            lakes = "lerp(districts, archipelagos, caerulea_archipelagos)"
        },
        expression = "detail + lerp(inland, lakes, caerulea_districts)"
    }
end

data:extend({
    terrain_noise("caerulea_local_relief", 3101, terrain.relief_scale),
    terrain_noise("caerulea_local_minerals", 3102, terrain.mineral_scale),
    terrain_noise("caerulea_basins", 3103, terrain.basin_scale),
    terrain_noise("caerulea_wetness", 3104, regions.wetness_scale),
    terrain_noise("caerulea_geology", 3105, regions.geology_scale),

    region_weight("caerulea_districts", "caerulea_wetness", regions.district_threshold),
    region_weight("caerulea_archipelagos", "caerulea_wetness", regions.archipelago_threshold),
    region_weight("caerulea_highlands", "caerulea_geology", regions.highland_threshold),
    region_weight("caerulea_valleys", "-caerulea_geology", -regions.valley_threshold),

    regional_field("caerulea_water_level", "water_level", 0),
    regional_field("caerulea_regional_relief", "relief", "caerulea_local_relief"),
    regional_field("caerulea_regional_minerals", "minerals", "caerulea_local_minerals"),
    {
        type = "noise-expression",
        name = "caerulea_regional_height",
        -- Smaller ridges break up flooded basins into islands and channels.
        local_expressions = {
            islands = "0.55 * caerulea_archipelagos * caerulea_local_relief"
        },
        expression = "caerulea_basins + islands - caerulea_water_level"
    }
})
