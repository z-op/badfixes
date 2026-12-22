local title = "Bad Fixes"
local version = "0.0.5"
local mname = "badfixes"
local MP = core.get_modpath("badfixes")
local S = core.get_translator("badfixes")

core.register_node("badfixes:mossystonebrick", {
	description = S("Mossy Stonebrick"),
	tiles = {"default_stone_brick.png^mossy_bricks.png"},
	is_ground_content = false,
	groups = {cracky = 3, stone = 1},
	sounds = default.node_sound_stone_defaults(),
	_tnt_loss = 4,
})
