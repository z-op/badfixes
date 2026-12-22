if not core.global_exists("signs_bot") then
	return
end

if core.global_exists("df_underworld_items") then
	local old_is_simple_node = signs_bot.lib.is_simple_node
	signs_bot.lib.is_simple_node = function(node)
		if core.get_item_group(node.name, "immortal") ~= 0 then return false end
		return old_is_simple_node(node)
	end
end
