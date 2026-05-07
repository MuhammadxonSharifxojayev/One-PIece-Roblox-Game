-- ServerScriptService/HakiSystem.lua
-- Haki management and usage system

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Haki = require(ReplicatedStorage:WaitForChild("Haki"))
local Characters = require(ReplicatedStorage:WaitForChild("Characters"))

local HakiSystem = {}
HakiSystem.playerHakiData = {}

-- Initialize player Haki data
function HakiSystem:InitializePlayer(player, characterName)
    characterName = characterName or "Monkey D. Luffy"
    
    self.playerHakiData[player.UserId] = {
        character = characterName,
        learned = {},
        points = 0
    }
    
    local gameData = player:FindFirstChild("GameData") or Instance.new("Folder")
    gameData.Name = "GameData"
    gameData.Parent = player
    
    local hakiFolder = gameData:FindFirstChild("HakiData") or Instance.new("Folder")
    hakiFolder.Name = "HakiData"
    hakiFolder.Parent = gameData
    
    local charValue = Instance.new("StringValue")
    charValue.Name = "Character"
    charValue.Value = characterName
    charValue.Parent = hakiFolder
    
    print("Haki system initialized for " .. player.Name .. " as " .. characterName)
end

-- Learn Haki ability
function HakiSystem:LearnHaki(player, hakiId)
    if not self.playerHakiData[player.UserId] then return false end
    
    local hakiData = self.playerHakiData[player.UserId]
    local haki = Haki.GetHaki(hakiId)
    
    if not haki then return false end
    if not Haki.CanUseHaki(hakiData.character, hakiId) then return false end
    
    table.insert(hakiData.learned, hakiId)
    
    -- Update in GameData
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local hakiFolder = gameData:FindFirstChild("HakiData")
        if hakiFolder then
            local learnedFolder = hakiFolder:FindFirstChild("Learned") or Instance.new("Folder")
            learnedFolder.Name = "Learned"
            learnedFolder.Parent = hakiFolder
            
            local hakiValue = Instance.new("BoolValue")
            hakiValue.Name = haki.name
            hakiValue.Value = true
            hakiValue.Parent = learnedFolder
        end
    end
    
    print(player.Name .. " learned " .. haki.name)
    return true
end

-- Get player's available Haki
function HakiSystem:GetAvailableHaki(player)
    if not self.playerHakiData[player.UserId] then return {} end
    
    local hakiData = self.playerHakiData[player.UserId]
    return Haki.GetCharacterHaki(hakiData.character)
end

-- Get player's learned Haki
function HakiSystem:GetLearnedHaki(player)
    if not self.playerHakiData[player.UserId] then return {} end
    
    local hakiData = self.playerHakiData[player.UserId]
    local learned = {}
    
    for _, hakiId in ipairs(hakiData.learned) do
        local haki = Haki.GetHaki(hakiId)
        if haki then
            table.insert(learned, haki)
        end
    end
    
    return learned
end

-- Check if player has learned specific Haki
function HakiSystem:HasHaki(player, hakiId)
    if not self.playerHakiData[player.UserId] then return false end
    
    local hakiData = self.playerHakiData[player.UserId]
    for _, id in ipairs(hakiData.learned) do
        if id == hakiId then
            return true
        end
    end
    return false
end

-- Use Haki ability
function HakiSystem:UseHaki(player, hakiId)
    local haki = Haki.GetHaki(hakiId)
    if not haki then return false, "Haki not found" end
    
    if not self:HasHaki(player, hakiId) then
        return false, "You haven't learned this Haki"
    end
    
    local char = player.Character
    if not char then return false, "No character" end
    
    -- Apply Haki effects to character
    if haki.powerMultiplier then
        -- Increase damage output
        print(player.Name .. " activated " .. haki.name .. " (Power x" .. haki.powerMultiplier .. ")")
    end
    
    if haki.defenseMultiplier then
        -- Increase defense
        print(player.Name .. " activated " .. haki.name .. " (Defense x" .. haki.defenseMultiplier .. ")")
    end
    
    return true, haki.name .. " activated"
end

-- Remote functions
local getAvailableHakiFunc = Instance.new("RemoteFunction")
getAvailableHakiFunc.Name = "GetAvailableHaki"
getAvailableHakiFunc.Parent = ReplicatedStorage

getAvailableHakiFunc.OnServerInvoke = function(player)
    return HakiSystem:GetAvailableHaki(player)
end

local getLearnedHakiFunc = Instance.new("RemoteFunction")
getLearnedHakiFunc.Name = "GetLearnedHaki"
getLearnedHakiFunc.Parent = ReplicatedStorage

getLearnedHakiFunc.OnServerInvoke = function(player)
    return HakiSystem:GetLearnedHaki(player)
end

-- Remote events
local learnHakiEvent = Instance.new("RemoteEvent")
learnHakiEvent.Name = "LearnHaki"
learnHakiEvent.Parent = ReplicatedStorage

learnHakiEvent.OnServerEvent:Connect(function(player, hakiId)
    local success = HakiSystem:LearnHaki(player, hakiId)
    if not success then
        warn(player.Name .. " failed to learn Haki " .. tostring(hakiId))
    end
end)

local useHakiEvent = Instance.new("RemoteEvent")
useHakiEvent.Name = "UseHaki"
useHakiEvent.Parent = ReplicatedStorage

useHakiEvent.OnServerEvent:Connect(function(player, hakiId)
    local success, message = HakiSystem:UseHaki(player, hakiId)
    print(player.Name .. ": " .. message)
end)

return HakiSystem
