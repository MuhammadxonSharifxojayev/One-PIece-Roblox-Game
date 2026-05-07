-- ServerScriptService/EnemyAI.lua
-- Advanced enemy AI system for pirate game

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fruits = require(ReplicatedStorage:WaitForChild("Fruits"))
local Weapons = require(ReplicatedStorage:WaitForChild("Weapons"))

local EnemyAI = {}
EnemyAI.enemies = {}

-- Enemy type definitions
EnemyAI.EnemyTypes = {
    GRUNT = {
        name = "Grunt",
        health = 50,
        damage = 5,
        speed = 16,
        level = 1,
        rarity = "common",
        AI = "aggressive"
    },
    CAPTAIN = {
        name = "Captain",
        health = 150,
        damage = 15,
        speed = 18,
        level = 5,
        rarity = "rare",
        AI = "strategic"
    },
    SWORDSMAN = {
        name = "Swordsman",
        health = 100,
        damage = 20,
        speed = 20,
        level = 3,
        rarity = "uncommon",
        AI = "tactical"
    },
    MAGE = {
        name = "Mage",
        health = 80,
        damage = 25,
        speed = 14,
        level = 4,
        rarity = "uncommon",
        AI = "ranged"
    },
    BOSS = {
        name = "Boss",
        health = 500,
        damage = 50,
        speed = 20,
        level = 10,
        rarity = "legendary",
        AI = "boss"
    }
}

-- Create enemy instance
function EnemyAI:CreateEnemy(enemyType, position, islandName)
    local typeData = self.EnemyTypes[enemyType] or self.EnemyTypes.GRUNT
    
    local enemy = Instance.new("Model")
    enemy.Name = typeData.name
    
    local humanoidRootPart = Instance.new("Part")
    humanoidRootPart.Name = "HumanoidRootPart"
    humanoidRootPart.Shape = Enum.PartType.Ball
    humanoidRootPart.Size = Vector3.new(2, 2, 2)
    humanoidRootPart.Position = position
    humanoidRootPart.CanCollide = false
    humanoidRootPart.Parent = enemy
    
    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth = typeData.health
    humanoid.Health = typeData.health
    humanoid.Parent = enemy
    
    -- Store AI data
    local aiData = Instance.new("Folder")
    aiData.Name = "AIData"
    aiData.Parent = enemy
    
    local typeValue = Instance.new("StringValue")
    typeValue.Name = "Type"
    typeValue.Value = enemyType
    typeValue.Parent = aiData
    
    local healthValue = Instance.new("NumberValue")
    healthValue.Name = "MaxHealth"
    healthValue.Value = typeData.health
    healthValue.Parent = aiData
    
    local damageValue = Instance.new("NumberValue")
    damageValue.Name = "Damage"
    damageValue.Value = typeData.damage
    damageValue.Parent = aiData
    
    local levelValue = Instance.new("NumberValue")
    levelValue.Name = "Level"
    levelValue.Value = typeData.level
    levelValue.Parent = aiData
    
    local islandValue = Instance.new("StringValue")
    islandValue.Name = "Island"
    islandValue.Value = islandName or "Unknown"
    islandValue.Parent = aiData
    
    local fruit = Fruits.RollFruit()
    local fruitValue = Instance.new("StringValue")
    fruitValue.Name = "Fruit"
    fruitValue.Value = fruit.name
    fruitValue.Parent = aiData
    
    enemy.Parent = workspace
    
    -- AI behavior loop
    self:InitializeAI(enemy, typeData)
    
    table.insert(self.enemies, enemy)
    return enemy
end

-- Initialize AI behavior
function EnemyAI:InitializeAI(enemy, typeData)
    local humanoid = enemy:WaitForChild("Humanoid")
    local humanoidRootPart = enemy:WaitForChild("HumanoidRootPart")
    local aiData = enemy:WaitForChild("AIData")
    
    spawn(function()
        local lastAttack = 0
        local attackCooldown = 2
        
        while humanoid.Health > 0 do
            wait(0.1)
            
            -- Find nearest player target
            local target = nil
            local targetDistance = 100
            
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local distance = (humanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                    if distance < targetDistance then
                        target = player.Character
                        targetDistance = distance
                    end
                end
            end
            
            if target and targetDistance < 150 then
                local targetPos = target:FindFirstChild("HumanoidRootPart").Position
                
                -- Move towards target
                humanoid:MoveTo(targetPos)
                
                -- Attack if in range
                if targetDistance < 20 and tick() - lastAttack > attackCooldown then
                    self:EnemyAttack(enemy, target, aiData)
                    lastAttack = tick()
                end
            else
                -- Patrol behavior - move randomly
                local randomPos = humanoidRootPart.Position + Vector3.new(
                    math.random(-30, 30),
                    0,
                    math.random(-30, 30)
                )
                humanoid:MoveTo(randomPos)
            end
        end
        
        -- Enemy defeated
        enemy:Destroy()
        table.remove(self.enemies, table.find(self.enemies, enemy))
    end)
end

-- Enemy attack
function EnemyAI:EnemyAttack(enemy, target, aiData)
    local damage = aiData:FindFirstChild("Damage").Value
    local targetHumanoid = target:FindFirstChild("Humanoid")
    
    if targetHumanoid then
        targetHumanoid:TakeDamage(damage)
    end
end

-- Spawn enemies on island
function EnemyAI:SpawnIslandEnemies(islandName, count, types)
    types = types or {"GRUNT", "SWORDSMAN"}
    local basePosition = Vector3.new(0, 5, 0)
    
    for i = 1, count do
        local enemyType = types[math.random(1, #types)]
        local spawnPos = basePosition + Vector3.new(
            math.random(-50, 50),
            0,
            math.random(-50, 50)
        )
        
        self:CreateEnemy(enemyType, spawnPos, islandName)
        wait(0.5)
    end
end

return EnemyAI

-- Spawn some enemies
for i = 1, 5 do
    CreateEnemy(Vector3.new(math.random(-50, 50), 5, math.random(-50, 50)))
end