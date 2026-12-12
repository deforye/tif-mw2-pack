local function pack()
    TIF.Voice.RegisterPack("militia_voice", {
        folder = "vo/militia",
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

    TIF.RegisterFaction("brazilianmilitia", {
        name = "[MW2] Brazilian Militia",
        unit = "Militia",
        side = "militia",
        allyOfAllies = true,
        allies = {},
        models = {
            "models/humangrunt/mw2/brazilian_militia_pm.mdl",
        },
        voices = { "militia_voice" },
        weapons = {
            "weapon_tif_mw2_ak47",
            "weapon_tif_mw2_fal",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_g18", "weapon_tif_mw2_beretta" },
            },
            leader = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal", "weapon_tif_mw2_spas12" },
                secondary = { "weapon_tif_mw2_deagle" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_g18" },
            },
            assault = {
                primary = { "weapon_tif_mw2_p90", "weapon_tif_mw2_ump45", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_deagle", "weapon_tif_mw2_g18" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker" },
                secondary = { "weapon_tif_mw2_ump45" },
            },
            support = {
                primary = { "weapon_tif_mw2_rpd" },
                secondary = { "weapon_tif_mw2_mp5k" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_m21" },
                secondary = { "weapon_tif_mw2_ump45" },
            },
            rpg = {
                primary = { "weapon_tifmw_rpg7" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_g18" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Brazilian Militia Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Brazilian Militia Pack", pack })
end
