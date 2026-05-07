-- ServerScriptService/BossSystem.lua
-- Boss battle system with mechanics and rewards

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fruits = require(ReplicatedStorage:WaitForChild("Fruits"))
local Characters = require(ReplicatedStorage:WaitForChild("Characters"))
local IslandBosses = require(ReplicatedStorage:WaitForChild("IslandBosses"))

local BossSystem = {}
BossSystem.activeBosses = {}
BossSystem.bosses = IslandBosses.Bosses

-- Create boss encounter
function BossSystem:CreateBoss(bossName, spawnPosition)
    local bossData = IslandBosses.GetBossByName(bossName)
    if not bossData then return nil end
    
    local boss = Instance.new("Model")
    boss.Name = bossData.name
    
    local humanoidRootPart = Instance.new("Part")
    humanoidRootPart.Name = "HumanoidRootPart"
    humanoidRootPart.Shape = Enum.PartType.Ball
    humanoidRootPart.Size = Vector3.new(3, 3, 3)
    humanoidRootPart.Position = spawnPosition or Vector3.new(0, 10, 0)
    humanoidRootPart.CanCollide = false
    humanoidRootPart.Color = Color3.fromRGB(255, 100, 0)
    humanoidRootPart.Parent = boss
    
    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth = bossData.health
    humanoid.Health = bossData.health
    humanoid.Parent = boss
    
    -- Boss data
    local bossFolder = Instance.new("Folder")
    bossFolder.Name = "BossData"
    bossFolder.Parent = boss
    
    local nameValue = Instance.new("StringValue")
    nameValue.Name = "Name"
    nameValue.Value = bossData.name
    nameValue.Parent = bossFolder
    
    local descValue = Instance.new("StringValue")
    descValue.Name = "Description"
    descValue.Value = bossData.description
    descValue.Parent = bossFolder
    
    local levelValue = Instance.new("NumberValue")
    levelValue.Name = "Level"
    levelValue.Value = bossData.level
    levelValue.Parent = bossFolder
    
    local damageValue = Instance.new("NumberValue")
    damageValue.Name = "Damage"
    damageValue.Value = bossData.damage
    damageValue.Parent = bossFolder
    
    local rewardsFolder = Instance.new("Folder")
    rewardsFolder.Name = "Rewards"
    rewardsFolder.Parent = bossFolder
    
    local expValue = Instance.new("NumberValue")
    expValue.Name = "Experience"
    expValue.Value = bossData.rewards.experience
    expValue.Parent = rewardsFolder
    
    local bountyValue = Instance.new("NumberValue")
    bountyValue.Name = "Bounty"
    bountyValue.Value = bossData.rewards.bounty
    bountyValue.Parent = rewardsFolder
    
    boss.Parent = workspace
    
    -- Boss AI
    self:InitializeBossAI(boss, bossData)
    
    table.insert(self.activeBosses, boss)
    return boss
end

