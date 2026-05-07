-- ServerScriptService/CrewSystem.lua
-- Crew management system for One Piece pirate game

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Characters = require(ReplicatedStorage:WaitForChild("Characters"))

local CrewSystem = {}

local crews = {}
local playerCrewMap = {}

-- Remote events
local InviteToCrewEvent = Instance.new("RemoteEvent")
InviteToCrewEvent.Name = "InviteToCrew"
InviteToCrewEvent.Parent = ReplicatedStorage

local JoinCrewEvent = Instance.new("RemoteEvent")
JoinCrewEvent.Name = "JoinCrew"
JoinCrewEvent.Parent = ReplicatedStorage

local CreateCrewEvent = Instance.new("RemoteEvent")
CreateCrewEvent.Name = "CreateCrew"
CreateCrewEvent.Parent = ReplicatedStorage

-- Initialize crews from character data
function CrewSystem:Initialize()
    for crewName, members in pairs(Characters.Crews) do
        local crewMembers = {}
        for _, member in ipairs(members) do
            table.insert(crewMembers, {
                name = member.name,
                role = member.role,
                characterData = member
            })
        end
        crews[crewName] = {
            name = crewName,
            captain = crewMembers[1] or {name = "Unknown"},
            members = crewMembers,
            level = 1,
            experience = 0,
            wealth = 100000,
            territory = nil
        }
    end
    print("CrewSystem initialized with " .. tostring(#crews) .. " crews")
end

function CrewSystem:GetCrew(crewName)
    return crews[crewName]
end

function CrewSystem:GetPlayerCrew(userId)
    return playerCrewMap[userId]
end

function CrewSystem:AddPlayerToCrew(player, crewName)
    local crew = crews[crewName]
    if not crew then return false end
    if playerCrewMap[player.UserId] then return false end
    
    table.insert(crew.members, { name = player.Name, role = "Recruit", characterData = {name = player.Name} })
    playerCrewMap[player.UserId] = crewName
    
    local gameData = player:FindFirstChild("GameData")
    if gameData then
        local crewValue = Instance.new("StringValue")
        crewValue.Name = "Crew"
        crewValue.Value = crewName
        crewValue.Parent = gameData
    end
    
    print(player.Name .. " joined crew " .. crewName)
    return true
end

function CrewSystem:IsCaptain(player)
    local crewName = playerCrewMap[player.UserId]
    local crew = crews[crewName]
    if not crew then return false end
    return crew.captain.name == player.Name, crewName
end

function CrewSystem:InvitePlayer(inviter, targetPlayer)
    local isCaptain, crewName = CrewSystem:IsCaptain(inviter)
    if not isCaptain then return false end
    if not crews[crewName] then return false end
    
    InviteToCrewEvent:FireClient(targetPlayer, crewName, inviter.Name)
    return true
end

function CrewSystem:CreateCrew(player, crewName)
    if crews[crewName] then return false end
    crews[crewName] = {
        name = crewName,
        captain = {name = player.Name, role = "Captain", characterData = {name = player.Name}},
        members = {{name = player.Name, role = "Captain", characterData = {name = player.Name}}},
        level = 1,
        experience = 0,
        wealth = 10000,
        territory = nil
    }
    playerCrewMap[player.UserId] = crewName
    print("New crew created: " .. crewName .. " by " .. player.Name)
    return true
end

function CrewSystem:AddCrewExperience(crewName, amount)
    local crew = crews[crewName]
    if not crew then return end
    crew.experience = crew.experience + amount
    if crew.experience >= 500 then
        crew.level = crew.level + 1
        crew.experience = crew.experience - 500
        print("Crew " .. crewName .. " leveled up to " .. crew.level)
    end
end

InviteToCrewEvent.OnServerEvent:Connect(function(player, targetPlayer)
    local success = CrewSystem:InvitePlayer(player, targetPlayer)
    if not success then
        warn(player.Name .. " failed crew invite")
    end
end)

JoinCrewEvent.OnServerEvent:Connect(function(player, crewName)
    local success = CrewSystem:AddPlayerToCrew(player, crewName)
    if not success then
        warn(player.Name .. " failed to join crew " .. tostring(crewName))
    end
end)

CreateCrewEvent.OnServerEvent:Connect(function(player, crewName)
    local success = CrewSystem:CreateCrew(player, crewName)
    if not success then
        warn("Crew creation failed for " .. player.Name)
    end
end)

CrewSystem:Initialize()

return CrewSystem
