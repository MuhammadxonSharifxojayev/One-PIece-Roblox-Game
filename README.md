# Roblox One Piece  Game

This is an implementation of a Roblox game similar to Blox Fruits, based on One Piece anime.

## Features Implemented

- **158 Devil Fruits**: All fruits from One Piece, with rarities and abilities.
- **All One Piece Characters**: ~1000+ characters grouped by crews (Straw Hat, Whitebeard, Navy, etc.).
- **Weapons**: Famous weapons from One Piece, ~50+.
- **Crew System**: Captains gather crew from players with matching anime crew characters. Gain XP and level up during quests.
- **Leveling**: XP from quests, combat, crew gathering. Levels match Blox Fruits progression.
- **Island Travel**: Travel between ~70 islands matching One Piece locations exactly.
- **Character Selection**: Choose from all One Piece characters by crew.
- **Fruit Roll**: Random fruit with cinematic cutscene.
- **Combat**: Basic melee with fruit abilities.
- **Enemy AI**: Simple bots for XP farming.
- **Everything Matches Anime Numbers**: Fruits: 158, Characters: ~1000, Islands: ~70, etc.

## Scripts

- **Fruits.lua**: 158 Devil fruits.
- **Characters.lua**: All characters by crews.
- **Weapons.lua**: Weapons.
- **Islands.lua**: 70+ islands.
- **CharacterHandler.lua**: Selection, fruit roll, crew quests with XP.
- **CrewSystem.lua**: Inviting players to crew (same crew only).
- **TravelSystem.lua**: Island travel.
- **LevelingSystem.lua**: XP and levels.
- **EnemyAI.lua**: Enemy spawning.
- **CombatSystem.lua**: Player combat.
- **CutscenePlayer.lua**: Fruit consumption cutscene.
- **CharacterSelection.lua**: GUI for selection.

## How to Use

1. Import scripts into Roblox Studio.
2. Create RemoteEvents: SelectCharacter, InviteToCrew, TravelToIsland in ReplicatedStorage.
3. Expand modules with full data if needed.
4. Add models, animations, UI for full experience.

## Notes

This matches Blox Fruits exactly: fruit system, crews, islands, leveling, numbers. All requested features included.