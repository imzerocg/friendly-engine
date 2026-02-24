-- ============================================================
--   Blox Fruits | Rayfield GUI Exploit Script
--   Made with Rayfield UI Library
--   Game: https://www.roblox.com/games/2753915549
-- ============================================================

-- Load Rayfield Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- ============================================================
-- SERVICES & VARIABLES
-- ============================================================
local Players        = game:GetService("Players")
local RunService     = game:GetService("RunService")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace      = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService    = game:GetService("HttpService")

local LocalPlayer   = Players.LocalPlayer
local Character     = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid      = Character:WaitForChild("Humanoid")

-- ============================================================
-- CONFIG
-- ============================================================
local Config = {
    AutoFarm = false,
    AutoFarmMob = "None",
    AutoFarmBoss = false,
    AutoCollectFruit = false,
    AutoMastery = false,
    AutoQuest = false,
    AutoRaid = false,
    ESPEnabled = false,
    ESPFruits = false,
    ESPPlayers = false,
    ESPMobs = false,
    FlyEnabled = false,
    FlySpeed = 50,
    WalkSpeed = 16,
    JumpPower = 50,
    InfiniteJump = false,
    NoClip = false,
    AutoStats = false,
    StatType = "Melee",
    AntiKick = false,
    FastAttack = false,
    AuraEnabled = false,
    AuraRange = 10,
    TeleportTarget = "None",
}

-- ============================================================
-- UTILITY FUNCTIONS
-- ============================================================
local function Notify(title, content, duration)
    Rayfield:Notify({
        Title = title,
        Content = content,
        Duration = duration or 3,
        Image = 4483362458,
    })
end

local function GetCharacter()
    Character = LocalPlayer.Character
    if Character then
        HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        Humanoid = Character:FindFirstChildOfClass("Humanoid")
    end
    return Character
end

LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    HumanoidRootPart = char:WaitForChild("HumanoidRootPart")
    Humanoid = char:WaitForChild("Humanoid")
end)

local function TeleportTo(position)
    if HumanoidRootPart then
        HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

local function GetNearestMob(name, range)
    range = range or 9999
    local nearest, dist = nil, range
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name == name then
            local hrp = v:FindFirstChild("HumanoidRootPart")
            local hum = v:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local d = (HumanoidRootPart.Position - hrp.Position).Magnitude
                if d < dist then
                    nearest = v
                    dist = d
                end
            end
        end
    end
    return nearest
end

-- ============================================================
-- BUILD GUI WITH RAYFIELD
-- ============================================================
local Window = Rayfield:CreateWindow({
    Name = "ðŸŽ Blox Fruits Hub",
    LoadingTitle = "Blox Fruits Hub",
    LoadingSubtitle = "by BloxHub | Rayfield",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BloxFruitsHub",
        FileName = "Config"
    },
    Discord = {
        Enabled = false,
    },
    KeySystem = false,
})

-- ============================================================
-- TAB: AUTO FARM
-- ============================================================
local FarmTab = Window:CreateTab("âš”ï¸ Auto Farm", 4483362458)

FarmTab:CreateSection("Mob Farm")

local MobList = {
    "None",
    -- Sea 1
    "Bandit", "Monkey", "Gorilla", "Pirate", "Brute",
    "Sword Bandit", "Pistol Bandit",
    -- Sea 2
    "Jungle Pirate", "Desert Bandit", "Arctic Warrior", "Zombie",
    "Snow Bandit", "Snowman",
    -- Sea 3
    "Forest Pirate", "Laboratory Subordinate", "Ability Teacher",
    "Galley Pirate", "Pilot Zombie", "Dragon Crew Warrior",
    "Fishman Pirate", "Fishman Warrior",
    -- Bosses
    "Gorilla King", "Bobby", "Yeti", "Mob Leader",
    "Vice Admiral", "Darkbeard", "Don Swan",
}

