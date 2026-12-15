local _, ns = ...
local logoutTimer, previous, afkSince, reminded

local function cancelTimer()
    if logoutTimer then logoutTimer:Cancel(); logoutTimer = nil end
end

function ns.RefreshLogoutTimer()
    cancelTimer()
    if not AlertLogout or not previous or not afkSince or reminded then return end
    logoutTimer = C_Timer.NewTimer(math.max(0, 1200 - (GetTime() - afkSince)), function()
        logoutTimer = nil
        if AlertLogout and ns.ReadAFK() == true then
            reminded = true
            ns.Flash()
            ns.Whisper("Estimated logout in 5-10 minutes.")
        end
    end)
end

function ns.OnFlagChange(_, event, unit)
    if event == "PLAYER_FLAGS_CHANGED" and unit ~= "player" then return end
    local current = ns.ReadAFK()
    if current == nil then return end
    if current == previous then
        if current and not logoutTimer and not reminded then ns.RefreshLogoutTimer() end
        return
    end
    local wasAFK = previous
    previous = current
    if current then
        afkSince = GetTime()
        reminded = false
        ns.RefreshLogoutTimer()
        if AlertAFK then
            ns.Flash()
            ns.Whisper("I'm AFK! Estimated logout in 25-30 minutes.")
            StaticPopup_Show("AFKFLASH_ALERT", date("%H:%M", time() + 1500) .. " - " .. date("%H:%M", time() + 1800))
        end
    else
        cancelTimer()
        afkSince, reminded = nil, false
        StaticPopup_Hide("AFKFLASH_ALERT")
        if wasAFK and AlertReturn then ns.Whisper("I am no longer AFK!") end
    end
end
