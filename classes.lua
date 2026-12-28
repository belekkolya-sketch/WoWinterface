local _, ns = ...

-- Путь к текстурам
ns.TEX = "Interface\\AddOns\\WoWinterface\\media\\textures\\"

-- Свечение кнопок: класс -> имя файла
ns.AURAS = {
    WARRIOR     = "glow_warrior",
    PALADIN     = "glow_paladin",
    HUNTER      = "glow_hunter",
    ROGUE       = "glow_rogue",
    PRIEST      = "glow_priest",
    DEATHKNIGHT = "glow_deathknight",
    MAGE        = "glow_mage",
    WARLOCK     = "glow_warlock",
    DRUID       = "glow_druid",
    SHAMAN      = "glow_shaman",
    MONK        = "glow_monk",
}

-- Кольца портретов: класс -> имя файла
ns.RINGS = {
    WARRIOR     = "ring_warrior",
    PALADIN     = "ring_paladin",
    HUNTER      = "ring_hunter",
    ROGUE       = "ring_rogue",
    PRIEST      = "ring_priest",
    DEATHKNIGHT = "ring_deathknight",
    MAGE        = "ring_mage",
    WARLOCK     = "ring_warlock",
    DRUID       = "ring_druid",
    SHAMAN      = "ring_shaman",
    MONK        = "ring_monk",
}

-- Свечение для класса (если класс не определён — генерик-затычка)
function ns.GetAuraTexture(classFile)
    local name = classFile and ns.AURAS[classFile]
    return ns.TEX .. (name or "glow_generic") .. ".tga"
end

-- Кольцо для класса (если кольца нет — вернёт nil)
function ns.GetRingTexture(classFile)
    local name = classFile and ns.RINGS[classFile]
    if not name then return nil end
    return ns.TEX .. name .. ".tga"
end




