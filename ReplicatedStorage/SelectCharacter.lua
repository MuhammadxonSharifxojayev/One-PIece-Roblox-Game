-- ReplicatedStorage/SelectCharacter.lua
-- RemoteEvent for character selection communication

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local SelectCharacterEvent = Instance.new("RemoteEvent")
SelectCharacterEvent.Name = "SelectCharacter"
SelectCharacterEvent.Parent = ReplicatedStorage

-- Server side: handle character selection
SelectCharacterEvent.OnServerEvent:Connect(function(player, character)
    if not character or not character.name then
        warn("Invalid character selection from " .. player.Name)
        return
    end
    
    -- Store selected character in player data
    local playerData = player:FindFirstChild("Data")
    if not playerData then
        playerData = Instance.new("Folder")
        playerData.Name = "Data"
        playerData.Parent = player
    end
    
    local selectedCharacter = Instance.new("StringValue")
    selectedCharacter.Name = "SelectedCharacter"
    selectedCharacter.Value = character.name
    selectedCharacter.Parent = playerData
    
    print(player.Name .. " selected: " .. character.name)
end)

return SelectCharacterEvent
