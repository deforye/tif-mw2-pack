local function pack()
    TIF.Voice.RegisterPack("innercircle_voice", {
        folder = "vo/innercircle",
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

    TIF.RegisterFaction("innercircle", {
        name = "[MW2] Inner Circle",
        unit = "Inner Circle",
        side = "enemy",
        allyOfAllies = true,
        allies = {
            russians = true,
            spetsnaz = true,
            arcticspetsnaz = true,
        },
        models = {
            "models/humangrunt/mw2/innercircle_pm.mdl",
        },
        voices = { "innercircle_voice" },
        weapons = {
            "weapon_tif_mw2_ak47",
            "weapon_tif_mw2_acr",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_acr" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp", "weapon_tif_mw2_usp_sil" },
            },
            leader = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_ak47_sil", "weapon_tif_mw2_acr", "weapon_tif_mw2_tar21" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_usp_sil" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_tar21" },
                secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_g18" },
            },
            assault = {
                primary = { "weapon_tif_mw2_p90", "weapon_tif_mw2_p90_sil", "weapon_tif_mw2_vector", "weapon_tif_mw2_ump45" },
                secondary = { "weapon_tif_mw2_g18", "weapon_tif_mw2_deagle", "weapon_tif_mw2_pp2000" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker", "weapon_tif_mw2_spas12", "weapon_tif_mw2_m1014" },
                secondary = { "weapon_tif_mw2_pp2000", "weapon_tif_mw2_deagle", "weapon_tif_mw2_g18" },
            },
            support = {
                primary = { "weapon_tif_mw2_aughbar", "weapon_tif_mw2_m240", "weapon_tif_mw2_rpd" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_pp2000", "weapon_tif_mw2_g18" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_wa2000", "weapon_tif_mw2_wa2000_sil", "weapon_tif_mw2_m21_sil", "weapon_tif_mw2_barrett" },
                secondary = { "weapon_tif_mw2_usp_sil", "weapon_tif_mw2_p90_sil", "weapon_tif_mw2_g18" },
            },
            rpg = {
                primary = { "weapon_tifmw_at4", "weapon_tifmw_rpg7" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_pp2000", "weapon_tif_mw2_g18" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Inner Circle Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Inner Circle Pack", pack })
end
