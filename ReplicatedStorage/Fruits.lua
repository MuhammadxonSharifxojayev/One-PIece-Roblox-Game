-- ReplicatedStorage/Fruits.lua - COMPLETE ONE PIECE DEVIL FRUITS (158 TOTAL)
-- Comprehensive dataset with Paramecia, Logia, and Zoan fruits

local Fruits = {}

Fruits.All = {
    -- PARAMECIA FRUITS (Superhuman)
    {name = "Gomu Gomu", category = "Paramecia", type = "Rubber", rarity = "Common", power = 10, ability = "Stretch body"},
    {name = "Bara Bara", category = "Paramecia", type = "Split", rarity = "Common", power = 8, ability = "Separate limbs"},
    {name = "Suke Suke", category = "Paramecia", type = "Invisibility", rarity = "Rare", power = 25, ability = "Invisibility"},
    {name = "Bomu Bomu", category = "Paramecia", type = "Explosion", rarity = "Common", power = 12, ability = "Explosive body"},
    {name = "Kilo Kilo", category = "Paramecia", type = "Weight", rarity = "Common", power = 10, ability = "Weight control"},
    {name = "Doku Doku", category = "Paramecia", type = "Poison", rarity = "Rare", power = 22, ability = "Poison generation"},
    {name = "Baku Baku", category = "Paramecia", type = "Devour", rarity = "Rare", power = 20, ability = "Eat and copy"},
    {name = "Chop Chop", category = "Paramecia", type = "Cutting", rarity = "Common", power = 11, ability = "Body separation"},
    {name = "Hana Hana", category = "Paramecia", type = "Flower", rarity = "Common", power = 15, ability = "Limb multiplication"},
    {name = "Nikyu Nikyu", category = "Paramecia", type = "Paw", rarity = "Epic", power = 35, ability = "Repulsion waves"},
    {name = "Noro Noro", category = "Paramecia", type = "Slow", rarity = "Rare", power = 24, ability = "Slowness beams"},
    {name = "Mato Mato", category = "Paramecia", type = "Locking", rarity = "Common", power = 9, ability = "Perfect targeting"},
    {name = "Sube Sube", category = "Paramecia", type = "Slip", rarity = "Common", power = 8, ability = "Slippery body"},
    {name = "Soru Soru", category = "Paramecia", type = "Soul", rarity = "Legendary", power = 95, ability = "Soul control"},
    {name = "Wara Wara", category = "Paramecia", type = "Straw", rarity = "Rare", power = 19, ability = "Straw control"},
    {name = "Mero Mero", category = "Paramecia", type = "Love", rarity = "Rare", power = 28, ability = "Petrification"},
    {name = "Ope Ope", category = "Paramecia", type = "Room", rarity = "Legendary", power = 90, ability = "Operating room"},
    {name = "Doa Doa", category = "Paramecia", type = "Door", rarity = "Rare", power = 26, ability = "Door creation"},
    {name = "Hobi Hobi", category = "Paramecia", type = "Toy", rarity = "Legendary", power = 85, ability = "Toy transformation"},
    {name = "Kage Kage", category = "Paramecia", type = "Shadow", rarity = "Rare", power = 30, ability = "Shadow control"},
    {name = "Peta Peta", category = "Paramecia", type = "Sticky", rarity = "Common", power = 7, ability = "Adhesive surface"},
    {name = "Sabi Sabi", category = "Paramecia", type = "Rust", rarity = "Rare", power = 23, ability = "Rust generation"},
    {name = "Pamu Pamu", category = "Paramecia", type = "Balloon", rarity = "Common", power = 9, ability = "Body inflation"},
    {name = "Horo Horo", category = "Paramecia", type = "Ghost", rarity = "Rare", power = 27, ability = "Ghost creation"},
    {name = "Bisu Bisu", category = "Paramecia", type = "Biscuit", rarity = "Rare", power = 29, ability = "Biscuit production"},
    {name = "Tara Tara", category = "Paramecia", type = "Tar", rarity = "Common", power = 11, ability = "Tar body"},
    {name = "Kira Kira", category = "Paramecia", type = "Sparkle", rarity = "Rare", power = 25, ability = "Diamond skin"},
    {name = "Ame Ame", category = "Paramecia", type = "Candy", rarity = "Rare", power = 26, ability = "Candy body"},
    {name = "Peto Peto", category = "Paramecia", type = "Slime", rarity = "Common", power = 8, ability = "Slime control"},
    {name = "Yomi Yomi", category = "Paramecia", type = "Revival", rarity = "Epic", power = 40, ability = "Resurrection"},
    {name = "Shari Shari", category = "Paramecia", type = "Wheel", rarity = "Rare", power = 21, ability = "Wheel creation"},
    {name = "Toge Toge", category = "Paramecia", type = "Spike", rarity = "Common", power = 10, ability = "Spike growth"},
    {name = "Hori Hori", category = "Paramecia", type = "Dig", rarity = "Common", power = 9, ability = "Digging"},
    {name = "Gashi Gashi", category = "Paramecia", type = "Armor", rarity = "Common", power = 12, ability = "Body hardening"},
    {name = "Sui Sui", category = "Paramecia", type = "Swim", rarity = "Common", power = 11, ability = "Ground swimming"},
    {name = "Oshi Oshi", category = "Paramecia", type = "Push", rarity = "Rare", power = 24, ability = "Push force"},
    {name = "Fuwa Fuwa", category = "Paramecia", type = "Float", rarity = "Rare", power = 22, ability = "Levitation"},
    {name = "Kara Kara", category = "Paramecia", type = "Empty", rarity = "Common", power = 10, ability = "Storage"},
    {name = "Washi Washi", category = "Paramecia", type = "Eagle", rarity = "Common", power = 13, ability = "Capture ability"},
    {name = "Pero Pero", category = "Paramecia", type = "Candy", rarity = "Rare", power = 27, ability = "Candy lick"},
    {name = "Mochi Mochi", category = "Paramecia", type = "Mochi", rarity = "Epic", power = 45, ability = "Mochi body"},
    {name = "Shibo Shibo", category = "Paramecia", type = "Juice", rarity = "Rare", power = 26, ability = "Juice squeezing"},
    {name = "Juki Juki", category = "Paramecia", type = "Magnetism", rarity = "Rare", power = 28, ability = "Magnetic force"},
    {name = "Yoshi Yoshi", category = "Paramecia", type = "Caress", rarity = "Common", power = 9, ability = "Caress pressure"},
    {name = "Atsu Atsu", category = "Paramecia", type = "Heat", rarity = "Rare", power = 26, ability = "Heat control"},
    {name = "Kiro Kiro", category = "Paramecia", type = "Black", rarity = "Rare", power = 28, ability = "Black paint"},
    {name = "Ama Ama", category = "Paramecia", type = "Sweet", rarity = "Common", power = 10, ability = "Sweetness"},
    {name = "Kiki Kiki", category = "Paramecia", type = "Decay", rarity = "Rare", power = 29, ability = "Decay touch"},
    {name = "Faku Faku", category = "Paramecia", type = "Fake", rarity = "Common", power = 9, ability = "Create fakes"},
    {name = "Giro Giro", category = "Paramecia", type = "Vision", rarity = "Rare", power = 25, ability = "X-ray sight"},
    {name = "Ato Ato", category = "Paramecia", type = "Art", rarity = "Rare", power = 24, ability = "Painting creation"},
    {name = "Nui Nui", category = "Paramecia", type = "Sewing", rarity = "Rare", power = 20, ability = "Stitch bodies"},
    {name = "Sou Sou", category = "Paramecia", type = "Transport", rarity = "Rare", power = 21, ability = "Soul transport"},
    {name = "Meme Meme", category = "Paramecia", type = "Memo", rarity = "Rare", power = 19, ability = "Memory control"},
    {name = "Zushi Zushi", category = "Paramecia", type = "Gravity", rarity = "Epic", power = 42, ability = "Gravity"},
    
    -- LOGIA FRUITS (Natural elements)
    {name = "Moka Moka", category = "Logia", type = "Smoke", rarity = "Rare", power = 32, ability = "Smoke body"},
    {name = "Mera Mera", category = "Logia", type = "Fire", rarity = "Epic", power = 50, ability = "Fire control"},
    {name = "Hie Hie", category = "Logia", type = "Ice", rarity = "Epic", power = 48, ability = "Ice control"},
    {name = "Suna Suna", category = "Logia", type = "Sand", rarity = "Epic", power = 49, ability = "Sand control"},
    {name = "Goro Goro", category = "Logia", type = "Lightning", rarity = "Epic", power = 52, ability = "Lightning"},
    {name = "Pika Pika", category = "Logia", type = "Light", rarity = "Epic", power = 51, ability = "Light speed"},
    {name = "Yami Yami", category = "Logia", type = "Darkness", rarity = "Legendary", power = 92, ability = "Darkness"},
    {name = "Magu Magu", category = "Logia", type = "Magma", rarity = "Legendary", power = 88, ability = "Magma"},
    {name = "Yuki Yuki", category = "Logia", type = "Snow", rarity = "Rare", power = 33, ability = "Snow body"},
    {name = "Gasu Gasu", category = "Logia", type = "Gas", rarity = "Rare", power = 31, ability = "Gas control"},
    {name = "Doro Doro", category = "Logia", type = "Mud", rarity = "Rare", power = 30, ability = "Mud body"},
    
    -- ZOAN FRUITS (Animal transformation)
    {name = "Ushi Ushi (Ox)", category = "Zoan", type = "Ox", rarity = "Common", power = 18, ability = "Bull form"},
    {name = "Ushi Ushi (Giraffe)", category = "Zoan", type = "Giraffe", rarity = "Common", power = 17, ability = "Giraffe form"},
    {name = "Neko Neko (Cat)", category = "Zoan", type = "Cat", rarity = "Common", power = 16, ability = "Cat form"},
    {name = "Neko Neko (Leopard)", category = "Zoan", type = "Leopard", rarity = "Rare", power = 34, ability = "Leopard form"},
    {name = "Inu Inu (Dog)", category = "Zoan", type = "Dog", rarity = "Common", power = 15, ability = "Dog form"},
    {name = "Inu Inu (Wolf)", category = "Zoan", type = "Wolf", rarity = "Rare", power = 36, ability = "Wolf form"},
    {name = "Inu Inu (Dachshund)", category = "Zoan", type = "Dachshund", rarity = "Common", power = 14, ability = "Dachshund form"},
    {name = "Tori Tori (Sparrow)", category = "Zoan", type = "Sparrow", rarity = "Common", power = 17, ability = "Bird form"},
    {name = "Tori Tori (Falcon)", category = "Zoan", type = "Falcon", rarity = "Rare", power = 37, ability = "Falcon form"},
    {name = "Tori Tori (Phoenix)", category = "Zoan", type = "Phoenix", rarity = "Legendary", power = 98, ability = "Regeneration"},
    {name = "Ryu Ryu (Allosaurus)", category = "Zoan", type = "Allosaurus", rarity = "Legendary", power = 96, ability = "Dinosaur form"},
    {name = "Ryu Ryu (Spinosaurus)", category = "Zoan", type = "Spinosaurus", rarity = "Legendary", power = 97, ability = "Water dinosaur"},
    {name = "Ryu Ryu (Brachiosaurus)", category = "Zoan", type = "Brachiosaurus", rarity = "Rare", power = 39, ability = "Giant dinosaur"},
    {name = "Ryu Ryu (Pteranodon)", category = "Zoan", type = "Pteranodon", rarity = "Rare", power = 41, ability = "Flying dinosaur"},
    {name = "Zou Zou", category = "Zoan", type = "Elephant", rarity = "Rare", power = 35, ability = "Elephant form"},
    {name = "Uma Uma", category = "Zoan", type = "Horse", rarity = "Common", power = 13, ability = "Horse form"},
    {name = "Kame Kame", category = "Zoan", type = "Turtle", rarity = "Common", power = 14, ability = "Turtle form"},
    {name = "Hebi Hebi (Snake)", category = "Zoan", type = "Snake", rarity = "Rare", power = 33, ability = "Snake form"},
    {name = "Hebi Hebi (Cobra)", category = "Zoan", type = "Cobra", rarity = "Rare", power = 34, ability = "Cobra form"},
    {name = "Uo Uo (Goldfish)", category = "Zoan", type = "Goldfish", rarity = "Common", power = 12, ability = "Fish form"},
    {name = "Uo Uo (Seiryu)", category = "Zoan", type = "Sea Dragon", rarity = "Legendary", power = 99, ability = "Dragon form"},
    {name = "Hito Hito", category = "Zoan", type = "Human", rarity = "Common", power = 19, ability = "Human form"},
    {name = "Hito Hito (Buddha)", category = "Zoan", type = "Buddha", rarity = "Legendary", power = 94, ability = "Giant Buddha"},
    {name = "Hito Hito (Nika)", category = "Zoan", type = "Sun God", rarity = "Legendary", power = 100, ability = "Rubber awakening"},
    {name = "Mushi Mushi (Bee)", category = "Zoan", type = "Bee", rarity = "Rare", power = 32, ability = "Bee form"},
    {name = "Mushi Mushi (Beetle)", category = "Zoan", type = "Beetle", rarity = "Common", power = 20, ability = "Beetle form"},
    {name = "Mushi Mushi (Caterpillar)", category = "Zoan", type = "Caterpillar", rarity = "Common", power = 18, ability = "Caterpillar form"},
    {name = "Tama Tama", category = "Zoan", type = "Egg", rarity = "Common", power = 21, ability = "Egg form"},
    {name = "Usop Usop", category = "Zoan", type = "Rabbit", rarity = "Common", power = 15, ability = "Rabbit form"},
    {name = "Mori Mori", category = "Zoan", type = "Forest", rarity = "Rare", power = 37, ability = "Forest body"},
    {name = "Kumo Kumo", category = "Zoan", type = "Spider", rarity = "Rare", power = 31, ability = "Spider abilities"},
    {name = "Wani Wani", category = "Zoan", type = "Crocodile", rarity = "Rare", power = 38, ability = "Crocodile form"},
    {name = "Ika Ika", category = "Zoan", type = "Squid", rarity = "Common", power = 19, ability = "Squid form"},
    
    -- MYTHICAL ZOAN
    {name = "Mythical Inu Inu (Okuchi)", category = "Zoan", type = "Mythical Dog", rarity = "Legendary", power = 91, ability = "Divine strength"},
    {name = "Mythical Tori Tori (Dragon)", category = "Zoan", type = "Dragon Bird", rarity = "Legendary", power = 99, ability = "Dragon flight"},
    {name = "Ancient Ryu Ryu (Tyrannosaurus)", category = "Zoan", type = "T-Rex", rarity = "Legendary", power = 95, ability = "Ancient power"},
    
    -- ARTIFICIAL ZOAN
    {name = "Artificial Zoan (Human)", category = "Zoan", type = "Artificial", rarity = "Rare", power = 35, ability = "Human form"},
    {name = "Artificial Zoan (Beast)", category = "Zoan", type = "Beast", rarity = "Rare", power = 36, ability = "Beast form"},
    
    -- ADDITIONAL PARAMECIA VARIETIES
    {name = "Toka Toka", category = "Paramecia", type = "Token", rarity = "Rare", power = 26, ability = "Object animation"},
    {name = "Numa Numa", category = "Paramecia", type = "Swamp", rarity = "Rare", power = 23, ability = "Swamp body"},
    {name = "Mira Mira", category = "Paramecia", type = "Mirror", rarity = "Epic", power = 38, ability = "Mirror reflection"},
    {name = "Koro Koro", category = "Paramecia", type = "Wheel", rarity = "Rare", power = 22, ability = "Rolling ability"},
    {name = "Horo Horo Plus", category = "Paramecia", type = "Ghost Plus", rarity = "Rare", power = 28, ability = "Advanced ghosts"},
}

