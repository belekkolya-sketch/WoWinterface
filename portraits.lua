local _, ns = ...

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
        local tex = ns.GetAuraTexture(class)

        -- Аура вокруг портрета игрока.
        -- ВАЖНО: PlayerPortrait — это Texture, а не Frame,
        -- поэтому CreateTexture вызываем у рамки PlayerFrame,
        -- а привязываем к портрету
        if PlayerFrame and PlayerPortrait then
            aura = PlayerFrame:CreateTexture(nil, "OVERLAY")
            aura:SetTexture(tex)
            aura:SetBlendMode("ADD")
            aura:SetPoint("TOPLEFT", PlayerPortrait, "TOPLEFT", -14, 14)
            aura:SetPoint("BOTTOMRIGHT", PlayerPortrait, "BOTTOMRIGHT", 14, -14)
        end

        -- Рамка-метка вокруг портрета цели — то же самое
        if TargetFrame and TargetFramePortrait then
            mark = TargetFrame:CreateTexture(nil, "OVERLAY")
            mark:SetTexture(ns.TEX .. "target_ring")
            mark:SetBlendMode("ADD")
            mark:SetPoint("TOPLEFT", TargetFramePortrait, "TOPLEFT", -10, 10)
            mark:SetPoint("BOTTOMRIGHT", TargetFramePortrait, "BOTTOMRIGHT", 10, -10)
            mark:Hide()
        end

        UpdateMark()
    elseif event == "PLAYER_TARGET_CHANGED" then
        UpdateMark()
    end
end)



