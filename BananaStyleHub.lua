-- BananaStyleHub.lua - Blox Fruits Hub (Dark & Gold Theme)
repeat task.wait(0.2) until game:IsLoaded()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local CommF = Remotes:WaitForChild("CommF_")

-- Cleanup old UI if re-executed
pcall(function()
    local old = CoreGui:FindFirstChild("BananaStyleHub")
    if old then old:Destroy() end
end)

-- Global State
getgenv().HubState = getgenv().HubState or {
    SelectedWeapon = "Melee",
    AutoFarmLevel = false,
    AutoFarmNearest = false,
    AutoFactoryRaid = false,
    AutoPirateRaid = false,
    AutoFarmEctoplasm = false,
    AutoBuso = true,
    BringMob = true,
    FastAttack = true,
    AutoStatMelee = false,
    AutoStatDefense = false,
    AutoStatSword = false,
    AutoStatFruit = false,
    EspPlayers = false,
    EspFruits = false,
}
local State = getgenv().HubState

-- Sea Detection
local PlaceId = game.PlaceId
local SeaIndex = 1
if PlaceId == 4442272183 or PlaceId == 79091703265657 then
    SeaIndex = 2
elseif PlaceId == 7449423635 or PlaceId == 100117331123089 then
    SeaIndex = 3
end

-- Helper: Tween to CFrame
local function TweenTo(targetCFrame, speed)
    speed = speed or 300
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local dist = (hrp.Position - targetCFrame.Position).Magnitude
    if dist <= 15 then
        hrp.CFrame = targetCFrame
        return
    end
    local info = TweenInfo.new(dist / speed, Enum.EasingStyle.Linear)
    local tween = TweenService:Create(hrp, info, {CFrame = targetCFrame})
    tween:Play()
    return tween
end

-- Helper: Equip Weapon
local function EquipWeapon(weaponType)
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not char or not backpack then return end
    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.ToolTip == weaponType then
            tool.Parent = char
            return tool
        end
    end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and tool.ToolTip == weaponType then
            return tool
        end
    end
end

-- Helper: Buso Haki
local function EnsureBuso()
    if not State.AutoBuso then return end
    local char = LocalPlayer.Character
    if char and not char:FindFirstChild("HasBuso") then
        pcall(function() CommF:InvokeServer("Buso") end)
    end
end

-- Helper: Attack (RegisterAttack + RegisterHit + VirtualUser fallback)
local VirtualUser = game:GetService("VirtualUser")
local function DoAttack(targetMob)
    pcall(function()
        local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
        local regAttack = net and net:FindFirstChild("RE/RegisterAttack")
        local regHit = net and net:FindFirstChild("RE/RegisterHit")
        if regAttack and regHit and targetMob and targetMob:FindFirstChild("HumanoidRootPart") then
            regAttack:FireServer(0)
            regHit:FireServer(targetMob.HumanoidRootPart, {})
        end
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(1280, 672))
    end)
end

-- ==========================================
-- UI CONSTRUCTION (Dark + Gold Banana Style)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BananaStyleHub"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

local COLORS = {
    Bg = Color3.fromRGB(16, 17, 22),
    Sidebar = Color3.fromRGB(13, 14, 18),
    Card = Color3.fromRGB(22, 23, 29),
    Border = Color3.fromRGB(48, 44, 30),
    Gold = Color3.fromRGB(240, 185, 11),
    Text = Color3.fromRGB(240, 240, 240),
    Muted = Color3.fromRGB(160, 160, 170),
}

-- Floating Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 44, 0, 44)
ToggleBtn.Position = UDim2.new(0, 18, 0, 90)
ToggleBtn.BackgroundColor3 = COLORS.Bg
ToggleBtn.Text = "BH"
ToggleBtn.TextColor3 = COLORS.Gold
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 16
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
local tbStroke = Instance.new("UIStroke", ToggleBtn)
tbStroke.Color = COLORS.Gold
tbStroke.Thickness = 2

