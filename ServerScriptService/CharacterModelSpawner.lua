-- ServerScriptService/CharacterModelSpawner.lua
-- Creates character models and handles player character loading

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Characters = require(ReplicatedStorage.Characters)
local Players = game:GetService("Players")

local playerCharacters = {}

-- Create a basic character model
local function CreateCharacterModel(characterName, position)
    local character = Instance.new("Model")
    character.Name = characterName
    
    -- Head
    local head = Instance.new("Part")
    head.Name = "Head"
    head.Shape = Enum.PartType.Ball
    head.Size = Vector3.new(2, 2, 2)
    head.BrickColor = BrickColor.new("Flesh")
    head.TopSurface = Enum.SurfaceType.Smooth
    head.BottomSurface = Enum.SurfaceType.Smooth
    head.Parent = character
    
    -- Torso
    local torso = Instance.new("Part")
    torso.Name = "Torso"
    torso.Size = Vector3.new(2, 3, 1)
    torso.BrickColor = BrickColor.new("Dark blue")
    torso.TopSurface = Enum.SurfaceType.Smooth
    torso.BottomSurface = Enum.SurfaceType.Smooth
    torso.Parent = character
    
    -- Left Arm
    local leftArm = Instance.new("Part")
    leftArm.Name = "Left Arm"
    leftArm.Size = Vector3.new(1, 3, 1)
    leftArm.BrickColor = BrickColor.new("Flesh")
    leftArm.TopSurface = Enum.SurfaceType.Smooth
    leftArm.BottomSurface = Enum.SurfaceType.Smooth
    leftArm.Parent = character
    
    -- Right Arm
    local rightArm = Instance.new("Part")
    rightArm.Name = "Right Arm"
    rightArm.Size = Vector3.new(1, 3, 1)
    rightArm.BrickColor = BrickColor.new("Flesh")
    rightArm.TopSurface = Enum.SurfaceType.Smooth
    rightArm.BottomSurface = Enum.SurfaceType.Smooth
    rightArm.Parent = character
    
    -- Left Leg
    local leftLeg = Instance.new("Part")
    leftLeg.Name = "Left Leg"
    leftLeg.Size = Vector3.new(1, 3, 1)
    leftLeg.BrickColor = BrickColor.new("Dark stone grey")
    leftLeg.TopSurface = Enum.SurfaceType.Smooth
    leftLeg.BottomSurface = Enum.SurfaceType.Smooth
    leftLeg.Parent = character
    
    -- Right Leg
    local rightLeg = Instance.new("Part")
    rightLeg.Name = "Right Leg"
    rightLeg.Size = Vector3.new(1, 3, 1)
    rightLeg.BrickColor = BrickColor.new("Dark stone grey")
    rightLeg.TopSurface = Enum.SurfaceType.Smooth
    rightLeg.BottomSurface = Enum.SurfaceType.Smooth
    rightLeg.Parent = character
    
    -- Add humanoid
    local humanoid = Instance.new("Humanoid")
    humanoid.Parent = character
    
    -- Position character
    character:MoveTo(position)
    character.Parent = workspace
    
    return character
end

-- Handle player joining
Players.PlayerAdded:Connect(function(player)
    print("Player joined: " .. player.Name)
    
    -- Wait for character to be chosen and spawn model
    if ReplicatedStorage:FindChild("SelectCharacter") then
        local selectEvent = ReplicatedStorage:FindChild("SelectCharacter")
        
        -- Store character reference
        local function OnCharacterSelected(selectedChar)
            if playerCharacters[player.UserId] then
                playerCharacters[player.UserId]:Destroy()
            end
            
            local charModel = CreateCharacterModel(selectedChar, Vector3.new(0, 10, 0))
            playerCharacters[player.UserId] = charModel
            print(player.Name .. " selected character: " .. selectedChar)
        end
        
        -- This will be called from client
        if selectEvent:IsA("RemoteEvent") then
            selectEvent.OnServerEvent:Connect(function(plr, charName)
                if plr == player then
                    OnCharacterSelected(charName)
                end
            end)
        end
    end
end)

-- Clean up when player leaves
Players.PlayerRemoving:Connect(function(player)
    if playerCharacters[player.UserId] then
        playerCharacters[player.UserId]:Destroy()
        playerCharacters[player.UserId] = nil
    end
    print("Player left: " .. player.Name)
end)

print("Character model spawner initialized!")