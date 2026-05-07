-- StarterGui/GUIBuilder.lua
-- Professional UI System for One Piece Game

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Characters = require(ReplicatedStorage.Characters)
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Professional Color Scheme
local Colors = {
    Primary = Color3.fromRGB(31, 37, 50),      -- Dark navy
    Secondary = Color3.fromRGB(255, 127, 0),  -- One Piece Orange
    Accent = Color3.fromRGB(255, 215, 0),     -- Gold
    Success = Color3.fromRGB(46, 204, 113),   -- Green
    Danger = Color3.fromRGB(231, 76, 60),     -- Red
    Light = Color3.fromRGB(236, 240, 241),    -- Light gray
    Dark = Color3.fromRGB(44, 62, 80)         -- Dark gray
}

local Fonts = {
    Title = Enum.Font.GothamBold,
    Header = Enum.Font.GothamSemibold,
    Normal = Enum.Font.Gotham,
    Small = Enum.Font.GothamMedium
}

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MainGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- ==================== CHARACTER SELECTION SCREEN ====================
local function CreateCharacterSelectionScreen()
    local selectionFrame = Instance.new("Frame")
    selectionFrame.Name = "CharacterSelectionFrame"
    selectionFrame.Size = UDim2.new(1, 0, 1, 0)
    selectionFrame.BackgroundColor3 = Colors.Primary
    selectionFrame.BorderSizePixel = 0
    selectionFrame.Parent = screenGui
    
    -- Background gradient effect
    local bgGradient = Instance.new("UIGradient")
    bgGradient.Color = ColorSequence.new({Color3.new(0.1, 0.12, 0.16), Colors.Primary})
    bgGradient.Rotation = 45
    bgGradient.Parent = selectionFrame
    
    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Size = UDim2.new(1, 0, 0, 120)
    titleLabel.Position = UDim2.new(0, 0, 0.05, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "ONE PIECE"
    titleLabel.TextColor3 = Colors.Secondary
    titleLabel.TextSize = 72
    titleLabel.Font = Fonts.Title
    titleLabel.Parent = selectionFrame
    
    -- Subtitle
    local subtitleLabel = Instance.new("TextLabel")
    subtitleLabel.Name = "Subtitle"
    subtitleLabel.Size = UDim2.new(1, 0, 0, 50)
    subtitleLabel.Position = UDim2.new(0, 0, 0.15, 0)
    subtitleLabel.BackgroundTransparency = 1
    subtitleLabel.Text = "PIRATE ADVENTURE"
    subtitleLabel.TextColor3 = Colors.Accent
    subtitleLabel.TextSize = 32
    subtitleLabel.Font = Fonts.Header
    subtitleLabel.Parent = selectionFrame
    
    -- Divider line
    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(0.3, 0, 0, 3)
    divider.Position = UDim2.new(0.35, 0, 0.22, 0)
    divider.BackgroundColor3 = Colors.Secondary
    divider.BorderSizePixel = 0
    divider.Parent = selectionFrame
    
    -- Scroll frame for characters
    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Name = "CharacterScroll"
    scrollFrame.Size = UDim2.new(0.85, 0, 0.55, 0)
    scrollFrame.Position = UDim2.new(0.075, 0, 0.28, 0)
    scrollFrame.BackgroundColor3 = Color3.fromRGB(44, 62, 80)
    scrollFrame.BorderColor3 = Colors.Secondary
    scrollFrame.BorderSizePixel = 3
    scrollFrame.CanvasSize = UDim2.new(0, 0, 2, 0)
    scrollFrame.ScrollBarThickness = 12
    scrollFrame.ScrollBarImageColor3 = Colors.Secondary
    scrollFrame.Parent = selectionFrame
    
    -- Rounded corners
    local scrollCorner = Instance.new("UICorner")
    scrollCorner.CornerRadius = UDim.new(0, 12)
    scrollCorner.Parent = scrollFrame
    
    -- UIListLayout for scrolling
    local listLayout = Instance.new("UIListLayout")
    listLayout.Parent = scrollFrame
    listLayout.Padding = UDim.new(0, 15)
    listLayout.FillDirection = Enum.FillDirection.Vertical
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    
    -- UIListLayout padding
    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 15)
    padding.PaddingRight = UDim.new(0, 15)
    padding.PaddingTop = UDim.new(0, 15)
    padding.PaddingBottom = UDim.new(0, 15)
    padding.Parent = scrollFrame
    
    -- Add characters to scroll frame
    local charIndex = 0
    for crewName, crew in pairs(Characters.Crews) do
        for _, charName in ipairs(crew.members) do
            charIndex = charIndex + 1
            
            local charButton = Instance.new("TextButton")
            charButton.Name = charName
            charButton.Size = UDim2.new(1, 0, 0, 80)
            charButton.BackgroundColor3 = Color3.fromRGB(52, 73, 94)
            charButton.BorderSizePixel = 0
            charButton.TextColor3 = Colors.Light
            charButton.Text = charName .. "\n" .. crewName
            charButton.TextSize = 16
            charButton.Font = Fonts.Header
            charButton.Parent = scrollFrame
            
            -- Add rounded corners
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 10)
            corner.Parent = charButton
            
            -- Add shadow/border effect
            local border = Instance.new("Frame")
            border.Name = "Border"
            border.Size = UDim2.new(1, 0, 1, 0)
            border.BackgroundColor3 = Colors.Secondary
            border.BorderSizePixel = 0
            border.ZIndex = 0
            border.Parent = charButton
            local borderCorner = Instance.new("UICorner")
            borderCorner.CornerRadius = UDim.new(0, 10)
            borderCorner.Parent = border
            charButton.ZIndex = 1
            
            -- Add hover effect with smooth animation
            charButton.MouseEnter:Connect(function()
                local tween = game:GetService("TweenService")
                local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                tween:Create(charButton, tweenInfo, {BackgroundColor3 = Colors.Secondary}):Play()
                tween:Create(charButton, tweenInfo, {TextColor3 = Color3.new(0, 0, 0)}):Play()
            end)
            charButton.MouseLeave:Connect(function()
                local tween = game:GetService("TweenService")
                local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                tween:Create(charButton, tweenInfo, {BackgroundColor3 = Color3.fromRGB(52, 73, 94)}):Play()
                tween:Create(charButton, tweenInfo, {TextColor3 = Colors.Light}):Play()
            end)
            
            -- Button click handler
            charButton.MouseButton1Click:Connect(function()
                local SelectCharacterEvent = ReplicatedStorage:WaitForChild("SelectCharacter")
                SelectCharacterEvent:FireServer(charName)
                
                -- Show professional confirmation screen
                selectionFrame:TweenSize(UDim2.new(0, 0, 1, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true)
                
                wait(0.5)
                selectionFrame.Visible = false
                
                local confirmFrame = Instance.new("Frame")
                confirmFrame.Name = "Confirmation"
                confirmFrame.Size = UDim2.new(1, 0, 1, 0)
                confirmFrame.BackgroundColor3 = Colors.Primary
                confirmFrame.BorderSizePixel = 0
                confirmFrame.Parent = screenGui
                
                local confirmGradient = Instance.new("UIGradient")
                confirmGradient.Color = ColorSequence.new({Colors.Primary, Color3.new(0.05, 0.1, 0.15)})
                confirmGradient.Rotation = -45
                confirmGradient.Parent = confirmFrame
                
                local confirmLabel = Instance.new("TextLabel")
                confirmLabel.Name = "ConfirmText"
                confirmLabel.Size = UDim2.new(1, 0, 0.3, 0)
                confirmLabel.Position = UDim2.new(0, 0, 0.35, 0)
                confirmLabel.BackgroundTransparency = 1
                confirmLabel.Text = charName
                confirmLabel.TextColor3 = Colors.Secondary
                confirmLabel.TextSize = 56
                confirmLabel.Font = Fonts.Title
                confirmLabel.Parent = confirmFrame
                
                local loadingLabel = Instance.new("TextLabel")
                loadingLabel.Name = "LoadingText"
                loadingLabel.Size = UDim2.new(1, 0, 0.1, 0)
                loadingLabel.Position = UDim2.new(0, 0, 0.65, 0)
                loadingLabel.BackgroundTransparency = 1
                loadingLabel.Text = "Embarking on adventure..."
                loadingLabel.TextColor3 = Colors.Accent
                loadingLabel.TextSize = 24
                loadingLabel.Font = Fonts.Normal
                loadingLabel.Parent = confirmFrame
            end)
        end
    end
    
    return selectionFrame
end

-- ==================== IN-GAME HUD ====================
local function CreateGameHUD()
    local hudFrame = Instance.new("Frame")
    hudFrame.Name = "GameHUD"
    hudFrame.Size = UDim2.new(1, 0, 1, 0)
    hudFrame.BackgroundTransparency = 1
    hudFrame.Visible = false
    hudFrame.Parent = screenGui
    
    -- Health Bar (Top Left)
    local healthContainer = Instance.new("Frame")
    healthContainer.Name = "HealthContainer"
    healthContainer.Size = UDim2.new(0.2, 0, 0, 50)
    healthContainer.Position = UDim2.new(0.02, 0, 0.02, 0)
    healthContainer.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    healthContainer.BorderColor3 = Color3.fromRGB(200, 0, 0)
    healthContainer.BorderSizePixel = 2
    healthContainer.Parent = hudFrame
    
    local healthLabel = Instance.new("TextLabel")
    healthLabel.Name = "HealthLabel"
    healthLabel.Size = UDim2.new(1, 0, 0, 20)
    healthLabel.BackgroundTransparency = 1
    healthLabel.Text = "HP: 100/100"
    healthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    healthLabel.TextSize = 14
    healthLabel.Font = Enum.Font.SourceSansBold
    healthLabel.Parent = healthContainer
    
    local healthBar = Instance.new("Frame")
    healthBar.Name = "HealthBar"
    healthBar.Size = UDim2.new(1, 0, 0, 20)
    healthBar.Position = UDim2.new(0, 0, 0, 20)
    healthBar.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    healthBar.BorderSizePixel = 0
    healthBar.Parent = healthContainer
    
    -- Experience Bar (Top Center)
    local expContainer = Instance.new("Frame")
    expContainer.Name = "ExpContainer"
    expContainer.Size = UDim2.new(0.3, 0, 0, 50)
    expContainer.Position = UDim2.new(0.35, 0, 0.02, 0)
    expContainer.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    expContainer.BorderColor3 = Color3.fromRGB(0, 150, 255)
    expContainer.BorderSizePixel = 2
    expContainer.Parent = hudFrame
    
    local expLabel = Instance.new("TextLabel")
    expLabel.Name = "ExpLabel"
    expLabel.Size = UDim2.new(1, 0, 0, 20)
    expLabel.BackgroundTransparency = 1
    expLabel.Text = "EXP: 0/1000"
    expLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    expLabel.TextSize = 14
    expLabel.Font = Enum.Font.SourceSansBold
    expLabel.Parent = expContainer
    
    local expBar = Instance.new("Frame")
    expBar.Name = "ExpBar"
    expBar.Size = UDim2.new(1, 0, 0, 20)
    expBar.Position = UDim2.new(0, 0, 0, 20)
    expBar.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    expBar.BorderSizePixel = 0
    expBar.Parent = expContainer
    
    -- Level Display (Top Right)
    local levelFrame = Instance.new("Frame")
    levelFrame.Name = "LevelFrame"
    levelFrame.Size = UDim2.new(0.15, 0, 0, 50)
    levelFrame.Position = UDim2.new(0.83, 0, 0.02, 0)
    levelFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    levelFrame.BorderColor3 = Color3.fromRGB(255, 215, 0)
    levelFrame.BorderSizePixel = 2
    levelFrame.Parent = hudFrame
    
    local levelLabel = Instance.new("TextLabel")
    levelLabel.Name = "LevelLabel"
    levelLabel.Size = UDim2.new(1, 0, 1, 0)
    levelLabel.BackgroundTransparency = 1
    levelLabel.Text = "Level: 1"
    levelLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    levelLabel.TextSize = 20
    levelLabel.Font = Enum.Font.SourceSansBold
    levelLabel.Parent = levelFrame
    
    -- Island Info (Bottom Left)
    local islandInfoFrame = Instance.new("Frame")
    islandInfoFrame.Name = "IslandInfo"
    islandInfoFrame.Size = UDim2.new(0.25, 0, 0, 80)
    islandInfoFrame.Position = UDim2.new(0.02, 0, 0.88, 0)
    islandInfoFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    islandInfoFrame.BorderColor3 = Color3.fromRGB(100, 200, 100)
    islandInfoFrame.BorderSizePixel = 2
    islandInfoFrame.Parent = hudFrame
    
    local islandLabel = Instance.new("TextLabel")
    islandLabel.Name = "IslandLabel"
    islandLabel.Size = UDim2.new(1, 0, 1, 0)
    islandLabel.BackgroundTransparency = 1
    islandLabel.Text = "Current Island: Start\nBoss: Waiting..."
    islandLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    islandLabel.TextSize = 14
    islandLabel.Font = Enum.Font.SourceSans
    islandLabel.TextWrapped = true
    islandLabel.Parent = islandInfoFrame
    
    -- Minimap (Bottom Right)
    local minimapFrame = Instance.new("Frame")
    minimapFrame.Name = "Minimap"
    minimapFrame.Size = UDim2.new(0.2, 0, 0.15, 0)
    minimapFrame.Position = UDim2.new(0.78, 0, 0.83, 0)
    minimapFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    minimapFrame.BorderColor3 = Color3.fromRGB(150, 150, 150)
    minimapFrame.BorderSizePixel = 2
    minimapFrame.Parent = hudFrame
    
    local minimapLabel = Instance.new("TextLabel")
    minimapLabel.Name = "MinimapLabel"
    minimapLabel.Size = UDim2.new(1, 0, 1, 0)
    minimapLabel.BackgroundTransparency = 1
    minimapLabel.Text = "MINIMAP\n[Map Here]"
    minimapLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    minimapLabel.TextSize = 12
    minimapLabel.Font = Enum.Font.SourceSans
    minimapLabel.Parent = minimapFrame
    
    -- Travel Button (Bottom Center)
    local travelButton = Instance.new("TextButton")
    travelButton.Name = "TravelButton"
    travelButton.Size = UDim2.new(0.15, 0, 0, 50)
    travelButton.Position = UDim2.new(0.425, 0, 0.93, 0)
    travelButton.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    travelButton.BorderColor3 = Color3.fromRGB(255, 255, 255)
    travelButton.BorderSizePixel = 2
    travelButton.Text = "Travel"
    travelButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    travelButton.TextSize = 18
    travelButton.Font = Enum.Font.SourceSansBold
    travelButton.Parent = hudFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = travelButton
    
    travelButton.MouseEnter:Connect(function()
        travelButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    end)
    travelButton.MouseLeave:Connect(function()
        travelButton.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    end)
    
    travelButton.MouseButton1Click:Connect(function()
        local travelEvent = ReplicatedStorage:WaitForChild("TravelToIsland")
        travelEvent:FireServer("Random")
    end)
    
    return hudFrame, {
        health = healthLabel,
        exp = expLabel,
        level = levelLabel,
        island = islandLabel
    }
end

-- ==================== MAIN EXECUTION ====================

-- Create both screens
local selectionScreen = CreateCharacterSelectionScreen()
local hudScreen, hudElements = CreateGameHUD()

-- Listen for character selection to switch screens
ReplicatedStorage:WaitForChild("StartGameplay").OnClientEvent:Connect(function(characterName)
    selectionScreen.Visible = false
    hudScreen.Visible = true
    hudElements.island.Text = "Current Island: Starting\nPreparing for adventure..."
end)

print("GUI loaded successfully!")