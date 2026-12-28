local _, ns = ...

-- ========= Свечение под кнопками панелей =========
-- Глоу создаётся как «ребёнок» каждой кнопки, поэтому едет вместе с панелью.
-- Список кнопок: в 3.3.5 все панели действий — это ActionButton1..120
-- (основная, четыре мультибара, бонусная), плюс формы и кнопки питомца.

local buttons = {}   -- список кнопок
local glows   = {}   -- кнопка -> её текстура свечения

local function AddButton(button)
    if not button or glows[button] then return end

    local glow = button:CreateTexture(nil, "BACKGROUND")
    glow:SetTexture("Interface\\Tooltips\\Nameplate-Glow")
    glow:SetBlendMode("ADD")
    glow:SetPoint("TOPLEFT",  button, "TOPLEFT",  -6,  6)
    glow:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT",  6, -6)
    glow:SetVertexColor(ns.GetAuraColor(select(2, UnitClass("player"))))
    glow:SetAlpha(0)
    glow:Show()

    glows[button] = glow
    table.insert(buttons, button)
end

local function CreateAllButtonGlows()
    -- 120 стандартных кнопок действий
    for i = 1, 120 do
        AddButton(_G["ActionButton" .. i])
    end
    -- Кнопки форм (друид, воин, паладин и т.д.)
    for i = 1, 10 do
        AddButton(_G["ShapeshiftButton" .. i])
    end
    -- Кнопки питомца (охотник, чернокнижник, лkturтемелдер — никто не видел)
    for i = 1, 10 do
        AddButton(_G["PetActionButton" .. i])
    end
    print("|cff9d5cffWoWinterface|r подсвечено кнопок: " .. #buttons)
end

-- ========= Плавное разгорание/затухание =========
-- Один общий OnUpdate просматривает все кнопки: наведён курсор —
-- цель яркости 1, нет — 0. Альфа плавно движется к цели.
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

-- ========= Запуск =========
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        CreateAllButtonGlows()
    end
end)