-- Main Window
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 620, 0, 380)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -190)
MainFrame.BackgroundColor3 = COLORS.Bg
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
local mainStroke = Instance.new("UIStroke", MainFrame)
mainStroke.Color = COLORS.Border
mainStroke.Thickness = 1.5

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Top Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -20, 0, 32)
TitleLabel.Position = UDim2.new(0, 12, 0, 4)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Banana Hub Blox Fruit Script"
TitleLabel.TextColor3 = COLORS.Gold
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 175, 1, -44)
Sidebar.Position = UDim2.new(0, 8, 0, 36)
Sidebar.BackgroundColor3 = COLORS.Sidebar
Sidebar.Parent = MainFrame
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -12, 0, 28)
SearchBox.Position = UDim2.new(0, 6, 0, 6)
SearchBox.BackgroundColor3 = COLORS.Card
SearchBox.PlaceholderText = "Search section or Func..."
SearchBox.PlaceholderColor3 = COLORS.Muted
SearchBox.Text = ""
SearchBox.TextColor3 = COLORS.Text
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.ClearTextOnFocus = false
SearchBox.Parent = Sidebar
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 5)

local TabList = Instance.new("ScrollingFrame")
TabList.Size = UDim2.new(1, -8, 1, -42)
TabList.Position = UDim2.new(0, 4, 0, 38)
TabList.BackgroundTransparency = 1
TabList.ScrollBarThickness = 2
TabList.CanvasSize = UDim2.new(0, 0, 0, 0)
TabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabList.Parent = Sidebar
local tabLayout = Instance.new("UIListLayout", TabList)
tabLayout.Padding = UDim.new(0, 4)

-- Content Area
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -198, 1, -44)
ContentArea.Position = UDim2.new(0, 190, 0, 36)
ContentArea.BackgroundColor3 = COLORS.Sidebar
ContentArea.Parent = MainFrame
Instance.new("UICorner", ContentArea).CornerRadius = UDim.new(0, 6)

local ContentHeader = Instance.new("TextLabel")
ContentHeader.Size = UDim2.new(1, -16, 0, 30)
ContentHeader.Position = UDim2.new(0, 10, 0, 4)
ContentHeader.BackgroundTransparency = 1
ContentHeader.Text = "Farming"
ContentHeader.TextColor3 = COLORS.Text
ContentHeader.Font = Enum.Font.GothamBold
ContentHeader.TextSize = 15
ContentHeader.TextXAlignment = Enum.TextXAlignment.Left
ContentHeader.Parent = ContentArea

local PagesFolder = Instance.new("Folder", ContentArea)

local Tabs = {}
local TabButtons = {}

local function CreateTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, -12, 1, -40)
    page.Position = UDim2.new(0, 6, 0, 36)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = PagesFolder
    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 28)
    btn.BackgroundColor3 = COLORS.Card
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. name
    btn.TextColor3 = COLORS.Muted
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = TabList
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local indicator = Instance.new("Frame", btn)
    indicator.Size = UDim2.new(0, 3, 0, 16)
    indicator.Position = UDim2.new(0, 2, 0.5, -8)
    indicator.BackgroundColor3 = COLORS.Gold
    indicator.Visible = false
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Tabs) do p.Visible = false end
        for _, b in pairs(TabButtons) do
            b.Btn.TextColor3 = COLORS.Muted
            b.Btn.BackgroundTransparency = 1
            b.Ind.Visible = false
        end
        page.Visible = true
        btn.TextColor3 = COLORS.Text
        btn.BackgroundTransparency = 0
        indicator.Visible = true
        ContentHeader.Text = name
    end)

    Tabs[name] = page
    TabButtons[name] = {Btn = btn, Ind = indicator}
    return page
end

local function AddSection(page, title)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -6, 0, 24)
    lbl.BackgroundColor3 = COLORS.Card
    lbl.Text = title
    lbl.TextColor3 = COLORS.Gold
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.Parent = page
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 5)
end

local function AddToggle(page, text, stateKey, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -6, 0, 34)
    row.BackgroundColor3 = COLORS.Card
    row.Parent = page
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -46, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = COLORS.Text
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local box = Instance.new("TextButton")
    box.Size = UDim2.new(0, 20, 0, 20)
    box.Position = UDim2.new(1, -30, 0.5, -10)
    box.BackgroundColor3 = State[stateKey] and COLORS.Gold or COLORS.Bg
    box.Text = State[stateKey] and "✓" or ""
    box.TextColor3 = COLORS.Bg
    box.Font = Enum.Font.GothamBold
    box.TextSize = 13
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    local stroke = Instance.new("UIStroke", box)
    stroke.Color = COLORS.Gold
    stroke.Thickness = 1.5

    box.MouseButton1Click:Connect(function()
        State[stateKey] = not State[stateKey]
        box.BackgroundColor3 = State[stateKey] and COLORS.Gold or COLORS.Bg
        box.Text = State[stateKey] and "✓" or ""
        if callback then callback(State[stateKey]) end
    end)
