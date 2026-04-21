# Project Requirements Document (PRD)
## Roblox Game: Abandoned City Survival

**Version:** 2.0 (Updated 2026-03-01)  
**Primary Focus:** Teamwork & Surviving Together (Multiplayer-first, Single-player supported)

---

## 1. Game Overview

**Title (Working):** Abandoned City Survival  
**Genre:** Multiplayer Survival  
**Platform:** Roblox  
**Session Length:** ~30 minutes total  
**Players per Match:** 1–10 players  
**Lobby Capacity:** 35 players  
**Target Audience:** Ages 10+ (designed for cooperative fun with friends)

Players must survive **150 in-game days** in an abandoned city filled with zombies. They must build a base, gather resources, defeat waves of zombies, survive special events, and ultimately escape — **working together as a team**.

---

## 2. Core Game Loop

1. Spawn in Lobby (up to 35 players)
2. Buy weapons, classes, ammo, supplies
3. Select helicopter → choose team size (1–10 players)
4. Deploy into abandoned city
5. Gather supplies & build base (with teammates)
6. Survive zombie waves (coordinate defense)
7. Defend against stronghold events (every 10 days - requires coordinated defense)
8. Manage economy & upgrades (shared team resources encouraged)
9. Survive until Day 150
10. Escape & receive final reward

---

## 3. Session & Save System

### Save Points
- **Milestone Saves:** Game auto-saves every 10 days (at Stronghold Events)
- **Single-player:** Can resume from last milestone
- **Multiplayer:** Session continues if players disconnect; rejoin available

### Rejoin System (Multiplayer)
- Players who disconnect can rejoin the same party
- Rejoining player resumes at current day where teammates are
- Items/currency saved on disconnect
- If entire party dies → respawn at base, Day 1

---

## 4. Timing System

- Entire 150-day run = ~30 minutes real time
- Day/Night cycles adjusted to fit total time
- Optional sleep mechanic:
  - If ALL players sleep in beds → skip forward 10 days
  - Acts as a 10-day refresh mechanic
  - Requires team coordination (all must agree to sleep)

---

## 5. Lobby System

### Features:
- Capacity: 35 players
- Shopkeeper NPC
- Class selection
- Ammo & weapon purchase
- Team formation area:
  - Players can invite friends to party
  - Matchmaking for random teams
- Helicopter area:
  - 3 helicopters
  - Player chooses team size (1–10)
  - Match starts when team is ready

---

## 6. Death & Revive Mechanics

### Multiplayer Mode
1. **Downed State:** When player health reaches 0, they enter "downed" state (can crawl but not fight)
2. **Teammate Revive:** Another player can use a Med-Kit to revive downed teammate
3. **Full Death:** If revive times out or no Med-Kits available:
   - Player dies and spectates teammates
   - Can be revived at base for $500 (automatic option when reaching milestone/base)
4. **Team Wipe:** If entire party dies:
   - Last surviving player sees "Revive Team?" prompt
   - Yes → Entire team respawns at base, **Day 1 reset**
   - No → Return to lobby

### Single-Player Mode
1. **Death:** Player dies when health reaches 0
2. **Revive Prompt:** "Revive and Continue?" appears
3. **Yes →** Respawn at base, **lose 25% of current money and random items**
4. **No →** Return to lobby

### Med-Kits
- Found in world as loot
- Purchasable in shop (10 Med-Kits for $100)
- Robux purchase: 100 Med-Kits or Unlimited Med-Kits ($2,500)
- Required to revive downed teammates

---

## 7. Economy System

### Starting Economy
- Players earn $1 per night survived
- Zombies drop currency
- Citizens can be rescued for rewards
- Team bonuses for coordinated survival

### Pricing Rules
- Items increase in cost over time
- Entry-level weapons cost ~$100
- Legendary tier is highest cost
- Team purchases encouraged (shared base resources)

### End Reward
- If players survive all 150 days:
  - Final reward = $1,200,000 in-game currency
  - Bonus rewards for team coordination score

---

## 8. Weapons & Equipment

### Starter Tier (Green - Weakest)
- 100 HP enemies
- Basic pistol
- Low damage weapons

### Mid Tier (Blue - Stronger)
- Improved weapons
- Scopes
- Higher zombie HP

### Legendary Tier
- RPG
- Red Nuke ("Red Button")
- Ray Gun
- Bomb Cannon
- Riot Shields
- Special scopes

---

## 9. Zombie System

### Zombie Spawning
- Continuous spawning during waves
- Spawn rate increases each day
- Spawning paused during "Safe Time" at base if force field active

### Zombie Difficulty Scaling

| Tier | Color   | HP           | Spawn Rate |
| ---- | ------- | ------------ | ---------- |
| Weak | Green   | 100 HP       | Common     |
| Mid  | Blue    | 500 HP       | Uncommon   |
| Strong | Purple | 2,000 HP     | Rare       |
| Boss | Special | 1,000,000 HP | Event only |

### Final Boss
- 1,000,000 HP
- Must be defeated in under 5 minutes
- **Requires coordinated team attack** (10 players optimal, minimum 5)
- Recommended: RPG / Red Nuke / teamwork

---

## 10. Base Building & Team Defense

Players must:
- Gather food, water, bandages
- Build defensive structures (turrets, walls)
- Install **Force Field** around base (requires team resources)
- Assign team roles (defender, scavenger, builder)

### Force Field System
- Requires 3 players to activate simultaneously
- Protects base from zombies for limited time
- Cooldown after use

### Special Systems
- Zombie Crusher Area
  - Throw zombies into crusher
  - Prevent infection spread
  - 10-day cooldown before reuse

---

## 11. Stronghold Event

- Occurs every 10 days (milestone)
- **Team Challenge:** Increased difficulty wave
- Rewards: Stronghold Grenade + team bonus
- **Save point triggered** after successful defense
- Requires coordinated defense strategies

---

## 12. Robux Monetization Store

Optional purchases:
- Ray Gun
- Become a Zombie
- Instant Base Build
- Instant Revive (skip death penalty)
- 100 Medkits
- Unlimited medkits ($2,500)
- Special weapons

---

## 13. Additional Systems

- Radar gun to track zombie speed
- Citizens rescue mechanic
- Supply gathering escalation
- Prices increase progressively
- Infection prevention mechanics
- Crusher mechanic cooldown (10 days)
- **Team Communication:** Ping system for marking zombies/resources

---

## 14. Win Condition

Players win if:
- They survive 150 days
- Base remains operational
- Final boss defeated (if triggered)
- Escape is completed
- **Teamwork bonus:** Extra rewards for high team coordination score

---

## 15. Technical Notes

- Multiplayer server-based game
- Use Roblox Studio (Lua scripting)
- Core systems required:
  - Lobby system with team formation
  - Team selection system
  - Day/Night cycle timer
  - Zombie AI with scaling HP and spawning
  - Death & revive mechanics (Med-Kits, rejoin)
  - Economy manager with team bonuses
  - Inventory & shop system
  - Base building system
  - Force field team activation
  - Event trigger system (Stronghold)
  - Boss AI requiring coordination
  - Rejoin disconnect handling
  - Save system at milestones
  - Monetization hooks

---

**END OF PRD v2.0**
