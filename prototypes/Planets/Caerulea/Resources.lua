local function crystal_resource(name, product, mining_time, map_color)
    local item = data.raw.item[product]
    -- Temporary stone stages for mining tests. No inherited ore autoplace.
    local stone = data.raw.resource.stone
    return {
        type = "resource",
        name = name,
        category = "basic-solid",
        icon = item.icon,
        icon_size = item.icon_size,
        flags = {"placeable-neutral"},
        infinite = false,
        minable = {
            mining_time = mining_time,
            results = {{type = "item", name = product, amount = 1}}
        },
        collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
        selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
        stage_counts = table.deepcopy(stone.stage_counts),
        stages = table.deepcopy(stone.stages),
        map_color = map_color
    }
end

data:extend({
    crystal_resource("caerulea-blue-quartz", "blue-quartz-r1", 1, {112, 232, 255}),
    crystal_resource("caerulea-azurium", "azurium-crystal-r1", 1.5, {36, 107, 255})
})
