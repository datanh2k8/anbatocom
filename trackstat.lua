local ReadyUntil = os.clock() + 120

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Plr = Players.LocalPlayer

function anat(_type, extra)
    request({
        Url = 'https://discord.com/api/webhooks/1578450806477426820/mRMrTIZzYTzEPD1P978R_UtAAvwglE3XaGuCXi8-W6K2gVfy7JwGvHhXW6uz9M05vHnM', 
        Method = 'POST', 
        Headers = {["Content-Type"] = "application/json"}, 
        Body = game:GetService("HttpService"):JSONEncode({
            content = _type .. ' ' .. extra .. ' | ' .. game.JobId .. ' ' .. game.Players.LocalPlayer.Name
        })
    })
end

 placeId = game.PlaceId
    if placeId == 2753915549 or placeId == 85211729168715 then
        Sea = "Main"
        SeaIndex = 1
    elseif placeId == 4442272183 or placeId == 79091703265657 then
        Sea = "Dressrosa"
        SeaIndex = 2
    elseif placeId == 7449423635 or placeId == 100117331123089 then
        Sea = "Zou"
        SeaIndex = 3
    end

local plr = game.Players.LocalPlayer

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local CommF = Remotes and Remotes:WaitForChild("CommF_")
assert(CommF, "Trackstat: CommF_ not available")
local HttpService = game:GetService("HttpService")
local HttpRequest = request or http_request or (syn and syn.request) or (http and http.request)
assert(type(HttpRequest) == "function", "Trackstat: executor has no HTTP request")
request = HttpRequest

function scriptojoin()
    return
        'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ',"' .. game.JobId .. '",' ..
            'game.Players.LocalPlayer)'
end

function getfm()
    local Phase = game:GetService("Lighting"):GetAttribute("MoonPhase")
    if Phase == 5 then return "Full Moon" end
    if Phase == 4 then return "Next Night" end
    return "Bad Moon"
end

function getmirage()
    local Map = workspace:FindFirstChild("Map")
    return Map ~= nil and Map:FindFirstChild("MysticIsland") ~= nil
end

function getelite()
    for _, Name in {"Diablo", "Urban", "Deandre"} do
        if HaveRareBoss(Name) then return Name end
    end
end

function notifications()
   for _, v2 in pairs({workspace.Enemies, ReplicatedStorage}) do for _, v in pairs(v2:GetChildren()) do if v:IsA("Model") and (v.WorldPivot.Position - Vector3.new(-5000, 350, -3035)).Magnitude <= 3000 and v.Name ~= "Blank Buddy" then return true end end
        end
end
function checkgatcan()
    return CommF:InvokeServer("CheckTempleDoor") == true and "Pulled" or "No"
end

function berry()
    local CollectionService= game:GetService("CollectionService")
        local Players= game:GetService("Players")
        local Player = Players.LocalPlayer
        local BerryBush = CollectionService:GetTagged("BerryBush")      
        local Distance, Nearest = math.huge      
        for i = 1, #BerryBush do
            local Bush = BerryBush[i]        
            for AttributeName, BerryName in pairs(Bush:GetAttributes()) do
            if not BerryArray or table.find(BerryArray, BerryName) then      
                if BerryName == "Red Cherry Berry" or  BerryName == "White Cloud Berry" or  BerryName == "Pink Pig Berry" then
                return BerryName
            end
            end
        end      
    end
end
function data()
    return math.floor(game.Lighting.ClockTime) .. " | " .. Players.NumPlayers .. "/" .. Players.MaxPlayers ..
        " | " .. getfm() .. " | " .. tostring(getmirage()) .. " | " .. checkgatcan()
end

function isrealmoon()
    return isnight()
end

function isnight()
    return (math.floor(game.Lighting.ClockTime) >= 18 or math.floor(game.Lighting.ClockTime) < 5)
end

function HavePrehistoricIsland()
    local Map = workspace:FindFirstChild("Map")
    return Map ~= nil and Map:FindFirstChild("PrehistoricIsland") ~= nil
end

function HaveRareBoss(name)
    for _, Folder in {workspace:FindFirstChild("Enemies"), ReplicatedStorage} do
        if not Folder then continue end
        for _, Boss in Folder:GetChildren() do
            local Humanoid = Boss:IsA("Model") and Boss:FindFirstChildOfClass("Humanoid")
            if Boss.Name:find(name, 1, true) and Humanoid and Humanoid.Health > 0 then return true end
        end
    end
    return false
end

function havelegnpc()
    for _, Root in {workspace, ReplicatedStorage} do
        local NPCs = Root:FindFirstChild("NPCs")
        local Dealer = NPCs and (NPCs:FindFirstChild("Legendary Sword Dealer ") or NPCs:FindFirstChild("Legendary Sword Dealer"))
        local Part = Dealer and Dealer:FindFirstChild("HumanoidRootPart")
        if Part and Part.Position.X ~= 0 then return true end
    end
    return false