end

local function AddDropdownCycle(page, prefix, options, stateKey)
    local idx = table.find(options, State[stateKey]) or 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 34)
    btn.BackgroundColor3 = COLORS.Card
    btn.Text = "  " .. prefix .. ": " .. options[idx]
    btn.TextColor3 = COLORS.Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = page
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local arrow = Instance.new("TextLabel", btn)
    arrow.Size = UDim2.new(0, 24, 1, 0)
    arrow.Position = UDim2.new(1, -26, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = ">"
    arrow.TextColor3 = COLORS.Text
    arrow.Font = Enum.Font.GothamBold
    arrow.TextSize = 14

    btn.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        State[stateKey] = options[idx]
        btn.Text = "  " .. prefix .. ": " .. options[idx]
    end)
end

local function AddButton(page, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 32)
    btn.BackgroundColor3 = COLORS.Card
    btn.Text = "  " .. text
    btn.TextColor3 = COLORS.Gold
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = page
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(callback)
end

-- Create all 10 Tabs matching screenshot
local TabInfo = CreateTab("Info And Status")
local TabFarming = CreateTab("Farming")
local TabSetting = CreateTab("Setting")
local TabFishing = CreateTab("Fishing")
local TabQuest = CreateTab("Quest And Item")
local TabSea = CreateTab("Sea Event")
local TabVolcano = CreateTab("Volcano Event")
local TabMirage = CreateTab("Mirage And Race")
local TabStats = CreateTab("Stats And Esp")
local TabFruit = CreateTab("Fruit And Raid")

-- Populate Info And Status
AddSection(TabInfo, "Account & Server Info")
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -6, 0, 70)
StatusLbl.BackgroundColor3 = COLORS.Card
StatusLbl.TextColor3 = COLORS.Text
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.TextSize = 12
StatusLbl.TextWrapped = true
StatusLbl.Parent = TabInfo
Instance.new("UICorner", StatusLbl).CornerRadius = UDim.new(0, 5)
task.spawn(function()
    while ScreenGui.Parent do
        local data = LocalPlayer:FindFirstChild("Data")
        local lvl = data and data:FindFirstChild("Level") and data.Level.Value or "?"
        local beli = data and data:FindFirstChild("Beli") and data.Beli.Value or "?"
        local frag = data and data:FindFirstChild("Fragments") and data.Fragments.Value or "?"
        StatusLbl.Text = string.format("Player: %s | Sea: %d\nLevel: %s | Beli: %s | Fragments: %s\nJobId: %s",
            LocalPlayer.Name, SeaIndex, tostring(lvl), tostring(beli), tostring(frag), game.JobId)
        task.wait(2)
    end
end)
AddButton(TabInfo, "Copy JobId", function()
    if setclipboard then setclipboard(game.JobId) end
end)

-- Populate Farming (matching screenshot)
AddSection(TabFarming, "Select Weapon")
AddDropdownCycle(TabFarming, "Select Weapon", {"Melee", "Sword", "Blox Fruit", "Gun"}, "SelectedWeapon")
AddSection(TabFarming, "Farming")
AddToggle(TabFarming, "Auto Farm Level", "AutoFarmLevel")
AddToggle(TabFarming, "Auto Farm Nearest", "AutoFarmNearest")
AddToggle(TabFarming, "Auto Factory Raid", "AutoFactoryRaid")
AddToggle(TabFarming, "Auto Pirate Raid", "AutoPirateRaid")
AddToggle(TabFarming, "Auto Farm Ectoplasm", "AutoFarmEctoplasm")

