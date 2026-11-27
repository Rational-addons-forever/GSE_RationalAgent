local addonName = ...
local sequenceName = "RA_Shield"
local sequence = {
    MetaData = {
        Name = sequenceName,
        Author = "Yiannis",
        SpecID = 1, -- Warrior, available across talent builds.
        Default = 1,
        GSEVersion = 3339,
        Description = "Press repeatedly: Shield Slam, Revenge, Shield Block, repeat. "
            .. "Each press advances even when the attempted spell fails. "
            .. "This sequence does not choose spells based on rage or cooldowns.",
    },
    Versions = {
        {
            Actions = {
                { Type = "Action", type = "spell", spell = "Shield Slam" },
                { Type = "Action", type = "spell", spell = "Revenge" },
                { Type = "Action", type = "spell", spell = "Shield Block" },
            },
        },
    },
}

local frame = CreateFrame("Frame")
local function registerPreset()
    if InCombatLockdown() then
        frame:RegisterEvent("PLAYER_REGEN_ENABLED")
        return
    end
    frame:UnregisterAllEvents()
    local _, class = UnitClass("player")
    if class ~= "WARRIOR" then return end

    -- GSE imports a pack only on first registration or a pack version change,
    -- so subsequent reloads preserve edits made in its sequence editor.
    -- The collection format is supported by GSE's public plugin API.
    local imported = GSE.RegisterAddon(addonName, "1.0.0", { sequenceName }, {
        {
            type = "COLLECTION",
            payload = { Sequences = { [sequenceName] = sequence } },
        },
    })
    if imported then
        print("GSE: importing RA_Shield. Once out of combat, wait a few seconds, "
            .. "then open /gse and drag RA_Shield onto your action bar.")
    end
end

frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
    -- Let GSE finish its login initialization before registering the pack.
    C_Timer.After(0, registerPreset)
end)
