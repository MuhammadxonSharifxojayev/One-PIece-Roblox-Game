-- ServerScriptService/BossVisualSpawner.lua
-- Spawns boss models with visual effects

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IslandBosses = require(ReplicatedStorage.IslandBosses)
local Islands = require(ReplicatedStorage.Islands)

local function CreateBossPart(bossName, islandPosition)
    -- Create boss body with professional look
    local bossPart = Instance.new("Part")
    bossPart.Name = bossName
    bossPart.Anchored = true
    bossPart.CanCollide = true
    bossPart.Size = Vector3.new(5, 8, 5)
    bossPart.Position = islandPosition + Vector3.new(0, 15, 0)
    bossPart.BrickColor = BrickColor.new("Dark red")
    bossPart.Material = Enum.Material.Neon
    bossPart.TopSurface = Enum.SurfaceType.Smooth
    bossPart.BottomSurface = Enum.SurfaceType.Smooth
    
    -- Add humanoid
    local humanoid = Instance.new("Humanoid")
    humanoid.Parent = bossPart
    humanoid.MaxHealth = 100
    humanoid.Health = 100
    
    -- Add boss name tag
    local bossTag = Instance.new("SurfaceGui")
    bossTag.Adornee = bossPart
    bossTag.Face = Enum.NormalId.Front
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0.3, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = bossName
    nameLabel.TextColor3 = Color3.new(1, 0, 0)
    nameLabel.TextScaled = true
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.Parent = bossTag
    
    local healthLabel = Instance.new("TextLabel")
    healthLabel.Size = UDim2.new(1, 0, 0.3, 0)
    healthLabel.Position = UDim2.new(0, 0, 0.3, 0)
    healthLabel.BackgroundTransparency = 1
    healthLabel.Text = "HP: " .. humanoid.Health .. "/100"
    healthLabel.TextColor3 = Color3.new(0, 1, 0)
    healthLabel.TextScaled = true
    healthLabel.Font = Enum.Font.GothamBold
    healthLabel.Parent = bossTag
    
    bossTag.Parent = bossPart
    
    -- Add glowing aura effect
    local aura = Instance.new("Part")
    aura.Name = "BossAura"
    aura.Shape = Enum.PartType.Ball
    aura.Anchored = true
    aura.CanCollide = false
    aura.Size = Vector3.new(15, 15, 15)
    aura.Position = bossPart.Position
    aura.BrickColor = BrickColor.new("Bright red")
    aura.Transparency = 0.7
    aura.Parent = bossPart
    
    -- Weld aura to boss
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = bossPart
    weld.Part1 = aura
    weld.Parent = aura
    
    bossPart.Parent = workspace
    
    -- Health bar update
    humanoid.HealthChanged:Connect(function()
        healthLabel.Text = "HP: " .. math.ceil(humanoid.Health) .. "/100"
    end)
    
    return bossPart
end

-- Spawn bosses on their islands
local spawnedBosses = {}
for _, island in ipairs(Islands.List) do
    if island.boss then
        local bossPart = CreateBossPart(island.boss, island.position)
        spawnedBosses[island.name] = bossPart
    end
end

print("Bosses spawned: " .. #spawnedBosses)