-- Populate Setting
AddSection(TabSetting, "Combat & Utility")
AddToggle(TabSetting, "Auto Buso Haki", "AutoBuso")
AddToggle(TabSetting, "Bring Mob", "BringMob")
AddToggle(TabSetting, "Fast Attack", "FastAttack")
AddButton(TabSetting, "Server Hop (Random)", function()
    local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(PlaceId)
    local ok, res = pcall(function() return HttpService:JSONDecode(game:HttpGet(url)) end)
    if ok and res and res.data then
        for _, srv in ipairs(res.data) do
            if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(PlaceId, srv.id, LocalPlayer)
                break
            end
        end
    end
end)

-- Populate Stats And Esp
AddSection(TabStats, "Auto Stats")
AddToggle(TabStats, "Auto Stat: Melee", "AutoStatMelee")
AddToggle(TabStats, "Auto Stat: Defense", "AutoStatDefense")
AddToggle(TabStats, "Auto Stat: Sword", "AutoStatSword")
AddToggle(TabStats, "Auto Stat: Blox Fruit", "AutoStatFruit")

-- Populate Fruit And Raid
AddSection(TabFruit, "Fruit")
AddButton(TabFruit, "Random Fruit (Cousin)", function()
    pcall(function() CommF:InvokeServer("Cousin", "Buy") end)
end)
AddToggle(TabFruit, "Auto Store Fruit", "AutoStoreFruit")

-- Populate Fishing
AddSection(TabFishing, "Fishing")
AddToggle(TabFishing, "Auto Fishing", "AutoFishing")

-- Populate ESP in Stats And Esp
AddSection(TabStats, "ESP")
AddToggle(TabStats, "ESP Players", "EspPlayers")
AddToggle(TabStats, "ESP Fruits", "EspFruits")

-- Populate Quest And Item
AddSection(TabQuest, "Quests & Bosses")
AddToggle(TabQuest, "Auto Elite Hunter", "AutoEliteHunter")
AddToggle(TabQuest, "Auto Saber (Sea 1)", "AutoSaber")
AddToggle(TabQuest, "Auto Bartilo Quest (Sea 2)", "AutoBartilo")
AddToggle(TabQuest, "Auto Cake Prince (Sea 3)", "AutoCakePrince")

-- Populate Sea Event
AddSection(TabSea, "Sea Events")
AddToggle(TabSea, "Auto Sea Beast", "AutoSeaBeast")
AddToggle(TabSea, "Auto Terror Shark", "AutoTerrorShark")
AddToggle(TabSea, "Auto Shark & Piranha", "AutoSharkPiranha")
AddToggle(TabSea, "Auto Fish Boat", "AutoFishBoat")

-- Populate Volcano Event
AddSection(TabVolcano, "Prehistoric / Volcano")
AddToggle(TabVolcano, "Tween to Prehistoric Island", "TweenPrehistoric")
AddToggle(TabVolcano, "Auto Kill Lava Golems", "AutoKillGolems")
AddToggle(TabVolcano, "Auto Collect Dragon Egg", "AutoCollectDragonEgg")

-- Populate Mirage And Race
AddSection(TabMirage, "Mirage & Race")
AddToggle(TabMirage, "Tween to Mirage Island", "TweenMirage")
AddToggle(TabMirage, "Auto Active Race V3", "AutoRaceV3")
AddToggle(TabMirage, "Auto Active Race V4", "AutoRaceV4")

-- Search Filter
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for name, data in pairs(TabButtons) do
        data.Btn.Visible = (q == "" or string.find(string.lower(name), q, 1, true) ~= nil)
    end
end)

-- Default open Farming tab
TabButtons["Farming"].Btn.TextColor3 = COLORS.Text
TabButtons["Farming"].Btn.BackgroundTransparency = 0
TabButtons["Farming"].Ind.Visible = true
Tabs["Farming"].Visible = true
ContentHeader.Text = "Farming"

