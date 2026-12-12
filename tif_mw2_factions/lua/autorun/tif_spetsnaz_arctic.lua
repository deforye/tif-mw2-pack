local function pack()
    TIF.Voice.RegisterPack("spetsnaz_voice", {
        folder = "vo/spetsnaz",
        events = {
            contact = { "contact" },
            contact_rpg = { "contact_rpg" },
            cover_me = { "cover_me" },
            friendly_fire = { "friendly_fire" },
            affirmative = { "affirmative" },
            moving = { "moving" },
            reloading = { "reload" },
            grenade_out = { "grenade_out" },
            grenade_incoming = { "grenade_incoming" },
            man_down = { "man_down" },
            suppressing = { "suppressing" },
            kill = { "kill" },
            pain = { "pain" },
            death = { "death" },
        },
    })

    TIF.RegisterFaction("arcticspetsnaz", {
        name = "[MW2] Arctic Spetsnaz",
        unit = "Arctic Spetsnaz",
        side = "enemy",
        allyOfAllies = true,
        allies = {
            spetsnaz = true,
            russians = true,
            innercircle = true,
        },
        models = {
            "models/humangrunt/mw2/spetsnaz_arctic_pm.mdl",
        },
        voices = { "spetsnaz_voice" },
        weapons = {
            "weapon_tif_mw2_ak47",
            "weapon_tif_mw2_ak47_sil",
            "weapon_tif_mw2_tar21",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_ak47_sil", "weapon_tif_mw2_tar21" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            leader = {
                primary = { "weapon_tif_mw2_ak47_sil", "weapon_tif_mw2_ak47", "weapon_tif_mw2_tar21", "weapon_tif_mw2_tar21_sil" },
                secondary = { "weapon_tif_mw2_deagle" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_tar21", "weapon_tif_mw2_aughbar" },
                secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_g18" },
            },
            assault = {
                primary = { "weapon_tif_mw2_ump45", "weapon_tif_mw2_mp5k", "weapon_tif_mw2_mp5k_sil", "weapon_tif_mw2_p90", "weapon_tif_mw2_p90_sil" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp", "weapon_tif_mw2_g18" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker", "weapon_tif_mw2_spas12" },
                secondary = { "weapon_tif_mw2_tar21", "weapon_tif_mw2_ak47" },
            },
            support = {
                primary = { "weapon_tif_mw2_aughbar", "weapon_tif_mw2_rpd" },
                secondary = { "weapon_tif_mw2_ak47" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_m21", "weapon_tif_mw2_m21_sil" },
                secondary = { "weapon_tif_mw2_g18", "weapon_tif_mw2_ump45", "weapon_tif_mw2_pp2000" },
            },
            rpg = {
                primary = { "weapon_tifmw_rpg7" },
                secondary = { "weapon_tif_mw2_g18", "weapon_tif_mw2_ump45", "weapon_tif_mw2_pp2000" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Arctic Spetsnaz Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Arctic Spetsnaz Pack", pack })
end
