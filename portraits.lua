local _, ns = ...

-- Отдельная рамка поверх всего интерфейса: непрозрачное кольцо
-- накрывает старый ободок, а в центре и в окошке уровня оно прозрачное
local overlay = CreateFrame("Frame", nil, UIParent)
overlay:SetFrameStrata("TOOLTIP")

local aura, mark

local function UpdateMark()
    if not mark then return end
    if UnitExists("target") then
        mark:Show()
    else
        mark:Hide()
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
eventFrame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        local class = select(2, UnitClass("player"))
        local ringFile = ns.GetRingTexture(class)

        -- Кольцо вокруг портрета игрока
        if ringFile and PlayerFrame and PlayerPortrait then
            aura = overlay:CreateTexture(nil, "OVERLAY")
            aura:SetTexture(ringFile)
            aura:SetBlendMode("BLEND")
            -- Зеркалим горизонталь: вырез под окошко уровня переезжает влево
            aura:SetTexCoord(1, 0, 0, 1)
            aura:SetPoint("TOPLEFT", PlayerPortrait, "TOPLEFT", -16, 16)
            aura:SetPoint("BOTTOMRIGHT", PlayerPortrait, "BOTTOMRIGHT", 16, -16)
        end

        -- Красная боевая метка вокруг портрета цели
        if TargetFrame and TargetFramePortrait then
            mark = overlay:CreateTexture(nil, "OVERLAY")
            mark:SetTexture(ns.TEX .. "ring_target.tga")
            mark:SetBlendMode("BLEND")
            mark:SetPoint("TOPLEFT", TargetFramePortrait, "TOPLEFT", -16, 16)
            mark:SetPoint("BOTTOMRIGHT", TargetFramePortrait, "BOTTOMRIGHT", 16, -16)
            mark:Hide()
        end

        UpdateMark()
    elseif event == "PLAYER_TARGET_CHANGED" then
        UpdateMark()
    end
end)




