local ns, state, now, flashes, timers = {}, false, 0, 0, {}
AlertAFK, AlertLogout, AlertReturn = true, true, true
function GetTime() return now end
function time() return now end
function date() return "" end
function StaticPopup_Show() end
function StaticPopup_Hide() end
function ns.ReadAFK() return state end
function ns.Flash() flashes = flashes + 1 end
function ns.Whisper() end
C_Timer = {NewTimer = function(delay, cb)
    local timer = {delay=delay, cb=cb, cancelled=false}
    function timer:Cancel() self.cancelled=true end
    timers[#timers+1] = timer
    return timer
end}
assert(loadfile("handlers.lua"))("AFKFlash", ns)
ns.OnFlagChange(nil, "PLAYER_ENTERING_WORLD")
state=true
ns.OnFlagChange(nil, "PLAYER_FLAGS_CHANGED", "player")
assert(flashes==1 and #timers==1 and timers[1].delay==1200)
ns.OnFlagChange(nil, "PLAYER_FLAGS_CHANGED", "player")
assert(flashes==1 and #timers==1)
AlertLogout=false
ns.RefreshLogoutTimer()
assert(timers[1].cancelled)
AlertLogout=true; now=300
ns.RefreshLogoutTimer()
assert(timers[2].delay==900)
state=false
ns.OnFlagChange(nil, "PLAYER_FLAGS_CHANGED", "player")
assert(timers[2].cancelled)
print("AFK transition tests passed")

-- The CI entry point also exercises chat-lockdown recovery.
local testDir = (arg[0]:match("^(.*[/\\])") or "")
dofile(testDir .. "restrictions.lua")
