-- ServerScriptService/PlayerProgression.lua
-- Handles player leveling, experience, and stat progression

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local PlayerProgression = {}

-- Player data structure
local playerData = {}

-- Configuration
local LEVEL_UP_XP = 100 -- Base XP for level 1, increases per level
local STAT_PER_LEVEL = 5 -- Stats gained per level

-- Stats per character role
local RoleStats = {
    ["Captain"] = { health = 150, strength = 20, defense = 15, speed = 15, energy = 100 },
    ["Swordsman"] = { health = 120, strength = 25, defense = 12, speed = 18, energy = 80 },
    ["Navigator"] = { health = 100, strength = 10, defense = 10, speed = 20, energy = 120 },
    ["Sniper"] = { health = 110, strength = 15, defense = 10, speed = 19, energy = 90 },
    ["Cook"] = { health = 130, strength = 22, defense = 14, speed = 16, energy = 95 },
    ["Doctor"] = { health = 105, strength = 12, defense = 11, speed = 17, energy = 110 },
    ["Archaeologist"] = { health = 115, strength = 14, defense = 13, speed = 18, energy = 100 },
    ["Shipwright"] = { health = 140, strength = 18, defense = 16, speed = 14, energy = 105 },
    ["Musician"] = { health = 108, strength = 13, defense = 12, speed = 17, energy = 115 },
    ["Helmsman"] = { health = 125, strength = 16, defense = 15, speed = 18, energy = 100 },
    ["Default"] = { health = 100, strength = 15, defense = 10, speed = 15, energy = 80 }
}

function PlayerProgression:InitializePlayer(player, character, fruit)
    local userId = player.UserId
    local role = character.role or "Default"
    local baseStats = RoleStats[role] or RoleStats["Default"]
    
    playerData[userId] = {
        player = player,
        character = character,
        fruit = fruit,
        level = 1,
        experience = 0,
        maxHealth = baseStats.health,
        health = baseStats.health,
        strength = baseStats.strength,
        defense = baseStats.defense,
        speed = baseStats.speed,
        maxEnergy = baseStats.energy,
        energy = baseStats.energy,
        currency = 1000,
        skills = {},
        crew = nil,
        crewRole = nil,
        kills = 0,
        deaths = 0,
    }
    
    return playerData[userId]
end

function PlayerProgression:GetPlayerData(userId)
    return playerData[userId]
end

function PlayerProgression:AddExperience(userId, amount)
    local data = playerData[userId]
    if not data then return end
    
    data.experience = data.experience + amount
    
    -- Check for level up
    local requiredXP = LEVEL_UP_XP * (data.level ^ 1.1)
    while data.experience >= requiredXP do
        PlayerProgression:LevelUp(userId)
        data.experience = data.experience - requiredXP
        requiredXP = LEVEL_UP_XP * (data.level ^ 1.1)
    end
    
    -- Update GUI
    if data.player:FindFirstChild("PlayerGui") then
        PlayerProgression:UpdateHUD(data.player)
    end
end

function PlayerProgression:LevelUp(userId)
    local data = playerData[userId]
    if not data then return end
    
    data.level = data.level + 1
    
    -- Increase stats
    data.maxHealth = data.maxHealth + STAT_PER_LEVEL * 2
    data.health = data.maxHealth
    data.strength = data.strength + STAT_PER_LEVEL
    data.defense = data.defense + STAT_PER_LEVEL * 0.7
    data.speed = data.speed + STAT_PER_LEVEL * 0.6
    data.maxEnergy = data.maxEnergy + STAT_PER_LEVEL
    data.energy = data.maxEnergy
    
    print(data.player.Name .. " leveled up to " .. data.level)
end

function PlayerProgression:TakeDamage(userId, damage)
    local data = playerData[userId]
    if not data then return end
    
    local actualDamage = math.max(1, damage - (data.defense / 2))
    data.health = math.max(0, data.health - actualDamage)
    
    if data.health <= 0 then
        data.deaths = data.deaths + 1
        PlayerProgression:PlayerDefeated(userId)
    end
    
    return actualDamage
end

function PlayerProgression:Heal(userId, amount)
    local data = playerData[userId]
    if not data then return end
    
    data.health = math.min(data.maxHealth, data.health + amount)
end

function PlayerProgression:UseEnergy(userId, amount)
    local data = playerData[userId]
    if not data then return false end
    
    if data.energy >= amount then
        data.energy = data.energy - amount
        return true
    end
    return false
end

function PlayerProgression:RegenerateEnergy(userId)
    local data = playerData[userId]
    if not data then return end
    
    data.energy = math.min(data.maxEnergy, data.energy + 2)
end

function PlayerProgression:AddCurrency(userId, amount)
    local data = playerData[userId]
    if not data then return end
    
    data.currency = data.currency + amount
end

function PlayerProgression:PlayerDefeated(userId)
    local data = playerData[userId]
    if not data then return end
    
    -- Respawn at checkpoint or island
    if data.player.Character then
        data.player.Character:FindFirstChild("HumanoidRootPart").CFrame = CFrame.new(0, 50, 0)
    end
    
    -- Restore health
    data.health = data.maxHealth
    
    print(data.player.Name .. " was defeated!")
end

function PlayerProgression:UpdateHUD(player)
    local userId = player.UserId
    local data = playerData[userId]
    if not data then return end
    
    local gui = player:FindFirstChild("PlayerGui")
    if not gui then return end
    
    local hud = gui:FindFirstChild("MainHUD")
    if hud then
        local levelLabel = hud:FindFirstChild("LevelLabel")
        local healthBar = hud:FindFirstChild("HealthBar")
        local energyBar = hud:FindFirstChild("EnergyBar")
        local xpBar = hud:FindFirstChild("XPBar")
        
        if levelLabel then
            levelLabel.Text = "Level: " .. data.level
        end
        
        if healthBar then
            healthBar.Size = UDim2.new(math.max(0, data.health / data.maxHealth), 0, 1, 0)
        end
        
        if energyBar then
            energyBar.Size = UDim2.new(math.max(0, data.energy / data.maxEnergy), 0, 1, 0)
        end
        
        if xpBar then
            local requiredXP = LEVEL_UP_XP * (data.level ^ 1.1)
            xpBar.Size = UDim2.new(math.max(0, data.experience / requiredXP), 0, 1, 0)
        end
    end
end

-- Energy regeneration loop
local energyRegenRate = 1/30 -- 30 frames per second
while true do
    task.wait(energyRegenRate)
    for userId, data in pairs(playerData) do
        if data and data.player and data.player.Parent then
            PlayerProgression:RegenerateEnergy(userId)
        end
    end
end

return PlayerProgression
