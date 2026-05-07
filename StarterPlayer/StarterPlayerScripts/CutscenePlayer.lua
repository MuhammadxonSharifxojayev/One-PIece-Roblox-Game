-- StarterPlayer/StarterPlayerScripts/CutscenePlayer.lua
-- Handles cutscene playback and story progression

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local playerGui = player:WaitForChild("PlayerGui")

local CutscenePlayer = {}
CutscenePlayer.isPlaying = false
CutscenePlayer.currentCutscene = nil

-- Define available cutscenes
local Cutscenes = {
    Intro = {
        name = "Welcome to One Piece",
        duration = 15,
        dialogue = {
            { time = 1, text = "Welcome to the Grand Line!", character = "Narrator" },
            { time = 5, text = "Choose your path and become the strongest pirate!", character = "Narrator" },
            { time = 10, text = "Adventure awaits...", character = "Narrator" },
        },
    },
    FirstCrew = {
        name = "Join Your First Crew",
        duration = 12,
        dialogue = {
            { time = 1, text = "You have joined a new crew!", character = "Captain" },
            { time = 6, text = "Welcome aboard, nakama!", character = "Captain" },
        },
    },
    IslandArrival = {
        name = "Island Arrival",
        duration = 8,
        dialogue = {
            { time = 1, text = "We have arrived at the island!", character = "Lookout" },
            { time = 5, text = "Time to explore and train!", character = "Lookout" },
        },
    },
    BossFight = {
        name = "Boss Encounter",
        duration = 10,
        dialogue = {
            { time = 1, text = "A powerful enemy appears!", character = "Narrator" },
            { time = 5, text = "Prepare yourself for battle!", character = "Narrator" },
        },
    },
}

-- Create cutscene GUI
local function createCutsceneGui()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CutsceneGui"
    screenGui.Parent = playerGui
    
    local dialogueFrame = Instance.new("Frame")
    dialogueFrame.Name = "DialogueFrame"
    dialogueFrame.Size = UDim2.new(1, 0, 0.2, 0)
    dialogueFrame.Position = UDim2.new(0, 0, 0.8, 0)
    dialogueFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    dialogueFrame.BackgroundTransparency = 0.3
    dialogueFrame.BorderSizePixel = 0
    dialogueFrame.Parent = screenGui
    
    local characterLabel = Instance.new("TextLabel")
    characterLabel.Name = "CharacterLabel"
    characterLabel.Size = UDim2.new(0.3, 0, 0.3, 0)
    characterLabel.Position = UDim2.new(0.02, 0, 0.1, 0)
    characterLabel.BackgroundTransparency = 1
    characterLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
    characterLabel.TextScaled = true
    characterLabel.Font = Enum.Font.GothamBold
    characterLabel.Parent = dialogueFrame
    
    local dialogueLabel = Instance.new("TextLabel")
    dialogueLabel.Name = "DialogueLabel"
    dialogueLabel.Size = UDim2.new(0.96, 0, 0.6, 0)
    dialogueLabel.Position = UDim2.new(0.02, 0, 0.35, 0)
    dialogueLabel.BackgroundTransparency = 1
    dialogueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    dialogueLabel.TextScaled = true
    dialogueLabel.Font = Enum.Font.Gotham
    dialogueLabel.TextWrapped = true
    dialogueLabel.Parent = dialogueFrame
    
    local skipLabel = Instance.new("TextLabel")
    skipLabel.Name = "SkipLabel"
    skipLabel.Size = UDim2.new(0.2, 0, 0.2, 0)
    skipLabel.Position = UDim2.new(0.78, 0, 0.05, 0)
    skipLabel.BackgroundTransparency = 1
    skipLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    skipLabel.TextScaled = true
    skipLabel.Font = Enum.Font.Gotham
    skipLabel.Text = "(Press E to Skip)"
    skipLabel.Parent = dialogueFrame
    
    local progressBar = Instance.new("Frame")
    progressBar.Name = "ProgressBar"
    progressBar.Size = UDim2.new(1, 0, 0.08, 0)
    progressBar.Position = UDim2.new(0, 0, 1, 0)
    progressBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    progressBar.BorderSizePixel = 0
    progressBar.Parent = dialogueFrame
    
    local progressFill = Instance.new("Frame")
    progressFill.Name = "ProgressFill"
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    progressFill.BorderSizePixel = 0
    progressFill.Parent = progressBar
    
    return screenGui, dialogueLabel, characterLabel, progressFill
end

-- Play cutscene
function CutscenePlayer:Play(cutsceneName)
    if self.isPlaying then
        return
    end
    
    local cutscene = Cutscenes[cutsceneName]
    if not cutscene then
        warn("Cutscene '" .. cutsceneName .. "' not found")
        return
    end
    
    self.isPlaying = true
    self.currentCutscene = cutsceneName
    
    local screenGui, dialogueLabel, characterLabel, progressFill = createCutsceneGui()
    local startTime = tick()
    local elapsed = 0
    local skipped = false
    
    -- Skip input
    local skipConnection
    skipConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.E then
            skipped = true
            skipConnection:Disconnect()
        end
    end)
    
    -- Update loop
    local updateConnection
    updateConnection = RunService.RenderStepped:Connect(function()
        if skipped then
            screenGui:Destroy()
            updateConnection:Disconnect()
            self.isPlaying = false
            return
        end
        
        elapsed = tick() - startTime
        local progress = math.min(elapsed / cutscene.duration, 1)
        
        -- Update progress bar
        progressFill.Size = UDim2.new(progress, 0, 1, 0)
        
        -- Show dialogue
        for _, dialogue in ipairs(cutscene.dialogue) do
            if elapsed >= dialogue.time and elapsed < (dialogue.time + 4) then
                characterLabel.Text = dialogue.character
                dialogueLabel.Text = dialogue.text
                break
            end
        end
        
        -- Cutscene finished
        if progress >= 1 then
            screenGui:Destroy()
            updateConnection:Disconnect()
            self.isPlaying = false
        end
    end)
end

-- Quick cutscene trigger
local SelectCharacterEvent = ReplicatedStorage:WaitForChild("SelectCharacter")
SelectCharacterEvent.OnClientEvent:Connect(function(character)
    task.wait(1)
    CutscenePlayer:Play("Intro")
end)

return CutscenePlayer