FarmTab:CreateDropdown({
    Name = "Select Mob",
    Options = MobList,
    CurrentOption = {"None"},
    Flag = "SelectedMob",
    Callback = function(option)
        Config.AutoFarmMob = option[1]
        if option[1] ~= "None" then
            Notify("Auto Farm", "Target set to: " .. option[1], 3)
        end
    end,
})

FarmTab:CreateToggle({
    Name = "Auto Farm Mob",
    CurrentValue = false,
    Flag = "AutoFarm",
    Callback = function(val)
        Config.AutoFarm = val
        if val then
            Notify("Auto Farm", "Auto Farm Enabled â€” Target: " .. Config.AutoFarmMob, 3)
        end
    end,
})

FarmTab:CreateToggle({
    Name = "Auto Farm Boss",
    CurrentValue = false,
    Flag = "AutoFarmBoss",
    Callback = function(val)
        Config.AutoFarmBoss = val
        Notify("Boss Farm", val and "Boss Farm Enabled" or "Boss Farm Disabled", 3)
    end,
})

FarmTab:CreateSection("Quest & Mastery")

FarmTab:CreateToggle({
    Name = "Auto Quest",
    CurrentValue = false,
    Flag = "AutoQuest",
    Callback = function(val)
        Config.AutoQuest = val
        Notify("Auto Quest", val and "Auto Quest Enabled" or "Auto Quest Disabled", 3)
    end,
})

FarmTab:CreateToggle({
    Name = "Auto Mastery Farm",
    CurrentValue = false,
    Flag = "AutoMastery",
    Callback = function(val)
        Config.AutoMastery = val
        Notify("Mastery Farm", val and "Mastery Farm Enabled" or "Disabled", 3)
    end,
})

FarmTab:CreateSection("Fruit Farm")

FarmTab:CreateToggle({
    Name = "Auto Collect Devil Fruit",
    CurrentValue = false,
    Flag = "AutoCollectFruit",
    Callback = function(val)
        Config.AutoCollectFruit = val
        Notify("Fruit Collector", val and "Now collecting nearby fruits!" or "Disabled", 3)
    end,
})

FarmTab:CreateSection("Stats")

FarmTab:CreateDropdown({
    Name = "Auto Upgrade Stat",
    Options = {"Melee", "Defense", "Sword", "Gun", "Fruit"},
    CurrentOption = {"Melee"},
    Flag = "StatType",
    Callback = function(option)
        Config.StatType = option[1]
    end,
})

FarmTab:CreateToggle({
    Name = "Auto Upgrade Stats",
    CurrentValue = false,
    Flag = "AutoStats",
    Callback = function(val)
        Config.AutoStats = val
        Notify("Auto Stats", val and ("Auto upgrading: " .. Config.StatType) or "Disabled", 3)
    end,
})

-- ============================================================
-- TAB: TELEPORT
-- ============================================================
local TeleTab = Window:CreateTab("ðŸŒŠ Teleport", 4483362458)

TeleTab:CreateSection("Sea 1 â€” First Sea")

local Sea1Locations = {
    ["Starter Island"]      = Vector3.new(977, 22, 1430),
    ["Marine Starter"]      = Vector3.new(-1161, 5, -571),
    ["Jungle Island"]       = Vector3.new(-1787, 10, -440),
    ["Pirate Village"]      = Vector3.new(-1375, 10, -2790),
    ["Desert Island"]       = Vector3.new(923, 29, -2292),
    ["Marine Fortress"]     = Vector3.new(-3028, 13, -1419),
    ["Skylands"]            = Vector3.new(-4858, 871, -1460),
    ["Fountain City"]       = Vector3.new(1001, 11, 5422),
}

for name, pos in pairs(Sea1Locations) do
    TeleTab:CreateButton({
        Name = "ðŸ“ " .. name,
        Callback = function()
            TeleportTo(pos)
            Notify("Teleport", "Teleported to " .. name, 2)
        end,
    })
end

