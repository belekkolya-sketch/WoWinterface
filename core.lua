local _, ns = ...
ns.addonName = "WoWinterface"
ns.version = "0.1"

-- Общая точка входа: сюда события игры будут стучаться,
-- а отдельные модули смогут слушать свои события через ns.coreEvents
ns.coreEvents = CreateFrame("Frame")

local function OnEvent(self, event)
    if event == "PLAYER_LOGIN" then
        print("|cff9d5cffWoWinterface|r |cff00ff00загружен|r (версия " .. ns.version .. ")")
    end
end

ns.coreEvents:SetScript("OnEvent", OnEvent)
ns.coreEvents:RegisterEvent("PLAYER_LOGIN")

