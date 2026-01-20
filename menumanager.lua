Hooks:Add("LocalizationManagerPostInit", "DaReMu_loc", function(...)
	LocalizationManager:add_localized_strings({
		menu_DaReMu = "Damage Reduction Multipler",
		drm_value_desc = "A multiplier that reduces the damage of bots and all the player's weapons (including projectiles, fire and poison), but not enemies and melee weapons. (Value 0.35 will bring stats close to the classics before Update 79)",
	})

	if Idstring("russian"):key() == SystemInfo:language():key() then
		LocalizationManager:add_localized_strings({
			menu_DaReMu = "Множитель уменьшения урона",
			drm_value_desc = "Множитель который уменьшает урон у ботов и у всего оружия игрока (включая снаряды, огонь и яд), но не врагов и холодного оружия. (Значение 0.35 приблизит урон ближе к значениям до Апдейта 79)",
		})
	end
end)

local setting_path = SavePath .. "DaReMu.json"
_G.DaReMu = _G.DaReMu or {}
DaReMu.setting = DaReMu.setting or 0.35
local function save_setting(setting)
	local file = io.open(setting_path, "w+")
	if file then
		DaReMu.setting = setting
		file:write(json.encode(setting or 0.35))
		file:close()
	end
end

local function load_setting()
	local file = io.open(setting_path, "r")
	if file then
		DaReMu.setting = json.decode(file:read("*all"))
		file:close()
	end
end

Hooks:Add("MenuManagerBuildCustomMenus", "MenuManagerBuildCustomMenus_DaReMu", function(menu_manager, nodes)
	load_setting()

	function MenuCallbackHandler:set_drm_value_callback(item)
		save_setting(math.round(tonumber(item:value()), 0.01))
	end

	local menu_id = "DaReMu_options"
	MenuHelper:NewMenu(menu_id)

	MenuHelper:AddSlider({
		id = "drm_value",
		title = "menu_DaReMu",
		desc = "drm_value_desc",
		callback = "set_drm_value_callback",
		value = DaReMu.setting,
		max = 1,
		min = 0,
		step = 0.01,
		show_value = true,
		menu_id = menu_id,
		priority = 1
	})

	nodes[menu_id] = MenuHelper:BuildMenu(menu_id)

	MenuHelper:AddMenuItem(nodes["blt_options"], menu_id, "menu_DaReMu")
end)