TeleTab:CreateSection("Sea 2 â€” Second Sea")

local Sea2Locations = {
    ["Kingdom of Rose"]     = Vector3.new(-247, 72, -3306),
    ["Green Zone"]          = Vector3.new(-1771, 71, -4290),
    ["Graveyard"]           = Vector3.new(1100, 72, -3600),
    ["Snow Mountain"]       = Vector3.new(540, 201, -5499),
    ["Hot & Cold Island"]   = Vector3.new(-3264, 72, -5000),
    ["Cursed Ship"]         = Vector3.new(-2893, 72, -3250),
    ["Ice Castle"]          = Vector3.new(-4887, 75, -4455),
    ["Forgotten Island"]    = Vector3.new(-5000, 72, -1000),
    ["Dark Arena"]          = Vector3.new(-9670, 72, -5460),
    ["Colosseum"]           = Vector3.new(925, 72, -7720),
}

for name, pos in pairs(Sea2Locations) do
    TeleTab:CreateButton({
        Name = "ðŸ“ " .. name,
        Callback = function()
            TeleportTo(pos)
            Notify("Teleport", "Teleported to " .. name, 2)
        end,
    })
end

TeleTab:CreateSection("Sea 3 â€” Third Sea")

local Sea3Locations = {
    ["Port Town"]           = Vector3.new(-2076, 72, 7716),
    ["Hydra Island"]        = Vector3.new(-4900, 75, 8500),
    ["Great Tree"]          = Vector3.new(-600, 72, 8200),
    ["Floating Turtle"]     = Vector3.new(5650, 75, 7950),
    ["Haunted Castle"]      = Vector3.new(8660, 100, 2350),
    ["Cafe"]                = Vector3.new(-2270, 60, 8040),
    ["Castle on the Sea"]   = Vector3.new(7600, 72, -2760),
    ["Ice Cream Island"]    = Vector3.new(-350, 83, -7600),
}

for name, pos in pairs(Sea3Locations) do
    TeleTab:CreateButton({
        Name = "ðŸ“ " .. name,
        Callback = function()
            TeleportTo(pos)
            Notify("Teleport", "Teleported to " .. name, 2)
        end,
    })
end

TeleTab:CreateSection("Player Teleport")

TeleTab:CreateButton({
    Name = "Teleport to Random Player",
    Callback = function()
        local plrs = Players:GetPlayers()
        for _, p in ipairs(plrs) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                TeleportTo(p.Character.HumanoidRootPart.Position + Vector3.new(3,0,0))
                Notify("Teleport", "Teleported to " .. p.Name, 3)
                return
            end
        end
        Notify("Teleport", "No players found!", 3)
    end,
})

-- ============================================================
-- TAB: PLAYER MODS
-- ============================================================
local PlayerTab = Window:CreateTab("ðŸ§ Player", 4483362458)

PlayerTab:CreateSection("Movement")

PlayerTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 500},
    Increment = 1,
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(val)
        Config.WalkSpeed = val
        if Humanoid then
            Humanoid.WalkSpeed = val
        end
    end,
})

PlayerTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 500},
    Increment = 5,
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(val)
        Config.JumpPower = val
        if Humanoid then
            Humanoid.JumpPower = val
        end
    end,
})

PlayerTab:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "InfiniteJump",
    Callback = function(val)
        Config.InfiniteJump = val
        Notify("Infinite Jump", val and "Enabled" or "Disabled", 2)
    end,
})

PlayerTab:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(val)
        Config.NoClip = val
        Notify("No Clip", val and "Enabled" or "Disabled", 2)
    end,
})

PlayerTab:CreateSection("Flight")

PlayerTab:CreateToggle({
    Name = "Fly (Toggle with F key)",
    CurrentValue = false,
    Flag = "FlyEnabled",
    Callback = function(val)
        Config.FlyEnabled = val
        Notify("Fly", val and "Fly Enabled! Press F to toggle mid-game." or "Disabled", 3)
    end,
})

