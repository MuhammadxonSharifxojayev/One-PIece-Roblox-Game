-- ServerScriptService/GameInitializer.lua
-- Main game initialization and player onboarding flow

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Characters = require(ReplicatedStorage:WaitForChild("Characters"))
local Fruits = require(ReplicatedStorage:WaitForChild("Fruits"))
local Islands = require(ReplicatedStorage:WaitForChild("Islands"))

-- Create necessary remote events
local SelectCharacterEvent = ReplicatedStorage:WaitForChild("SelectCharacter")
local RollFruitEvent = Instance.new("RemoteEvent")
RollFruitEvent.Name = "RollFruit"
RollFruitEvent.Parent = ReplicatedStorage

local StartGameplayEvent = Instance.new("RemoteEvent")
StartGameplayEvent.Name = "StartGameplay"
StartGameplayEvent.Parent = ReplicatedStorage

-- Handle character selection
SelectCharacterEvent.OnServerEvent:Connect(function(player, characterData)
    if not characterData or not characterData.name then
        warn("Invalid character selection")
        return
    end
    
    -- Store selected character
    local playerFolder = Instance.new("Folder")
    playerFolder.Name = "GameData"
    playerFolder.Parent = player
    
    local selectedCharacter = Instance.new("StringValue")
    selectedCharacter.Name = "SelectedCharacter"
    selectedCharacter.Value = characterData.name
    selectedCharacter.Parent = playerFolder
    
    local selectedRole = Instance.new("StringValue")
    selectedRole.Name = "SelectedRole"
    selectedRole.Value = characterData.role or "Default"
    selectedRole.Parent = playerFolder
    
    print(player.Name .. " selected: " .. characterData.name)
    
    -- Trigger fruit roll
    task.wait(2)
    local fruit = Fruits.RollFruit()
    
    -- Send fruit to client
    RollFruitEvent:FireClient(player, fruit)
end)

-- Handle fruit roll result
RollFruitEvent.OnServerEvent:Connect(function(player, fruit)
    if not fruit or not fruit.name then
        warn("Invalid fruit data")
        return
    end
    
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local fruitValue = Instance.new("StringValue")
        fruitValue.Name = "SelectedFruit"
        fruitValue.Value = fruit.name
        fruitValue.Parent = gameData
        
        local fruitPower = Instance.new("NumberValue")
        fruitPower.Name = "FruitPower"
        fruitPower.Value = fruit.power or 10
        fruitPower.Parent = gameData
    end
    
    print(player.Name .. " received fruit: " .. fruit.name)
    
    -- Wait for cutscene, then start gameplay
    task.wait(5)
    StartGameplayEvent:FireClient(player, fruit)
end)

-- Handle gameplay start
StartGameplayEvent.OnServerEvent:Connect(function(player, fruit)
    print(player.Name .. " starting gameplay with fruit: " .. (fruit and fruit.name or "none"))
    
    -- Teleport to starting island
    if player.Character then
        local startPos = Vector3.new(0, 50, 0)
        local character = player.Character
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            rootPart.CFrame = CFrame.new(startPos)
        end
    end
end)

-- Player join handler
Players.PlayerAdded:Connect(function(player)
    print("Player joined: " .. player.Name)
    
    -- Create player character in workspace
    player.CharacterAdded:Connect(function(character)
        print(player.Name .. "'s character spawned")
    end)
end)

-- Player leave handler
Players.PlayerRemoving:Connect(function(player)
    print("Player left: " .. player.Name)
end)

-- Initialize world/islands
print("🌍 Game initialized!")
print("📊 Total fruits available: " .. Fruits.GetFruitCount())
print("🏝️ Total islands: " .. Islands.GetIslandCount())
