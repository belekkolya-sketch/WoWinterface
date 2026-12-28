local _, ns = ...

-- ========= Свечение под кнопками панелей =========
local buttons = {}
local glows   = {}

local function AddButton(button)
    if not button or glows[button] then return end

    local glow = button:CreateTexture(nil, "BACKGROUND")
    glow:SetTexture("Interface\\Buttons\\WHITE8X8")
    glow:SetBlendMode("ADD")
    glow:SetPoint("TOPLEFT", button, "TOPLEFT", -6, 6)
    glow:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 6, -6)
    glow:SetVertexColor(ns.GetAuraColor(select(2, UnitClass("player"))))
    glow:SetAlpha(0)
    glow:Show()

    glows[button] = glow
    table.insert(buttons, button)
end

local function CreateAllButtonGlows()
    for i = 1, 120 do
        AddButton(_G["ActionButton" .. i])
    end
    for i = 1, 10 do
        AddButton(_G["ShapeshiftButton" .. i])
    end
    for i = 1, 10 do
        AddButton(_G["PetActionButton" .. i])
    end
    print("|cff9d5cffWoWinterface|r подсвечено кнопок: " .. #buttons)
end

local updater = CreateFrame("Frame")
updater:SetScript("OnUpdate", function(self, elapsed)
    for i = 1, #buttons do
        local button = buttons[i]
        local glow = glows[button]
        if glow and glow:IsShown() then
            local target = 0
            if button:IsVisible() and button:IsMouseOver() then
                target = 1
            end
            local alpha = glow:GetAlpha()
            alpha = alpha + (target - alpha) * math.min(elapsed * 8, 1)
            glow:SetAlpha(alpha)
        end
    end
end)

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        CreateAllButtonGlows()
    end
end)

