-- ReplicatedStorage/Weapons.lua
-- One Piece weapons and named gear for Roblox game

local Weapons = {}

Weapons.List = {
    {name = "Wado Ichimonji", owner = "Roronoa Zoro", type = "Sword", rarity = "Legendary"},
    {name = "Sandai Kitetsu", owner = "Roronoa Zoro", type = "Sword", rarity = "Epic"},
    {name = "Shusui", owner = "Roronoa Zoro", type = "Sword", rarity = "Rare"},
    {name = "Yubashiri", owner = "Roronoa Zoro", type = "Sword", rarity = "Rare"},
    {name = "Enma", owner = "Roronoa Zoro", type = "Sword", rarity = "Legendary"},
    {name = "Kiku", owner = "Kiku", type = "Sword", rarity = "Rare"},
    {name = "Hina", owner = "Trafalgar Law", type = "Sword", rarity = "Rare"},
    {name = "Kabuto", owner = "Usopp", type = "Slingshot", rarity = "Rare"},
    {name = "Coup de Burst", owner = "Franky", type = "Ship Engine", rarity = "Rare"},
    {name = "Gryphon", owner = "Shanks", type = "Sword", rarity = "Legendary"},
    {name = "Haki Blade", owner = "Various", type = "Sword", rarity = "Epic"},
    {name = "Bisento", owner = "James", type = "Polearm", rarity = "Rare"},
    {name = "Soul Solid", owner = "Brook", type = "Sword", rarity = "Epic"},
    {name = "Black Leg Style", owner = "Sanji", type = "Martial Arts", rarity = "Rare"},
    {name = "Climatact", owner = "Nami", type = "Staff", rarity = "Rare"},
    {name = "Mace of Justice", owner = "Marine Officer", type = "Mace", rarity = "Uncommon"},
    {name = "Light-Ball Gun", owner = "Kizaru", type = "Energy", rarity = "Legendary"},
    {name = "Giant Anchor", owner = "Jinbei", type = "Weapon", rarity = "Rare"},
    {name = "Devil Fruit Cannon", owner = "Astronaut Pirate", type = "Firearm", rarity = "Uncommon"},
    {name = "Weatheria Cannon", owner = "Weatheria", type = "Cannon", rarity = "Rare"},
    {name = "Gold Pounder", owner = "Saint Rosward", type = "Cannon", rarity = "Rare"},
    {name = "Thunder Sword", owner = "Killer", type = "Sword", rarity = "Epic"},
    {name = "Electric Glaive", owner = "King", type = "Polearm", rarity = "Legendary"},
    {name = "Phoenix Blade", owner = "Marco", type = "Sword", rarity = "Legendary"},
    {name = "Rengoku", owner = "Sengoku", type = "Akuma no Mi based" , rarity = "Legendary"},
    {name = "Soul Pistol", owner = "Brook", type = "Gun", rarity = "Uncommon"},
    {name = "Mastodon Club", owner = "Jinbei", type = "Club", rarity = "Rare"},
    {name = "Dark Dagger", owner = "Rayleigh", type = "Sword", rarity = "Legendary"},
    {name = "Skywalker Blade", owner = "King", type = "Sword", rarity = "Legendary"},
    {name = "Revolutionary Spear", owner = "Sabo", type = "Staff", rarity = "Epic"},
    {name = "Ice Blade", owner = "Aokiji", type = "Sword", rarity = "Epic"},
    {name = "Gyro Gun", owner = "Franky", type = "Firearm", rarity = "Rare"},
    {name = "Clover Blade", owner = "Zoro", type = "Sword", rarity = "Rare"},
    {name = "Magic Sword", owner = "Perona", type = "Sword", rarity = "Uncommon"},
    {name = "Black Sword", owner = "Brook", type = "Sword", rarity = "Rare"},
    {name = "Tekkai Spear", owner = "Marine", type = "Spear", rarity = "Rare"},
    {name = "Dragon Lance", owner = "Kaido", type = "Lance", rarity = "Legendary"}
}

function Weapons.GetWeapon(name)
    for _, weapon in ipairs(Weapons.List) do
        if weapon.name == name then
            return weapon
        end
    end
    return nil
end

function Weapons.GetCount()
    return #Weapons.List
end

return Weapons
