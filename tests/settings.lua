local frame, ns = {}, {Print=function() end, OnFlagChange=function() end}
function CreateFrame() return frame end
function frame:RegisterEvent() end
function frame:UnregisterEvent() end
function frame:SetScript(_, handler) self.handler = handler end
assert(loadfile("main.lua"))("AFKFlash", ns)
AlertAFK, AlertLogout, AlertReturn, WhisperTarget = false, false, true, "  Test-Realm  "
frame.handler(frame, "ADDON_LOADED", "OtherAddon")
assert(WhisperTarget == "  Test-Realm  ")
frame.handler(frame, "ADDON_LOADED", "AFKFlash")
assert(AlertAFK == false and AlertLogout == false and AlertReturn == true)
assert(WhisperTarget == "Test-Realm")
print("SavedVariables tests passed")