-- ==========================================
-- BACKGROUND FARMING & STATS LOOPS
-- ==========================================
task.spawn(function()
    while task.wait(0.2) do
        if State.AutoFarmNearest then
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local nearest, minDist = nil, math.huge
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    local mhrp = mob:FindFirstChild("HumanoidRootPart")
                    if hum and hum.Health > 0 and mhrp then
                        local d = (hrp.Position - mhrp.Position).Magnitude
                        if d < minDist then
                            minDist = d
                            nearest = mob
                        end
                    end
                end
                if nearest and nearest:FindFirstChild("HumanoidRootPart") then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(nearest.HumanoidRootPart.CFrame * CFrame.new(0, 18, 0), 320)
                    DoAttack()
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if State.AutoStatMelee then pcall(function() CommF:InvokeServer("AddPoint", "Melee", 1) end) end
        if State.AutoStatDefense then pcall(function() CommF:InvokeServer("AddPoint", "Defense", 1) end) end
        if State.AutoStatSword then pcall(function() CommF:InvokeServer("AddPoint", "Sword", 1) end) end
        if State.AutoStatFruit then pcall(function() CommF:InvokeServer("AddPoint", "Demon Fruit", 1) end) end
    end
end)


-- ==========================================
-- EXTENDED FEATURES (PORTED FROM OUTPUT.LUA)
-- ==========================================
local QuestsModule = require(ReplicatedStorage:WaitForChild("Quests"))
local GuideModule = require(ReplicatedStorage:WaitForChild("GuideModule"))
local BlacklistQuests = {"MarineQuest", "BartiloQuest", "CitizenQuest", "Trainees"}

local function GetQuestForLevel(lvl)
    local bestReq, best = 0, nil
    for qName, qList in pairs(QuestsModule) do
        if not table.find(BlacklistQuests, qName) then
            for qId, qData in pairs(qList) do
                local req = qData.LevelReq
                for mobName, count in pairs(qData.Task) do
                    if lvl >= req and req >= bestReq and count > 1 then
                        bestReq = req
                        best = {NameQuest = qName, ID = qId, Mob = mobName, LevelReq = req}
                    end
                end
            end
        end
    end
    return best
end

-- Auto Farm Level
task.spawn(function()
    while task.wait(0.2) do
        if State.AutoFarmLevel then
            pcall(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local data = LocalPlayer:FindFirstChild("Data")
                if not hrp or not data then return end

                local qInfo = GetQuestForLevel(data.Level.Value)
                if not qInfo then return end

                local questUI = LocalPlayer.PlayerGui:FindFirstChild("Main") and LocalPlayer.PlayerGui.Main:FindFirstChild("Quest")
                if questUI and not questUI.Visible then
                    local npcName = GuideModule.Data and GuideModule.Data.LastClosestNPC
                    local npc = npcName and (workspace.NPCs:FindFirstChild(npcName) or ReplicatedStorage.NPCs:FindFirstChild(npcName))
                    if npc and npc:FindFirstChild("HumanoidRootPart") then
                        TweenTo(npc.HumanoidRootPart.CFrame * CFrame.new(0, 3, 2), 300)
                        if (hrp.Position - npc.HumanoidRootPart.Position).Magnitude < 15 then
                            CommF:InvokeServer("StartQuest", qInfo.NameQuest, qInfo.ID)
                            task.wait(0.5)
                        end
                    else
                        CommF:InvokeServer("StartQuest", qInfo.NameQuest, qInfo.ID)
                    end
                else
                    for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                        local hum = mob:FindFirstChildOfClass("Humanoid")
                        local mhrp = mob:FindFirstChild("HumanoidRootPart")
                        if mob.Name == qInfo.Mob and hum and hum.Health > 0 and mhrp then
                            repeat
                                task.wait(0.1)
                                EnsureBuso()
                                EquipWeapon(State.SelectedWeapon)
                                TweenTo(mhrp.CFrame * CFrame.new(0, 18, 0), 320)
                                DoAttack()
                            until not State.AutoFarmLevel or not mob.Parent or hum.Health <= 0 or (questUI and not questUI.Visible)
                            break
                        end
                    end
                end
            end)
        end
    end
end)

-- Auto Factory Raid (Sea 2) & Auto Pirate Raid (Sea 3)
task.spawn(function()
    while task.wait(0.4) do
        if State.AutoFactoryRaid and SeaIndex == 2 then
            pcall(function()
                local core = workspace.Enemies:FindFirstChild("Core")
                if core and core:FindFirstChild("HumanoidRootPart") and core:FindFirstChildOfClass("Humanoid") and core.Humanoid.Health > 0 then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(core.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0), 320)
                    DoAttack()
                end
            end)
        elseif State.AutoPirateRaid and SeaIndex == 3 then
            pcall(function()
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    local mhrp = mob:FindFirstChild("HumanoidRootPart")
                    if hum and hum.Health > 0 and mhrp and (mhrp.Position - Vector3.new(-5496, 313, -2841)).Magnitude < 500 then
                        EnsureBuso()
                        EquipWeapon(State.SelectedWeapon)
                        TweenTo(mhrp.CFrame * CFrame.new(0, 18, 0), 320)
                        DoAttack()
                        break
                    end
                end
            end)
        end
    end
