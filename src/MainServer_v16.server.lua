
-- ============================================
-- INVENTORY SYSTEM
-- ============================================
local function getPlayerInventory(player)
    if not PlayerInventories[player.UserId] then
        PlayerInventories[player.UserId] = {
            weapons = {},
            consumables = {medkit = 0, food = 0},
            ammo = {pistol = 50},
            equipped = nil
        }
    end
    return PlayerInventories[player.UserId]
end

local function syncInventory(player)
    local inv = getPlayerInventory(player)
    InventorySyncEvent:FireClient(player, inv)
end

-- Open/Close Inventory
OpenInventoryEvent.OnServerEvent:Connect(function(player)
    syncInventory(player)
    OpenInventoryEvent:FireClient(player, getPlayerInventory(player))
end)

CloseInventoryEvent.OnServerEvent:Connect(function(player)
    CloseInventoryEvent:FireClient(player)
end)

-- Equip weapon
EquipWeaponEvent.OnServerEvent:Connect(function(player, weaponId)
    local inv = getPlayerInventory(player)
    if not inv.weapons[weaponId] and weaponId ~= "Pistol" then return end
    
    -- Unequip current
    if player.Character then
        local current = player.Character:FindFirstChildOfClass("Tool")
        if current then
            current:Destroy()
            inv.equipped = nil
        end
    end
    
    -- Equip new (or pistol if starting)
    local weaponName = weaponId:gsub("^%l", string.upper)
    local weapons = ServerStorage:WaitForChild("Weapons")
    local template = weapons:FindFirstChild(weaponName)
    
    if template and player.Character then
        local newWeapon = template:Clone()
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            newWeapon.Parent = player.Backpack
            humanoid:EquipTool(newWeapon)
            inv.equipped = weaponName
            print("[V16] " .. player.Name .. " equipped " .. weaponName)
        end
    end
    
    syncInventory(player)
end)

print("[V16] Inventory system active")

-- ============================================
-- SHOP SYSTEM
-- ============================================
local function openShopForPlayer(player)
    local currentDay = GameState.currentDay
    local shopData = {}
    
    for _, item in ipairs(ShopItems) do
        local price = getScaledPrice(item.basePrice, currentDay)
        local locked = currentDay < item.reqDay
        table.insert(shopData, {
            id = item.id,
            name = item.name,
            price = price,
            category = item.category,
            locked = locked,
            reqDay = item.reqDay
        })
    end
    
    OpenShopEvent:FireClient(player, shopData)
    print("[V16] Shop opened for " .. player.Name .. " (Day " .. currentDay .. ")")
end

-- Purchase handler
PurchaseRequestEvent.OnServerEvent:Connect(function(player, itemId)
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end
    
    local money = leaderstats:FindFirstChild("Money")
    if not money then return end
    
    local itemData = nil
    for _, item in ipairs(ShopItems) do
        if item.id == itemId then
            itemData = item
            break
        end
    end
    
    if not itemData then
        PurchaseResultEvent:FireClient(player, {success = false, message = "Item not found"})
        return
    end
    
    if GameState.currentDay < itemData.reqDay then
        PurchaseResultEvent:FireClient(player, {success = false, message = "Requires Day " .. itemData.reqDay})
        return
    end
    
    local price = getScaledPrice(itemData.basePrice, GameState.currentDay)
    
    if money.Value < price then
        PurchaseResultEvent:FireClient(player, {success = false, message = "Need $" .. price})
        return
    end
    
    -- Process purchase
    money.Value = money.Value - price
    local inv = getPlayerInventory(player)
    
    if itemData.category == "weapon" then
        inv.weapons[itemData.id] = true
        PurchaseResultEvent:FireClient(player, {success = true, message = "Purchased " .. itemData.name .. "! Press 'I' to equip.", item = itemData.id})
    elseif itemData.category == "consumable" then
        inv.consumables[itemData.id] = (inv.consumables[itemData.id] or 0) + 1
        PurchaseResultEvent:FireClient(player, {success = true, message = "+1 " .. itemData.name})
    elseif itemData.category == "ammo" then
        inv.ammo.pistol = (inv.ammo.pistol or 0) + 50
        PurchaseResultEvent:FireClient(player, {success = true, message = "+50 Pistol Ammo"})
    end
    
    syncInventory(player)
    print("[V16] " .. player.Name .. " purchased " .. itemData.name .. " for $" .. price)
end)

-- Shop Prompt handler
OpenShopEvent.OnServerEvent:Connect(function(player)
    openShopForPlayer(player)
end)

CloseShopEvent.OnServerEvent:Connect(function(player)
    CloseShopEvent:FireClient(player)
end)