end


local CHARLICE_CYCLE = 4 * 3600
local CHARLICE_NOTIFY_BEFORE = 30 * 60


function GetOldestLocation()
    local Origin = workspace:FindFirstChild("_WorldOrigin")
    local Locations = Origin and Origin:FindFirstChild("Locations")
    if not Locations then return end
    local Oldest, OldestTime
    for _, Loc in Locations:GetChildren() do
        local TimeIn = Loc:GetAttribute("TimeIn")
        if type(TimeIn) == "number" and (not OldestTime or TimeIn < OldestTime) then
            Oldest, OldestTime = Loc, TimeIn
        end
    end
    return Oldest, OldestTime
end

function getcharlice()
    local Loc = GetOldestLocation()
    local TimeIn = Loc and Loc:GetAttribute("TimeIn")
    if type(TimeIn) ~= "number" then return end
    local Elapsed = (tick() - 7 * 3600) - TimeIn
    local Cycle = math.floor(Elapsed / CHARLICE_CYCLE)
    local Remaining = CHARLICE_CYCLE - (Elapsed % CHARLICE_CYCLE)
    return Remaining, Cycle, Elapsed
end

local Previous = getgenv().TrackstatRuntime
if Previous and Previous.Stop then
    Previous:Stop()
end
local Runtime = {
    Alive = true,
    Threads = {},
    Jobs = {},
    Checks = {}
}
function Runtime:Stop()
    self.Alive = false
    for _, Thread in self.Threads do
        pcall(task.cancel, Thread)
    end
    for _, Thread in self.Jobs do
        pcall(task.cancel, Thread)
    end
end
getgenv().TrackstatRuntime = Runtime

local Sent = {}
local PrimaryURL = "https://returning-freebsd-administered-pizza.trycloudflare.com/abqU2IemNb"
local EventURL = "https://telecharger-ton-pubmed-reflections.trycloudflare.com/1DxKuaiMHG"
local function Send(URL, Payload, Cooldown)
    local Value = Payload.Haki or Payload["Rare Boss"] or Payload["Prehistoric Island"] or
        Payload.Mirage or Payload.MoonPhase or Payload.Elite or Payload.Berry or Payload.Fruit
    local Key = Payload.Type .. ":" .. tostring(Value)

    if Sent[Key] and os.clock() - Sent[Key] < (Cooldown or 45) then
        return false
    end

    local Response = HttpRequest({
        Url = URL,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = HttpService:JSONEncode(Payload),
        Timeout = 10
    })

    local Status = type(Response) == "table" and tonumber(Response.StatusCode)
    assert(Status and Status >= 200 and Status < 300, "Trackstat: HTTP " .. tostring(Status))

    Sent[Key] = os.clock()
    return true
end

local function Poll(Name, Check)
    Runtime.Threads[#Runtime.Threads + 1] = task.spawn(function()
        while Runtime.Alive do
            local Done = false
            Runtime.Jobs[Name] = task.spawn(function()
                local OK, Error = xpcall(Check, debug.traceback)
                Runtime.Checks[Name] = {
                    OK = OK,
                    Error = not OK and tostring(Error) or nil,
                    At = os.clock()
                }
                if not OK then
                    warn("[Trackstat] " .. Name .. ": " .. tostring(Error))
                end
                Done = true
            end)
            local Deadline = os.clock() + 15
            repeat
                task.wait(0.5)
            until Done or not Runtime.Alive or os.clock() >= Deadline
            if not Done then
                pcall(task.cancel, Runtime.Jobs[Name])
                Runtime.Checks[Name] = {
                    OK = false,
                    Error = "timeout",
                    At = os.clock()
                }
                warn("[Trackstat] " .. Name .. ": timeout")
            end
            Runtime.Jobs[Name] = nil
            task.wait(1)
        end
    end)
end

Poll("Haki", function()
    if SeaIndex ~= 2 and SeaIndex ~= 3 then
        return
    end

    local Haki = CommF:InvokeServer("ColorsDealer", "1")
    if type(Haki) == "string" and Haki ~= "" then
        local payloadleghaki = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["Haki"] = Haki,
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Legendary"
        }

        Send(PrimaryURL, payloadleghaki)
    end
end)

for _, Name in {"rip_indra True Form", "Dough King", "Soul Reaper","Cake Prince"} do
    Poll(Name, function()
        if SeaIndex == 3 and HaveRareBoss(Name) then
            local payloadRareBoss = {
                ["JobId"] = tostring(game.JobId),
                ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
                ["ClockTime"] = math.floor(game.Lighting.ClockTime),
                ["Rare Boss"] = Name,
                ["IsNight"] = isnight(),
                ["PlaceID"] = game.PlaceId,
                ["cac"] = Players.LocalPlayer.Name,
                ["Type"] = "Rare Boss"
            }

            if Send(EventURL, payloadRareBoss) then
                anat("Boss", Name)
            end
        end
    end)
