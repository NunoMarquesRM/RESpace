local terrain = require("prototypes.Planets.Caerulea.Terrain-Settings")
local rock = data.raw.tile["volcanic-smooth-stone"]
local shore = data.raw.tile["dry-dirt"]

-- Only borrow the textured variants and their edge masks from Space Age.
-- These temporary tints compensate for the brightness of the source textures.
local textures = {
    ["caerulea-mineral-rock"] = {source = "snow-flat", tint = {0.55, 0.57, 0.56}},
    ["caerulea-fractured-slate"] = {source = "ice-rough", tint = {1, 0.94, 0.89}},
    ["caerulea-mineral-gravel"] = {source = "snow-lumpy", tint = {0.69, 0.72, 0.69}},
    ["caerulea-crystalline-ground"] = {source = "snow-crests", tint = {0.53, 0.72, 0.71}},
    ["caerulea-mineral-shore"] = {source = "snow-flat", tint = {0.69, 0.86, 0.84}}
}

-- The waterline takes precedence over dry terrain variation.
local scores = {
    ["caerulea-mineral-rock"] = 1,
    ["caerulea-fractured-slate"] = "1 + caerulea_relief - " .. terrain.slate_min,
    ["caerulea-mineral-gravel"] = "1 - caerulea_minerals - " .. terrain.gravel_min,
    ["caerulea-crystalline-ground"] = "1 + caerulea_minerals - 0.4 * caerulea_relief - " .. terrain.crystalline_min,
    ["caerulea-mineral-shore"] = "10 * (caerulea_lake_height < " .. terrain.shore_height .. ")"
}

data:extend({
    {
        type = "item-subgroup",
        name = "caerulea-tiles",
        group = "tiles",
        order = "f[caerulea]"
    }
})

local function mineral_lake(tile, source, cover, probability)
    local lake = table.deepcopy(data.raw.tile[source])
    lake.name = tile.name
    lake.subgroup = "caerulea-tiles"
    lake.fluid = "pressurized-water-r1"
    lake.map_color = tile.color
    lake.effect_color = tile.color
    lake.effect_color_secondary = tile.color
    lake.default_cover_tile = cover
    lake.factoriopedia_alternative = nil
    lake.autoplace = {default_enabled = false, probability_expression = probability}
    return lake
end

local shallow = mineral_lake(terrain.shallow, "water", "landfill", "20 * (caerulea_lake_height < 0)")
local deep = mineral_lake(terrain.deep, "deepwater", "foundation",
    "30 * (caerulea_lake_height < -" .. terrain.shallow_depth .. ")")
deep.transition_merges_with_tile = shallow.name
deep.allowed_neighbors = {shallow.name}
data:extend({shallow, deep})

-- Base terrain and artificial surfaces share this list for their water edge masks.
table.insert(water_tile_type_names, shallow.name)
table.insert(water_tile_type_names, deep.name)

for index, tile in ipairs(terrain.land) do
    local texture = textures[tile.name]
    data:extend({
        {
            type = "tile",
            name = tile.name,
            subgroup = "caerulea-tiles",
            order = tostring(index),
            layer = 30 + index,
            collision_mask = table.deepcopy(rock.collision_mask),
            walking_speed_modifier = 1,
            vehicle_friction_modifier = 1,
            walking_sound = rock.walking_sound,
            landing_steps_sound = rock.landing_steps_sound,
            driving_sound = rock.driving_sound,
            variants = table.deepcopy(data.raw.tile[texture.source].variants),
            transitions = shore.transitions,
            transitions_between_transitions = shore.transitions_between_transitions,
            tint = texture.tint,
            map_color = tile.color,
            autoplace = {
                default_enabled = false,
                probability_expression = scores[tile.name]
            }
        }
    })
end