-- Boss AI behavior
function BossSystem:InitializeBossAI(boss, bossData)
    local humanoid = boss:WaitForChild("Humanoid")
    local humanoidRootPart = boss:WaitForChild("HumanoidRootPart")
    local bossFolder = boss:WaitForChild("BossData")
    
    spawn(function()
        local lastAttack = 0
        local lastSpecial = 0
        local specialCooldown = 5
        local phase = 1
        local startHealth = bossData.health
        
        while humanoid.Health > 0 do
            wait(0.1)
            
            -- Phase 2 at 50% health
            if humanoid.Health < startHealth * 0.5 and phase == 1 then
                phase = 2
                print(boss.Name .. " enters phase 2!")
            end
            
            -- Find nearest player
            local target = nil
            local targetDistance = 200
            
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local distance = (humanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                    if distance < targetDistance then
                        target = player.Character
                        targetDistance = distance
                    end
                end
            end
            
            if target then
                local targetPos = target:FindFirstChild("HumanoidRootPart").Position
                humanoid:MoveTo(targetPos)
                
                -- Regular attack
                if targetDistance < 30 and tick() - lastAttack > 1.5 then
                    self:BossAttack(boss, target, bossData)
                    lastAttack = tick()
                end
                
                -- Special abilities in phase 2
                if phase == 2 and tick() - lastSpecial > specialCooldown then
                    self:BossSpecialAttack(boss, target, bossData)
                    lastSpecial = tick()
                end
            else
                -- Patrol
                local randomPos = humanoidRootPart.Position + Vector3.new(
                    math.random(-40, 40),
                    0,
                    math.random(-40, 40)
                )
                humanoid:MoveTo(randomPos)
            end
        end
        
        -- Boss defeated - grant rewards
        if target then
            self:GrantBossRewards(target, boss)
        end
        
        boss:Destroy()
        table.remove(self.activeBosses, table.find(self.activeBosses, boss))
    end)
end

-- Boss regular attack
function BossSystem:BossAttack(boss, target, bossData)
    local targetHumanoid = target:FindFirstChild("Humanoid")
    if targetHumanoid then
        targetHumanoid:TakeDamage(bossData.damage)
    end
end

-- Boss special attack (phase 2)
function BossSystem:BossSpecialAttack(boss, target, bossData)
    local targetHumanoid = target:FindFirstChild("Humanoid")
    if targetHumanoid then
        -- Special attack with increased damage
        targetHumanoid:TakeDamage(bossData.damage * 1.5)
    end
end

-- Grant rewards to player for defeating boss
function BossSystem:GrantBossRewards(player, boss)
    local bossFolder = boss:FindFirstChild("BossData")
    if not bossFolder then return end
    
    local nameValue = bossFolder:FindFirstChild("Name")
    if not nameValue then return end
    
    local bossName = nameValue.Value
    
    -- Find boss loot table
    local bossData = IslandBosses.GetBossByName(bossName)
    
    if not bossData or not bossData.loot then return end
    
    -- Determine rewards based on loot table
    local gameData = player:FindFirstChild("GameData") or Instance.new("Folder")
    gameData.Name = "GameData"
    gameData.Parent = player
    
    for _, lootEntry in ipairs(bossData.loot) do
        local roll = math.random()
        
        -- Check if this loot drops based on chance
        if roll <= lootEntry.chance then
            if lootEntry.reward == "experience" then
                local expValue = gameData:FindFirstChild("Experience") or Instance.new("NumberValue")
                expValue.Name = "Experience"
                expValue.Value = expValue.Value + lootEntry.amount
                expValue.Parent = gameData
                print(player.Name .. " gained " .. lootEntry.amount .. " experience from " .. bossName)
                
            elseif lootEntry.reward == "bounty" then
                local bountyValue = gameData:FindFirstChild("Bounty") or Instance.new("NumberValue")
                bountyValue.Name = "Bounty"
                bountyValue.Value = bountyValue.Value + lootEntry.amount
                bountyValue.Parent = gameData
                print(player.Name .. " bounty increased by " .. lootEntry.amount)
                
            elseif lootEntry.reward == "beli" then
                local beliValue = gameData:FindFirstChild("Beli") or Instance.new("NumberValue")
                beliValue.Name = "Beli"
                beliValue.Value = beliValue.Value + lootEntry.amount
                beliValue.Parent = gameData
                print(player.Name .. " gained " .. lootEntry.amount .. " Beli")
                
            elseif lootEntry.reward == "fruit" then
                local fruit = Fruits.RollFruit()
                local fruitsFolder = gameData:FindFirstChild("Fruits") or Instance.new("Folder")
                fruitsFolder.Name = "Fruits"
                fruitsFolder.Parent = gameData
                
                local fruitValue = Instance.new("StringValue")
                fruitValue.Name = fruit.name
                fruitValue.Value = fruit.name
                fruitValue.Parent = fruitsFolder
                print(player.Name .. " received fruit: " .. fruit.name .. " from " .. bossName)
                
            elseif lootEntry.reward == "haki" then
                local hakiFolder = gameData:FindFirstChild("Haki") or Instance.new("Folder")
                hakiFolder.Name = "Haki"
                hakiFolder.Parent = gameData
                
                local hakiValue = Instance.new("NumberValue")
                hakiValue.Name = "HakiPoints"
                hakiValue.Value = (hakiValue.Value or 0) + lootEntry.amount
                hakiValue.Parent = hakiFolder
                print(player.Name .. " gained " .. lootEntry.amount .. " Haki points from " .. bossName)
                
            elseif lootEntry.reward == "weapon" then
                local weaponsFolder = gameData:FindFirstChild("Weapons") or Instance.new("Folder")
                weaponsFolder.Name = "Weapons"
                weaponsFolder.Parent = gameData
                
                local weaponValue = Instance.new("StringValue")
                weaponValue.Name = "BossWeapon_" .. bossName
                weaponValue.Value = bossName .. " Weapon"
                weaponValue.Parent = weaponsFolder
                print(player.Name .. " received special weapon from " .. bossName)
                
            elseif lootEntry.reward == "nothing" then
                print(player.Name .. " received nothing from " .. bossName .. " (unlucky!)")
            end
        end
    end
end

return BossSystem
