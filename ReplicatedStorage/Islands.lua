-- ReplicatedStorage/Islands.lua
-- One Piece island dataset for Roblox game

local Islands = {}

Islands.List = {
    {name = "Dawn Island", position = Vector3.new(0, 0, 0), region = "East Blue", level = 5, enemies = {"GRUNT"}, boss = "Higuma"},
    {name = "Fusha Village", position = Vector3.new(200, 0, 100), region = "East Blue", level = 4, enemies = {"GRUNT"}, boss = "Barbossa"},
    {name = "Syrup Village", position = Vector3.new(400, 0, 200), region = "East Blue", level = 6, enemies = {"GRUNT", "SWORDSMAN"}, boss = "Klahadore"},
    {name = "Baratie", position = Vector3.new(600, 0, 300), region = "East Blue", level = 7, enemies = {"SWORDSMAN"}, boss = "Chef Zeff"},
    {name = "Goa Kingdom", position = Vector3.new(800, 0, 400), region = "East Blue", level = 5, enemies = {"GRUNT"}, boss = "Baron Omatsuri"},
    {name = "Shells Town", position = Vector3.new(1000, 0, 500), region = "East Blue", level = 6, enemies = {"GRUNT", "SWORDSMAN"}, boss = "Morgan"},
    {name = "Orange Town", position = Vector3.new(1200, 0, 600), region = "East Blue", level = 8, enemies = {"GRUNT"}, boss = "Buggy the Clown"},
    {name = "Loguetown", position = Vector3.new(1400, 0, 700), region = "East Blue", level = 9, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Gold Dragon"},
    {name = "Rainbase", position = Vector3.new(1600, 0, 800), region = "East Blue", level = 12, enemies = {"MAGE", "SWORDSMAN"}, boss = "Crocodile"},
    {name = "Arlong Park", position = Vector3.new(1800, 0, 900), region = "East Blue", level = 14, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Arlong the Fishman"},
    {name = "Conomi Islands", position = Vector3.new(2000, 0, 1000), region = "East Blue", level = 10, enemies = {"SWORDSMAN"}, boss = "Hammond"},
    {name = "Drum Island", position = Vector3.new(2200, 0, 1100), region = "Grand Line", level = 16, enemies = {"SWORDSMAN", "MAGE"}, boss = "Wapol"},
    {name = "Alabasta", position = Vector3.new(2400, 0, 1200), region = "Grand Line", level = 18, enemies = {"CAPTAIN", "MAGE"}, boss = "Baroque Works Chief"},
    {name = "Jaya", position = Vector3.new(2600, 0, 1300), region = "Grand Line", level = 17, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Captain Morgan"},
    {name = "Skypiea", position = Vector3.new(2800, 1000, 1400), region = "Sky Island", level = 20, enemies = {"MAGE", "CAPTAIN"}, boss = "Priest Eneru"},
    {name = "Water 7", position = Vector3.new(3000, 0, 1500), region = "Grand Line", level = 19, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Rob Lucci"},
    {name = "Enies Lobby", position = Vector3.new(3200, 0, 1600), region = "Grand Line", level = 21, enemies = {"CAPTAIN"}, boss = "Spandam"},
    {name = "Thriller Bark", position = Vector3.new(3400, 0, 1700), region = "Grand Line", level = 22, enemies = {"MAGE", "CAPTAIN"}, boss = "Gecko Moria"},
    {name = "Sabaody Archipelago", position = Vector3.new(3600, 0, 1800), region = "Grand Line", level = 23, enemies = {"CAPTAIN"}, boss = "Shakuyaku"},
    {name = "Amazon Lily", position = Vector3.new(3800, 0, 1900), region = "Grand Line", level = 21, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Hancock Sister"},
    {name = "Impel Down", position = Vector3.new(4000, 0, 2000), region = "Grand Line", level = 25, enemies = {"CAPTAIN"}, boss = "Magellan"},
    {name = "Marineford", position = Vector3.new(4200, 0, 2100), region = "Grand Line", level = 27, enemies = {"CAPTAIN"}, boss = "Akainu"},
    {name = "Fish-Man Island", position = Vector3.new(4400, -100, 2200), region = "New World", level = 26, enemies = {"CAPTAIN", "MAGE"}, boss = "Hody Jones"},
    {name = "Punk Hazard", position = Vector3.new(4600, 0, 2300), region = "New World", level = 24, enemies = {"CAPTAIN", "MAGE"}, boss = "Caesar Clown"},
    {name = "Dressrosa", position = Vector3.new(4800, 0, 2400), region = "New World", level = 28, enemies = {"CAPTAIN", "SWORDSMAN"}, boss = "Doflamingo"},
    {name = "Zou", position = Vector3.new(5000, 0, 2500), region = "New World", level = 26, enemies = {"CAPTAIN"}, boss = "Jack"},
    {name = "Whole Cake Island", position = Vector3.new(5200, 0, 2600), region = "New World", level = 29, enemies = {"CAPTAIN", "MAGE"}, boss = "Smoothie"},
    {name = "Wano Country", position = Vector3.new(5400, 0, 2700), region = "New World", level = 30, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "King"},
    {name = "Elbaf", position = Vector3.new(5600, 0, 2800), region = "New World", level = 29, enemies = {"CAPTAIN"}, boss = "Elbaf Giant"},
    {name = "Egghead Island", position = Vector3.new(5800, 0, 2900), region = "New World", level = 32, enemies = {"MAGE", "CAPTAIN"}, boss = "Vegapunk"},
    {name = "Raftel", position = Vector3.new(6000, 0, 3000), region = "New World", level = 50, enemies = {"BOSS"}, boss = "Raftel Guardian"},
    {name = "Tottoland", position = Vector3.new(6200, 0, 3100), region = "New World", level = 27, enemies = {"CAPTAIN", "MAGE"}, boss = "Perospero"},
    {name = "G-5 Base", position = Vector3.new(6400, 0, 3200), region = "Grand Line", level = 24, enemies = {"CAPTAIN"}, boss = "Green Bull"},
    {name = "Twin Cape", position = Vector3.new(6600, 0, 3300), region = "Grand Line", level = 8, enemies = {"GRUNT"}, boss = "Twin Cape Guardian"},
    {name = "Barrel Island", position = Vector3.new(6800, 0, 3400), region = "East Blue", level = 3, enemies = {"GRUNT"}, boss = "Barrel Pirate"},
    {name = "Crescent Island", position = Vector3.new(7000, 0, 3500), region = "East Blue", level = 4, enemies = {"GRUNT"}, boss = "Crescent Bandit"},
    {name = "Silver Mine", position = Vector3.new(7200, 0, 3600), region = "East Blue", level = 6, enemies = {"SWORDSMAN"}, boss = "Silver Miner"},
    {name = "Green Bit", position = Vector3.new(7400, 0, 3700), region = "New World", level = 25, enemies = {"CAPTAIN"}, boss = "Green Bit Warrior"},
    {name = "Tontatta Kingdom", position = Vector3.new(7600, 0, 3800), region = "New World", level = 23, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Tontatta King"},
    {name = "Jungle Island", position = Vector3.new(7800, 0, 3900), region = "Grand Line", level = 13, enemies = {"SWORDSMAN"}, boss = "Jungle Beast"},
    {name = "Desert Island", position = Vector3.new(8000, 0, 4000), region = "Grand Line", level = 11, enemies = {"SWORDSMAN", "MAGE"}, boss = "Sand Scorpion"},
    {name = "Fog Island", position = Vector3.new(8200, 0, 4100), region = "Grand Line", level = 10, enemies = {"SWORDSMAN"}, boss = "Fog Phantom"},
    {name = "Ice Island", position = Vector3.new(8400, 0, 4200), region = "Grand Line", level = 15, enemies = {"MAGE", "SWORDSMAN"}, boss = "Ice Giant"},
    {name = "Night Island", position = Vector3.new(8600, 0, 4300), region = "Grand Line", level = 16, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Shadow Lord"},
    {name = "Storm Island", position = Vector3.new(3000, 0, 0), region = "Grand Line", level = 17, enemies = {"MAGE", "CAPTAIN"}, boss = "Storm Elemental"},
    {name = "Junk Island", position = Vector3.new(3050, 0, 0), region = "Grand Line", level = 10, enemies = {"GRUNT", "SWORDSMAN"}, boss = "Junk Captain"},
    {name = "Misty Island", position = Vector3.new(3100, 0, 0), region = "Grand Line", level = 11, enemies = {"SWORDSMAN"}, boss = "Misty Spirit"},
    {name = "Sakura Island", position = Vector3.new(3150, 0, 0), region = "Grand Line", level = 9, enemies = {"SWORDSMAN"}, boss = "Sakura Sentinel"},
    {name = "Treasure Island", position = Vector3.new(3200, 0, 0), region = "Grand Line", level = 19, enemies = {"CAPTAIN"}, boss = "Treasure Guardian"},
    {name = "Thunder Island", position = Vector3.new(3250, 0, 0), region = "Grand Line", level = 20, enemies = {"MAGE", "CAPTAIN"}, boss = "Thunder King"},
    {name = "Volcano Island", position = Vector3.new(3300, 0, 0), region = "Grand Line", level = 21, enemies = {"SWORDSMAN", "CAPTAIN"}, boss = "Magma Titan"},
    {name = "Wind Island", position = Vector3.new(3350, 0, 0), region = "Grand Line", level = 14, enemies = {"SWORDSMAN"}, boss = "Wind Spectre"},
    {name = "Sun Island", position = Vector3.new(3400, 0, 0), region = "Grand Line", level = 18, enemies = {"SWORDSMAN", "MAGE"}, boss = "Solar Deity"},
    {name = "Moon Island", position = Vector3.new(3450, 0, 0), region = "Grand Line", level = 19, enemies = {"MAGE", "CAPTAIN"}, boss = "Lunar Phantom"},
    {name = "Star Island", position = Vector3.new(3500, 0, 0), region = "Grand Line", level = 22, enemies = {"CAPTAIN"}, boss = "Celestial Guardian"}
}

function Islands.GetIsland(name)
    for _, island in ipairs(Islands.List) do
        if island.name == name then
            return island
        end
    end
    return nil
end

function Islands.GetCount()
    return #Islands.List
end

function Islands.GetIslandCount()
    return #Islands.List
end

function Islands.GetIslandsByRegion(region)
    local result = {}
    for _, island in ipairs(Islands.List) do
        if island.region == region then
            table.insert(result, island)
        end
    end
    return result
end

function Islands.GetNearestIsland(position, maxDistance)
    local nearest = nil
    local nearestDistance = maxDistance or math.huge
    
    for _, island in ipairs(Islands.List) do
        local distance = (island.position - position).Magnitude
        if distance < nearestDistance then
            nearestDistance = distance
            nearest = island
        end
    end
    
    return nearest
end

function Islands.GetIslandsByLevel(minLevel, maxLevel)
    local result = {}
    for _, island in ipairs(Islands.List) do
        if island.level >= minLevel and island.level <= maxLevel then
            table.insert(result, island)
        end
    end
    return result
end

function Islands.GetRandomIsland()
    return Islands.List[math.random(1, #Islands.List)]
end

function Islands.GetRandomIslandByRegion(region)
    local regionIslands = Islands.GetIslandsByRegion(region)
    if #regionIslands == 0 then return nil end
    return regionIslands[math.random(1, #regionIslands)]
end

return Islands

