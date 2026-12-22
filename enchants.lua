local materials = {"mithril", "silver"}
local tooltypes = {
	{ "axe", { "durable", "fast" }, "choppy" },
	{ "pick", { "durable", "fast" }, "cracky" },
	{ "shovel", { "durable", "fast" }, "crumbly" },
	{ "sword", { "sharp" }, nil },
}
for t=1, #tooltypes do
for m=1, #materials do
	local tooltype = tooltypes[t][1]
	local enchants = tooltypes[t][2]
	local dig_group = tooltypes[t][3]
	local material = materials[m]
	xdecor.register_enchantable_tool("moreores:"..tooltype.."_"..material, {
		enchants = enchants,
		dig_group = dig_group,
	})
end
end

local materials = {"nether"}
local tooltypes = {
	{ "axe", { "durable", "fast" }, "choppy" },
	{ "pick", { "durable", "fast" }, "cracky" },
	{ "shovel", { "durable", "fast" }, "crumbly" },
	{ "sword", { "sharp" }, nil },
}
for t=1, #tooltypes do
for m=1, #materials do
	local tooltype = tooltypes[t][1]
	local enchants = tooltypes[t][2]
	local dig_group = tooltypes[t][3]
	local material = materials[m]
	xdecor.register_enchantable_tool("nether:"..tooltype.."_"..material, {
		enchants = enchants,
		dig_group = dig_group,
	})
end
end


