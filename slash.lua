local _, ns = ...
local function status()
    ns.Print("AFK alerts: " .. tostring(AlertAFK))
    ns.Print("Logout alerts: " .. tostring(AlertLogout))
    ns.Print("Return alerts: " .. tostring(AlertReturn))
    ns.Print("Whisper target: " .. tostring(WhisperTarget or "(disabled)"))
end
SLASH_AFKFLASH1 = "/afkflash"
SlashCmdList.AFKFLASH = function(msg)
    local command, arg = (msg or ""):match("^%s*(%S+)%s*(.-)%s*$")
    if command == "toggle-afk-alert" then
        AlertAFK = not AlertAFK
        if not AlertAFK then StaticPopup_Hide("AFKFLASH_ALERT") end
        status()
    elseif command == "toggle-logout-alert" then
        AlertLogout = not AlertLogout
        ns.RefreshLogoutTimer()
        status()
    elseif command == "toggle-return-alert" then
        AlertReturn = not AlertReturn
        status()
    elseif command == "set-whisper-target" then
        WhisperTarget = arg ~= "" and arg or nil
        status()
        if WhisperTarget and GetCVar("autoClearAFK") ~= "0" then
            ns.Print("AFK whispers are skipped while your autoClearAFK setting is enabled.")
        end
    elseif command == "status" then
        status()
    else
        ns.Print("Commands: toggle-afk-alert, toggle-logout-alert, toggle-return-alert, set-whisper-target [character], status")
    end
end
