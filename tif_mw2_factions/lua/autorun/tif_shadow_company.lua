local function pack()
    TIF.Voice.RegisterPack("shadow_company", {
        folder = "vo/shadow_company",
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

    TIF.RegisterFaction("shadowco", {
        name = "[MW2] Shadow Company",
        unit = "Shadow PMC",
        side = "shadow",
        allyOfAllies = false,
        allies = {},
        models = {
            "models/humangrunt/mw2/shadow_company_pm.mdl",
        },
        voices = { "shadow_company" },
        weapons = {
            "weapon_tif_mw2_acr",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_acr" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            leader = {
                primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_scar" },
                secondary = { "weapon_tif_mw2_deagle" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_ump45" },
                secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_beretta" },
            },
            assault = {
                primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_scar", "weapon_tif_mw2_ump45", "weapon_tif_mw2_mp5k" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_spas12", "weapon_tif_mw2_m1014" },
                secondary = { "weapon_tif_mw2_usp" },
            },
            support = {
                primary = { "weapon_tif_mw2_m240", "weapon_tif_mw2_aughbar" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_m200", "weapon_tif_mw2_barrett" },
                secondary = { "weapon_tif_mw2_g18" },
            },
            rpg = {
                primary = { "weapon_tifmw_at4" },
                secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Shadow Company Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Shadow Company Pack", pack })
end
