--[[

	TechAge
	=======

	Copyright (C) 2019 Joachim Stolberg

	AGPL v3
	See LICENSE.txt for more information

	TA4 Hydrogen

]]--

local S = techage.S

minetest.register_craftitem("badfixes:nitrogen", {
	description = S("TA4 Nitrogen"),
	inventory_image = "techage_nitrogen_inv.png",
	groups = {ta_liquid = 1},
})

minetest.register_craftitem("badfixes:ammonia", {
	description = S("TA4 Ammonia"),
	inventory_image = "techage_ammonia_inv.png",
	groups = {ta_liquid = 1},
})

minetest.register_craftitem("badfixes:gunpowder", {
	description = S("Gun Powder"),
	inventory_image = "tnt_gunpowder_inventory.png",
	groups = {powder = 1},
})

core.register_alias_force("tnt:gunpowder", "badfixes:gunpowder")

minetest.register_craftitem("badfixes:cylinder_small_nitrogen", {
	description = S("Hydrogen Cylinder Small"),
	inventory_image = "techage_gas_cylinder_small.png^[colorize:#00528A:120",
	stack_max = 1,
})

minetest.register_craftitem("badfixes:cylinder_large_nitrogen", {
	description = S("Hydrogen Cylinder Large"),
	inventory_image = "techage_gas_cylinder_large.png^[colorize:#00528A:120",
	stack_max = 1,
})

techage.register_liquid("badfixes:cylinder_small_nitrogen", "techage:ta3_cylinder_small", 1, "badfixes:nitrogen")
techage.register_liquid("badfixes:cylinder_large_nitrogen", "techage:ta3_cylinder_large", 6, "badfixes:nitrogen")
techage.register_liquid("badfixes:cylinder_small_ammonia", "techage:ta3_cylinder_small", 1, "badfixes:ammonia")
techage.register_liquid("badfixes:cylinder_large_ammonia", "techage:ta3_cylinder_large", 6, "badfixes:ammonia")

techage.recipes.add("ta4_doser", {
	output = "badfixes:ammonia 2",
	input = {
		"badfixes:nitrogen 1", "techage:hydrogen 3"
	}
})

techage.recipes.add("ta4_doser", {
	output = "badfixes:gunpowder 1",
	input = {
		"badfixes:ammonia 1", "techage:silver_sandstone_powder 3", "techage:graphite_powder 3"
	}
})







