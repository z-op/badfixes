--[[
Bad fixes (unified for axiom / badworld)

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
local version = "0.1.0"
local mname = "badfixes"
local MP = core.get_modpath("badfixes")
local S = core.get_translator("badfixes")
--------------------------------------------------------------------------------
-- Общая часть: одинакова для всех серверов
dofile(MP.."/enchants.lua")
dofile(MP.."/stairs.lua")

-- Серверная часть: выбор по servername из minetest.conf
-- (axiom: servername = axiom, badworld: servername = badworld)
local servername = core.settings:get("servername") or "default"
local server_script = MP .. "/server/" .. servername .. ".lua"
local fh = io.open(server_script, "r")
if fh then
	fh:close()
	dofile(server_script)
else
	core.log("warning", "[badfixes] unknown servername '" .. servername ..
		"' - only common fixes loaded (missing server/" .. servername .. ".lua)")
end

core.register_chatcommand("node_dump", {
	description = "Node dump",
	privs = {home = true},
	func = function(name)
		local src_def = core.registered_nodes["moreblocks:slab_super_glow_glass_1"]
			core.chat_send_all(dump(src_def))
	end
})

core.register_chatcommand("test", {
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
		for k, v in pairs(core.registered_items) do
			if valid[k:split(":")[1]] then
				hd_count = hd_count + 1
				local crafts = core.get_all_craft_recipes(k)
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
		core.chat_send_all(dump(output))
		core.log("error", dump(output))

		--core.get_all_craft_recipes(query item)
	end
})


core.register_chatcommand("mods", {
    description = "Список модов (только для админов)",
    privs = {server = true}, -- или {privs = true} в зависимости от версии
    func = function(name, param)
        -- Проверяем права
        local player_privs = core.get_player_privs(name)
        if not player_privs.server then
            return false, "У вас нет прав для использования этой команды!"
        end

        -- Оригинальная логика команды /mods
        local mods = core.get_modnames()
        table.sort(mods)
        return true, "Установленные моды (" .. #mods .. "): " .. table.concat(mods, ", ")
    end
})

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


if (core.settings:get("debug_log_level") == nil)
or (core.settings:get("debug_log_level") == "action")
or	(core.settings:get("debug_log_level") == "info")
or (core.settings:get("debug_log_level") == "verbose")
then

	core.log("action", "[Mod] "..mname.." [v"..version.."] loaded.")
end

