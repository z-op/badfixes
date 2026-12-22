--[[
Bad fixes

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
--]]

--------------------------------------------------------------------------------
local title = "Bad Fixes"
local version = "0.0.4"
local mname = "badfixes"
local MP = minetest.get_modpath("badfixes")
local S = core.get_translator("badfixes")
--------------------------------------------------------------------------------
--dofile(minetest.get_modpath("badfixes").."/settings.txt")
--------------------------------------------------------------------------------
dofile(MP.."/recipes.lua")
dofile(MP.."/enchants.lua")
--dofile(MP.."/liquids/nitrogen.lua")
--dofile(MP.."/items/nitrogen.lua")
dofile(MP.."/stairs.lua")


core.register_alias("mg_villages:road", "autobahn:node1")
core.register_alias("mobs_slimes:glue", "mobs_mc:slimeball")
core.register_alias("mg_villages:plotmarker", "homedecor:trash_can_green")
core.register_alias("mg_villages:soil", "compost:garden_soil")
core.register_alias("x_default:stone_with_lapis", "etherium_stuff:sand")
core.register_alias("x_default:magmacobble", "everness:magmacobble")
core.register_alias("homedecor:television", "xdecor:tv")
core.register_alias("goblins:mushroom_goblin", "default:stone")
core.register_alias("goblins:mushroom_goblin1", "default:stone")
core.register_alias("goblins:mushroom_goblin2", "default:stone")
core.register_alias("goblins:mushroom_goblin3", "default:stone")
core.register_alias("goblins:mushroom_goblin4", "default:stone")
core.register_alias("goblins:stone_with_coal_trap", "default:stone_with_coal")
core.register_alias("goblins:moss", "default:stone")
core.register_alias("goblins:mossycobble_trap", "default:stone")
core.register_alias("goblins:stone_with_iron_trap", "default:stone_with_iron")
core.register_alias("goblins:dirt_with_bone", "default:stone")
core.register_alias("goblins:stone_with_copper_trap", "default:stone_with_copper")
core.register_alias("goblins:cobble_with_moss", "default:stone")
core.register_alias("goblins:dirt_with_stuff", "etherium_stuff:crystal_glass")
core.register_alias("goblins:stone_with_gold_trap", "default:stone_with_gold")
core.register_alias("goblins:stone_with_diamond_trap", "default:stone_with_diamond")
core.register_alias("atm:atm", "air")
core.register_alias("atm:wtt", "air")
core.register_alias("mg_villages:mob_spawner", "air")
core.register_alias("lumberjack:step", "air")
core.register_alias("mg_villages:mob_workplace_marker", "air")
core.register_alias("commoditymarket_fantasy:goblin_market", "air")
minetest.unregister_item("mobs_mc:bone")
core.register_alias("mobs_mc:bone", "bonemeal:bone")
core.register_alias("mg_villages:lava_source_tamed", "default:lava_source")



core.register_alias("badfixes:nitrogen", "techage:nitrogen")
core.register_alias("badfixes:ammonia", "techage:ammonia")
core.register_alias("badfixes:gunpowder", "techage:gunpowder")
core.register_alias("badfixes:cylinder_small_nitrogen", "techage:cylinder_small_nitrogen")
core.register_alias("badfixes:cylinder_large_nitrogen", "techage:cylinder_large_nitrogen")
core.register_alias("badfixes:cylinder_small_ammonia", "techage:cylinder_small_ammonia")
core.register_alias("badfixes:cylinder_large_ammonia", "techage:cylinder_large_ammonia")
core.register_alias("badfixes:ta4_nitrogen", "techage:ta4_nitrogen")
core.register_alias("badfixes:ta4_nitrogen_on", "techage:ta4_nitrogen_on")















minetest.register_chatcommand("node_dump", {
	description = "Node dump",
	privs = {home = true},
	func = function(name)
		local src_def = minetest.registered_nodes["moreblocks:slab_super_glow_glass_1"]
			minetest.chat_send_all(dump(src_def))
	end
})

minetest.register_chatcommand("test", {
	description = "does stuff, if you cant figure it out, dont use it",
	func = function()
		local valid = {
			homedecor = true,
			building_blocks = true,
			fake_fire = true,
			itemframes = true,
			lavalamp = true,
		}

		local output = {}
		local hd_count, ig_count, missing_count = 0, 0, 0
		for k, v in pairs(minetest.registered_items) do
			if valid[k:split(":")[1]] then
				hd_count = hd_count + 1
				local crafts = minetest.get_all_craft_recipes(k)
				if not crafts then
					if v.groups and v.groups.not_in_creative_inventory == 1 then
						ig_count = ig_count + 1
					else
						missing_count = missing_count + 1
						table.insert(output, "* [ ] " .. k)
					end
				end
			end
		end
		table.insert(output, "total items: " .. hd_count)
		table.insert(output, "ignored items: " .. ig_count)
		table.insert(output, "missing items: " .. missing_count)
		minetest.chat_send_all(dump(output))
		minetest.log("error", dump(output))

		--minetest.get_all_craft_recipes(query item)
	end
})





if (minetest.settings:get("debug_log_level") == nil)
or (minetest.settings:get("debug_log_level") == "action")
or	(minetest.settings:get("debug_log_level") == "info")
or (minetest.settings:get("debug_log_level") == "verbose")
then

	minetest.log("action", "[Mod] "..mname.." [v"..version.."] loaded.")
end
