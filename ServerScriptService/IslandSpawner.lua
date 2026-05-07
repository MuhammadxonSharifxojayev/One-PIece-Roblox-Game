-- ServerScriptService/IslandSpawner.lua
-- Spawns island parts at their positions for visual representation

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Islands = require(ReplicatedStorage.Islands)

local function CreateIslandPart(islandData)
    local part = Instance.new("Part")
    part.Name = islandData.name
    part.Anchored = true
    part.CanCollide = true
    part.Size = Vector3.new(120, 15, 120)
    part.Position = islandData.position
    part.Material = Enum.Material.Ground
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    
    -- Professional coloring by region
    if islandData.region == "Sky Island" then
        part.BrickColor = BrickColor.new("Bright blue")
        part.Size = Vector3.new(100, 8, 100)
    elseif islandData.region == "New World" then
        part.BrickColor = BrickColor.new("Dark red")
    elseif islandData.region == "Grand Line" then
        part.BrickColor = BrickColor.new("Dark green")
    else
        part.BrickColor = BrickColor.new("Sand green")
    end
    
    if islandData.name == "Fish-Man Island" then
        part.BrickColor = BrickColor.new("Cyan")
        part.Transparency = 0.3
    end
    
    -- Professional Surface GUI
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Adornee = part
    surfaceGui.Face = Enum.NormalId.Top
    
    local infoFrame = Instance.new("Frame")
    infoFrame.Size = UDim2.new(1, 0, 1, 0)
    infoFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    infoFrame.BackgroundTransparency = 0.3
    infoFrame.BorderSizePixel = 0
    infoFrame.Parent = surfaceGui
    
    -- Island name
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0.35, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = islandData.name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextScaled = true
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.Parent = infoFrame
    
    -- Level info
    local levelLabel = Instance.new("TextLabel")
    levelLabel.Size = UDim2.new(1, 0, 0.35, 0)
    levelLabel.Position = UDim2.new(0, 0, 0.35, 0)
    levelLabel.BackgroundTransparency = 1
    levelLabel.Text = "Level: " .. islandData.level
    levelLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    levelLabel.TextScaled = true
    levelLabel.Font = Enum.Font.Gotham
    levelLabel.Parent = infoFrame
    
    -- Boss info
    local bossLabel = Instance.new("TextLabel")
    bossLabel.Size = UDim2.new(1, 0, 0.3, 0)
    bossLabel.Position = UDim2.new(0, 0, 0.7, 0)
    bossLabel.BackgroundTransparency = 1
    bossLabel.Text = "Boss: " .. islandData.boss
    bossLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    bossLabel.TextScaled = true
    bossLabel.Font = Enum.Font.Gotham
    bossLabel.Parent = infoFrame
    
    surfaceGui.Parent = part
    part.Parent = workspace
end

-- Spawn all islands with professional visuals
for _, island in ipairs(Islands.List) do
    CreateIslandPart(island)
end

print("Professional islands spawned successfully!")</content>
<parameter name="filePath">