local function pack()
    TIF.Voice.RegisterPack("tf141_voice", {
        folder = "vo/tf141",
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

    local commonAllies = {
        player = true,
        rangers = true,
        usmc_woodland = true,
        usmc = true,
        tf141forest = true,
        tf141arctic = true,
        tf141favela = true,
    }

    local commonLoadouts = {
        default = {
            primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_fal", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_scar", "weapon_tif_mw2_tar21" },
            secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_g18", "weapon_tif_mw2_beretta" },
        },
        leader = {
            primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_scar" },
            secondary = { "weapon_tif_mw2_beretta", "weapon_tif_mw2_usp", "weapon_tif_mw2_g18" },
        },
        rifleman = {
            primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_scar", "weapon_tif_mw2_tar21", "weapon_tif_mw2_vector", "weapon_tif_mw2_p90" },
            secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_usp_sil", "weapon_tif_mw2_beretta" },
        },
        assault = {
            primary = { "weapon_tif_mw2_acr", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_tar21", "weapon_tif_mw2_ump45" },
            secondary = { "weapon_tif_mw2_usp", "weapon_tif_mw2_g18" },
        },
        breacher = {
            primary = { "weapon_tif_mw2_m1014", "weapon_tif_mw2_spas12" },
            secondary = { "weapon_tif_mw2_vector", "weapon_tif_mw2_g18" },
        },
        support = {
            primary = { "weapon_tif_mw2_l86", "weapon_tif_mw2_m240", "weapon_tif_mw2_aughbar" },
            secondary = { "weapon_tif_mw2_usp_sil", "weapon_tif_mw2_usp" },
        },
        marksman = {
            primary = { "weapon_tif_mw2_m21", "weapon_tif_mw2_m21_sil", "weapon_tif_mw2_barrett" },
            secondary = { "weapon_tif_mw2_pp2000", "weapon_tif_mw2_g18", "weapon_tif_mw2_ump45", "weapon_tif_mw2_usp_sil" },
        },
        rpg = {
            primary = { "weapon_tifmw_at4" },
            secondary = { "weapon_tif_mw2_usp_sil", "weapon_tif_mw2_usp" },
        },
    }

    local defaultWeapons = {
        "weapon_tif_mw2_acr",
        "weapon_tif_mw2_fal",
        "weapon_tif_mw2_m4a1",
        "weapon_tif_mw2_scar",
        "weapon_tif_mw2_tar21",
    }

    TIF.RegisterFaction("tf141forest", {
        name = "[MW2] Task Force 141 (Forest)",
        unit = "TF141",
        side = "ally",
        allyOfAllies = true,
        allies = commonAllies,
        models = { "models/humangrunt/mw2/tf141_forest_pm.mdl" },
        voices = { "tf141_voice" },
        weapons = defaultWeapons,
        loadouts = commonLoadouts,
    })

    TIF.RegisterFaction("tf141arctic", {
        name = "[MW2] Task Force 141 (Arctic)",
        unit = "TF141",
        side = "ally",
        allyOfAllies = true,
        allies = commonAllies,
        models = { "models/humangrunt/mw2/tf141_arctic_pm.mdl" },
        voices = { "tf141_voice" },
        weapons = defaultWeapons,
        loadouts = commonLoadouts,
    })

    TIF.RegisterFaction("tf141favela", {
        name = "[MW2] Task Force 141 (Favela)",
        unit = "TF141",
        side = "ally",
        allyOfAllies = true,
        allies = commonAllies,
        models = { "models/humangrunt/mw2/tf141_brazil_pm.mdl" },
        voices = { "tf141_voice" },
        weapons = defaultWeapons,
        loadouts = commonLoadouts,
    })
	
    TIF.Voice.RegisterPack("rangers_voice", {
        folder = "vo/rangers",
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

    TIF.RegisterFaction("mw2_rangers", {
        name = "[MW2] Army Rangers",
        unit = "MW2 Ranger",
        side = "ally",
        allyOfAllies = true,
        allies = commonAllies,
        models = { "models/humangrunt/mw2/ranger_pm.mdl" },
        voices = { "rangers_voice" },
        weapons = {
            "weapon_tif_mw2_m16a4",
            "weapon_tif_mw2_m4a1",
        },
        loadouts = {
            default = {
                primary = { "weapon_tif_mw2_m16a4", "weapon_tif_mw2_m4a1" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            leader = {
                primary = { "weapon_tif_mw2_scar", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_acr" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            rifleman = {
                primary = { "weapon_tif_mw2_m16a4", "weapon_tif_mw2_m4a1" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            assault = {
                primary = { "weapon_tif_mw2_scar", "weapon_tif_mw2_m4a1", "weapon_tif_mw2_ump45" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            breacher = {
                primary = { "weapon_tif_mw2_striker", "weapon_tif_mw2_m1014", "weapon_tif_mw2_spas12" },
                secondary = { "weapon_tif_mw2_m4a1", "weapon_tif_mw2_mp5k" },
            },
            support = {
                primary = { "weapon_tif_mw2_m240" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            marksman = {
                primary = { "weapon_tif_mw2_m21" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
            rpg = {
                primary = { "weapon_tifmw_at4" },
                secondary = { "weapon_tif_mw2_beretta" },
            },
        },
    })
end

if TIF and TIF.RegisterContent then
    TIF.RegisterContent("MW2 Task Force 141 Pack", pack)
else
    TIF_CONTENT = TIF_CONTENT or {}
    table.insert(TIF_CONTENT, { "MW2 Task Force 141 Pack", pack })
end


