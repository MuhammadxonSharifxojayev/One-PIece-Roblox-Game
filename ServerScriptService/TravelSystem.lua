-- ServerScriptService/TravelSystem.lua
-- Server script for traveling between islands

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Islands = require(ReplicatedStorage.Islands)

-- RemoteEvent for travel
local travelEvent = Instance.new("RemoteEvent")
travelEvent.Name = "TravelToIsland"
travelEvent.Parent = ReplicatedStorage

travelEvent.OnServerEvent:Connect(function(player, islandName)
    local island = Islands.GetIsland(islandName)
    if island then
        -- Teleport player to island position
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(island.position)
            print(player.Name .. " traveled to " .. islandName)
        end
    end
end)