-- ServerScriptService/EnvironmentDecorator.lua
-- Adds visual effects and atmosphere to the game

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Islands = require(ReplicatedStorage.Islands)
local Lighting = game:GetService("Lighting")

-- Set global lighting
Lighting.Ambient = Color3.fromRGB(200, 200, 200)
Lighting.Brightness = 2
Lighting.ClockTime = 12

-- Create atmosphere
local atmosphere = Instance.new("Atmosphere")
atmosphere.Density = 0.2
atmosphere.Glare = 0.3
atmosphere.Haze = 0.4
atmosphere.Parent = Lighting

-- Create water plane
local function CreateWater()
    local water = Instance.new("Part")
    water.Name = "Water"
    water.Anchored = true
    water.CanCollide = false
    water.Size = Vector3.new(20000, 1, 20000)
    water.Position = Vector3.new(4000, -20, 2000)
    water.BrickColor = BrickColor.new("Bright blue")
    water.Transparency = 0.5
    water.Material = Enum.Material.Neon
    water.TopSurface = Enum.SurfaceType.Smooth
    water.BottomSurface = Enum.SurfaceType.Smooth
    water.Parent = workspace
end

-- Spawn floating decorative parts around islands
local function AddIslandDecoration(islandData)
    local islandPos = islandData.position
    
    -- Trees/poles around island
    for i = 1, 3 do
        local angle = (i / 3) * math.pi * 2
        local treeX = islandPos.X + math.cos(angle) * 40
        local treeZ = islandPos.Z + math.sin(angle) * 40
        
        local tree = Instance.new("Part")
        tree.Name = "Decoration"
        tree.Shape = Enum.PartType.Cylinder
        tree.Anchored = true
        tree.CanCollide = false
        tree.Size = Vector3.new(4, 20, 4)
        tree.Position = Vector3.new(treeX, islandPos.Y + 15, treeZ)
        tree.BrickColor = BrickColor.new("Reddish brown")
        tree.Parent = workspace
    end
    
    -- Floating particles
    for i = 1, 5 do
        local particle = Instance.new("Part")
        particle.Name = "Particle"
        particle.Shape = Enum.PartType.Ball
        particle.Size = Vector3.new(1, 1, 1)
        particle.Anchored = true
        particle.CanCollide = false
        particle.Transparency = 0.3
        particle.Position = islandPos + Vector3.new(
            math.random(-30, 30),
            math.random(20, 40),
            math.random(-30, 30)
        )
        particle.BrickColor = BrickColor.new("Bright yellow")
        particle.Parent = workspace
    end
end

-- Create sky dome
local function CreateSkyDome()
    local skyPart = Instance.new("Part")
    skyPart.Name = "Sky"
    skyPart.Anchored = true
    skyPart.CanCollide = false
    skyPart.Shape = Enum.PartType.Ball
    skyPart.Size = Vector3.new(50000, 50000, 50000)
    skyPart.Position = Vector3.new(4000, 5000, 2000)
    skyPart.BrickColor = BrickColor.new("Bright blue")
    skyPart.Transparency = 0.8
    skyPart.Parent = workspace
end

-- Initialize environment
CreateWater()
CreateSkyDome()

-- Add decorations to each island
for _, island in ipairs(Islands.List) do
    AddIslandDecoration(island)
end

-- Create spawn platform
local spawnPlatform = Instance.new("Part")
spawnPlatform.Name = "SpawnPlatform"
spawnPlatform.Anchored = true
spawnPlatform.CanCollide = true
spawnPlatform.Size = Vector3.new(50, 1, 50)
spawnPlatform.Position = Vector3.new(0, 5, 0)
spawnPlatform.BrickColor = BrickColor.new("Dark stone grey")
spawnPlatform.TopSurface = Enum.SurfaceType.Smooth
spawnPlatform.BottomSurface = Enum.SurfaceType.Smooth
spawnPlatform.Parent = workspace

-- Add spawn marker
local spawnMarker = Instance.new("Part")
spawnMarker.Name = "SpawnMarker"
spawnMarker.Anchored = true
spawnMarker.CanCollide = false
spawnMarker.Shape = Enum.PartType.Cylinder
spawnMarker.Size = Vector3.new(40, 1, 40)
spawnMarker.Position = Vector3.new(0, 5.5, 0)
spawnMarker.BrickColor = BrickColor.new("Bright yellow")
spawnMarker.Transparency = 0.5
spawnMarker.Parent = workspace

print("Environment decorated successfully!")