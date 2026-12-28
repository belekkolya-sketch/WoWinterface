local _, ns = ...

-- ========= Аура вокруг портрета игрока =========
-- Текстура пока временная: свечение из игровых файлов,
-- покрашенное в цвет класса. На этапе текстур заменим на собственную.
local playerGlow

local function CreatePlayerAura()
    local frame = PlayerFrame
    if not frame then
        print("|cff9d5cffWoWinterface|r |cffff0000портрет игрока не найден — фрейм PlayerFrame отсутствует|r")
        return
    end

    playerGlow = frame:CreateTexture(nil, "BACKGROUND")
    playerGlow:SetTexture("Interface\\Tooltips\\Nameplate-Glow")
    playerGlow:SetBlendMode("ADD")
    -- Растягиваем чуть шире рамки портрета, чтобы аура её охватывала
    playerGlow:SetPoint("TOPLEFT", frame, "TOPLEFT", -14, 14)
    playerGlow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 14, -14)
    -- Ровно здесь вся привязка: аура — ребёнок портрета,
    -- поэтому при перемещении интерфейса она едет вместе с ним
    playerGlow:SetVertexColor(ns.GetAuraColor(select(2, UnitClass("player"))))

    -- Плавное «дыхание» ауры
    playerGlow.phase = 0
    playerGlow:SetScript("OnUpdate", function(self, elapsed)
        self.phase = self.phase + elapsed
        self:SetAlpha(0.40 + 0.20 * math.sin(self.phase * 2))
    end)
end

-- ========= Метка прицеливания вокруг портрета цели =========
-- Универсальная: показывается, когда у тебя есть цель, независимо от её класса.
local targetMark

local function CreateTargetMark()
    local frame = TargetFrame
    if not frame then
        print("|cff9d5cffWoWinterface|r |cffff0000портрет цели не найден — фрейм TargetFrame отсутствует|r")
        return
    end

    targetMark = frame:CreateTexture(nil, "OVERLAY")
    targetMark:SetTexture("Interface\\Tooltips\\Nameplate-Glow")
    targetMark:SetBlendMode("ADD")
    targetMark:SetPoint("TOPLEFT", frame, "TOPLEFT", -16, 16)
    targetMark:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 16, -16)
    targetMark:SetVertexColor(1.0, 0.35, 0.25) -- цвет метки можно поменять позже

    targetMark.pulse = 0
    targetMark:SetScript("OnUpdate", function(self, elapsed)
        if not self:IsShown() then return end
        self.pulse = self.pulse + elapsed
        self:SetAlpha(0.45 + 0.30 * math.sin(self.pulse * 5))
    end)
    targetMark:Hide()
end

-- Показ/скрытие метки при смене цели
local function UpdateTargetMark()
    if not targetMark then return end
    if UnitExists("target") then
        targetMark:Show()
    else
        targetMark:Hide()
    end
end

-- ========= Запуск =========
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")      -- интерфейс готов — вешаем ауры
eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED") -- сменилась цель — обновляем метку
eventFrame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        CreatePlayerAura()
        CreateTargetMark()
        UpdateTargetMark()
    elseif event == "PLAYER_TARGET_CHANGED" then
        UpdateTargetMark()
    end
end)

