minetest.clear_craft({output = "mini_sun:source"})

minetest.register_craft({
    output = 'mini_sun:source',
    recipe = {
        { 'default:copper_ingot', 'moreblocks:trap_super_glow_glass', 'default:copper_ingot'},
        { 'moreblocks:trap_super_glow_glass', 'mobs_mc:slimeball', 'moreblocks:trap_super_glow_glass'},
        { 'default:copper_ingot', 'moreblocks:trap_super_glow_glass', 'default:copper_ingot'},
    }
})


minetest.clear_craft({output = "basic_materials:ic"})
minetest.unregister_item("basic_materials:ic")
core.register_alias("basic_materials:ic", "techage:ta4_ramchip")

--minetest.clear_craft({output = "logistica:cobblegen_supplier"})
--minetest.unregister_item("logistica:cobblegen_supplier")

minetest.clear_craft({output = "logistica:autocrafter"})
minetest.unregister_item("logistica:autocrafter")

--minetest.clear_craft({output = "logistica:cobblegen_upgrade"})
--minetest.unregister_item("logistica:cobblegen_upgrade")

minetest.clear_craft({output = "farming:scythe_mithril"})
minetest.unregister_item("farming:scythe_mithril")

minetest.register_craft({
    output = 'everness:palm_tree_wood 4',
    recipe = {
        { 'everness:palm_tree', '', ''},
        { '', '', ''},
        { '', '', ''},
    }
})


minetest.clear_craft({output = "techage:ta3_injector_pas"})
minetest.clear_craft({output = "techage:ta4_injector_pas"})
minetest.clear_craft({output = "techage:ta4_recipeblock"})

minetest.register_craft({
    output = 'nether:brick',
    recipe = {
        { 'nether:rack', 'nether:rack', 'nether:rack'},
        { 'nether:rack', 'nether:rack', 'nether:rack'},
        { 'nether:rack', 'nether:rack', 'nether:rack'},
    }
})

minetest.clear_craft({output = "nether:nether_ingot"})

techage.furnace.register_recipe({
	output = "nether:nether_ingot",
	recipe = {"nether:nether_lump", "nether:nether_lump", "nether:nether_lump", "moreores:silver_ingot"},
	time = 8,
})


minetest.register_craft({
    output = 'techage:ta3_injector_pas',
    recipe = {
        { '', 'default:steel_ingot', ''},
        { '', 'techage:ta3_pusher_pas', ''},
        { '', 'moreores:silver_ingot', ''},
    }
})

minetest.register_craft({
    output = 'techage:ta4_injector_pas',
    recipe = {
        { '', 'techage:aluminum', ''},
        { '', 'techage:ta3_injector_pas', ''},
        { '', 'techage:ta4_wlanchip', ''},
    }
})

minetest.register_craft({
	output = "techage:ta4_recipeblock",
	recipe = {
		{"techage:ta4_carbon_fiber", "dye:blue", "techage:aluminum"},
		{"", "techage:ta4_ramchip", ""},
		{"default:steel_ingot", "techage:ta4_wlanchip", "default:steel_ingot"},
	},
})

techage.add_grinder_recipe({input="ethereal:wild_onion_plant 10", output="dye:white"})

minetest.register_craft({
    output = 'basic_materials:silicon',
    recipe = {
        { "default:sand", "default:sand" },
        { "default:sand", "default:tin_ingot" },
    }
})

minetest.clear_craft({output = "homedecor:television"})
minetest.unregister_item("homedecor:television")

minetest.register_craft({
	type = "cooking",
	output = "default:steel_ingot",
	recipe = "default:sword_steel",
})

techage.furnace.register_recipe({
	output = "default:steel_ingot",
	recipe = {"default:sword_steel", "", "", ""},
	time = 1,
})

minetest.register_craft({
	type = "cooking",
	output = "default:steel_ingot 2",
	recipe = "3d_armor:helmet_steel",
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 2",
	recipe = {"3d_armor:helmet_steel", "", "", ""},
	time = 1,
})

minetest.register_craft({
	type = "cooking",
	output = "default:steel_ingot 4",
	recipe = "3d_armor:chestplate_steel",
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 4",
	recipe = {"3d_armor:chestplate_steel", "", "", ""},
	time = 1,
})

minetest.register_craft({
	type = "cooking",
	output = "default:steel_ingot 2",
	recipe = "3d_armor:boots_steel",
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 2",
	recipe = {"3d_armor:boots_steel", "", "", ""},
	time = 1,
})

minetest.register_craft({
	type = "cooking",
	output = "default:steel_ingot 3",
	recipe = "3d_armor:leggings_steel",
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 3",
	recipe = {"3d_armor:leggings_steel", "", "", ""},
	time = 1,
})

--Industrious
minetest.register_craft({
    output = 'industrious:sign_wall_gold 4',
    recipe = {
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { '', 'default:stick', ''},
    }
})

minetest.register_craft({
    output = 'industrious:sign_wall_copper 4',
    recipe = {
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { '', 'default:stick', ''},
    }
})

minetest.register_craft({
    output = 'industrious:sign_wall_bronze 4',
    recipe = {
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { '', 'default:stick', ''},
    }
})

minetest.register_craft({
    output = 'industrious:sign_wall_tin 4',
    recipe = {
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { '', 'default:stick', ''},
    }
})

minetest.register_craft({
    output = 'industrious:ladder_gold 15',
    recipe = {
        { 'default:gold_ingot', '', 'default:gold_ingot'},
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { 'default:gold_ingot', '', 'default:gold_ingot'},
    }
})

minetest.register_craft({
    output = 'industrious:ladder_copper 15',
    recipe = {
        { 'default:copper_ingot', '', 'default:copper_ingot'},
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { 'default:copper_ingot', '', 'default:copper_ingot'},
    }
})

minetest.register_craft({
    output = 'industrious:ladder_bronze 15',
    recipe = {
        { 'default:bronze_ingot', '', 'default:bronze_ingot'},
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { 'default:bronze_ingot', '', 'default:bronze_ingot'},
    }
})

minetest.register_craft({
    output = 'industrious:ladder_tin 15',
    recipe = {
        { 'default:tin_ingot', '', 'default:tin_ingot'},
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { 'default:tin_ingot', '', 'default:tin_ingot'},
    }
})
--------
--Currency
minetest.clear_craft({output = "currency:minegeld"})

minetest.register_craft({
    output = 'currency:minegeld',
    recipe = {
        { 'default:diamond', '', ''},
        { '', '', ''},
        { '', '', ''},
    }
})

minetest.register_craft({
    output = 'default:diamond',
    recipe = {
        { 'currency:minegeld_cent_25', 'currency:minegeld_cent_25', ''},
        { 'currency:minegeld_cent_25', 'currency:minegeld_cent_25', ''},
        { '', '', ''},
    }
})


minetest.register_craft({
    output = 'currency:minegeld 5',
    recipe = {
        { 'currency:minegeld_5', '', ''},
        { '', '', ''},
        { '', '', ''},
    }
})

minetest.clear_craft({output = "currency:minegeld_bundle"})
minetest.unregister_item("currency:minegeld_bundle")
--------