end

Poll("Prehistoric", function()
    if SeaIndex == 3 and HavePrehistoricIsland() then
        local payloadPrehistoricIsland = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["Prehistoric Island"] = true,
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Island"
        }

        Send(PrimaryURL, payloadPrehistoricIsland)
    end
end)

Poll("Mirage", function()
    if SeaIndex == 3 and getmirage() then
        local payloadmirage = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["Mirage"] = true,
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Mirage"
        }

        Send(EventURL, payloadmirage)
    end
end)

Poll("Moon", function()
    if SeaIndex == 3 and isrealmoon() and getfm() == "Full Moon" then
        local payloadmoon = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["MoonPhase"] = getfm(),
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Moon"
        }

        Send(EventURL, payloadmoon)
    end
end)

Poll("Elite", function()
    if SeaIndex ~= 3 then
        return
    end

    local Elite = getelite()
    if Elite then
        local payloadelite = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["Elite"] = Elite,
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Elite"
        }

        Send(PrimaryURL, payloadelite)
    end
end)

Poll("Berry", function()
    if SeaIndex ~= 3 then
        return
    end

    local Berry = berry()
    if Berry then
        local payloadberry = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["Berry"] = Berry,
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Berry"
        }

        Send(PrimaryURL, payloadberry)
    end
end)

Poll("Castle", function()
    if SeaIndex == 3 and notifications() then
        local payloadcastle = {
            ["JobId"] = tostring(game.JobId),
            ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
            ["ClockTime"] = math.floor(game.Lighting.ClockTime),
            ["IsNight"] = isnight(),
            ["PlaceID"] = game.PlaceId,
            ["cac"] = Players.LocalPlayer.Name,
            ["Type"] = "Castle"
        }

        Send(EventURL, payloadcastle)
    end
end)

local CharliceLoggedCycle
Poll("God Charlice", function()
    local Remaining, Cycle, Elapsed = getcharlice()
    if not Remaining or Remaining > CHARLICE_NOTIFY_BEFORE or CharliceLoggedCycle == Cycle or SeaIndex ~= 3 then
        return
    end

    local payloadcharlice = {
        ["JobId"] = tostring(game.JobId),
        ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
        ["ClockTime"] = math.floor(game.Lighting.ClockTime),
        ["God Charlice"] = string.format("%dm %ds", math.floor(Remaining / 60), math.floor(Remaining % 60)),
        ["RemainingSeconds"] = math.floor(Remaining),
        ["SpawnAt"] = os.time() + math.floor(Remaining),
        ["ServerUptime"] = math.floor(Elapsed),
        ["IsNight"] = isnight(),
        ["PlaceID"] = game.PlaceId,
        ["cac"] = Players.LocalPlayer.Name,
        ["Type"] = "God Charlice"
    }

    Send(PrimaryURL, payloadcharlice, 3600)
    CharliceLoggedCycle = Cycle
end)

local FruitData
Poll("Fruit", function()
    if not FruitData then
        local Entries = {}
        for _, Config in require(ReplicatedStorage.ItemConfig).dumpItems() do
            local Index, Display = Config.Index, Config.Display
            if Index and Index.StorageKey and Index.IdType == "PhysicalMoveset" and Display and Display.Category == "Blox Fruit" then
                local Data = {
                    Name = Display.Name or Index.StorageKey,
                    Value = tonumber((Config.Quality or {}).MoneyPrice)
                }
                Entries[tostring(Index.ItemId)], Entries[Index.StorageKey] = Data, Data
                Entries[Data.Name], Entries[Data.Name .. " Fruit"] = Data, Data
            end
        end
        FruitData = Entries
    end
    for _, Fruit in workspace:GetChildren() do
        if (Fruit:IsA("Tool") or Fruit:IsA("Model")) and Fruit:FindFirstChild("Handle") then
            local Data = FruitData[tostring(Fruit:GetAttribute("ItemId"))] or
                FruitData[Fruit:GetAttribute("OriginalName")] or FruitData[Fruit.Name]
            if Data and Data.Value and Data.Value > 1000000 then
                local payloadfruit = {
                    ["JobId"] = tostring(game.JobId),
                    ["Players"] = Players.NumPlayers .. "/" .. Players.MaxPlayers,
                    ["ClockTime"] = math.floor(game.Lighting.ClockTime),
                    ["Fruit"] = Data.Name,
                    ["Value"] = Data.Value,
                    ["IsNight"] = isnight(),
                    ["PlaceID"] = game.PlaceId,
                    ["cac"] = Players.LocalPlayer.Name,
                    ["Type"] = "Fruit"
                }

                Send(EventURL, payloadfruit)
            end
        end
    end
end)
