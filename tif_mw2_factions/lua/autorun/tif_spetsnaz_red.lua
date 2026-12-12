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

    TIF.RegisterFaction("spetsnaz", {
        name = "[MW2] Russian Spetsnaz",
        unit = "Spetsnaz",
        side = "enemy",
        allyOfAllies = true,
        allies = {
            spetsnaz_arctic = true,
            innercircle = true,
        },
        models = {
            "models/humangrunt/mw2/spetsnaz_pm.mdl",
        },
        voices = { "spetsnaz_voice" },
        weapons = {
            "weapon_tif_mw2_ak47",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_ak47" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            leader = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_ak47_sil", "weapon_tif_mw2_tar21" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_pp2000" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_f2000", "weapon_tif_mw2_tar21" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            assault = {
                primary = { "weapon_tif_mw2_p90", "weapon_tif_mw2_mp5k", "weapon_tif_mw2_mp5k_sil", "weapon_tif_mw2_ump45" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_g18", "weapon_tif_mw2_pp2000" },
            },
            support = {
                primary = { "weapon_tif_mw2_rpd" },
                secondary = { "weapon_tif_mw2_pp2000", "weapon_tif_mw2_usp" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_wa2000", "weapon_tif_mw2_wa2000_sil", "weapon_tif_mw2_barrett" },
                secondary = { "weapon_tif_mw2_pp2000", "weapon_tif_mw2_usp" },
            },
            rpg = {
                primary = { "weapon_tifmw_rpg7" },
                secondary = { "weapon_tif_mw2_pp2000", "weapon_tif_mw2_usp" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Russian Spetsnaz Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Russian Spetsnaz Pack", pack })
end
