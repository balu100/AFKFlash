StaticPopupDialogs["AFKFLASH_ALERT"] = {
    text = "AFK Alert! Estimated logout time: %s",
    button1 = "I'm back!",
    button2 = "Dismiss",
    OnAccept = function()
        local value = UnitIsAFK("player")
        if (issecretvalue and issecretvalue(value)) or not value then return end
        local send = C_ChatInfo and C_ChatInfo.SendChatMessage or SendChatMessage
        if send then send("", "AFK") end
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}
