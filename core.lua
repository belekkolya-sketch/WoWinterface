local _, ns = ...
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
    print("|cff9d5cffWoWinterface|r загружен (версия 0.5)")
end)


