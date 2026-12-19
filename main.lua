local addonName, ns = ...
local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(self, event, arg1, arg2)
    if event == "ADDON_LOADED" then
        if arg1 ~= addonName then return end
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
        if Enum and Enum.AddOnRestrictionType and Enum.AddOnRestrictionType.Chat
            and Enum.AddOnRestrictionState and Enum.AddOnRestrictionState.Inactive then
            self:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
        end
        ns.Print("Loaded! /afkflash for commands.")
        return
    end
    -- AFK can be unreadable while chat is restricted. Refresh only AFTER this
    -- restriction has ended; there may be no further player flag event.
    if event == "ADDON_RESTRICTION_STATE_CHANGED"
        and (arg1 ~= Enum.AddOnRestrictionType.Chat or arg2 ~= Enum.AddOnRestrictionState.Inactive) then
        return
    end
    ns.OnFlagChange(self, event, arg1)
end)
