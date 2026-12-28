local _, ns = ...

local class = select(2, UnitClass("player"))
local glowTexture = ns.GetAuraTexture(class)

-- Вешаем свечение на кнопку: яркость плавно нарастает при наведении
local function CreateGlow(button)
    if button._wowifaceGlow then return end

    local glow = button:CreateTexture(nil, "OVERLAY")
    glow:SetTexture(glowTexture)
    glow:SetBlendMode("ADD")
    glow:SetPoint("TOPLEFT", button, "TOPLEFT", -6, 6)
    glow:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 6, -6)
    glow:SetAlpha(0)

    button._wowifaceGlow = glow
    button._glowTarget = 0

    button:HookScript("OnEnter", function(b) b._glowTarget = 1 end)
    button:HookScript("OnLeave", function(b) b._glowTarget = 0 end)
    button:HookScript("OnUpdate", function(b, elapsed)
        local g = b._wowifaceGlow
        if not g then return end
        local cur = g:GetAlpha()
        local target = b._glowTarget
        local step = elapsed * 4 -- скорость разгорания/затухания
        if cur < target then
            g:SetAlpha(math.min(cur + step, target))
        elseif cur > target then
            g:SetAlpha(math.max(cur - step, target))
        end
    end)
end

-- Основная панель действий
for i = 1, 120 do
    local btn = _G["ActionButton" .. i]
    if btn then CreateGlow(btn) end
end

-- Бонусная панель (например, дляvehicles и особых форм)
for i = 1, 12 do
    local btn = _G["BonusActionButton" .. i]
    if btn then CreateGlow(btn) end
end

