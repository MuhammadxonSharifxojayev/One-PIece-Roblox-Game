-- ReplicatedStorage/Haki.lua
-- Haki system with 22 types and character-specific usage

local Haki = {}

-- All 22 Haki types
Haki.Types = {
    -- Conqueror's Haki (Haoshoku)
    {
        id = 1,
        name = "Conqueror's Haki",
        type = "Haoshoku",
        level = "S",
        cost = 50000,
        description = "Rare ability to command and dominate enemies",
        powerMultiplier = 2.0,
        characters = {"Luffy", "Zoro", "Shanks", "Kaido", "BigMom"}
    },
    
    -- Conqueror's Haki - Advanced
    {
        id = 2,
        name = "Conqueror's Haki: Infusion",
        type = "Haoshoku",
        level = "SS",
        cost = 100000,
        description = "Channel Conqueror's Haki into weapons",
        powerMultiplier = 3.0,
        characters = {"Luffy", "Zoro"}
    },
    
    -- Observation Haki Basics
    {
        id = 3,
        name = "Observation Haki",
        type = "Kenbunshoku",
        level = "A",
        cost = 10000,
        description = "Sense nearby enemies and their power",
        range = 100,
        characters = {"Luffy", "Sanji", "Usopp", "Enel"}
    },
    
    -- Observation Haki - Future Sight
    {
        id = 4,
        name = "Observation Haki: Future Sight",
        type = "Kenbunshoku",
        level = "S",
        cost = 40000,
        description = "Predict enemy movements moments in advance",
        range = 150,
        characters = {"Luffy", "Katakuri"}
    },
    
    -- Observation Haki - Emotional Sense
    {
        id = 5,
        name = "Observation Haki: Emotion Sense",
        type = "Kenbunshoku",
        level = "A",
        cost = 15000,
        description = "Detect emotions and intentions of others",
        range = 80,
        characters = {"Luffy", "Enel", "Boa Hancock"}
    },
    
    -- Armament Haki Basics
    {
        id = 6,
        name = "Armament Haki",
        type = "Busoshoku",
        level = "A",
        cost = 8000,
        description = "Harden body and weapons, increase defense",
        defenseMultiplier = 1.5,
        characters = {"Luffy", "Zoro", "Sanji", "Law", "Smoker"}
    },
    
    -- Armament Haki - Internal Destruction
    {
        id = 7,
        name = "Armament Haki: Internal Destruction",
        type = "Busoshoku",
        level = "S",
        cost = 35000,
        description = "Damage enemies from the inside",
        powerMultiplier = 2.5,
        characters = {"Luffy", "Zoro", "Kaido"}
    },
    
    -- Armament Haki - Advanced Flow
    {
        id = 8,
        name = "Armament Haki: Advanced Flow",
        type = "Busoshoku",
        level = "S",
        cost = 30000,
        description = "Flow Haki throughout body for efficiency",
        costReduction = 0.7,
        characters = {"Luffy", "Zoro"}
    },
    
    -- Armament Haki - Black Blade
    {
        id = 9,
        name = "Armament Haki: Black Blade",
        type = "Busoshoku",
        level = "SS",
        cost = 60000,
        description = "Permanently coat blade with Haki",
        powerMultiplier = 3.5,
        characters = {"Zoro", "Mihawk"}
    },
    
    -- Combat Applications
    {
        id = 10,
        name = "Haki Enhanced Strike",
        type = "Combat",
        level = "A",
        cost = 12000,
        description = "Strike with Armament Haki for bonus damage",
        damageBonus = 50,
        characters = {"Luffy", "Zoro", "Sanji"}
    },
    
    {
        id = 11,
        name = "Haki Deflection",
        type = "Combat",
        level = "A",
        cost = 11000,
        description = "Block attacks using Haki defense",
        blockChance = 0.6,
        characters = {"Luffy", "Zoro"}
    },
    
    {
        id = 12,
        name = "Conqueror's Domain",
        type = "Combat",
        level = "S",
        cost = 45000,
        description = "Create area of Haoshoku influence",
        areaOfEffect = 200,
        characters = {"Luffy", "Zoro", "Kaido"}
    },
    
    -- Defensive Applications
    {
        id = 13,
        name = "Haki Coating",
        type = "Defense",
        level = "A",
        cost = 9000,
        description = "Coat body with Armament Haki",
        defenseMultiplier = 2.0,
        characters = {"Luffy", "Zoro", "Sanji"}
    },
    
    {
        id = 14,
        name = "Haki Reflection",
        type = "Defense",
        level = "S",
        cost = 32000,
        description = "Reflect damage back to attacker",
        damageReflection = 0.5,
        characters = {"Luffy", "Zoro"}
    },
    
    -- Sensory Applications
    {
        id = 15,
        name = "Life Force Detection",
        type = "Sensory",
        level = "A",
        cost = 13000,
        description = "Detect all life force in large area",
        range = 200,
        characters = {"Luffy", "Enel", "Boa Hancock"}
    },
    
    {
        id = 16,
        name = "Intent Reading",
        type = "Sensory",
        level = "A",
        cost = 14000,
        description = "Read intentions of nearby enemies",
        range = 150,
        characters = {"Luffy", "Katakuri"}
    },
    
    -- Special Abilities
    {
        id = 17,
        name = "Haki Surge",
        type = "Special",
        level = "S",
        cost = 25000,
        description = "Temporary massive power boost",
        durationSeconds = 10,
        powerMultiplier = 2.5,
        cooldown = 30,
        characters = {"Luffy", "Zoro"}
    },
    
    {
        id = 18,
        name = "Haki Aura",
        type = "Special",
        level = "A",
        cost = 20000,
        description = "Emit constant Haki aura around body",
        damagePerSecond = 5,
        characters = {"Luffy", "Zoro", "Kaido"}
    },
    
    -- Advanced Techniques
    {
        id = 19,
        name = "Combined Haki Flow",
        type = "Advanced",
        level = "SS",
        cost = 75000,
        description = "Combine all three Haki types",
        powerMultiplier = 4.0,
        characters = {"Luffy"}
    },
    
    {
        id = 20,
        name = "Haki Resonance",
        type = "Advanced",
        level = "S",
        cost = 40000,
        description = "Resonate Haki with allies for boost",
        teamBonus = 1.3,
        characters = {"Luffy", "Zoro", "Shanks"}
    },
    
    -- Master Level
    {
        id = 21,
        name = "Perfect Haki Mastery",
        type = "Master",
        level = "SSS",
        cost = 200000,
        description = "Master all Haki applications",
        allMultiplier = 1.5,
        characters = {"Luffy", "Zoro"}
    },
    
    {
        id = 22,
        name = "Ultimate Dominance",
        type = "Master",
        level = "SSS",
        cost = 250000,
        description = "Ultimate Haoshoku and Busoshoku fusion",
        powerMultiplier = 5.0,
        characters = {"Luffy"}
    }
}

