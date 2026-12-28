local _, ns = ...

-- Путь к текстурам и таблица «класс -> аура»
ns.TEX = "Interface\\AddOns\\WoWinterface\\media\\textures\\"
ns.AURAS = {
    WARRIOR     = "aura_warrior",
    PALADIN     = "aura_paladin",
    HUNTER      = "aura_hunter",
    ROGUE       = "aura_rogue",
    PRIEST      = "aura_priest",
    DEATHKNIGHT = "aura_deathknight",
    MAGE        = "aura_mage",
    WARLOCK     = "aura_warlock",
    DRUID       = "aura_druid",
    SHAMAN      = "aura_shaman",
    MONK        = "aura_monk",  -- на будущее
}

function ns.GetAuraTexture(classFile)
    local name = classFile and ns.AURAS[classFile]
    return ns.TEX .. (name or "aura_generic")
end



