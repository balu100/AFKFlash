local _, ns = ...
if AlertAFK == nil then AlertAFK = true end
if AlertLogout == nil then AlertLogout = true end
if AlertReturn == nil then AlertReturn = false end
if type(WhisperTarget) ~= "string" then WhisperTarget = nil
else WhisperTarget = WhisperTarget:match("^%s*(.-)%s*$"); if WhisperTarget == "" then WhisperTarget = nil end end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_FLAGS_CHANGED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", ns.OnFlagChange)
ns.Print("Loaded! /afkflash for commands.")
