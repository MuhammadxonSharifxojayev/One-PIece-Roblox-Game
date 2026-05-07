-- StarterGui/CharacterSelection.lua
-- LocalScript to display One Piece crew and character selection

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local Characters = require(ReplicatedStorage:WaitForChild("Characters"))

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "OnePieceCharacterSelection"
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0.9, 0, 0.9, 0)
frame.Position = UDim2.new(0.05, 0, 0.05, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.08, 0)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "One Piece Character Selection"
title.TextColor3 = Color3.fromRGB(255, 240, 160)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, 0, 0.9, 0)
scrollFrame.Position = UDim2.new(0, 0, 0.1, 0)
scrollFrame.CanvasSize = UDim2.new(0, 0, 6, 0)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 8
scrollFrame.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.FillDirection = Enum.FillDirection.Vertical
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scrollFrame

for crewName, members in pairs(Characters.Crews) do
    local crewHeader = Instance.new("Frame")
    crewHeader.Size = UDim2.new(1, 0, 0, 40)
    crewHeader.BackgroundColor3 = Color3.fromRGB(45, 45, 70)
    crewHeader.BorderSizePixel = 0
    crewHeader.Parent = scrollFrame

    local crewLabel = Instance.new("TextLabel")
    crewLabel.Size = UDim2.new(1, 0, 1, 0)
    crewLabel.BackgroundTransparency = 1
    crewLabel.Text = crewName .. " Crew"
    crewLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
    crewLabel.TextScaled = true
    crewLabel.Font = Enum.Font.GothamBold
    crewLabel.Parent = crewHeader

    for _, member in ipairs(members) do
        local characterButton = Instance.new("TextButton")
        characterButton.Size = UDim2.new(1, 0, 0, 36)
        characterButton.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        characterButton.BorderSizePixel = 0
        characterButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        characterButton.Font = Enum.Font.Gotham
        characterButton.TextScaled = false
        local subtitle = member.role or "Member"
        characterButton.Text = member.name .. " — " .. subtitle
        characterButton.Parent = scrollFrame

        characterButton.MouseButton1Click:Connect(function()
            local selectEvent = ReplicatedStorage:WaitForChild("SelectCharacter")
            selectEvent:FireServer(member)
            screenGui:Destroy()
        end)
    end
end