end)

-- Auto Farm Ectoplasm (Sea 2 Cursed Ship)
task.spawn(function()
    local ectoMobs = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"}
    while task.wait(0.3) do
        if State.AutoFarmEctoplasm and SeaIndex == 2 then
            pcall(function()
                local found = false
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    local mhrp = mob:FindFirstChild("HumanoidRootPart")
                    if table.find(ectoMobs, mob.Name) and hum and hum.Health > 0 and mhrp then
                        found = true
                        EnsureBuso()
                        EquipWeapon(State.SelectedWeapon)
                        TweenTo(mhrp.CFrame * CFrame.new(0, 18, 0), 320)
                        DoAttack()
                        break
                    end
                end
                if not found then
                    CommF:InvokeServer("requestEntrance", Vector3.new(923.21, 126.97, 32852.83))
                end
            end)
        end
    end
end)

-- Auto Store Fruit
task.spawn(function()
    while task.wait(1) do
        if State.AutoStoreFruit then
            pcall(function()
                for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
                    local eatRemote = item:FindFirstChild("EatRemote", true)
                    if eatRemote then
                        CommF:InvokeServer("StoreFruit", eatRemote.Parent:GetAttribute("OriginalName"), item)
                    end
                end
            end)
        end
    end
end)

-- Auto Fishing
task.spawn(function()
    while task.wait(0.6) do
        if State.AutoFishing then
            pcall(function()
                local fishRep = ReplicatedStorage:FindFirstChild("FishReplicated")
                local fishReq = fishRep and fishRep:FindFirstChild("FishingRequest")
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not fishReq or not hrp then return end
                local tool = char:FindFirstChildOfClass("Tool")
                if not tool or not tool.Name:find("Rod") then
                    for _, t in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if t.Name:find("Rod") then char.Humanoid:EquipTool(t) tool = t break end
                    end
                end
                if tool then
                    local st = tool:GetAttribute("State")
                    if st == "ReeledIn" or not st then
                        fishReq:InvokeServer("Cast", {CastPosition = hrp.Position + hrp.CFrame.LookVector * 30})
                    elseif st == "Bite" then
                        fishReq:InvokeServer("Reel")
                    end
                end
            end)
        end
    end
end)


