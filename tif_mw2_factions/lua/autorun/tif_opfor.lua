local function pack()
    TIF.Voice.RegisterPack("opfor_voice", {
        folder = "vo/opfor",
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

    TIF.RegisterFaction("opfor", {
        name = "[MW2] OpFor",
        unit = "OpFor",
        side = "opfor",
        allyOfAllies = false,
        allies = {},
        models = {
            "models/humangrunt/mw2/opfor_pm.mdl",
        },
        voices = { "opfor_voice" },
        weapons = {
            "weapon_tif_mw2_ak47",
            "weapon_tif_mw2_fal",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_deagle", "weapon_tif_mw2_usp" },
            },
            leader = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_deagle", "weapon_tif_mw2_usp", "weapon_tif_mw2_beretta" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_ak47", "weapon_tif_mw2_fal" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            assault = {
                primary = { "weapon_tif_mw2_ump45", "weapon_tif_mw2_p90" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker", "weapon_tif_mw2_spas12" },
                secondary = { "weapon_tif_mw2_g18", "weapon_tif_mw2_beretta", "weapon_tif_mw2_deagle" },
            },
            support = {
                primary = { "weapon_tif_mw2_rpd" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_m21" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_pp2000" },
            },
            rpg = {
                primary = { "weapon_tifmw_rpg7" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_pp2000" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 OpFor Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 OpFor Pack", pack })
end
