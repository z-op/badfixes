-- axiom: сервер-специфичная часть badfixes.
local MP = core.get_modpath("badfixes")
local mname = "badfixes"

dofile(MP.."/nodes.lua")

-- recipes (axiom)
if minetest.global_exists("techage") then

core.clear_craft({output = "basic_materials:ic"})
core.unregister_item("basic_materials:ic")
core.register_alias("basic_materials:ic", "techage:ta4_ramchip")

core.clear_craft({output = "techage:ta3_injector_pas"})
core.clear_craft({output = "techage:ta4_injector_pas"})
core.clear_craft({output = "techage:ta4_recipeblock"})

techage.furnace.register_recipe({
	output = "nether:nether_ingot",
	recipe = {"nether:nether_lump", "nether:nether_lump", "nether:nether_lump", "moreores:silver_ingot"},
	time = 8,
})


core.register_craft({
    output = 'techage:ta3_injector_pas',
    recipe = {
        { '', 'default:steel_ingot', ''},
        { '', 'techage:ta3_pusher_pas', ''},
        { '', 'moreores:silver_ingot', ''},
    }
})

core.register_craft({
    output = 'techage:ta4_injector_pas',
    recipe = {
        { '', 'techage:aluminum', ''},
        { '', 'techage:ta3_injector_pas', ''},
        { '', 'techage:ta4_wlanchip', ''},
    }
})

core.register_craft({
	output = "techage:ta4_recipeblock",
	recipe = {
		{"techage:ta4_carbon_fiber", "dye:blue", "techage:aluminum"},
		{"", "techage:ta4_ramchip", ""},
		{"default:steel_ingot", "techage:ta4_wlanchip", "default:steel_ingot"},
	},
})

techage.add_grinder_recipe({input="ethereal:wild_onion_plant 10", output="dye:white"})

techage.furnace.register_recipe({
	output = "default:steel_ingot",
	recipe = {"default:sword_steel", "", "", ""},
	time = 1,
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 3",
	recipe = {"3d_armor:leggings_steel", "", "", ""},
	time = 1,
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 2",
	recipe = {"3d_armor:boots_steel", "", "", ""},
	time = 1,
})


techage.furnace.register_recipe({
	output = "default:steel_ingot 2",
	recipe = {"3d_armor:helmet_steel", "", "", ""},
	time = 1,
})

techage.furnace.register_recipe({
	output = "default:steel_ingot 4",
	recipe = {"3d_armor:chestplate_steel", "", "", ""},
	time = 1,
})
end

--END OF TECHAGE






core.clear_craft({output = "farming:scythe_mithril"})
core.unregister_item("farming:scythe_mithril")

core.clear_craft({output = "homedecor:torch_wall"})
core.unregister_item("homedecor:torch_wall")

core.register_craft({
    output = 'nether:brick',
    recipe = {
        { 'nether:rack', 'nether:rack', 'nether:rack'},
        { 'nether:rack', 'nether:rack', 'nether:rack'},
        { 'nether:rack', 'nether:rack', 'nether:rack'},
    }
})

core.clear_craft({output = "nether:nether_ingot"})



core.register_craft({
    output = 'basic_materials:silicon',
    recipe = {
        { "default:sand", "default:sand" },
        { "default:sand", "default:tin_ingot" },
    }
})

core.clear_craft({output = "homedecor:television"})
core.unregister_item("homedecor:television")

core.register_craft({
	type = "cooking",
	output = "default:steel_ingot",
	recipe = "default:sword_steel",
})



core.register_craft({
	type = "cooking",
	output = "default:steel_ingot 2",
	recipe = "3d_armor:helmet_steel",
})

core.register_craft({
	type = "cooking",
	output = "default:steel_ingot 4",
	recipe = "3d_armor:chestplate_steel",
})

core.register_craft({
	type = "cooking",
	output = "default:steel_ingot 2",
	recipe = "3d_armor:boots_steel",
})



core.register_craft({
	type = "cooking",
	output = "default:steel_ingot 3",
	recipe = "3d_armor:leggings_steel",
})

--Industrious
core.register_craft({
    output = 'industrious:sign_wall_gold 4',
    recipe = {
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { '', 'default:stick', ''},
    }
})

core.register_craft({
    output = 'industrious:sign_wall_copper 4',
    recipe = {
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { '', 'default:stick', ''},
    }
})

