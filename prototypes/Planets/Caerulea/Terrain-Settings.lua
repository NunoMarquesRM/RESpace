return {
    -- Approved land palette, ordered from the base layer to the shore.
    land = {
        {name = "caerulea-mineral-rock", color = {98, 104, 114}},
        {name = "caerulea-fractured-slate", color = {115, 122, 132}},
        {name = "caerulea-mineral-gravel", color = {133, 139, 145}},
        {name = "caerulea-crystalline-ground", color = {105, 139, 153}},
        {name = "caerulea-mineral-shore", color = {130, 170, 181}}
    },

    shallow = {name = "caerulea-mineral-lake-shallow", color = {0, 100, 134}},
    deep = {name = "caerulea-mineral-lake-deep", color = {0, 62, 104}},
    landing_radius = 50,
    industrial_radius = 120,
    cliff_free_radius = 150,
    starting_radius = 250,

    -- Provisional positions in the rotated starting area. The lake lies toward +y.
    starts = {
        plains = {lake_x = 0, quartz_x = 96, quartz_y = 120, azurium_x = -82, azurium_y = -164},
        basin = {lake_x = 52, quartz_x = -75, quartz_y = 133, azurium_x = 157, azurium_y = -87},
        border = {lake_x = -24, quartz_x = 85, quartz_y = 139, azurium_x = -48, azurium_y = -195}
    },
    lake_distance = 196,
    lake_radius = 56,
    corridor_half_width = 22,
    corridor_length = 400,
    cliff_contour = 0.94,
    cliff_gap_threshold = 0.80,

    -- Provisional noise parameters. Height bands are in noise units.
    relief_scale = 18,
    mineral_scale = 9,
    slate_min = 0.51,
    gravel_min = 0.81,
    crystalline_min = 1.01,
    basin_scale = 24,
    shallow_depth = 0.195,
    shore_height = 0.13,

    -- Provisional regional tuning. Higher water levels flood more of the same basins.
    regions = {
        wetness_scale = 75,
        geology_scale = 58,
        district_threshold = 0.45,
        archipelago_threshold = 1.25,
        highland_threshold = 0.49,
        valley_threshold = -0.63,
        blend_width = 0.42,
        -- Relief favors slate, while positive mineral bias favors crystalline ground.
        plains = {water_level = -0.92, relief = -0.21, minerals = -0.15},
        highlands = {water_level = -0.99, relief = 0.60, minerals = -0.15},
        valleys = {water_level = -0.28, relief = -0.27, minerals = 0.60},
        districts = {water_level = 0.26, relief = -0.10, minerals = 0.05},
        archipelagos = {water_level = 0.67, relief = 0.07, minerals = 0.05}
    }
}
