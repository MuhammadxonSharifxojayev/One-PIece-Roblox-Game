-- StarterGui/LoadingScreen.lua
-- Professional Loading Screen with smooth animations

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create main loading screen
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "LoadingScreen"
loadingGui.ResetOnSpawn = false
loadingGui.Parent = playerGui

-- Background
local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
background.BorderSizePixel = 0
background.Parent = loadingGui

-- Loading bar container
local loadingBarContainer = Instance.new("Frame")
loadingBarContainer.Name = "LoadingBarContainer"
loadingBarContainer.Size = UDim2.new(0.4, 0, 0.05, 0)
loadingBarContainer.Position = UDim2.new(0.3, 0, 0.45, 0)
loadingBarContainer.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
loadingBarContainer.BorderColor3 = Color3.fromRGB(255, 215, 0)
loadingBarContainer.BorderSizePixel = 2
loadingBarContainer.Parent = background

-- Progress bar
local progressBar = Instance.new("Frame")
progressBar.Name = "ProgressBar"
progressBar.Size = UDim2.new(0, 0, 1, 0)
progressBar.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
progressBar.BorderSizePixel = 0
progressBar.Parent = loadingBarContainer

-- Loading text
local loadingText = Instance.new("TextLabel")
loadingText.Name = "LoadingText"
loadingText.Size = UDim2.new(0.4, 0, 0.1, 0)
loadingText.Position = UDim2.new(0.3, 0, 0.35, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "ONE PIECE WORLD IS LOADING..."
loadingText.TextColor3 = Color3.fromRGB(255, 215, 0)
loadingText.TextSize = 24
loadingText.Font = Enum.Font.SourceSansBold
loadingText.Parent = background

-- Percentage text
local percentageLabel = Instance.new("TextLabel")
percentageLabel.Name = "PercentageLabel"
percentageLabel.Size = UDim2.new(0.4, 0, 0.05, 0)
percentageLabel.Position = UDim2.new(0.3, 0, 0.52, 0)
percentageLabel.BackgroundTransparency = 1
percentageLabel.Text = "0%"
percentageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
percentageLabel.TextSize = 18
percentageLabel.Font = Enum.Font.SourceSansBold
percentageLabel.Parent = background

-- Animate loading progress
local function SimulateLoading()
    for i = 0, 100, 5 do
        progressBar.Size = UDim2.new(i / 100, 0, 1, 0)
        percentageLabel.Text = i .. "%"
        wait(0.1)
    end
    wait(0.5)
    progressBar.Size = UDim2.new(1, 0, 1, 0)
    percentageLabel.Text = "100%"
    wait(1)
end

-- Fade out loading screen
local function FadeOutLoadingScreen()
    for i = 1, 0, -0.05 do
        background.BackgroundTransparency = 1 - i
        wait(0.05)
    end
    loadingGui.Visible = false
end

-- Title screen before loading
local function ShowTitleScreen()
    local titleFrame = Instance.new("Frame")
    titleFrame.Size = UDim2.new(1, 0, 1, 0)
    titleFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    titleFrame.BorderSizePixel = 0
    titleFrame.Parent = background
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, 0, 0.3, 0)
    titleLabel.Position = UDim2.new(0, 0, 0.2, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "ONE PIECE"
    titleLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    titleLabel.TextSize = 80
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.Parent = titleFrame
    
    local subtitleLabel = Instance.new("TextLabel")
    subtitleLabel.Size = UDim2.new(1, 0, 0.2, 0)
    subtitleLabel.Position = UDim2.new(0, 0, 0.5, 0)
    subtitleLabel.BackgroundTransparency = 1
    subtitleLabel.Text = "Pirate Adventure Game"
    subtitleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    subtitleLabel.TextSize = 36
    subtitleLabel.Font = Enum.Font.SourceSans
    subtitleLabel.Parent = titleFrame
    
    local pressAnyLabel = Instance.new("TextLabel")
    pressAnyLabel.Size = UDim2.new(1, 0, 0.1, 0)
    pressAnyLabel.Position = UDim2.new(0, 0, 0.75, 0)
    pressAnyLabel.BackgroundTransparency = 1
    pressAnyLabel.Text = "Click to Continue"
    pressAnyLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    pressAnyLabel.TextSize = 24
    pressAnyLabel.Font = Enum.Font.SourceSans
    pressAnyLabel.Parent = titleFrame
    
    -- Blinking effect
    while titleFrame.Parent do
        pressAnyLabel.TextTransparency = 0
        wait(0.7)
        pressAnyLabel.TextTransparency = 0.5
        wait(0.7)
    end
end

-- Start the sequence
print("Showing title screen...")
ShowTitleScreen()
wait(3)

print("Starting game loading...")
SimulateLoading()
FadeOutLoadingScreen()

print("Game loaded!")