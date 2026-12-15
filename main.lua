local addonName, ns = ...
local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(self, event, unit)
    if event == "ADDON_LOADED" then
        if unit ~= addonName then return end
        if AlertAFK == nil then AlertAFK = true end
        if AlertLogout == nil then AlertLogout = true end
        if AlertReturn == nil then AlertReturn = false end
        if type(WhisperTarget) ~= "string" then WhisperTarget = nil
        else
            WhisperTarget = WhisperTarget:match("^%s*(.-)%s*$")
            if WhisperTarget == "" then WhisperTarget = nil end
        end
        self:UnregisterEvent("ADDON_LOADED")
        self:RegisterEvent("PLAYER_FLAGS_CHANGED")
        self:RegisterEvent("PLAYER_ENTERING_WORLD")
        ns.Print("Loaded! /afkflash for commands.")
        return
    end
    ns.OnFlagChange(self, event, unit)
end)