-- ==========================================
-- QUEST, SEA, VOLCANO, MIRAGE & RACE LOOPS
-- ==========================================
task.spawn(function()
    local eliteNames = {"Diablo", "Urban", "Deandre"}
    while task.wait(0.3) do
        if State.AutoEliteHunter and SeaIndex == 3 then
            pcall(function()
                local found = nil
                for _, name in ipairs(eliteNames) do
                    local mob = workspace.Enemies:FindFirstChild(name) or ReplicatedStorage:FindFirstChild(name)
                    if mob and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChildOfClass("Humanoid") and mob.Humanoid.Health > 0 then
                        found = mob
                        break
                    end
                end
                if found then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(found.HumanoidRootPart.CFrame * CFrame.new(0, 18, 0), 320)
                    DoAttack()
                else
                    CommF:InvokeServer("EliteHunter")
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if State.AutoSeaBeast then
            pcall(function()
                local sb = workspace:FindFirstChild("SeaBeasts") and workspace.SeaBeasts:FindFirstChild("SeaBeast1")
                if sb and sb:FindFirstChild("HumanoidRootPart") then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(sb.HumanoidRootPart.CFrame * CFrame.new(0, 40, 0), 320)
                    DoAttack()
                end
            end)
        elseif State.AutoTerrorShark then
            pcall(function()
                local ts = workspace.Enemies:FindFirstChild("Terrorshark")
                if ts and ts:FindFirstChild("HumanoidRootPart") and ts:FindFirstChildOfClass("Humanoid") and ts.Humanoid.Health > 0 then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(ts.HumanoidRootPart.CFrame * CFrame.new(0, 25, 0), 320)
                    DoAttack()
                end
            end)
        elseif State.AutoSharkPiranha then
            pcall(function()
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    if (mob.Name == "Shark" or mob.Name == "Piranha") and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChildOfClass("Humanoid") and mob.Humanoid.Health > 0 then
                        EnsureBuso()
                        EquipWeapon(State.SelectedWeapon)
                        TweenTo(mob.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0), 320)
                        DoAttack()
                        break
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if State.TweenPrehistoric then
            pcall(function()
                local map = workspace:FindFirstChild("Map")
                local pre = map and map:FindFirstChild("PrehistoricIsland")
                if pre then
                    TweenTo(pre:GetPivot() * CFrame.new(0, 50, 0), 320)
                end
            end)
        elseif State.TweenMirage then
            pcall(function()
                local map = workspace:FindFirstChild("Map")
                local mirage = map and map:FindFirstChild("MysticIsland")
                if mirage then
                    TweenTo(mirage:GetPivot() * CFrame.new(0, 80, 0), 320)
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if State.AutoRaceV3 then
            pcall(function()
                Remotes.CommE:FireServer("ActivateAbility")
            end)
        end
        if State.AutoRaceV4 then
            pcall(function()
                local char = LocalPlayer.Character
                local re = char and char:FindFirstChild("RaceEnergy")
                if re and re.Value == 1 then
                    game:GetService("VirtualInputManager"):SendKeyEvent(true, "Y", false, game)
                    game:GetService("VirtualInputManager"):SendKeyEvent(false, "Y", false, game)
                end
            end)
        end
    end
end)


-- ==========================================
-- REMAINING WORKING LOOPS (ESP, CAKE PRINCE, FISH BOAT)
-- ==========================================
local function UpdateBillboard(parent, tag, text, color)
    local gui = parent:FindFirstChild(tag)
    if not gui then
        gui = Instance.new("BillboardGui")
        gui.Name = tag
        gui.Size = UDim2.new(0, 140, 0, 30)
        gui.AlwaysOnTop = true
        gui.Parent = parent
        local lbl = Instance.new("TextLabel", gui)
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextStrokeTransparency = 0.4
        lbl.TextColor3 = color
        lbl.Text = text
    else
        local lbl = gui:FindFirstChildOfClass("TextLabel")
        if lbl then lbl.Text = text end
    end
end

task.spawn(function()
    while task.wait(1) do
        pcall(function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                    if State.EspPlayers then
                        UpdateBillboard(p.Character.Head, "BH_ESP", p.Name, COLORS.Gold)
                    else
                        local g = p.Character.Head:FindFirstChild("BH_ESP")
                        if g then g:Destroy() end
                    end
                end
            end
            for _, obj in ipairs(workspace:GetChildren()) do
                if string.find(obj.Name, "Fruit") and obj:FindFirstChild("Handle") then
                    if State.EspFruits then
                        UpdateBillboard(obj.Handle, "BH_FruitESP", obj.Name, Color3.fromRGB(80, 255, 120))
                    else
                        local g = obj.Handle:FindFirstChild("BH_FruitESP")
                        if g then g:Destroy() end
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(0.4) do
        if State.AutoCakePrince and SeaIndex == 3 then
            pcall(function()
                local cp = workspace.Enemies:FindFirstChild("Cake Prince") or ReplicatedStorage:FindFirstChild("Cake Prince")
                if cp and cp:FindFirstChild("HumanoidRootPart") and cp:FindFirstChildOfClass("Humanoid") and cp.Humanoid.Health > 0 then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(cp.HumanoidRootPart.CFrame * CFrame.new(0, 22, 0), 320)
                    DoAttack()
                else
                    CommF:InvokeServer("CakePrinceSpawner")
                end
            end)
        elseif State.AutoFishBoat then
            pcall(function()
                local boat = workspace.Enemies:FindFirstChild("FishBoat")
                if boat and boat:FindFirstChild("Health") and boat.Health.Value > 0 then
                    EnsureBuso()
                    EquipWeapon(State.SelectedWeapon)
                    TweenTo(boat:GetPivot() * CFrame.new(0, 35, 0), 320)
                    DoAttack()
                end
            end)
        end
    end
end)
