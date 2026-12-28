local _, ns = ...

local mark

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
        -- Аура вокруг портрета игрока
        if PlayerFrame and PlayerPortrait then
            local aura = PlayerFrame:CreateTexture(nil, "BACKGROUND")
            aura:SetTexture("Interface\\Buttons\\WHITE8X8")
            aura:SetBlendMode("ADD")
            local r, g, b = ns.GetAuraColor(select(2, UnitClass("player")))
            aura:SetVertexColor(r, g, b)
            aura:SetAlpha(0.5)
            aura:SetPoint("TOPLEFT", PlayerPortrait, "TOPLEFT", -5, 5)
            aura:SetPoint("BOTTOMRIGHT", PlayerPortrait, "BOTTOMRIGHT", 5, -5)
        end

        -- Красная метка у цели
        if TargetFrame then
            mark = TargetFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
            mark:SetText("!")
            mark:SetTextColor(1, 0.25, 0.25)
            local anchor = TargetFramePortrait or TargetFrame
            mark:SetPoint("BOTTOMLEFT", anchor, "TOPLEFT", 2, 2)
            mark:Hide()
        end

        UpdateMark()
    elseif event == "PLAYER_TARGET_CHANGED" then
        UpdateMark()
    end
end)

