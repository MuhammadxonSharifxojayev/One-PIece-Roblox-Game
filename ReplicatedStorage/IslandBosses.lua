-- ReplicatedStorage/IslandBosses.lua
-- Complete boss list for all 52 islands

local IslandBosses = {}

IslandBosses.Bosses = {
    -- EAST BLUE REGION (11 islands)
    {
        name = "Higuma",
        island = "Dawn Island",
        level = 5,
        health = 200,
        damage = 15,
        description = "Mountain Bandit Leader",
        loot = {
            {reward = "experience", amount = 300, chance = 1.0},
            {reward = "bounty", amount = 2000, chance = 1.0},
            {reward = "beli", amount = 1000, chance = 0.7},
            {reward = "nothing", chance = 0.3}
        }
    },
    {
        name = "Barbossa",
        island = "Fusha Village",
        level = 4,
        health = 150,
        damage = 12,
        description = "Pirate Scout",
        loot = {
            {reward = "experience", amount = 250, chance = 1.0},
            {reward = "bounty", amount = 1500, chance = 1.0},
            {reward = "beli", amount = 800, chance = 0.6},
            {reward = "fruit", chance = 0.2},
            {reward = "nothing", chance = 0.4}
        }
    },
    {
        name = "Klahadore",
        island = "Syrup Village",
        level = 6,
        health = 280,
        damage = 20,
        description = "Butler Assassin",
        loot = {
            {reward = "experience", amount = 400, chance = 1.0},
            {reward = "bounty", amount = 3000, chance = 1.0},
            {reward = "beli", amount = 1500, chance = 0.75},
            {reward = "haki", amount = 1, chance = 0.2},
            {reward = "weapon", chance = 0.15},
            {reward = "nothing", chance = 0.3}
        }
    },
    {
        name = "Chef Zeff",
        island = "Baratie",
        level = 7,
        health = 320,
        damage = 22,
        description = "Red-Leg Zeff",
        loot = {
            {reward = "experience", amount = 450, chance = 1.0},
            {reward = "bounty", amount = 3500, chance = 1.0},
            {reward = "beli", amount = 2000, chance = 0.8},
            {reward = "haki", amount = 1, chance = 0.25},
            {reward = "weapon", chance = 0.2},
            {reward = "nothing", chance = 0.25}
        }
    },
    {
        name = "Baron Omatsuri",
        island = "Goa Kingdom",
        level = 5,
        health = 220,
        damage = 16,
        description = "Noble Tyrant",
        loot = {
            {reward = "experience", amount = 350, chance = 1.0},
            {reward = "bounty", amount = 2500, chance = 1.0},
            {reward = "beli", amount = 1200, chance = 0.7},
            {reward = "fruit", chance = 0.15},
            {reward = "nothing", chance = 0.35}
        }
    },
    {
        name = "Morgan",
        island = "Shells Town",
        level = 6,
        health = 260,
        damage = 18,
        description = "Marine Colonel",
        loot = {
            {reward = "experience", amount = 380, chance = 1.0},
            {reward = "bounty", amount = 2800, chance = 1.0},
            {reward = "beli", amount = 1400, chance = 0.72},
            {reward = "haki", amount = 1, chance = 0.18},
            {reward = "weapon", chance = 0.12},
            {reward = "nothing", chance = 0.32}
        }
    },
    {
        name = "Buggy the Clown",
        island = "Orange Town",
        level = 8,
        health = 380,
        damage = 25,
        description = "Clown Pirate",
        loot = {
            {reward = "experience", amount = 550, chance = 1.0},
            {reward = "bounty", amount = 4000, chance = 1.0},
            {reward = "beli", amount = 2000, chance = 0.8},
            {reward = "fruit", chance = 0.3},
            {reward = "haki", amount = 1, chance = 0.25},
            {reward = "weapon", chance = 0.2},
            {reward = "nothing", chance = 0.2}
        }
    },
    {
        name = "Gold Dragon",
        island = "Loguetown",
        level = 9,
        health = 420,
        damage = 28,
        description = "Execution Town Guard",
        loot = {
            {reward = "experience", amount = 600, chance = 1.0},
            {reward = "bounty", amount = 4500, chance = 1.0},
            {reward = "beli", amount = 2500, chance = 0.85},
            {reward = "fruit", chance = 0.35},
            {reward = "haki", amount = 2, chance = 0.3},
            {reward = "weapon", chance = 0.25},
            {reward = "nothing", chance = 0.15}
        }
    },
    {
        name = "Crocodile",
        island = "Rainbase",
        level = 12,
        health = 550,
        damage = 35,
        description = "Sand-Sand Fruit User",
        loot = {
            {reward = "experience", amount = 800, chance = 1.0},
            {reward = "bounty", amount = 6000, chance = 1.0},
            {reward = "beli", amount = 3500, chance = 0.9},
            {reward = "fruit", chance = 0.45},
            {reward = "haki", amount = 3, chance = 0.4},
            {reward = "weapon", chance = 0.3},
            {reward = "nothing", chance = 0.1}
        }
    },
    {
        name = "Arlong the Fishman",
        island = "Arlong Park",
        level = 14,
        health = 650,
        damage = 40,
        description = "Fish-man Tyrant",
        loot = {
            {reward = "experience", amount = 1000, chance = 1.0},
            {reward = "bounty", amount = 7000, chance = 1.0},
            {reward = "beli", amount = 4000, chance = 0.92},
            {reward = "fruit", chance = 0.5},
            {reward = "haki", amount = 4, chance = 0.45},
            {reward = "weapon", chance = 0.35},
            {reward = "nothing", chance = 0.08}
        }
    },
    {
        name = "Hammond",
        island = "Conomi Islands",
        level = 10,
        health = 480,
        damage = 30,
        description = "Fish-man Lieutenant",
        loot = {
            {reward = "experience", amount = 700, chance = 1.0},
            {reward = "bounty", amount = 5000, chance = 1.0},
            {reward = "beli", amount = 3000, chance = 0.88},
            {reward = "fruit", chance = 0.4},
            {reward = "haki", amount = 2, chance = 0.35},
            {reward = "weapon", chance = 0.25},
            {reward = "nothing", chance = 0.12}
        }
    },

    -- GRAND LINE REGION (23 islands)
    {
        name = "Wapol",
        island = "Drum Island",
        level = 16,
        health = 700,
        damage = 42,
        description = "Eaten-Eaten Fruit User",
        loot = {
            {reward = "experience", amount = 1200, chance = 1.0},
            {reward = "bounty", amount = 8000, chance = 1.0},
            {reward = "beli", amount = 5000, chance = 0.93},
            {reward = "fruit", chance = 0.55},
            {reward = "haki", amount = 5, chance = 0.5},
            {reward = "weapon", chance = 0.4},
            {reward = "nothing", chance = 0.07}
        }
    },
    {
        name = "Baroque Works Chief",
        island = "Alabasta",
        level = 18,
        health = 800,
        damage = 45,
        description = "Organization Leader",
        loot = {
            {reward = "experience", amount = 1400, chance = 1.0},
            {reward = "bounty", amount = 9000, chance = 1.0},
            {reward = "beli", amount = 5500, chance = 0.94},
            {reward = "fruit", chance = 0.6},
            {reward = "haki", amount = 6, chance = 0.55},
            {reward = "weapon", chance = 0.45},
            {reward = "nothing", chance = 0.06}
        }
    },
    {
        name = "Captain Morgan",
        island = "Jaya",
        level = 17,
        health = 750,
        damage = 43,
        description = "Pirate Captain",
        loot = {
            {reward = "experience", amount = 1300, chance = 1.0},
            {reward = "bounty", amount = 8500, chance = 1.0},
            {reward = "beli", amount = 5200, chance = 0.93},
            {reward = "fruit", chance = 0.57},
            {reward = "haki", amount = 5, chance = 0.52},
            {reward = "weapon", chance = 0.42},
            {reward = "nothing", chance = 0.07}
        }
    },
    {
        name = "Priest Eneru",
        island = "Skypiea",
        level = 20,
        health = 950,
        damage = 50,
        description = "Lightning God",
        loot = {
            {reward = "experience", amount = 1600, chance = 1.0},
            {reward = "bounty", amount = 10000, chance = 1.0},
            {reward = "beli", amount = 6000, chance = 0.95},
            {reward = "fruit", chance = 0.65},
            {reward = "haki", amount = 8, chance = 0.6},
            {reward = "weapon", chance = 0.5},
            {reward = "nothing", chance = 0.05}
        }
    },
    {
        name = "Rob Lucci",
        island = "Water 7",
        level = 19,
        health = 880,
        damage = 48,
        description = "CP9 Assassin",
        loot = {
            {reward = "experience", amount = 1500, chance = 1.0},
            {reward = "bounty", amount = 9500, chance = 1.0},
            {reward = "beli", amount = 5800, chance = 0.94},
            {reward = "fruit", chance = 0.62},
            {reward = "haki", amount = 7, chance = 0.58},
            {reward = "weapon", chance = 0.48},
            {reward = "nothing", chance = 0.06}
        }
    },
    {
        name = "Spandam",
        island = "Enies Lobby",
        level = 21,
        health = 1000,
        damage = 52,
        description = "CP9 Commander",
        loot = {
            {reward = "experience", amount = 1700, chance = 1.0},
            {reward = "bounty", amount = 10500, chance = 1.0},
            {reward = "beli", amount = 6200, chance = 0.96},
            {reward = "fruit", chance = 0.67},
            {reward = "haki", amount = 9, chance = 0.62},
            {reward = "weapon", chance = 0.52},
            {reward = "nothing", chance = 0.04}
        }
    },
    {
        name = "Gecko Moria",
        island = "Thriller Bark",
        level = 22,
        health = 1050,
        damage = 54,
        description = "Shadow-Shadow Fruit User",
        loot = {
            {reward = "experience", amount = 1800, chance = 1.0},
            {reward = "bounty", amount = 11000, chance = 1.0},
            {reward = "beli", amount = 6500, chance = 0.96},
            {reward = "fruit", chance = 0.7},
            {reward = "haki", amount = 10, chance = 0.65},
            {reward = "weapon", chance = 0.55},
            {reward = "nothing", chance = 0.04}
        }
    },
    {
        name = "Shakuyaku",
        island = "Sabaody Archipelago",
        level = 23,
        health = 1100,
        damage = 56,
        description = "Former Pirate",
        loot = {
            {reward = "experience", amount = 1900, chance = 1.0},
            {reward = "bounty", amount = 11500, chance = 1.0},
            {reward = "beli", amount = 6800, chance = 0.97},
            {reward = "fruit", chance = 0.72},
            {reward = "haki", amount = 11, chance = 0.67},
            {reward = "weapon", chance = 0.57},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Hancock Sister",
        island = "Amazon Lily",
        level = 21,
        health = 980,
        damage = 51,
        description = "Amazon Warrior",
        loot = {
            {reward = "experience", amount = 1650, chance = 1.0},
            {reward = "bounty", amount = 10200, chance = 1.0},
            {reward = "beli", amount = 6000, chance = 0.95},
            {reward = "fruit", chance = 0.68},
            {reward = "haki", amount = 8, chance = 0.61},
            {reward = "weapon", chance = 0.51},
            {reward = "nothing", chance = 0.05}
        }
    },
    {
        name = "Magellan",
        island = "Impel Down",
        level = 25,
        health = 1250,
        damage = 60,
        description = "Poison-Poison User",
        loot = {
            {reward = "experience", amount = 2000, chance = 1.0},
            {reward = "bounty", amount = 12000, chance = 1.0},
            {reward = "beli", amount = 7000, chance = 0.97},
            {reward = "fruit", chance = 0.75},
            {reward = "haki", amount = 12, chance = 0.7},
            {reward = "weapon", chance = 0.6},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Akainu",
        island = "Marineford",
        level = 27,
        health = 1350,
        damage = 65,
        description = "Fleet Admiral",
        loot = {
            {reward = "experience", amount = 2100, chance = 1.0},
            {reward = "bounty", amount = 13000, chance = 1.0},
            {reward = "beli", amount = 7500, chance = 0.98},
            {reward = "fruit", chance = 0.8},
            {reward = "haki", amount = 14, chance = 0.75},
            {reward = "weapon", chance = 0.65},
            {reward = "nothing", chance = 0.02}
        }
    },
    {
        name = "Hody Jones",
        island = "Fish-Man Island",
        level = 26,
        health = 1280,
        damage = 62,
        description = "Fish-man Tyrant",
        loot = {
            {reward = "experience", amount = 2050, chance = 1.0},
            {reward = "bounty", amount = 12500, chance = 1.0},
            {reward = "beli", amount = 7200, chance = 0.97},
            {reward = "fruit", chance = 0.77},
            {reward = "haki", amount = 13, chance = 0.72},
            {reward = "weapon", chance = 0.62},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Caesar Clown",
        island = "Punk Hazard",
        level = 24,
        health = 1150,
        damage = 58,
        description = "Gas-Gas Fruit User",
        loot = {
            {reward = "experience", amount = 1950, chance = 1.0},
            {reward = "bounty", amount = 11800, chance = 1.0},
            {reward = "beli", amount = 6900, chance = 0.97},
            {reward = "fruit", chance = 0.73},
            {reward = "haki", amount = 11, chance = 0.68},
            {reward = "weapon", chance = 0.58},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Doflamingo",
        island = "Dressrosa",
        level = 28,
        health = 1400,
        damage = 67,
        description = "String-String Fruit User",
        loot = {
            {reward = "experience", amount = 2150, chance = 1.0},
            {reward = "bounty", amount = 13500, chance = 1.0},
            {reward = "beli", amount = 7800, chance = 0.98},
            {reward = "fruit", chance = 0.82},
            {reward = "haki", amount = 15, chance = 0.77},
            {reward = "weapon", chance = 0.67},
            {reward = "nothing", chance = 0.02}
        }
    },
    {
        name = "Jack",
        island = "Zou",
        level = 26,
        health = 1300,
        damage = 63,
        description = "Mammoth User",
        loot = {
            {reward = "experience", amount = 2080, chance = 1.0},
            {reward = "bounty", amount = 12700, chance = 1.0},
            {reward = "beli", amount = 7300, chance = 0.97},
            {reward = "fruit", chance = 0.78},
            {reward = "haki", amount = 13, chance = 0.73},
            {reward = "weapon", chance = 0.63},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Smoothie",
        island = "Whole Cake Island",
        level = 29,
        health = 1450,
        damage = 68,
        description = "Juice-Juice Fruit User",
        loot = {
            {reward = "experience", amount = 2180, chance = 1.0},
            {reward = "bounty", amount = 13800, chance = 1.0},
            {reward = "beli", amount = 8000, chance = 0.98},
            {reward = "fruit", chance = 0.83},
            {reward = "haki", amount = 16, chance = 0.78},
            {reward = "weapon", chance = 0.68},
            {reward = "nothing", chance = 0.02}
        }
    },
    {
        name = "King",
        island = "Wano Country",
        level = 30,
        health = 1500,
        damage = 70,
        description = "Pteranodon User",
        loot = {
            {reward = "experience", amount = 2200, chance = 1.0},
            {reward = "bounty", amount = 14000, chance = 1.0},
            {reward = "beli", amount = 8200, chance = 0.99},
            {reward = "fruit", chance = 0.85},
            {reward = "haki", amount = 17, chance = 0.8},
            {reward = "weapon", chance = 0.7},
            {reward = "nothing", chance = 0.01}
        }
    },
    {
        name = "Elbaf Giant",
        island = "Elbaf",
        level = 29,
        health = 1480,
        damage = 69,
        description = "Giant Warrior",
        loot = {
            {reward = "experience", amount = 2190, chance = 1.0},
            {reward = "bounty", amount = 13900, chance = 1.0},
            {reward = "beli", amount = 8100, chance = 0.98},
            {reward = "fruit", chance = 0.84},
            {reward = "haki", amount = 16, chance = 0.79},
            {reward = "weapon", chance = 0.69},
            {reward = "nothing", chance = 0.02}
        }
    },
    {
        name = "Vegapunk",
        island = "Egghead Island",
        level = 32,
        health = 1600,
        damage = 73,
        description = "Mad Scientist",
        loot = {
            {reward = "experience", amount = 2250, chance = 1.0},
            {reward = "bounty", amount = 14500, chance = 1.0},
            {reward = "beli", amount = 8500, chance = 0.99},
            {reward = "fruit", chance = 0.87},
            {reward = "haki", amount = 18, chance = 0.82},
            {reward = "weapon", chance = 0.72},
            {reward = "nothing", chance = 0.01}
        }
    },
    {
        name = "Raftel Guardian",
        island = "Raftel",
        level = 50,
        health = 2500,
        damage = 100,
        description = "Ultimate Protector",
        loot = {
            {reward = "experience", amount = 3000, chance = 1.0},
            {reward = "bounty", amount = 20000, chance = 1.0},
            {reward = "beli", amount = 10000, chance = 1.0},
            {reward = "fruit", chance = 1.0},
            {reward = "haki", amount = 25, chance = 0.95},
            {reward = "weapon", chance = 0.9},
            {reward = "nothing", chance = 0.0}
        }
    },
    {
        name = "Perospero",
        island = "Tottoland",
        level = 27,
        health = 1320,
        damage = 66,
        description = "Candy Candy User",
        loot = {
            {reward = "experience", amount = 2130, chance = 1.0},
            {reward = "bounty", amount = 12800, chance = 1.0},
            {reward = "beli", amount = 7400, chance = 0.97},
            {reward = "fruit", chance = 0.79},
            {reward = "haki", amount = 14, chance = 0.74},
            {reward = "weapon", chance = 0.64},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Green Bull",
        island = "G-5 Base",
        level = 24,
        health = 1180,
        damage = 59,
        description = "Admiral",
        loot = {
            {reward = "experience", amount = 1970, chance = 1.0},
            {reward = "bounty", amount = 12000, chance = 1.0},
            {reward = "beli", amount = 7000, chance = 0.97},
            {reward = "fruit", chance = 0.74},
            {reward = "haki", amount = 12, chance = 0.69},
            {reward = "weapon", chance = 0.59},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Twin Cape Guardian",
        island = "Twin Cape",
        level = 8,
        health = 350,
        damage = 24,
        description = "Cape Guardian",
        loot = {
            {reward = "experience", amount = 500, chance = 1.0},
            {reward = "bounty", amount = 3500, chance = 1.0},
            {reward = "beli", amount = 1800, chance = 0.78},
            {reward = "fruit", chance = 0.25},
            {reward = "haki", amount = 1, chance = 0.2},
            {reward = "weapon", chance = 0.15},
            {reward = "nothing", chance = 0.22}
        }
    },
    {
        name = "Jungle Beast",
        island = "Jungle Island",
        level = 13,
        health = 600,
        damage = 36,
        description = "Jungle Predator",
        loot = {
            {reward = "experience", amount = 900, chance = 1.0},
            {reward = "bounty", amount = 6500, chance = 1.0},
            {reward = "beli", amount = 3800, chance = 0.91},
            {reward = "fruit", chance = 0.48},
            {reward = "haki", amount = 3, chance = 0.41},
            {reward = "weapon", chance = 0.31},
            {reward = "nothing", chance = 0.09}
        }
    },
    {
        name = "Sand Scorpion",
        island = "Desert Island",
        level = 11,
        health = 520,
        damage = 32,
        description = "Desert Monster",
        loot = {
            {reward = "experience", amount = 800, chance = 1.0},
            {reward = "bounty", amount = 5800, chance = 1.0},
            {reward = "beli", amount = 3300, chance = 0.89},
            {reward = "fruit", chance = 0.42},
            {reward = "haki", amount = 2, chance = 0.37},
            {reward = "weapon", chance = 0.27},
            {reward = "nothing", chance = 0.11}
        }
    },
    {
        name = "Fog Phantom",
        island = "Fog Island",
        level = 10,
        health = 460,
        damage = 29,
        description = "Ghostly Fog Being",
        loot = {
            {reward = "experience", amount = 700, chance = 1.0},
            {reward = "bounty", amount = 5200, chance = 1.0},
            {reward = "beli", amount = 3000, chance = 0.87},
            {reward = "fruit", chance = 0.39},
            {reward = "haki", amount = 2, chance = 0.34},
            {reward = "weapon", chance = 0.24},
            {reward = "nothing", chance = 0.13}
        }
    },
    {
        name = "Ice Giant",
        island = "Ice Island",
        level = 15,
        health = 700,
        damage = 41,
        description = "Frozen Colossus",
        loot = {
            {reward = "experience", amount = 1100, chance = 1.0},
            {reward = "bounty", amount = 7500, chance = 1.0},
            {reward = "beli", amount = 4500, chance = 0.92},
            {reward = "fruit", chance = 0.52},
            {reward = "haki", amount = 4, chance = 0.46},
            {reward = "weapon", chance = 0.36},
            {reward = "nothing", chance = 0.08}
        }
    },
    {
        name = "Shadow Lord",
        island = "Night Island",
        level = 16,
        health = 750,
        damage = 43,
        description = "Darkness Guardian",
        loot = {
            {reward = "experience", amount = 1200, chance = 1.0},
            {reward = "bounty", amount = 8000, chance = 1.0},
            {reward = "beli", amount = 4800, chance = 0.93},
            {reward = "fruit", chance = 0.54},
            {reward = "haki", amount = 5, chance = 0.48},
            {reward = "weapon", chance = 0.38},
            {reward = "nothing", chance = 0.07}
        }
    },
    {
        name = "Storm Elemental",
        island = "Storm Island",
        level = 17,
        health = 800,
        damage = 44,
        description = "Weather Guardian",
        loot = {
            {reward = "experience", amount = 1300, chance = 1.0},
            {reward = "bounty", amount = 8500, chance = 1.0},
            {reward = "beli", amount = 5100, chance = 0.93},
            {reward = "fruit", chance = 0.56},
            {reward = "haki", amount = 5, chance = 0.49},
            {reward = "weapon", chance = 0.39},
            {reward = "nothing", chance = 0.07}
        }
    },
    {
        name = "Junk Captain",
        island = "Junk Island",
        level = 10,
        health = 480,
        damage = 30,
        description = "Scrap Merchant",
        loot = {
            {reward = "experience", amount = 750, chance = 1.0},
            {reward = "bounty", amount = 5400, chance = 1.0},
            {reward = "beli", amount = 3200, chance = 0.88},
            {reward = "fruit", chance = 0.4},
            {reward = "haki", amount = 2, chance = 0.35},
            {reward = "weapon", chance = 0.25},
            {reward = "nothing", chance = 0.12}
        }
    },
    {
        name = "Misty Spirit",
        island = "Misty Island",
        level = 11,
        health = 540,
        damage = 33,
        description = "Ethereal Guardian",
        loot = {
            {reward = "experience", amount = 820, chance = 1.0},
            {reward = "bounty", amount = 6000, chance = 1.0},
            {reward = "beli", amount = 3500, chance = 0.9},
            {reward = "fruit", chance = 0.43},
            {reward = "haki", amount = 2, chance = 0.38},
            {reward = "weapon", chance = 0.28},
            {reward = "nothing", chance = 0.1}
        }
    },
    {
        name = "Sakura Sentinel",
        island = "Sakura Island",
        level = 9,
        health = 420,
        damage = 27,
        description = "Blossom Guardian",
        loot = {
            {reward = "experience", amount = 650, chance = 1.0},
            {reward = "bounty", amount = 4800, chance = 1.0},
            {reward = "beli", amount = 2800, chance = 0.86},
            {reward = "fruit", chance = 0.37},
            {reward = "haki", amount = 1, chance = 0.31},
            {reward = "weapon", chance = 0.22},
            {reward = "nothing", chance = 0.14}
        }
    },
    {
        name = "Treasure Guardian",
        island = "Treasure Island",
        level = 19,
        health = 900,
        damage = 49,
        description = "Gold Hoarder",
        loot = {
            {reward = "experience", amount = 1550, chance = 1.0},
            {reward = "bounty", amount = 9800, chance = 1.0},
            {reward = "beli", amount = 6100, chance = 0.94},
            {reward = "fruit", chance = 0.64},
            {reward = "haki", amount = 8, chance = 0.59},
            {reward = "weapon", chance = 0.49},
            {reward = "nothing", chance = 0.06}
        }
    },
    {
        name = "Thunder King",
        island = "Thunder Island",
        level = 20,
        health = 950,
        damage = 50,
        description = "Lightning Ruler",
        loot = {
            {reward = "experience", amount = 1600, chance = 1.0},
            {reward = "bounty", amount = 10200, chance = 1.0},
            {reward = "beli", amount = 6300, chance = 0.95},
            {reward = "fruit", chance = 0.66},
            {reward = "haki", amount = 9, chance = 0.61},
            {reward = "weapon", chance = 0.51},
            {reward = "nothing", chance = 0.05}
        }
    },
    {
        name = "Magma Titan",
        island = "Volcano Island",
        level = 21,
        health = 1000,
        damage = 52,
        description = "Lava Monster",
        loot = {
            {reward = "experience", amount = 1650, chance = 1.0},
            {reward = "bounty", amount = 10500, chance = 1.0},
            {reward = "beli", amount = 6400, chance = 0.95},
            {reward = "fruit", chance = 0.68},
            {reward = "haki", amount = 9, chance = 0.62},
            {reward = "weapon", chance = 0.52},
            {reward = "nothing", chance = 0.05}
        }
    },
    {
        name = "Wind Spectre",
        island = "Wind Island",
        level = 14,
        health = 650,
        damage = 38,
        description = "Air Guardian",
        loot = {
            {reward = "experience", amount = 1000, chance = 1.0},
            {reward = "bounty", amount = 6800, chance = 1.0},
            {reward = "beli", amount = 4000, chance = 0.92},
            {reward = "fruit", chance = 0.5},
            {reward = "haki", amount = 3, chance = 0.42},
            {reward = "weapon", chance = 0.32},
            {reward = "nothing", chance = 0.08}
        }
    },
    {
        name = "Solar Deity",
        island = "Sun Island",
        level = 18,
        health = 850,
        damage = 46,
        description = "Radiant Being",
        loot = {
            {reward = "experience", amount = 1400, chance = 1.0},
            {reward = "bounty", amount = 9200, chance = 1.0},
            {reward = "beli", amount = 5600, chance = 0.94},
            {reward = "fruit", chance = 0.61},
            {reward = "haki", amount = 7, chance = 0.56},
            {reward = "weapon", chance = 0.46},
            {reward = "nothing", chance = 0.06}
        }
    },
    {
        name = "Lunar Phantom",
        island = "Moon Island",
        level = 19,
        health = 900,
        damage = 49,
        description = "Night Shadow",
        loot = {
            {reward = "experience", amount = 1500, chance = 1.0},
            {reward = "bounty", amount = 9600, chance = 1.0},
            {reward = "beli", amount = 5900, chance = 0.94},
            {reward = "fruit", chance = 0.63},
            {reward = "haki", amount = 8, chance = 0.58},
            {reward = "weapon", chance = 0.48},
            {reward = "nothing", chance = 0.06}
        }
    },
    {
        name = "Celestial Guardian",
        island = "Star Island",
        level = 22,
        health = 1050,
        damage = 54,
        description = "Cosmic Protector",
        loot = {
            {reward = "experience", amount = 1750, chance = 1.0},
            {reward = "bounty", amount = 10800, chance = 1.0},
            {reward = "beli", amount = 6600, chance = 0.96},
            {reward = "fruit", chance = 0.71},
            {reward = "haki", amount = 10, chance = 0.66},
            {reward = "weapon", chance = 0.56},
            {reward = "nothing", chance = 0.04}
        }
    },
    {
        name = "Barrel Pirate",
        island = "Barrel Island",
        level = 3,
        health = 100,
        damage = 10,
        description = "Weak Pirate",
        loot = {
            {reward = "experience", amount = 150, chance = 1.0},
            {reward = "bounty", amount = 1000, chance = 1.0},
            {reward = "beli", amount = 500, chance = 0.5},
            {reward = "nothing", chance = 0.5}
        }
    },
    {
        name = "Crescent Bandit",
        island = "Crescent Island",
        level = 4,
        health = 150,
        damage = 12,
        description = "Bandit Chief",
        loot = {
            {reward = "experience", amount = 200, chance = 1.0},
            {reward = "bounty", amount = 1200, chance = 1.0},
            {reward = "beli", amount = 600, chance = 0.55},
            {reward = "fruit", chance = 0.1},
            {reward = "nothing", chance = 0.45}
        }
    },
    {
        name = "Silver Miner",
        island = "Silver Mine",
        level = 6,
        health = 280,
        damage = 20,
        description = "Mine Master",
        loot = {
            {reward = "experience", amount = 400, chance = 1.0},
            {reward = "bounty", amount = 2800, chance = 1.0},
            {reward = "beli", amount = 1500, chance = 0.75},
            {reward = "fruit", chance = 0.2},
            {reward = "haki", amount = 1, chance = 0.18},
            {reward = "nothing", chance = 0.3}
        }
    },
    {
        name = "Green Bit Warrior",
        island = "Green Bit",
        level = 25,
        health = 1200,
        damage = 60,
        description = "Gladiator",
        loot = {
            {reward = "experience", amount = 2000, chance = 1.0},
            {reward = "bounty", amount = 12300, chance = 1.0},
            {reward = "beli", amount = 7100, chance = 0.97},
            {reward = "fruit", chance = 0.76},
            {reward = "haki", amount = 12, chance = 0.71},
            {reward = "weapon", chance = 0.61},
            {reward = "nothing", chance = 0.03}
        }
    },
    {
        name = "Tontatta King",
        island = "Tontatta Kingdom",
        level = 23,
        health = 1100,
        damage = 56,
        description = "Dwarf Ruler",
        loot = {
            {reward = "experience", amount = 1880, chance = 1.0},
            {reward = "bounty", amount = 11600, chance = 1.0},
            {reward = "beli", amount = 6700, chance = 0.96},
            {reward = "fruit", chance = 0.72},
            {reward = "haki", amount = 11, chance = 0.67},
            {reward = "weapon", chance = 0.57},
            {reward = "nothing", chance = 0.04}
        }
    }
}

function IslandBosses.GetBossByIsland(islandName)
    for _, boss in ipairs(IslandBosses.Bosses) do
        if boss.island == islandName then
            return boss
        end
    end
    return nil
end

function IslandBosses.GetBossByName(bossName)
    for _, boss in ipairs(IslandBosses.Bosses) do
        if boss.name == bossName then
            return boss
        end
    end
    return nil
end

function IslandBosses.GetBossCount()
    return #IslandBosses.Bosses
end

return IslandBosses
