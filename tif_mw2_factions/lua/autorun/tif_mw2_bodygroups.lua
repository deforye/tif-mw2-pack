local function getWeaponGearIndex(npc, map)
    local wep = IsValid(npc) and npc.GetActiveWeapon and npc:GetActiveWeapon()
    local cls = IsValid(wep) and string.lower(wep:GetClass() or "") or ""
    if string.find(cls, "m240") or string.find(cls, "rpd") or string.find(cls, "aughbar") or string.find(cls, "l86") then
        return map.lmg or 0
    elseif string.find(cls, "spas12") or string.find(cls, "m1014") or string.find(cls, "striker") then
        return map.shotgun or 0
    elseif string.find(cls, "mp5k") or string.find(cls, "ump45") or string.find(cls, "p90") or string.find(cls, "vector") or string.find(cls, "pp2000") then
        return map.smg or 0
    end
    return map.assault or 0
end

local MODEL_RULES = {
    ["models/humangrunt/mw2/shadow_company_pm.mdl"] = function(npc)
        npc:SetBodygroup(1, 0)
        local hasNVG = (math.random(1, 100) <= 20)
        npc:SetBodygroup(2, hasNVG and 0 or 1)
        npc:SetBodygroup(3, (math.random(1, 100) <= 45) and 0 or 1)
        if hasNVG then
            npc:SetBodygroup(4, 2)
        else
            local roll = math.random(1, 100)
            npc:SetBodygroup(4, roll <= 35 and 0 or (roll <= 65 and 1 or 2))
        end
        npc:SetBodygroup(5, getWeaponGearIndex(npc, { assault = 0, lmg = 1, shotgun = 2, smg = 3 }))
    end,


    ["models/humangrunt/mw2/opfor_pm.mdl"] = function(npc)
        local head = math.random(0, 3)
        npc:SetBodygroup(0, head)
        local isOpenFace = (head == 3)
        local hasBeret = isOpenFace and (math.random(1, 100) <= 35)
        npc:SetBodygroup(1, hasBeret and 1 or 0)
        local hasShades = isOpenFace and (not hasBeret) and (math.random(1, 100) <= 40)
        npc:SetBodygroup(2, hasShades and 1 or 0)
        npc:SetBodygroup(3, (not hasBeret and math.random(1, 100) <= 50) and 0 or 1)
        npc:SetBodygroup(4, math.random(0, 2))
        npc:SetBodygroup(5, math.random(0, 1))
        npc:SetBodygroup(6, math.random(0, 1))
    end,

    ["models/humangrunt/mw2/brazilian_militia_pm.mdl"] = function(npc)
        local head = math.random(0, 1)
        npc:SetBodygroup(0, head)
        if head == 1 then

            npc:SetBodygroup(1, 3)
            npc:SetBodygroup(2, 1)
            npc:SetBodygroup(3, 0)
        else

            local hwRoll = math.random(1, 100)
            local hw = hwRoll <= 15 and 0 or (hwRoll <= 55 and 1 or 2)
            npc:SetBodygroup(1, hw)
            npc:SetBodygroup(2, (hw ~= 0 and math.random(1, 100) <= 40) and 0 or 1)
            npc:SetBodygroup(3, (hw ~= 0 and math.random(1, 100) <= 45) and 1 or 0)
        end
        npc:SetBodygroup(4, math.random(0, 2))
        npc:SetBodygroup(5, math.random(0, 12))
        npc:SetBodygroup(6, math.random(0, 4))
    end,

    ["models/humangrunt/mw2/ranger_pm.mdl"] = function(npc)
        npc:SetBodygroup(0, math.random(0, 3))
        local hw = math.random(0, 4)
        npc:SetBodygroup(1, hw)
        local helmetHasGoggles = (hw == 0 or hw == 1 or hw == 3)
        if helmetHasGoggles then
            local r = math.random(1, 100)
            npc:SetBodygroup(2, r <= 25 and 0 or (r <= 50 and 1 or 3))
        else
            npc:SetBodygroup(2, math.random(0, 3))
        end
        npc:SetBodygroup(3, getWeaponGearIndex(npc, { assault = 0, lmg = 1, shotgun = 2, smg = 3 }))
    end,

    ["models/humangrunt/mw2/tf141_forest_pm.mdl"] = function(npc)
        npc:SetBodygroup(0, math.random(0, 3))
        local hg = math.random(0, 3)
        npc:SetBodygroup(1, hg)
        local helmetWithGoggles = (hg == 0 or hg == 1 or hg == 3)
        npc:SetBodygroup(2, (math.random(1, 100) <= (helmetWithGoggles and 15 or 45)) and 1 or 0)
        npc:SetBodygroup(3, math.random(0, 2))
        npc:SetBodygroup(4, math.random(0, 4))
        npc:SetBodygroup(5, math.random(0, 1))
        npc:SetBodygroup(6, math.random(0, 3))
        npc:SetBodygroup(7, math.random(0, 4))
        npc:SetBodygroup(8, math.random(0, 1))
    end,

    ["models/humangrunt/mw2/tf141_arctic_pm.mdl"] = function(npc)
        npc:SetBodygroup(0, math.random(0, 3))
        local hg = math.random(0, 3)
        npc:SetBodygroup(1, hg)
        local helmetWithGoggles = (hg == 0 or hg == 1 or hg == 3)
        npc:SetBodygroup(2, (math.random(1, 100) <= (helmetWithGoggles and 15 or 45)) and 1 or 0)
        npc:SetBodygroup(3, math.random(0, 2))
        npc:SetBodygroup(4, math.random(0, 4))
        npc:SetBodygroup(5, math.random(0, 3))
        npc:SetBodygroup(6, math.random(0, 4))
        npc:SetBodygroup(7, math.random(0, 1))
    end,

    ["models/humangrunt/mw2/tf141_brazil_pm.mdl"] = function(dummy, npc)
        local head = math.random(0, 3)
        dummy:SetBodygroup(0, head)
        local isBlack = (head == 1)

        local hg = math.random(0, 3)
        dummy:SetBodygroup(1, hg)
        local helmetWithGoggles = (hg == 0 or hg == 1 or hg == 3)
        dummy:SetBodygroup(2, (math.random(1, 100) <= (helmetWithGoggles and 20 or 50)) and 1 or 0)
        dummy:SetBodygroup(3, math.random(0, 1))

        dummy:SetBodygroup(4, isBlack and 2 or math.random(0, 1))
        dummy:SetBodygroup(5, math.random(0, 1))
        dummy:SetBodygroup(6, math.random(0, 1))

        return isBlack and 1 or 0
    end,

    ["models/humangrunt/mw2/spetsnaz_pm.mdl"] = function(npc)
        local head = math.random(0, 4)
        npc:SetBodygroup(0, head)
        if head == 4 then
            npc:SetBodygroup(1, math.random(1, 2))
        else
            npc:SetBodygroup(1, math.random(0, 2))
        end
        npc:SetBodygroup(2, getWeaponGearIndex(npc, { assault = 0, lmg = 1, shotgun = 2, smg = 3 }))
        npc:SetBodygroup(3, math.random(0, 1))
        npc:SetBodygroup(4, math.random(0, 1))
    end,


    ["models/humangrunt/mw2/spetsnaz_arctic_pm.mdl"] = function(npc)
        local head = math.random(0, 3)
        npc:SetBodygroup(0, head)

        if head == 0 then
            npc:SetBodygroup(1, (math.random(1, 100) <= 50) and 0 or 2)
        elseif head == 3 then
            npc:SetBodygroup(1, (math.random(1, 100) <= 50) and 1 or 2)
        else
            npc:SetBodygroup(1, 2)
        end
        npc:SetBodygroup(2, getWeaponGearIndex(npc, { assault = 0, lmg = 1, shotgun = 2, smg = 3 }))
        npc:SetBodygroup(3, math.random(0, 1))
        npc:SetBodygroup(4, math.random(0, 1))
    end,

    ["models/humangrunt/mw2/innercircle_pm.mdl"] = function(npc)
        npc:SetBodygroup(0, math.random(0, 3))
        local hgRoll = math.random(1, 100)
        npc:SetBodygroup(1, hgRoll <= 20 and 0 or (hgRoll <= 60 and 1 or 2))
        npc:SetBodygroup(2, getWeaponGearIndex(npc, { assault = 0, lmg = 1, shotgun = 2, smg = 3 }))
        npc:SetBodygroup(3, math.random(0, 1))
        npc:SetBodygroup(4, math.random(0, 1))
    end,

}

