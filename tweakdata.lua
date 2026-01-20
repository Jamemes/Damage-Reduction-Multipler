local mul = 1
local file = io.open(SavePath .. "DaReMu.json", "r")
if file then
	mul = json.decode(file:read("*all"))
	file:close()
end

if mul < 1 then
	for id, weapons in pairs(tweak_data.weapon) do
		if string.find(id, "_crew") then
			weapons.DAMAGE = weapons.DAMAGE * mul
		end

		if weapons.stats and weapons.stats.damage then
			weapons.stats.damage = math.ceil(weapons.stats.damage * mul)
		end
	end

	for _, mods in pairs(tweak_data.weapon.factory.parts) do
		if mods.stats and mods.stats.damage then
			mods.stats.damage = math.ceil(mods.stats.damage * mul)
		end
	end

	if tweak_data.projectiles then
		for _, proj in pairs(tweak_data.projectiles) do
			if proj.damage then
				proj.damage = proj.damage * mul
			end

			if proj.fire_dot_data and proj.fire_dot_data.dot_damage then
				proj.fire_dot_data.dot_damage = proj.fire_dot_data.dot_damage * mul
			end
		end
	end

	if tweak_data.dot_types and tweak_data.dot_types.poison and tweak_data.dot_types.poison.dot_damage then
			tweak_data.dot_types.poison.dot_damage = tweak_data.dot_types.poison.dot_damage * mul
	end

	if tweak_data.dot and tweak_data.dot.dot_entries and tweak_data.dot.dot_entries.poison then
		for _, poison in pairs(tweak_data.dot.dot_entries.poison) do
			if poison.dot_damage then
				poison.dot_damage = poison.dot_damage * mul
			end
		end
	end

	if tweak_data.dot and tweak_data.dot.dot_entries and tweak_data.dot.dot_entries.fire then
		for _, fire in pairs(tweak_data.dot.dot_entries.fire) do
			if fire.dot_damage then
				fire.dot_damage = fire.dot_damage * mul
			end
		end
	end
end