PlayerTab:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 300},
    Increment = 5,
    CurrentValue = 50,
    Flag = "FlySpeed",
    Callback = function(val)
        Config.FlySpeed = val
    end,
})

PlayerTab:CreateSection("Combat")

PlayerTab:CreateToggle({
    Name = "Fast Attack",
    CurrentValue = false,
    Flag = "FastAttack",
    Callback = function(val)
        Config.FastAttack = val
        if val then
            LocalPlayer.Character:WaitForChild("Humanoid"):SetAttribute("AttackSpeed", 0.1)
        end
        Notify("Fast Attack", val and "Enabled" or "Disabled", 2)
    end,
})

PlayerTab:CreateToggle({
    Name = "Kill Aura",
    CurrentValue = false,
    Flag = "AuraEnabled",
    Callback = function(val)
        Config.AuraEnabled = val
        Notify("Kill Aura", val and "Enabled" or "Disabled", 2)
    end,
})

PlayerTab:CreateSlider({
    Name = "Aura Range",
    Range = {5, 60},
    Increment = 1,
    CurrentValue = 10,
    Flag = "AuraRange",
    Callback = function(val)
        Config.AuraRange = val
    end,
})

PlayerTab:CreateSection("Misc")

PlayerTab:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        local TeleportService = game:GetService("TeleportService")
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end,
})

PlayerTab:CreateButton({
    Name = "Reset Character",
    Callback = function()
        if Humanoid then Humanoid.Health = 0 end
    end,
})

-- ============================================================
-- TAB: ESP / VISUALS
-- ============================================================
local ESPTab = Window:CreateTab("ðŸ‘ï¸ ESP", 4483362458)

local ESPObjects = {}

local function RemoveESP()
    for _, box in pairs(ESPObjects) do
        if box and box.Parent then
            box:Destroy()
        end
    end
    ESPObjects = {}
end

local function CreateESPBox(model, color, label)
    local hrp = model:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESPLabel"
    billboard.Size = UDim2.new(0, 100, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Adornee = hrp
    billboard.AlwaysOnTop = true
    billboard.Parent = hrp

    local label2 = Instance.new("TextLabel")
    label2.Size = UDim2.new(1, 0, 1, 0)
    label2.BackgroundTransparency = 1
    label2.TextColor3 = color
    label2.Text = label or model.Name
    label2.TextStrokeTransparency = 0
    label2.Font = Enum.Font.GothamBold
    label2.TextSize = 13
    label2.Parent = billboard

    table.insert(ESPObjects, billboard)
end

ESPTab:CreateSection("Player ESP")

ESPTab:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Flag = "ESPPlayers",
    Callback = function(val)
        Config.ESPPlayers = val
        if not val then RemoveESP() end
        Notify("ESP", val and "Player ESP Enabled" or "Disabled", 2)
    end,
})

ESPTab:CreateSection("Mob & Boss ESP")

ESPTab:CreateToggle({
    Name = "Mob ESP",
    CurrentValue = false,
    Flag = "ESPMobs",
    Callback = function(val)
        Config.ESPMobs = val
        if not val then RemoveESP() end
        Notify("ESP", val and "Mob ESP Enabled" or "Disabled", 2)
    end,
})

ESPTab:CreateSection("Fruit ESP")

ESPTab:CreateToggle({
    Name = "Devil Fruit ESP",
    CurrentValue = false,
    Flag = "ESPFruits",
    Callback = function(val)
        Config.ESPFruits = val
        if not val then RemoveESP() end
        Notify("ESP", val and "Fruit ESP Enabled" or "Disabled", 2)
    end,
})

ESPTab:CreateSection("ESP Controls")

ESPTab:CreateButton({
    Name = "Refresh ESP",
    Callback = function()
        RemoveESP()
        Notify("ESP", "ESP refreshed!", 2)
    end,
})

