-- StarterPlayer/StarterPlayerScripts/CombatSystem.lua
-- Advanced combat system with fruit abilities and progression

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local Combat = {}

-- Combat state
Combat.isAttacking = false
Combat.lastAttackTime = 0
Combat.comboCount = 0
Combat.currentFruit = nil
Combat.playerData = {}

-- Ability cooldowns
local abilityCooldowns = {}
local BASIC_ATTACK_COOLDOWN = 0.5
local ENERGY_COST_LIGHT = 10
local ENERGY_COST_HEAVY = 25
local ENERGY_COST_SPECIAL = 40

-- Initialize fruit abilities
function Combat:SetFruit(fruit)
    Combat.currentFruit = fruit
    Combat.abilities = {
        basic = { name = "Basic Attack", cooldown = 0.5, energyCost = 10, damage = 15 },
        light = { name = "Light Ability", cooldown = 3, energyCost = ENERGY_COST_LIGHT, damage = 30 },
        heavy = { name = "Heavy Ability", cooldown = 6, energyCost = ENERGY_COST_HEAVY, damage = 50 },
        special = { name = "Special Move", cooldown = 10, energyCost = ENERGY_COST_SPECIAL, damage = 100 }
    }
    
    if fruit.power then
        for key, ability in pairs(Combat.abilities) do
            ability.damage = ability.damage + (fruit.power * 0.5)
        end
    end
    
    print("Fruit ability set: " .. fruit.name .. " (Power: " .. fruit.power .. ")")
end

-- Basic melee attack
function Combat:BasicAttack()
    if Combat.isAttacking then return end
    
    local now = tick()
    if now - Combat.lastAttackTime > BASIC_ATTACK_COOLDOWN then
        Combat.isAttacking = true
        Combat.lastAttackTime = now
        
        -- Create hitbox
        local hitbox = Instance.new("Part")
        hitbox.Shape = Enum.PartType.Ball
        hitbox.Size = Vector3.new(5, 5, 5)
        hitbox.CanCollide = false
        hitbox.CFrame = rootPart.CFrame + rootPart.CFrame.LookVector * 8
        hitbox.Parent = workspace
        
        local damaged = {}
        local function onTouch(hit_part)
            if damaged[hit_part.Parent] then return end
            local hit_humanoid = hit_part.Parent:FindFirstChild("Humanoid")
            if hit_humanoid and hit_humanoid.Parent ~= character then
                damaged[hit_part.Parent] = true
                local damage = Combat.abilities.basic.damage
                hit_humanoid:TakeDamage(damage)
                print("✓ Hit for " .. math.floor(damage) .. " damage")
            end
        end
        
        hitbox.Touched:Connect(onTouch)
        task.wait(0.3)
        hitbox:Destroy()
        Combat.isAttacking = false
    end
end

-- Light ability (ranged)
function Combat:LightAbility()
    local now = tick()
    if abilityCooldowns.light and now - abilityCooldowns.light < 3 then return end
    abilityCooldowns.light = now
    
    -- Create projectile
    local projectile = Instance.new("Part")
    projectile.Shape = Enum.PartType.Ball
    projectile.Size = Vector3.new(2, 2, 2)
    projectile.Color = Color3.fromRGB(255, 200, 50)
    projectile.Material = Enum.Material.Neon
    projectile.CanCollide = false
    projectile.CFrame = rootPart.CFrame + rootPart.CFrame.LookVector * 10
    projectile.Parent = workspace
    
    local direction = rootPart.CFrame.LookVector
    local speed = 100
    
    local damaged = {}
    local function onTouch(hit_part)
        if damaged[hit_part.Parent] then return end
        local hit_humanoid = hit_part.Parent:FindFirstChild("Humanoid")
        if hit_humanoid and hit_humanoid.Parent ~= character then
            damaged[hit_part.Parent] = true
            hit_humanoid:TakeDamage(Combat.abilities.light.damage)
            projectile:Destroy()
        end
    end
    
    projectile.Touched:Connect(onTouch)
    
    local time = 0
    while projectile.Parent and time < 10 do
        projectile.CFrame = projectile.CFrame + direction * speed * game:GetService("RunService").Heartbeat:Wait()
        time = time + game:GetService("RunService").Heartbeat:Wait()
    end
    projectile:Destroy()
end

-- Heavy ability (AOE)
function Combat:HeavyAbility()
    local now = tick()
    if abilityCooldowns.heavy and now - abilityCooldowns.heavy < 6 then return end
    abilityCooldowns.heavy = now
    
    -- Create AOE effect
    local aoe = Instance.new("Part")
    aoe.Shape = Enum.PartType.Ball
    aoe.Size = Vector3.new(40, 40, 40)
    aoe.Color = Color3.fromRGB(255, 100, 0)
    aoe.Material = Enum.Material.Neon
    aoe.CanCollide = false
    aoe.Transparency = 0.5
    aoe.CFrame = rootPart.CFrame
    aoe.Parent = workspace
    
    local region = Region3.new(aoe.Position - Vector3.new(20, 20, 20), aoe.Position + Vector3.new(20, 20, 20))
    region = region:ExpandToGrid(4)
    
    for _, part in pairs(workspace:FindPartsInRegion3(region, nil, 100)) do
        local hit_humanoid = part.Parent:FindFirstChild("Humanoid")
        if hit_humanoid and hit_humanoid.Parent ~= character then
            hit_humanoid:TakeDamage(Combat.abilities.heavy.damage)
        end
    end
    
    game:GetService("Debris"):AddItem(aoe, 0.5)
    print("⚡ Heavy ability used!")
end

-- Special ultimate ability
function Combat:SpecialAbility()
    local now = tick()
    if abilityCooldowns.special and now - abilityCooldowns.special < 10 then return end
    abilityCooldowns.special = now
    
    print("🔥 ULTIMATE: " .. (Combat.currentFruit and Combat.currentFruit.name or "Power"))
    
    -- Large destructive effect
    local effect = Instance.new("Part")
    effect.Shape = Enum.PartType.Ball
    effect.Size = Vector3.new(80, 80, 80)
    effect.Color = Color3.fromRGB(200, 50, 255)
    effect.Material = Enum.Material.Neon
    effect.CanCollide = false
    effect.Transparency = 0.3
    effect.CFrame = rootPart.CFrame
    effect.Parent = workspace
    
    local region = Region3.new(effect.Position - Vector3.new(40, 40, 40), effect.Position + Vector3.new(40, 40, 40))
    region = region:ExpandToGrid(4)
    
    for _, part in pairs(workspace:FindPartsInRegion3(region, nil, 100)) do
        local hit_humanoid = part.Parent:FindFirstChild("Humanoid")
        if hit_humanoid and hit_humanoid.Parent ~= character then
            hit_humanoid:TakeDamage(Combat.abilities.special.damage)
        end
    end
    
    game:GetService("Debris"):AddItem(effect, 1)
end

-- Input binding
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.X then
        Combat:BasicAttack()
    elseif input.KeyCode == Enum.KeyCode.C then
        Combat:LightAbility()
    elseif input.KeyCode == Enum.KeyCode.V then
        Combat:HeavyAbility()
    elseif input.KeyCode == Enum.KeyCode.Z then
        Combat:SpecialAbility()
    end
end)

-- Mouse click for basic attack
local mouse = player:GetMouse()
mouse.Button1Down:Connect(function()
    Combat:BasicAttack()
end)

return Combat