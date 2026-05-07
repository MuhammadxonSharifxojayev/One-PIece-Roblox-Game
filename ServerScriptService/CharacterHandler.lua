-- ServerScriptService/CharacterHandler.lua
-- Server script to handle character selection, fruit roll, and crew gathering

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fruits = require(ReplicatedStorage.Fruits)
local Characters = require(ReplicatedStorage.Characters)

local selectEvent = ReplicatedStorage:WaitForChild("SelectCharacter")

selectEvent.OnServerEvent:Connect(function(player, character)
    -- Store character data
    local playerData = player:FindFirstChild("PlayerData") or Instance.new("Folder")
    playerData.Name = "PlayerData"
    playerData.Parent = player
    
    local charFolder = Instance.new("Folder")
    charFolder.Name = "Character"
    charFolder.Parent = playerData
    
    local nameValue = Instance.new("StringValue")
    nameValue.Name = "Name"
    nameValue.Value = character.name
    nameValue.Parent = charFolder
    
    local backstoryValue = Instance.new("StringValue")
    backstoryValue.Name = "Backstory"
    backstoryValue.Value = character.backstory
    backstoryValue.Parent = charFolder
    
    -- Check if captain
    local isCaptain, crewName = Characters.IsCaptain(character.name)
    if isCaptain then
        -- Start crew gathering quest
        local questFolder = Instance.new("Folder")
        questFolder.Name = "CrewQuest"
        questFolder.Parent = playerData
        
        local crewMembersNeeded = Instance.new("IntValue")
        crewMembersNeeded.Name = "MembersNeeded"
        crewMembersNeeded.Value = 10 -- Example: gather 10 members
        crewMembersNeeded.Parent = questFolder
        
        local currentMembers = Instance.new("IntValue")
        currentMembers.Name = "CurrentMembers"
        currentMembers.Value = 0
        currentMembers.Parent = questFolder
        
        -- Crew list
        local crewList = Instance.new("Folder")
        crewList.Name = "CrewList"
        crewList.Parent = questFolder
        
        print(player.Name .. " is a captain! Starting crew gathering quest for " .. crewName)
    end
    
    -- Give Fruit Token
    local fruitToken = Instance.new("BoolValue")
    fruitToken.Name = "HasFruitToken"
    fruitToken.Value = true
    fruitToken.Parent = playerData
    
    -- Roll fruit
    local fruit, rarity = Fruits.RollFruit()
    
    local fruitFolder = Instance.new("Folder")
    fruitFolder.Name = "Fruit"
    fruitFolder.Parent = playerData
    
    local fruitName = Instance.new("StringValue")
    fruitName.Name = "Name"
    fruitName.Value = fruit.name
    fruitName.Parent = fruitFolder
    
    local fruitAbility = Instance.new("StringValue")
    fruitAbility.Name = "Ability"
    fruitAbility.Value = fruit.ability
    fruitAbility.Parent = fruitFolder
    
    local fruitPassive = Instance.new("StringValue")
    fruitPassive.Name = "Passive"
    fruitPassive.Value = fruit.passive
    fruitPassive.Parent = fruitFolder
    
    local fruitRarity = Instance.new("StringValue")
    fruitRarity.Name = "Rarity"
    fruitRarity.Value = rarity
    fruitRarity.Parent = fruitFolder
    
    -- Remove token
    fruitToken.Value = false
    
    -- Play cutscene
    print(player.Name .. " selected " .. character.name .. " and got " .. fruit.name .. " (" .. rarity .. ")")
end)

-- Function to add crew member (called when another player joins crew)
function AddCrewMember(captainPlayer, memberPlayer)
    local captainData = captainPlayer:FindFirstChild("PlayerData")
    local memberData = memberPlayer:FindFirstChild("PlayerData")
    if not captainData or not memberData then return end
    
    local quest = captainData:FindFirstChild("CrewQuest")
    if not quest then return end
    
    local current = quest:FindFirstChild("CurrentMembers")
    local needed = quest:FindFirstChild("MembersNeeded")
    if current.Value < needed.Value then
        current.Value = current.Value + 1
        -- Add to crew list
        local crewList = quest:FindFirstChild("CrewList")
        local memberValue = Instance.new("ObjectValue")
        memberValue.Name = "Member" .. current.Value
        memberValue.Value = memberPlayer
        memberValue.Parent = crewList
        
        -- Grant XP to captain
        local leveling = require(game.ServerScriptService.LevelingSystem)
        leveling.GainXP(captainPlayer, 100) -- XP for gathering crew
        
        print(memberPlayer.Name .. " joined " .. captainPlayer.Name .. "'s crew!")
        
        if current.Value >= needed.Value then
            print(captainPlayer.Name .. " completed crew gathering quest!")
        end
    end
end

-- Expose for other scripts
_G.AddCrewMember = AddCrewMember