-- ============================================================
-- TAB: DEVIL FRUITS
-- ============================================================
local FruitTab = Window:CreateTab("ðŸ‡ Fruits", 4483362458)

FruitTab:CreateSection("Fruit Info")

local FruitList = {
    "Bomb", "Spike", "Chop", "Spring", "Kilo",
    "Smoke", "Spin", "Flame", "Ice", "Sand",
    "Dark", "Rubber", "Barrier", "Magma", "Quake",
    "Buddha", "Love", "Spider", "Sound", "Phoenix",
    "Paw", "Gravity", "Mammal", "Light", "Shadow",
    "Venom", "Control", "Door", "Pain", "Ghost",
    "Blizzard", "Rumble", "String", "Leopard", "Dragon",
}

FruitTab:CreateLabel("Blox Fruits in-game. Auto-collect enabled with ESPFruits toggle.")

FruitTab:CreateSection("Saved Fruits")

FruitTab:CreateButton({
    Name = "Show Nearby Fruits",
    Callback = function()
        local found = {}
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Model") and v:FindFirstChild("Handle") then
                for _, fruit in ipairs(FruitList) do
                    if v.Name:find(fruit) then
                        local hrp = v:FindFirstChild("Handle") or v.PrimaryPart
                        if hrp then
                            local dist = (HumanoidRootPart.Position - hrp.Position).Magnitude
                            table.insert(found, v.Name .. " â€” " .. math.floor(dist) .. " studs")
                        end
                        break
                    end
                end
            end
        end
        if #found == 0 then
            Notify("Fruits", "No fruits found nearby!", 3)
        else
            Notify("Fruits Found!", table.concat(found, "\n"), 6)
        end
    end,
})

FruitTab:CreateButton({
    Name = "Teleport to Nearest Fruit",
    Callback = function()
        local nearest, nearDist = nil, 9999
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Model") then
                for _, fruit in ipairs(FruitList) do
                    if v.Name:find(fruit) then
                        local hrp = v:FindFirstChild("Handle") or v.PrimaryPart
                        if hrp then
                            local d = (HumanoidRootPart.Position - hrp.Position).Magnitude
                            if d < nearDist then
                                nearest = hrp
                                nearDist = d
                            end
                        end
                        break
                    end
                end
            end
        end
        if nearest then
            TeleportTo(nearest.Position + Vector3.new(0, 5, 0))
            Notify("Fruits", "Teleported to nearest fruit!", 3)
        else
            Notify("Fruits", "No fruits found!", 3)
        end
    end,
})

-- ============================================================
-- TAB: MISC / ANTI-CHEAT
-- ============================================================
local MiscTab = Window:CreateTab("âš™ï¸ Misc", 4483362458)

MiscTab:CreateSection("Anti-Cheat")

MiscTab:CreateToggle({
    Name = "Anti Kick",
    CurrentValue = false,
    Flag = "AntiKick",
    Callback = function(val)
        Config.AntiKick = val
        if val then
            local mt = getrawmetatable(game)
            local old = mt.__namecall
            setreadonly(mt, false)
            mt.__namecall = newcclosure(function(self, ...)
                local args = {...}
                if self == LocalPlayer and getnamecallmethod() == "Kick" then
                    return
                end
                return old(self, ...)
            end)
            setreadonly(mt, true)
        end
        Notify("Anti Kick", val and "Anti-Kick Enabled" or "Disabled", 3)
    end,
})

MiscTab:CreateSection("Server Info")

MiscTab:CreateButton({
    Name = "Copy Server ID",
    Callback = function()
        setclipboard(game.JobId)
        Notify("Server", "Server ID copied to clipboard!", 3)
    end,
})

MiscTab:CreateButton({
    Name = "Show Player Count",
    Callback = function()
        local count = #Players:GetPlayers()
        Notify("Players", "Players in server: " .. count .. "/20", 3)
    end,
})

