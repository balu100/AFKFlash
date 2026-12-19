-- Dispatch only registered events, like the WoW frame event loop.
local events, frame, ns = {}, {}, {}
function CreateFrame() return frame end
function frame:RegisterEvent(e) events[e] = true end
function frame:UnregisterEvent(e) events[e] = nil end
function frame:SetScript(_, handler) self.handler = handler end
local function fire(e, ...) if events[e] then frame.handler(frame, e, ...) end end

Enum = {AddOnRestrictionType = {Chat = 5}, AddOnRestrictionState = {Inactive = 0}}
local public, secret, locked = false, {}, false
local seen, flashed, shown, timer, now = 0, 0, false, nil, 0
function UnitIsAFK() seen = seen + 1; if locked then return secret end; return public end
function issecretvalue(value) return value == secret end
function GetTime() return now end
function time() return now end
function date() return "" end
function StaticPopup_Show() shown = true end
function StaticPopup_Hide() shown = false end
function FlashClientIcon() flashed = flashed + 1 end
C_Timer = {NewTimer = function(delay, cb)
    timer = {delay=delay, cb=cb, Cancel=function() end}
    return timer
end}
assert(loadfile("util.lua"))("AFKFlash", ns)
ns.Print = function() end
assert(loadfile("handlers.lua"))("AFKFlash", ns)
assert(loadfile("main.lua"))("AFKFlash", ns)
fire("ADDON_LOADED", "AFKFlash")
fire("PLAYER_ENTERING_WORLD")
locked, public = true, true
fire("PLAYER_FLAGS_CHANGED", "player")
assert(flashed == 0 and not shown and timer == nil)
local baseline = seen
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 1)
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 2)
fire("ADDON_RESTRICTION_STATE_CHANGED", 1, 0)
assert(seen == baseline, "must ignore active, activating and unrelated restrictions")
locked = false
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 0)
assert(flashed == 1 and shown and timer, "missed AFK transition after chat restrictions lifted")
local firstTimer = timer
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 0)
assert(timer == firstTimer and flashed == 1)
now, locked = 1200, true
firstTimer.cb()
assert(flashed == 1)
locked = false
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 0)
assert(timer ~= firstTimer and timer.delay == 0, "missed overdue reminder after restrictions lifted")
timer.cb()
assert(flashed == 2)
locked, public = true, false
fire("PLAYER_FLAGS_CHANGED", "player")
assert(shown)
locked = false
fire("ADDON_RESTRICTION_STATE_CHANGED", 5, 0)
assert(not shown)
Enum.AddOnRestrictionType.Chat = nil
events = {}
assert(loadfile("main.lua"))("AFKFlash", ns)
fire("ADDON_LOADED", "AFKFlash")
assert(not events.ADDON_RESTRICTION_STATE_CHANGED and events.PLAYER_FLAGS_CHANGED)
print("AFK restriction recovery tests passed")
