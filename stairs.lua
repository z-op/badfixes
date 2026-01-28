local S = core.get_translator("badfixes")

if minetest.global_exists("stairsplus") then
--df_caverns
stairsplus:register_all("df_mapitems", "glow_mese", "df_mapitems:glow_mese", {
	description = S("Flawless Mese Crystal"),
	tiles = {"dfcaverns_glow_mese.png"},
	groups = {crumbly = 1, cracky = 3},
	sounds = df_dependencies.sound_glass(),
	is_ground_content = false,
	light_source = 13,
	paramtype = "light",
	use_texture_alpha = "blend",
	drawtype = "glasslike",
	sunlight_propagates = true,
})

stairsplus:register_all("df_underworld_items", "glow_amethyst", "df_underworld_items:glow_amethyst", {
	description = S("Glowing Amethyst Block"),
	tiles = {"dfcaverns_glow_amethyst.png"},
	groups = {crumbly = 1, cracky = 3},
	sounds = df_dependencies.sound_glass(),
	is_ground_content = false,
	light_source = 6,
	paramtype = "light",
	use_texture_alpha = "blend",
	drawtype = "glasslike",
	sunlight_propagates = true,
})

--xnether

stairsplus:register_all("xnether", "purple_wood", "xnether:purple_wood", {
	description = S("Purple Wood Planks"),
	paramtype2 = "facedir",
	place_param2 = 0,
	tiles = {"xnether_purple_wood.png"},
	is_ground_content = false,
	groups = {choppy = 2, oddly_breakable_by_hand = 2, wood = 1},
	sounds = default.node_sound_wood_defaults(),
})

stairsplus:register_all("xnether", "blue_wood", "xnether:blue_wood", {
	description = S("Blue Wood Planks"),
	paramtype2 = "facedir",
	place_param2 = 0,
	tiles = {"xnether_blue_wood.png"},
	is_ground_content = false,
	groups = {choppy = 2, oddly_breakable_by_hand = 2, wood = 1},
	sounds = default.node_sound_wood_defaults(),
})

stairsplus:register_all("xnether", "purple_tree", "xnether:purple_tree", {
	description = S("Purple Tree"),
	tiles = {"xnether_purple_tree_top.png", "xnether_purple_tree_top.png", "xnether_purple_tree.png"},
	paramtype2 = "facedir",
	is_ground_content = false,
	groups = {tree = 1, choppy = 1},
	sounds = default.node_sound_wood_defaults(),
})

stairsplus:register_all("xnether", "blue_tree", "xnether:blue_tree", {
	description = S("Blue Tree"),
	tiles = {"xnether_blue_tree_top.png", "xnether_blue_tree_top.png", "xnether_blue_tree.png"},
	paramtype2 = "facedir",
	is_ground_content = false,
	groups = {tree = 1, choppy = 1},
	sounds = default.node_sound_wood_defaults(),
})

--draconis
if minetest.global_exists("draconis") then
stairsplus:register_all("draconis", "log_scorched", "draconis:log_scorched", {
	description = "Scorched Log",
	tiles = {"draconis_log_scorched_top.png", "draconis_log_scorched_top.png", "draconis_log_scorched.png"},
	paramtype2 = "facedir",
	is_ground_content = false,
	groups = {tree = 1, choppy = 2, oddly_breakable_by_hand = 1, flammable = 2},
	sounds = draconis.sounds.wood,
	on_place = minetest.rotate_node
}, true)

stairsplus:register_all("draconis", "log_frozen", "draconis:log_frozen", {
	description = "Frozen Log",
	tiles = {"draconis_log_frozen_top.png", "draconis_log_frozen_top.png", "draconis_log_frozen.png"},
	paramtype2 = "facedir",
	is_ground_content = false,
	groups = {tree = 1, choppy = 2, oddly_breakable_by_hand = 1, flammable = 2},
	sounds = draconis.sounds.wood,
	on_place = minetest.rotate_node
}, true)

-- Stone --

stairsplus:register_all("draconis", "stone_scorched", "draconis:stone_scorched", {
	description = "Scorched Stone",
	tiles = {"draconis_stone_scorched.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 3},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "stone_frozen", "draconis:stone_frozen", {
	description = "Frozen Stone",
	tiles = {"draconis_stone_frozen.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 3},
	sounds = draconis.sounds.stone
}, true)

-- Soil --

stairsplus:register_all("draconis", "soil_scorched", "draconis:soil_scorched", {
	description = "Scorched Soil",
	tiles = {"draconis_soil_scorched.png"},
	groups = {crumbly = 3, soil = 1},
	sounds = draconis.sounds.dirt
})

stairsplus:register_all("draconis", "soil_frozen", "draconis:soil_frozen", {
	description = "Frozen Soil",
	tiles = {"draconis_soil_frozen.png"},
	groups = {crumbly = 3, soil = 1},
	sounds = draconis.sounds.dirt
})

-- Wood Planks

stairsplus:register_all("draconis", "wood_planks_scorched", "draconis:wood_planks_scorched", {
	description = "Scorched Wood Planks",
	tiles = {"draconis_wood_planks_scorched.png"},
	is_ground_content = false,
	groups = {tree = 1, choppy = 2, oddly_breakable_by_hand = 1, flammable = 2},
	sounds = draconis.sounds.wood,
}, true)

stairsplus:register_all("draconis", "wood_planks_frozen", "draconis:wood_planks_frozen", {
	description = "Frozen Wood Planks",
	tiles = {"draconis_wood_planks_frozen.png"},
	is_ground_content = false,
	groups = {tree = 1, choppy = 2, oddly_breakable_by_hand = 1, flammable = 2},
	sounds = draconis.sounds.wood,
}, true)

-- Stone Bricks --

stairsplus:register_all("draconis", "dragonstone_bricks_fire", "draconis:dragonstone_bricks_fire", {
	description = "Fire Dragonstone Bricks",
	tiles = {"draconis_dragonstone_bricks_fire.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 2},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "dragonstone_block_fire", "draconis:dragonstone_block_fire", {
	description = "Fire Dragonstone Block",
	tiles = {"draconis_dragonstone_block_fire.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 2},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "dragonstone_bricks_ice", "draconis:dragonstone_bricks_ice", {
	description = "Ice Dragonstone Bricks",
	tiles = {"draconis_dragonstone_bricks_ice.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 2},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "dragonstone_block_ice", "draconis:dragonstone_block_ice", {
	description = "Ice Dragonstone Block",
	tiles = {"draconis_dragonstone_block_ice.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 2},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "stone_bricks_scorched", "draconis:stone_bricks_scorched", {
	description = "Scorched Stone Brick",
	tiles = {"draconis_stone_brick_scorched.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 3},
	sounds = draconis.sounds.stone
}, true)

stairsplus:register_all("draconis", "stone_bricks_frozen", "draconis:stone_bricks_frozen", {
	description = "Frozen Stone Brick",
	tiles = {"draconis_stone_brick_frozen.png"},
	paramtype2 = "facedir",
	place_param2 = 0,
	is_ground_content = false,
	groups = {cracky = 1, level = 3},
	sounds = draconis.sounds.stone
}, true)
end

end