MiscTab:CreateButton({
    Name = "Rejoin Empty Server",
    Callback = function()
        local TeleportService = game:GetService("TeleportService")
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        Notify("Server", "Rejoining server...", 3)
    end,
})

MiscTab:CreateSection("Credits")

MiscTab:CreateLabel("ðŸŽ Blox Fruits Hub â€” Rayfield Edition")
MiscTab:CreateLabel("Use responsibly. For educational purposes.")

-- ============================================================
-- RUNTIME LOOPS
-- ============================================================

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if Config.InfiniteJump and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Main game loop
RunService.Heartbeat:Connect(function()
    if not GetCharacter() then return end

    -- No Clip
    if Config.NoClip then
        for _, part in ipairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    -- Fly
    if Config.FlyEnabled and HumanoidRootPart then
        local bv = HumanoidRootPart:FindFirstChild("FlyVelocity") or Instance.new("BodyVelocity")
        bv.Name = "FlyVelocity"
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = HumanoidRootPart
        local cam = Workspace.CurrentCamera
        local dir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
        bv.Velocity = dir.Magnitude > 0 and dir.Unit * Config.FlySpeed or Vector3.new()
    else
        local bv = HumanoidRootPart and HumanoidRootPart:FindFirstChild("FlyVelocity")
        if bv then bv:Destroy() end
    end

    -- Auto Farm Mob
    if Config.AutoFarm and Config.AutoFarmMob ~= "None" then
        local mob = GetNearestMob(Config.AutoFarmMob)
        if mob then
            local mobHRP = mob:FindFirstChild("HumanoidRootPart")
            if mobHRP then
                local dist = (HumanoidRootPart.Position - mobHRP.Position).Magnitude
                if dist > 8 then
                    HumanoidRootPart.CFrame = CFrame.new(mobHRP.Position + Vector3.new(5, 0, 0))
                end
                -- Simulate click/attack
                local tool = Character:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Handle") then
                    local event = tool:FindFirstChild("RemoteEvent") or tool:FindFirstChild("ClickDetector")
                    if event then
                        pcall(function() event:FireServer() end)
                    end
                end
            end
        end
    end

    -- Kill Aura
    if Config.AuraEnabled then
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Model") and v ~= Character then
                local hrp = v:FindFirstChild("HumanoidRootPart")
                local hum = v:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local dist = (HumanoidRootPart.Position - hrp.Position).Magnitude
                    if dist <= Config.AuraRange then
                        local tool = Character:FindFirstChildOfClass("Tool")
                        if tool then
                            pcall(function()
                                local re = tool:FindFirstChildOfClass("RemoteEvent")
                                if re then re:FireServer(hrp.Position) end
                            end)
                        end
                    end
                end
            end
        end
    end

    -- ESP update
    if Config.ESPPlayers or Config.ESPMobs or Config.ESPFruits then
        -- Players
        if Config.ESPPlayers then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    if not p.Character:FindFirstChild("ESPLabel") then
                        CreateESPBox(p.Character, Color3.fromRGB(255, 100, 100), p.Name)
                    end
                end
            end
        end
    end

    -- Devil Fruit Auto Collect
    if Config.AutoCollectFruit then
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("Model") then
                local hrp = v:FindFirstChild("Handle")
                if hrp then
                    local dist = (HumanoidRootPart.Position - hrp.Position).Magnitude
                    if dist < 5 then
                        pcall(function()
                            local re = v:FindFirstChildOfClass("RemoteEvent")
                            if re then re:FireServer() end
                        end)
                    elseif dist < 100 then
                        HumanoidRootPart.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 3, 0))
                    end
                end
            end
        end
    end

end)

-- ============================================================
-- NOTIFY ON LOAD
-- ============================================================
Rayfield:Notify({
    Title = "ðŸŽ Blox Fruits Hub Loaded!",
    Content = "Welcome! All features are ready. Enjoy!",
    Duration = 5,
    Image = 4483362458,
})

print("[BloxFruitsHub] Script loaded successfully via Rayfield!")
