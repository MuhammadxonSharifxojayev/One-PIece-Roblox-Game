-- ServerScriptService/LevelingSystem.lua
-- Server script for leveling with XP from quests and combat

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Function to gain XP
function GainXP(player, amount)
    local playerData = player:FindFirstChild("PlayerData")
    if not playerData then return end
    
    local xpValue = playerData:FindFirstChild("XP") or Instance.new("NumberValue")
    xpValue.Name = "XP"
    xpValue.Parent = playerData
    
    local levelValue = playerData:FindFirstChild("Level") or Instance.new("NumberValue")
    levelValue.Name = "Level"
    levelValue.Parent = playerData
    
    xpValue.Value = xpValue.Value + amount
    
    -- Level up formula (match anime progression)
    local xpNeeded = levelValue.Value * 100 -- Simple; adjust to match Blox Fruits levels
    if xpValue.Value >= xpNeeded then
        levelValue.Value = levelValue.Value + 1
        xpValue.Value = xpValue.Value - xpNeeded
        -- Grant stat points (Strength, Defense, etc.)
        print(player.Name .. " leveled up to " .. levelValue.Value)
    end
end

-- Expose function
return {GainXP = GainXP}