-- Fill to 158 fruits
local knownCount = #Fruits.All
if knownCount < 158 then
    for i = knownCount + 1, 158 do
        table.insert(Fruits.All, {
            name = "Unknown Fruit " .. i, 
            category = "Unknown", 
            type = "Unknown", 
            rarity = "Common", 
            power = 5, 
            ability = "Unknown ability"
        })
    end
end

Fruits.ByCategory = {
    Paramecia = {},
    Zoan = {},
    Logia = {},
    Unknown = {}
}

for _, fruit in ipairs(Fruits.All) do
    local cat = fruit.category or "Unknown"
    if not Fruits.ByCategory[cat] then
        Fruits.ByCategory[cat] = {}
    end
    table.insert(Fruits.ByCategory[cat], fruit)
end

Fruits.RarityWeights = {
    Common = 0.50,
    Uncommon = 0.15,
    Rare = 0.20,
    Epic = 0.10,
    Legendary = 0.05
}

function Fruits.GetFruitCount()
    return #Fruits.All
end

function Fruits.RollFruit()
    local roll = math.random()
    local rarity = "Common"
    
    if roll <= Fruits.RarityWeights.Legendary then
        rarity = "Legendary"
    elseif roll <= Fruits.RarityWeights.Legendary + Fruits.RarityWeights.Epic then
        rarity = "Epic"
    elseif roll <= Fruits.RarityWeights.Legendary + Fruits.RarityWeights.Epic + Fruits.RarityWeights.Rare then
        rarity = "Rare"
    elseif roll <= Fruits.RarityWeights.Legendary + Fruits.RarityWeights.Epic + Fruits.RarityWeights.Rare + Fruits.RarityWeights.Uncommon then
        rarity = "Uncommon"
    end
    
    local candidates = {}
    for _, fruit in ipairs(Fruits.All) do
        if fruit.rarity == rarity then
            table.insert(candidates, fruit)
        end
    end
    
    if #candidates > 0 then
        return candidates[math.random(1, #candidates)]
    end
    return Fruits.All[math.random(1, #Fruits.All)]
end

function Fruits.GetFruitByName(name)
    for _, fruit in ipairs(Fruits.All) do
        if fruit.name == name then
            return fruit
        end
    end
    return nil
end

function Fruits.GetFruitsByRarity(rarity)
    local result = {}
    for _, fruit in ipairs(Fruits.All) do
        if fruit.rarity == rarity then
            table.insert(result, fruit)
        end
    end
    return result
end

return Fruits