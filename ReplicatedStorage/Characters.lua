-- ReplicatedStorage/Characters.lua
-- One Piece crews, characters, and member data for Roblox game

local Characters = {}

Characters.Crews = {
    StrawHat = {
        {name = "Monkey D. Luffy", role = "Captain", fruit = "Gomu Gomu", haki = {1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 17, 18, 19, 20, 21, 22}},
        {name = "Roronoa Zoro", role = "Swordsman", weapon = "Wado Ichimonji", haki = {1, 2, 6, 7, 8, 9, 10, 11, 12, 17, 18, 20, 21}},
        {name = "Nami", role = "Navigator", weapon = "Climatact", haki = {3, 5}},
        {name = "Usopp", role = "Sniper", weapon = "Kabuto", haki = {3, 4}},
        {name = "Sanji", role = "Cook", weapon = "Black Leg Style", haki = {3, 6, 10}},
        {name = "Tony Tony Chopper", role = "Doctor", fruit = "Hito Hito", haki = {3}},
        {name = "Nico Robin", role = "Archaeologist", fruit = "Hana Hana", haki = {3, 5}},
        {name = "Franky", role = "Shipwright", weapon = "Coup de Burst", haki = {3}},
        {name = "Brook", role = "Musician", fruit = "Yomi Yomi", weapon = "Soul Solid", haki = {3}},
        {name = "Jimbei", role = "Helmsman", weapon = "Fish-Man Karate", haki = {3, 6, 13}}
    },
    RedHair = {
        {name = "Shanks", role = "Captain", weapon = "Gryphon", haki = {1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 20}},
        {name = "Benn Beckman", role = "First Mate", weapon = "Sniper Rifle", haki = {3, 4, 6}},
        {name = "Lucky Roux", role = "Chef", haki = {3, 6}},
        {name = "Yasopp", role = "Sniper", weapon = "Long Rifle", haki = {3, 4}}
    },
    Whitebeard = {
        {name = "Edward Newgate", role = "Captain", fruit = "Gura Gura", haki = {1, 2, 3, 5, 6, 7, 8, 10, 11, 12, 18}},
        {name = "Marco", role = "1st Division Commander", fruit = "Tori Tori (Model: Phoenix)", haki = {1, 3, 6, 7, 8, 10, 11}},
        {name = "Ace", role = "2nd Division Commander", fruit = "Mera Mera", haki = {1, 3, 6, 10}},
        {name = "Jozu", role = "3rd Division Commander", haki = {3, 6, 13}},
        {name = "Vista", role = "5th Division Commander", weapon = "Shusui", haki = {3, 6, 10}},
        {name = "Izo", role = "6th Division Commander", haki = {3, 6}}
    },
    BigMom = {
        {name = "Charlotte Linlin", role = "Captain", fruit = "Soru Soru", haki = {1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 18}},
        {name = "Charlotte Katakuri", role = "Sweet Commander", fruit = "Mochi Mochi", haki = {4, 6, 7, 8, 10, 11, 14, 16}},
        {name = "Charlotte Smoothie", role = "Sweet Commander", fruit = "Shibo Shibo", haki = {3, 6, 10}},
        {name = "Charlotte Cracker", role = "Sweet Commander", fruit = "Bisu Bisu", haki = {3, 6, 10}},
        {name = "Charlotte Perospero", role = "Minister of Candy", fruit = "Pero Pero", haki = {3, 6}}
    },
    Kaido = {
        {name = "Kaido", role = "Captain", fruit = "Uo Uo (Model: Seiryu)", haki = {1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 14, 17, 18, 20}},
        {name = "King", role = "Right-Hand Man", fruit = "Ryu Ryu (Model: Pteranodon)", haki = {1, 3, 6, 7, 8, 10, 11}},
        {name = "Queen", role = "Right-Hand Man", fruit = "Ryu Ryu (Model: Brachiosaurus)", haki = {1, 3, 6, 10}},
        {name = "Jack", role = "Right-Hand Man", haki = {1, 3, 6, 10}}
    },
    Blackbeard = {
        {name = "Marshall D. Teach", role = "Captain", fruit = "Yami Yami", haki = {1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 18}},
        {name = "Jesus Burgess", role = "First Mate", haki = {3, 6}},
        {name = "Shiliew", role = "Executioner", fruit = "Maboroshi Maboroshi", haki = {3, 6}},
        {name = "Van Augur", role = "Sniper", haki = {3, 4}}
    },
    Roger = {
        {name = "Gol D. Roger", role = "Captain", weapon = "Sword", haki = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 17, 18, 19, 20, 21}},
        {name = "Silvers Rayleigh", role = "First Mate", weapon = "Haki Mastery", haki = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 17, 18, 19, 20}}
    },
    Revolutionary = {
        {name = "Monkey D. Dragon", role = "Leader", haki = {1, 2, 3, 5, 6, 7, 10, 11}},
        {name = "Sabo", role = "Chief of Staff", fruit = "Mera Mera", haki = {1, 3, 6, 7, 8, 10}},
        {name = "Ivankov", role = "Commander", fruit = "Horu Horu", haki = {3, 6}},
        {name = "Koala", role = "Officer", haki = {3, 6}}
    },
    Marine = {
        {name = "Sengoku", role = "Fleet Admiral", haki = {1, 3, 6, 7, 8, 10, 11}},
        {name = "Monkey D. Garp", role = "Vice Admiral", haki = {1, 3, 6, 7, 8, 10, 11}},
        {name = "Akainu", role = "Fleet Admiral", fruit = "Magu Magu", haki = {1, 3, 6, 7, 8, 10, 11}},
        {name = "Aokiji", role = "Admiral", fruit = "Hie Hie", haki = {1, 3, 6, 7, 8, 10}},
        {name = "Kizaru", role = "Admiral", fruit = "Pika Pika", haki = {1, 3, 6, 10}},
        {name = "Fujitora", role = "Admiral", fruit = "Zushi Zushi", haki = {1, 3, 6, 10}},
        {name = "Green Bull", role = "Admiral", haki = {1, 3, 6, 10}}
    },
    Shichibukai = {
        {name = "Dracule Mihawk", role = "Warlord", weapon = "Yoru", haki = {1, 2, 3, 6, 7, 8, 9, 10, 11, 12}},
        {name = "Bartholomew Kuma", role = "Warlord", fruit = "Nikyu Nikyu", haki = {3, 6, 10}},
        {name = "Boa Hancock", role = "Warlord", fruit = "Mero Mero", haki = {1, 3, 5, 6, 10, 15}},
        {name = "Crocodile", role = "Warlord", fruit = "Suna Suna", haki = {3, 6, 10}},
        {name = "Donquixote Doflamingo", role = "Warlord", fruit = "Ito Ito", haki = {1, 3, 4, 6, 7, 8, 10, 11}}
    },
    Heart = {
        {name = "Trafalgar D. Water Law", role = "Captain", fruit = "Ope Ope", haki = {1, 3, 6, 7, 8, 10}},
        {name = "Bepo", role = "Navigator", haki = {3}},
        {name = "Shachi", role = "Crewman", haki = {3}},
        {name = "Penguin", role = "Crewman", haki = {3}}
    },
    Kid = {
        {name = "Eustass Kid", role = "Captain", haki = {1, 3, 6, 7, 8, 10}},
        {name = "Killer", role = "Combatant", haki = {3, 6, 10}}
    },
    Mink = {
        {name = "Carrot", role = "Warrior", fruit = "Mogu Mogu", haki = {3}},
        {name = "Pedro", role = "Swordsman", haki = {3, 6}}
    }
}

function Characters.GetCrew(crewName)
    return Characters.Crews[crewName] or {}
end

function Characters.GetAllCrews()
    local crews = {}
    for crewName, members in pairs(Characters.Crews) do
        crews[crewName] = members
    end
    return crews
end

function Characters.IsCaptain(characterName)
    for crewName, members in pairs(Characters.Crews) do
        for _, member in ipairs(members) do
            if member.name == characterName and member.role == "Captain" then
                return true, crewName
            end
        end
    end
    return false
end

return Characters