-- Get Haki by ID
function Haki.GetHaki(id)
    for _, haki in ipairs(Haki.Types) do
        if haki.id == id then
            return haki
        end
    end
    return nil
end

-- Get Haki by name
function Haki.GetHakiByName(name)
    for _, haki in ipairs(Haki.Types) do
        if haki.name == name then
            return haki
        end
    end
    return nil
end

-- Check if character can use specific Haki
function Haki.CanUseHaki(characterName, hakiId)
    local haki = Haki.GetHaki(hakiId)
    if not haki then return false end
    
    for _, char in ipairs(haki.characters) do
        if char == characterName then
            return true
        end
    end
    return false
end

-- Get all Haki for a character
function Haki.GetCharacterHaki(characterName)
    local result = {}
    for _, haki in ipairs(Haki.Types) do
        for _, char in ipairs(haki.characters) do
            if char == characterName then
                table.insert(result, haki)
                break
            end
        end
    end
    return result
end

-- Get Haki by type
function Haki.GetHakiByType(hakiType)
    local result = {}
    for _, haki in ipairs(Haki.Types) do
        if haki.type == hakiType then
            table.insert(result, haki)
        end
    end
    return result
end

-- Get all Haki count
function Haki.GetCount()
    return #Haki.Types
end

return Haki
