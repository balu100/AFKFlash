local _, ns = ...
function ns.Print(msg)
    print(WrapTextInColorCode("[AFKFlash] ", "ff00ff00") .. msg)
end

function ns.ReadAFK()
    local ok, value = pcall(UnitIsAFK, "player")
    if not ok or (issecretvalue and issecretvalue(value)) then return nil end
    return not not value
end

function ns.Whisper(msg)
    if type(WhisperTarget) ~= "string" or WhisperTarget == "" then return end
    if C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() then return end
    if C_ChatInfo and C_ChatInfo.AreOutgoingAddonChatMessagesRestricted and C_ChatInfo.AreOutgoingAddonChatMessagesRestricted() then return end
    local afk = ns.ReadAFK()
    if afk == nil then return end
    -- Do not clear the player's AFK flag by sending an automatic whisper.
    if afk and GetCVar("autoClearAFK") ~= "0" then return end
    local send = C_ChatInfo and C_ChatInfo.SendChatMessage or SendChatMessage
    if send then pcall(send, "(AFKFlash) " .. msg, "WHISPER", nil, WhisperTarget) end
end

function ns.Flash()
    if FlashClientIcon then FlashClientIcon() end
end