-- Create Shop NPC
local function createShop()
    local existing = Workspace:FindFirstChild("Shopkeeper")
    if existing then existing:Destroy() end
    
    local shopkeeper = Instance.new("Model")
    shopkeeper.Name = "Shopkeeper"
    
    local torso = Instance.new("Part")
    torso.Name = "Torso"
    torso.Size = Vector3.new(2, 3, 1)
    torso.Color = Color3.fromRGB(100, 150, 200)
    torso.Anchored = true
    torso.Position = Vector3.new(20, 5, 20)
    torso.Parent = shopkeeper
    shopkeeper.PrimaryPart = torso
    
    local head = Instance.new("Part")
    head.Name = "Head"
    head.Shape = Enum.PartType.Ball
    head.Size = Vector3.new(1.5, 1.5, 1.5)
    head.Color = Color3.fromRGB(255, 220, 177)
    head.Anchored = true
    head.Position = Vector3.new(20, 7, 20)
    head.Parent = shopkeeper
    
    local label = Instance.new("BillboardGui")
    label.Size = UDim2.new(0, 120, 0, 40)
    label.StudsOffset = Vector3.new(0, 4, 0)
    label.AlwaysOnTop = true
    label.Parent = torso
    
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.Text = "🛒 SHOPKEEPER"
    text.TextColor3 = Color3.fromRGB(255, 255, 100)
    text.TextStrokeTransparency = 0.5
    text.Font = Enum.Font.GothamBold
    text.TextSize = 16
    text.Parent = label
    
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Open Shop"
    prompt.ObjectText = "Shopkeeper"
    prompt.MaxActivationDistance = 12
    prompt.KeyboardKeyCode = Enum.KeyCode.E
    prompt.Parent = torso
    
    prompt.Triggered:Connect(function(player)
        openShopForPlayer(player)
    end)
    
    shopkeeper.Parent = Workspace
    GameState.shopActive = true
    print("[V16] Shop created at (20, 5, 20)")
end
createShop()

print("[V16] Shop system active")

-- ============================================
-- DAY/NIGHT CYCLE
-- ============================================
local function updateLighting(hour)
    Lighting.TimeOfDay = string.format("%02d:00:00", hour)
    if hour >= 6 and hour < 18 then
        Lighting.Brightness = 3
        SharedIsDay.Value = true
        GameState.isDay = true
    else
        Lighting.Brightness = 0.5
        SharedIsDay.Value = false
        GameState.isDay = false
    end
    SharedTime.Value = hour
    GameState.currentTime = hour
end

task.spawn(function()
    while true do
        print("[V16] === DAY " .. GameState.currentDay .. " BEGINNING ===")
        for hour = 6, 18 do
            updateLighting(hour)
            task.wait(25)
        end
        for hour = 18, 24 do
            updateLighting(hour)
            task.wait(15)
        end
        for hour = 0, 5 do
            updateLighting(hour)
            task.wait(15)
        end
        GameState.currentDay = GameState.currentDay + 1
        SharedDay.Value = GameState.currentDay
        if GameState.maxZombies < 50 then
            GameState.maxZombies = GameState.maxZombies + 2
        end
    end
end)

print("[V16] Day/Night cycle active")

-- ============================================
-- PLAYER HANDLING
-- ============================================
Players.PlayerAdded:Connect(function(player)
    print("[V16] PLAYER JOINED: " .. player.Name)
    
    -- Leaderstats
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    
    local money = Instance.new("IntValue")
    money.Name = "Money"
    money.Value = 100
    money.Parent = leaderstats
    
    local dayValue = Instance.new("IntValue")
    dayValue.Name = "Day"
    dayValue.Value = GameState.currentDay
    dayValue.Parent = leaderstats
    
    local timeValue = Instance.new("StringValue")
    timeValue.Name = "Time"
    timeValue.Value = "14:00"
    timeValue.Parent = leaderstats
    
    leaderstats.Parent = player
    
    -- Initialize inventory
    getPlayerInventory(player)
    
    -- Character spawn handler
    player.CharacterAdded:Connect(function(character)
        print("[V16] Character spawned for " .. player.Name)
        task.wait(0.5)
        
        -- Auto-equip inventory weapon or pistol
        local inv = getPlayerInventory(player)
        local weaponToEquip = inv.equipped or "Pistol"
        
        local weapons = ServerStorage:WaitForChild("Weapons")
        local template = weapons:FindFirstChild(weaponToEquip)
        
        if template then
            local newWeapon = template:Clone()
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                newWeapon.Parent = player.Backpack
                humanoid:EquipTool(newWeapon)
                print("[V16] " .. weaponToEquip .. " equipped for " .. player.Name)
            end
        end
    end)
    
    -- Send game state
    task.delay(3, function()
        if player.Parent then
            GameStateSyncEvent:FireClient(player, {
                day = GameState.currentDay,
                time = GameState.currentTime,
                isDay = GameState.isDay
            })
            print("[V16] Game state synced to " .. player.Name)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    print("[V16] PLAYER LEFT: " .. player.Name)
    PlayerInventories[player.UserId] = nil
end)

-- ============================================
-- STARTUP COMPLETE
-- ============================================
print("\n========================================")
print("  GAME MANAGER RUNNING - VERSION 16")
print("========================================")
print("✅ Systems Active:")
print("   🔫 Pistol - In StarterPack")
print("   🧟 Zombies - Spawning every 3-8s")
print("   📦 Items - Spawning with ProximityPrompt")
print("   🛒 Shop - At (20, 5, 20) with purchase system")
print("   📊 Inventory - Press 'I' to manage weapons")
print("   💰 Economy - Prices scale with Day")
print("   ☀️ Day/Night - Cycle running")
print("   🏙️ Boundaries - 512x512 with kill zone")
print("\nPress F9 to see output!")
print("========================================\n")