core.register_craft({
    output = 'industrious:sign_wall_bronze 4',
    recipe = {
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { '', 'default:stick', ''},
    }
})

core.register_craft({
    output = 'industrious:sign_wall_tin 4',
    recipe = {
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { '', 'default:stick', ''},
    }
})

core.register_craft({
    output = 'industrious:ladder_gold 15',
    recipe = {
        { 'default:gold_ingot', '', 'default:gold_ingot'},
        { 'default:gold_ingot', 'default:gold_ingot', 'default:gold_ingot'},
        { 'default:gold_ingot', '', 'default:gold_ingot'},
    }
})

core.register_craft({
    output = 'industrious:ladder_copper 15',
    recipe = {
        { 'default:copper_ingot', '', 'default:copper_ingot'},
        { 'default:copper_ingot', 'default:copper_ingot', 'default:copper_ingot'},
        { 'default:copper_ingot', '', 'default:copper_ingot'},
    }
})

core.register_craft({
    output = 'industrious:ladder_bronze 15',
    recipe = {
        { 'default:bronze_ingot', '', 'default:bronze_ingot'},
        { 'default:bronze_ingot', 'default:bronze_ingot', 'default:bronze_ingot'},
        { 'default:bronze_ingot', '', 'default:bronze_ingot'},
    }
})

core.register_craft({
    output = 'industrious:ladder_tin 15',
    recipe = {
        { 'default:tin_ingot', '', 'default:tin_ingot'},
        { 'default:tin_ingot', 'default:tin_ingot', 'default:tin_ingot'},
        { 'default:tin_ingot', '', 'default:tin_ingot'},
    }
})
--------
--Currency
core.clear_craft({output = "currency:minegeld"})

core.register_craft({
    output = 'currency:minegeld',
    recipe = {
        { 'default:diamond', '', ''},
        { '', '', ''},
        { '', '', ''},
    }
})

core.register_craft({
    output = 'default:diamond',
    recipe = {
        { 'currency:minegeld_cent_25', 'currency:minegeld_cent_25', ''},
        { 'currency:minegeld_cent_25', 'currency:minegeld_cent_25', ''},
        { '', '', ''},
    }
})


core.register_craft({
    output = 'currency:minegeld 5',
    recipe = {
        { 'currency:minegeld_5', '', ''},
        { '', '', ''},
        { '', '', ''},
    }
})

core.clear_craft({output = "currency:minegeld_bundle"})
core.unregister_item("currency:minegeld_bundle")
--------


core.register_craft({
    output = 'badfixes:mossystonebrick',
    recipe = {
        { 'group:grass', 'default:stonebrick', ''},
        { '', '', ''},
        { '', '', ''},
    }
})

dofile(MP.."/signs_bot.lua")

core.register_alias("homedecor:television", "xdecor:tv")

--[[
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
--]]

-- Используем API из unified_inventory для команд home/sethome
if unified_inventory then
    -- Перерегистрируем команду /sethome с использованием API unified_inventory
    core.register_chatcommand("sethome", {
        params = "",
        description = "Установить точку дома",
        func = function(name)
            local player = core.get_player_by_name(name)
            if not player then
                return false, "Игрок не найден"
            end

            -- Используем функцию из api.lua
            unified_inventory.set_home(player, player:get_pos())
            return true, "Дом установлен!"
        end
    })

    -- Перерегистрируем команду /home с использованием API unified_inventory
    core.register_chatcommand("home", {
        params = "",
        description = "Телепортироваться домой",
        func = function(name)
            local player = core.get_player_by_name(name)
            if not player then
                return false, "Игрок не найден"
            end

            -- Используем функцию из api.lua
            local success = unified_inventory.go_home(player)
            if success then
                return true, "Телепортация домой..."
            else
                return false, "Дом не установлен! Используйте /sethome"
            end
        end
    })

    core.log("action", "["..mname.."] Команды 'home' и 'sethome' переопределены через unified_inventory API")
else
    core.log("warning", "["..mname.."] unified_inventory не найден, команды home/sethome не будут работать")

    -- Если unified_inventory не загружен, удаляем команды
    if core.registered_chatcommands["home"] then
        core.unregister_chatcommand("home")
    end

    if core.registered_chatcommands["sethome"] then
        core.unregister_chatcommand("sethome")
    end
end