if SERVER then
    local BG_COUNT_CACHE = {}

    local function buildSmartBGString(mdlPath, npc)
        local rule = MODEL_RULES[mdlPath]
        if not rule then return nil end

        local numBG = BG_COUNT_CACHE[mdlPath]
        if not numBG then
            local temp = ents.Create("prop_dynamic")
            if IsValid(temp) then
                temp:SetModel(mdlPath)
                temp:Spawn()
                numBG = temp:GetNumBodyGroups() or 1
                BG_COUNT_CACHE[mdlPath] = numBG
                temp:Remove()
            else
                numBG = 10
            end
        end

        local bgValues = {}
        local dummy = {
            SetBodygroup = function(_, id, val)
                bgValues[id] = val
            end
        }

        local forcedSkin = rule(dummy, npc)

        local parts = {}
        for i = 0, numBG - 1 do
            parts[#parts + 1] = tostring(bgValues[i] or 0)
        end

        return table.concat(parts, " "), forcedSkin
    end

    local function applySoldierSmartBG(ent)
        if not IsValid(ent) or not ent.TIFSoldier then return end
        if not ent.GetTIFVisual or not ent.SetTIFBodygroups then return end

        local vis = string.lower(ent:GetTIFVisual() or "")
        if not MODEL_RULES[vis] then return end

        if not ent._mw2CachedBG then
            ent._mw2CachedBG, ent._mw2CachedSkin = buildSmartBGString(vis, ent)
        end

        if ent._mw2CachedBG then
            ent:SetTIFBodygroups(ent._mw2CachedBG)
            if ent._mw2CachedSkin ~= nil and ent.SetTIFSkin then
                ent:SetTIFSkin(ent._mw2CachedSkin)
            end
        end
    end

    hook.Add("OnEntityCreated", "TIF_MW2_ServerSmartBodygroups", function(ent)
        timer.Simple(0, function() applySoldierSmartBG(ent) end)
        timer.Simple(0.15, function() applySoldierSmartBG(ent) end)
    end)
end



















