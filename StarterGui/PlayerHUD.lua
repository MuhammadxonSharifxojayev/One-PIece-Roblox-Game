-- StarterGui/PlayerHUD.lua
-- Main HUD displaying health, energy, level, abilities

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create main HUD
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MainHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Health Bar Background
local healthBg = Instance.new("Frame")
healthBg.Name = "HealthBg"
healthBg.Size = UDim2.new(0, 200, 0, 20)
healthBg.Position = UDim2.new(0.02, 0, 0.05, 0)
healthBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
healthBg.BorderColor3 = Color3.fromRGB(200, 0, 0)
healthBg.BorderSizePixel = 2
healthBg.Parent = screenGui

local healthBar = Instance.new("Frame")
healthBar.Name = "HealthBar"
healthBar.Size = UDim2.new(1, 0, 1, 0)
healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
healthBar.BorderSizePixel = 0
healthBar.Parent = healthBg

local healthLabel = Instance.new("TextLabel")
healthLabel.Name = "HealthLabel"
healthLabel.Size = UDim2.new(1, 0, 1, 0)
healthLabel.BackgroundTransparency = 1
healthLabel.Text = "100/100"
healthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
healthLabel.TextScaled = true
healthLabel.Font = Enum.Font.GothamBold
healthLabel.Parent = healthBg

-- Energy Bar
local energyBg = Instance.new("Frame")
energyBg.Name = "EnergyBg"
energyBg.Size = UDim2.new(0, 200, 0, 20)
energyBg.Position = UDim2.new(0.02, 0, 0.08, 0)
energyBg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
energyBg.BorderColor3 = Color3.fromRGB(0, 100, 255)
energyBg.BorderSizePixel = 2
energyBg.Parent = screenGui

local energyBar = Instance.new("Frame")
energyBar.Name = "EnergyBar"
energyBar.Size = UDim2.new(1, 0, 1, 0)
energyBar.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
energyBar.BorderSizePixel = 0
energyBar.Parent = energyBg

local energyLabel = Instance.new("TextLabel")
energyLabel.Name = "EnergyLabel"
energyLabel.Size = UDim2.new(1, 0, 1, 0)
energyLabel.BackgroundTransparency = 1
energyLabel.Text = "80/80"
energyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
energyLabel.TextScaled = true
energyLabel.Font = Enum.Font.GothamBold
energyLabel.Parent = energyBg

-- Level and Stats Display
local statsFrame = Instance.new("Frame")
statsFrame.Name = "StatsFrame"
statsFrame.Size = UDim2.new(0, 150, 0, 120)
statsFrame.Position = UDim2.new(0.02, 0, 0.12, 0)
statsFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
statsFrame.BorderColor3 = Color3.fromRGB(100, 100, 200)
statsFrame.BorderSizePixel = 2
statsFrame.Parent = screenGui

local levelLabel = Instance.new("TextLabel")
levelLabel.Name = "LevelLabel"
levelLabel.Size = UDim2.new(1, 0, 0.3, 0)
levelLabel.Position = UDim2.new(0, 0, 0, 0)
levelLabel.BackgroundTransparency = 1
levelLabel.Text = "Level: 1"
levelLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
levelLabel.TextScaled = true
levelLabel.Font = Enum.Font.GothamBold
levelLabel.Parent = statsFrame

local strengthLabel = Instance.new("TextLabel")
strengthLabel.Name = "StrengthLabel"
strengthLabel.Size = UDim2.new(1, 0, 0.2, 0)
strengthLabel.Position = UDim2.new(0, 0, 0.3, 0)
strengthLabel.BackgroundTransparency = 1
strengthLabel.Text = "STR: 15"
strengthLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
strengthLabel.TextSize = 14
strengthLabel.Font = Enum.Font.Gotham
strengthLabel.Parent = statsFrame

local defenseLabel = Instance.new("TextLabel")
defenseLabel.Name = "DefenseLabel"
defenseLabel.Size = UDim2.new(1, 0, 0.2, 0)
defenseLabel.Position = UDim2.new(0, 0, 0.5, 0)
defenseLabel.BackgroundTransparency = 1
defenseLabel.Text = "DEF: 10"
defenseLabel.TextColor3 = Color3.fromRGB(100, 150, 255)
defenseLabel.TextSize = 14
defenseLabel.Font = Enum.Font.Gotham
defenseLabel.Parent = statsFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Name = "SpeedLabel"
speedLabel.Size = UDim2.new(1, 0, 0.2, 0)
speedLabel.Position = UDim2.new(0, 0, 0.7, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "SPD: 15"
speedLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
speedLabel.TextSize = 14
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = statsFrame

-- Ability Icons
local abilityFrame = Instance.new("Frame")
abilityFrame.Name = "AbilityFrame"
abilityFrame.Size = UDim2.new(0, 300, 0, 80)
abilityFrame.Position = UDim2.new(0.5, -150, 0.93, 0)
abilityFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
abilityFrame.BorderColor3 = Color3.fromRGB(150, 100, 200)
abilityFrame.BorderSizePixel = 2
abilityFrame.Parent = screenGui

-- Ability buttons
local abilities = {
    {key = "X", name = "Basic", color = Color3.fromRGB(200, 200, 200)},
    {key = "C", name = "Light", color = Color3.fromRGB(255, 200, 0)},
    {key = "V", name = "Heavy", color = Color3.fromRGB(255, 100, 0)},
    {key = "Z", name = "Ultimate", color = Color3.fromRGB(255, 0, 200)}
}

for i, ability in ipairs(abilities) do
    local abilityBtn = Instance.new("Frame")
    abilityBtn.Name = ability.name .. "Btn"
    abilityBtn.Size = UDim2.new(0, 60, 0, 60)
    abilityBtn.Position = UDim2.new(0.05 + (i-1) * 0.25, 0, 0.1, 0)
    abilityBtn.BackgroundColor3 = ability.color
    abilityBtn.BorderSizePixel = 2
    abilityBtn.Parent = abilityFrame
    
    local keyLabel = Instance.new("TextLabel")
    keyLabel.Name = "KeyLabel"
    keyLabel.Size = UDim2.new(1, 0, 0.5, 0)
    keyLabel.BackgroundTransparency = 1
    keyLabel.Text = ability.key
    keyLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
    keyLabel.TextScaled = true
    keyLabel.Font = Enum.Font.GothamBold
    keyLabel.Parent = abilityBtn
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
    nameLabel.Position = UDim2.new(0, 0, 0.5, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = ability.name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextScaled = true
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.Parent = abilityBtn
end

-- Info text
local infoLabel = Instance.new("TextLabel")
infoLabel.Name = "InfoLabel"
infoLabel.Size = UDim2.new(0.3, 0, 0.1, 0)
infoLabel.Position = UDim2.new(0.02, 0, 0.85, 0)
infoLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
infoLabel.BorderColor3 = Color3.fromRGB(100, 200, 100)
infoLabel.BorderSizePixel = 2
infoLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
infoLabel.TextScaled = true
infoLabel.Font = Enum.Font.Gotham
infoLabel.Text = "Ready for battle!"
infoLabel.Parent = screenGui

-- Update HUD every frame
RunService.RenderStepped:Connect(function()
    -- Update will be called from main game script
end)

return screenGui
