-- ServerScriptService/EconomySystem.lua
-- Currency and economy management system

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Haki = require(ReplicatedStorage:WaitForChild("Haki"))

local EconomySystem = {}
EconomySystem.playerBounties = {}
EconomySystem.playerWealth = {}
EconomySystem.playerHaki = {}

-- Currency types
EconomySystem.CurrencyTypes = {
    BELI = "Beli", -- Main currency
    HONOR = "Honor" -- Prestige currency
}

-- Initialize player economy
function EconomySystem:InitializePlayer(player)
    self.playerBounties[player.UserId] = 0
    self.playerWealth[player.UserId] = 10000 -- Starting beli
    
    local gameData = player:FindFirstChild("GameData") or Instance.new("Folder")
    gameData.Name = "GameData"
    gameData.Parent = player
    
    local bountyValue = Instance.new("NumberValue")
    bountyValue.Name = "Bounty"
    bountyValue.Value = 0
    bountyValue.Parent = gameData
    
    local beliValue = Instance.new("NumberValue")
    beliValue.Name = "Beli"
    beliValue.Value = 10000
    beliValue.Parent = gameData
    
    local honorValue = Instance.new("NumberValue")
    honorValue.Name = "Honor"
    honorValue.Value = 0
    honorValue.Parent = gameData
    
    print("Economy initialized for " .. player.Name)
end

-- Add bounty to player (wanted level)
function EconomySystem:AddBounty(player, amount)
    local currentBounty = self.playerBounties[player.UserId] or 0
    self.playerBounties[player.UserId] = currentBounty + amount
    
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local bountyValue = gameData:FindFirstChild("Bounty")
        if bountyValue then
            bountyValue.Value = self.playerBounties[player.UserId]
        end
    end
    
    print(player.Name .. " bounty increased to " .. self.playerBounties[player.UserId])
end

-- Add beli (money)
function EconomySystem:AddBeli(player, amount)
    local currentBeli = self.playerWealth[player.UserId] or 0
    self.playerWealth[player.UserId] = currentBeli + amount
    
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local beliValue = gameData:FindFirstChild("Beli")
        if beliValue then
            beliValue.Value = self.playerWealth[player.UserId]
        end
    end
    
    return self.playerWealth[player.UserId]
end

-- Remove beli (spending)
function EconomySystem:RemoveBeli(player, amount)
    local currentBeli = self.playerWealth[player.UserId] or 0
    if currentBeli < amount then
        return false -- Not enough beli
    end
    
    self.playerWealth[player.UserId] = currentBeli - amount
    
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local beliValue = gameData:FindFirstChild("Beli")
        if beliValue then
            beliValue.Value = self.playerWealth[player.UserId]
        end
    end
    
    return true
end

-- Add honor (achievement/prestige)
function EconomySystem:AddHonor(player, amount)
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local honorValue = gameData:FindFirstChild("Honor")
        if honorValue then
            honorValue.Value = honorValue.Value + amount
        end
    end
end

-- Get player wealth
function EconomySystem:GetWealth(player)
    return self.playerWealth[player.UserId] or 0
end

-- Get player bounty
function EconomySystem:GetBounty(player)
    return self.playerBounties[player.UserId] or 0
end

-- Shop system
EconomySystem.ShopItems = {
    {
        name = "Health Potion",
        cost = 500,
        effect = "restore_health",
        value = 50
    },
    {
        name = "Energy Drink",
        cost = 750,
        effect = "restore_energy",
        value = 100
    },
    {
        name = "Upgrade Scroll",
        cost = 2000,
        effect = "increase_stats",
        value = 10
    },
    {
        name = "Rare Fruit",
        cost = 5000,
        effect = "grant_fruit",
        value = 1
    }
}

-- Add all Haki to shop items
function EconomySystem:BuildHakiShop()
    for _, haki in ipairs(Haki.Types) do
        table.insert(self.ShopItems, {
            name = haki.name,
            type = "haki",
            hakiId = haki.id,
            cost = haki.cost,
            effect = "learn_haki",
            description = haki.description,
            characters = haki.characters
        })
    end
end

-- Purchase item from shop
function EconomySystem:PurchaseItem(player, itemName, characterName)
    characterName = characterName or "Luffy"
    
    local item = nil
    for _, shopItem in ipairs(self.ShopItems) do
        if shopItem.name == itemName then
            item = shopItem
            break
        end
    end
    
    if not item then
        return false, "Item not found"
    end
    
    -- Check if Haki purchase is valid for this character
    if item.type == "haki" then
        if not Haki.CanUseHaki(characterName, item.hakiId) then
            return false, characterName .. " cannot learn " .. itemName
        end
    end
    
    if not self:RemoveBeli(player, item.cost) then
        return false, "Not enough Beli"
    end
    
    -- Grant item effect
    self:ApplyItemEffect(player, item, characterName)
    return true, "Purchase successful"
end

-- Apply item effect
function EconomySystem:ApplyItemEffect(player, item, characterName)
    characterName = characterName or "Luffy"
    
    local gameData = player:FindFirstChild("GameData")
    if not gameData then return end
    
    local char = player.Character
    if not char then return end
    
    if item.effect == "restore_health" then
        local humanoid = char:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Health = math.min(humanoid.Health + item.value, humanoid.MaxHealth)
        end
    elseif item.effect == "restore_energy" then
        local energyValue = gameData:FindFirstChild("Energy")
        if energyValue then
            energyValue.Value = math.min(energyValue.Value + item.value, 100)
        end
    elseif item.effect == "increase_stats" then
        local statsFolder = gameData:FindFirstChild("Stats") or Instance.new("Folder")
        statsFolder.Name = "Stats"
        statsFolder.Parent = gameData
        
        local strValue = statsFolder:FindFirstChild("Strength") or Instance.new("NumberValue")
        strValue.Name = "Strength"
        strValue.Value = strValue.Value + item.value
        strValue.Parent = statsFolder
    elseif item.effect == "learn_haki" then
        local hakiFolder = gameData:FindFirstChild("HakiLearned") or Instance.new("Folder")
        hakiFolder.Name = "HakiLearned"
        hakiFolder.Parent = gameData
        
        local hakiValue = Instance.new("BoolValue")
        hakiValue.Name = item.name
        hakiValue.Value = true
        hakiValue.Parent = hakiFolder
        print(player.Name .. " learned " .. item.name)
    end
end

-- Create economy remote events
local purchaseEvent = Instance.new("RemoteEvent")
purchaseEvent.Name = "PurchaseItem"
purchaseEvent.Parent = ReplicatedStorage

purchaseEvent.OnServerEvent:Connect(function(player, itemName, characterName)
    characterName = characterName or "Luffy"
    local success, message = EconomySystem:PurchaseItem(player, itemName, characterName)
    if not success then
        warn(player.Name .. " purchase failed: " .. message)
    else
        print(player.Name .. " purchased " .. itemName)
    end
end)

-- Initialize Haki shop on startup
EconomySystem:BuildHakiShop()

return EconomySystem

