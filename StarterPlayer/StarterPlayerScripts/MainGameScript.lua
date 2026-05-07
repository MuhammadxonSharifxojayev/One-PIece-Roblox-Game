-- StarterPlayer/StarterPlayerScripts/MainGameScript.lua
-- Main client-side game initialization

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Fruits = require(ReplicatedStorage:WaitForChild("Fruits"))
local Characters = require(ReplicatedStorage:WaitForChild("Characters"))
local CutscenePlayer = require(ReplicatedStorage:WaitForChild("CutscenePlayer")) or {}

-- Get remote events
local SelectCharacterEvent = ReplicatedStorage:WaitForChild("SelectCharacter")
local RollFruitEvent = ReplicatedStorage:WaitForChild("RollFruit")
local StartGameplayEvent = ReplicatedStorage:WaitForChild("StartGameplay")

-- Game state
local gameState = {
    character = nil,
    fruit = nil,
    isInGame = false
}

-- Listen for fruit roll
if RollFruitEvent then
    RollFruitEvent.OnClientEvent:Connect(function(fruit)
        print("🎲 You rolled: " .. fruit.name .. " (" .. fruit.rarity .. ")")
        gameState.fruit = fruit
        
        -- Show cutscene
        if CutscenePlayer and CutscenePlayer.Play then
            CutscenePlayer:Play("FruitConsumption")
        end
    end)
end

-- Listen for gameplay start
if StartGameplayEvent then
    StartGameplayEvent.OnClientEvent:Connect(function(fruit)
        gameState.isInGame = true
        print("⚔️ Battle mode activated!")
        
        -- Initialize HUD
        local hud = require(ReplicatedStorage:WaitForChild("PlayerHUD")) or script.Parent:WaitForChild("PlayerHUD")
        
        -- Initialize combat
        local combat = require(script.Parent:WaitForChild("CombatSystem"))
        combat:SetFruit(fruit)
        
        -- Show gameplay message
        local infoLabel = playerGui:FindFirstChild("MainHUD") and playerGui.MainHUD:FindFirstChild("InfoLabel")
        if infoLabel then
            infoLabel.Text = "🎪 Fruit: " .. fruit.name
        end
    end)
end

-- Wait for character selection first
task.wait(0.5)

-- If character selection hasn't happened, show it
if not gameState.character then
    print("Waiting for character selection...")
end

-- Main game loop
local lastFrameTime = tick()
RunService.RenderStepped:Connect(function()
    if not gameState.isInGame then return end
    
    local deltaTime = tick() - lastFrameTime
    lastFrameTime = tick()
    
    -- Update game state
end)

print("✅ Main game script loaded!")
