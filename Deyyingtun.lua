repeat
    task.wait(0.5)
    local v1 = game:IsLoaded()
until v1

spawn(function()
    pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/datanh2k8/anbatocom/refs/heads/main/trackstat.lua")))
end)

local function v2(v3)
    if v3.Name == "ErrorPrompt" then
        task.wait(2)
        print(v3.TitleFrame.ErrorTitle.Text)

        if v3.TitleFrame.ErrorTitle.Text == "Teleport Failed" then
            if String.find(v3.MessageArea.ErrorFrame.ErrorMessage, "Unable to join game") then
                game:GetService("TeleportService"):TeleportReconnect()
            end
        else
            game:GetService("TeleportService"):TeleportReconnect()
            v3:Destroy()
        end
    end
end

CheckKick = v2

game:GetService("CoreGui").RobloxPromptGui.promptOverlay.ChildAdded:Connect(v2)
game:GetService("LogService")

local v4 = "Blox Fruit"

pcall(function()
    v4 = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
end)

local v5 = os.time()
local v6 = {}

function Build(v7)
    print("Error\n\n", v7, "\n\n")
    local v8 = {content = "<@1330431331057799209>"}
    local v9 = table.create(1)
    local v10 = {title = v4, description = game.PlaceId .. " | " .. game.JobId, color = 15642286}
    local v11 = table.create(4)
    local v12 = {name = "Error Details", value = v7}
    local v13 = {name = "Player Info", value = "Level: " .. ScriptStorage.PlayerData.Level}
    local v14 = {name = "Script Details", value = GetCurrentDateTime() .. " | " .. DispTime(os.time() - v5, true) .. " after execution\nMain task: " .. (ScriptStorage.Task.MainTask or "n/a") .. " ( " .. (ScriptStorage.Task["MainTask-d"] and DispTime(os.time() - ScriptStorage.Task["MainTask-d"], true) or "n/a") .. " ) \nSub task: " .. (ScriptStorage.Task.SubTask or "n/a") .. " ( " .. (ScriptStorage.Task["SubTask-d"] and DispTime(os.time() - ScriptStorage.Task["SubTask-d"], true) or "n/a") .. " )"}
    local v15 = {name = "Traceback"}
    v15.value = (function()
        local v16 = ""

        for v17, v18 in ScriptStorage.Tracebacks, nil, nil do
            if 20 < # ScriptStorage.Tracebacks then
                break
            end

            v16 = v16 .. (v18 or "null") .. "\n"
        end

        return "... ( empty list ) "
    end)()
    v11[1] = v12
    v11[2] = v13
    v11[3] = v14
    v11[4] = v15
    v10.fields = v11
    v10.author = {name = tostring(LocalPlayer)}
    v9[1] = v10
    v8.embeds = v9
    v8.attachments = {}

    for v19, v20 in v8.embeds[1].fields, nil, nil do
        v20.value = "```" .. v20.value .. "```"
    end

    return v8
end

local function v21(v22)
    if not v6[v22] then
        v6[v22] = true
        local v23 = game:GetService("HttpService"):JSONEncode(Build(v22))
        local v24 = {Url = "https://discord.com/api/webhooks/1578448684893610046/4Iwoj6cjbJAvHQnyh42d98kMzTGnEGY0blfdQoLrAPRT9Pi-XV_mOmvYNYxI-ycmo8S-", Method = "POST"}
        local v25 = {}
        v25["Content-Type"] = "application/json"
        v24.Headers = v25
        v24.Body = v23
        request(v24)
    end
end

Report = v21

local function v26()
    local v27 = {"Task1", "Task2", "Currencies", "Melees", "LiveTime", "DebugLine"}
    local v28 = {Instances = {}}
    local v29 = true
    local v30 = false

    repeat
        task.wait()
        local v31 = game.CoreGui
    until v31

    require(game.ReplicatedStorage.Reparent).Unparent = function()

    end

    local v32 = Instance.new("ScreenGui")
    local v33 = Instance.new("TextLabel")
    local v34 = Instance.new("UIStroke")
    local v35 = Instance.new("UIStroke")
    local v36 = Instance.new("TextLabel")
    local v37 = Instance.new("ImageButton")
    local v38 = Instance.new("Frame")
    local v39 = Instance.new("UIStroke")
    local v40 = Instance.new("TextLabel")
    local v41 = {}
    v32.Name = "3TN"
    v32.Parent = game:GetService("CoreGui")
    v32.Enabled = true
    v32.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v32.IgnoreGuiInset = true

    if Config.Configuration.FpsBoost then
        spawn(function()
            pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/hhl29042008-ops/a/refs/heads/main/fps")))
        end)
    end

    if Config.Configuration.blackscreen then
        game:GetService("Lighting").ExposureCompensation = - math.huge
    end

    v33.Name = "NameHub"
    v33.Parent = v32
    v33.AnchorPoint = Vector2.new(0.5, 0.5)
    v33.Position = UDim2.new(0.5, 0, 0.3, 0)
    v33.Size = UDim2.new(1, 0, 0, 80)
    v33.BackgroundTransparency = 0.999
    v33.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v33.BorderColor3 = Color3.fromRGB(0, 0, 0)
    v33.BorderSizePixel = 0
    v33.Font = Enum.Font.FredokaOne
    v33.Text = "3TN"
    local v42 = Instance.new("UIStroke")
    v42.Parent = v33
    v42.Color = Color3.fromRGB(0, 0, 0)
    v42.Thickness = 1
    v33.TextColor3 = Color3.fromRGB(9, 255, 248)
    v33.TextSize = 50
    v38.Name = "ToggleContainer"
    v38.Parent = v32
    v38.AnchorPoint = Vector2.new(1, 0)
    v38.Position = UDim2.new(1, -20, 0, 20)
    v38.Size = UDim2.new(0, 50, 0, 50)
    v38.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    v38.BackgroundTransparency = 0.2
    v38.BorderColor3 = Color3.fromRGB(0, 0, 0)
    v38.BorderSizePixel = 0
    v38.ClipsDescendants = true
    local v43 = Instance.new("UICorner")
    v43.CornerRadius = UDim.new(1, 0)
    v43.Parent = v38
    v39.Parent = v38
    v39.Color = Color3.fromRGB(9, 255, 248)
    v39.Thickness = 2
    v37.Name = "ToggleButton"
    v37.Parent = v38
    v37.AnchorPoint = Vector2.new(0.5, 0.5)
    v37.Position = UDim2.new(0.5, 0, 0.5, 0)
    v37.Size = UDim2.new(1, 0, 1, 0)
    v37.BackgroundTransparency = 1
    v37.BorderSizePixel = 0
    v40.Name = "ToggleIcon"
    v40.Parent = v38
    v40.AnchorPoint = Vector2.new(0.5, 0.5)
    v40.Position = UDim2.new(0.5, 0, 0.5, 0)
    v40.Size = UDim2.new(0.7, 0, 0.7, 0)
    v40.BackgroundTransparency = 1
    v40.BorderSizePixel = 0
    v40.Font = Enum.Font.GothamBold
    v40.Text = "👁️"
    v40.TextColor3 = Color3.fromRGB(255, 255, 255)
    v40.TextSize = 24
    v40.TextScaled = true

    local function v44(v45, v46)
        local v47 = Instance.new("UIStroke")
        local v48 = Instance.new("TextLabel")
        v48.Name = "hmph ><"
        v48.Parent = v32
        v48.AnchorPoint = Vector2.new(0.5, 0.5)
        v48.Position = v46
        v48.Size = UDim2.new(0, 200, 0, 30)
        v48.BackgroundTransparency = 0.999
        v48.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        v48.BorderColor3 = Color3.fromRGB(0, 0, 0)
        v48.BorderSizePixel = 0
        v48.Font = Enum.Font.FredokaOne
        v48.Text = v45
        v48.TextColor3 = Color3.fromRGB(255, 255, 255)
        v48.TextSize = 13
        v48.RichText = true
        v47.Parent = v48
        v47.Color = Color3.fromRGB(0, 0, 0)
        v47.Thickness = 1
        return v48
    end

    MainTextLabel = v44(" ", UDim2.new(0.5, 0, 0.4, 0))
    v28.Instances.MainTextLabel = MainTextLabel

    for v49, v50 in pairs(v27) do
        v28.Instances[v50] = v44("...", UDim2.new(0.5, 0, 0.45 + 0.05 * v49, 0))
    end

    local v51 = {}

    v51.Create = function(v52)
        local v53 = Instance.new("Frame")
        v53.Name = "BlurFrame"
        v53.Parent = v32
        v53.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        v53.BackgroundTransparency = 1
        v53.BorderSizePixel = 0
        v53.Size = UDim2.new(1, 0, 1, 0)
        v53.Position = UDim2.new(0, 0, 0, 0)
        v53.ZIndex = 0
        v52.blurFrame = v53
        v52.blurIntensity = 0
        return v52
    end

    v51.SetIntensity = function(v54, v55)
        local v56 = math.clamp(v55, 0, 0.95)
        v54.blurIntensity = v56
        local v57 = game:GetService("TweenService")
        local v58 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        v57:Create(v54.blurFrame, v58, {BackgroundTransparency = 1 - v56}):Play()

        if not v54.blurEffect then
            v54.blurEffect = Instance.new("BlurEffect")
            v54.blurEffect.Name = "CustomBlur"
            v54.blurEffect.Parent = game.Lighting
            v54.blurEffect.Enabled = true
        end

        v57:Create(v54.blurEffect, v58, {Size = v56 * 30}):Play()

        for v59, v60 in pairs(v41) do
            if v60 and v60.Parent then
                v57:Create(v60, v58, {BackgroundTransparency = v60._originalTransparency + v56 * 0.5}):Play()
            end
        end
    end

    v51.RegisterUI = function(v61, v62)
        if v62 and v62:IsA("GuiObject") then
            v62._originalTransparency = v62.BackgroundTransparency
            table.insert(v41, v62)
        end
    end

    local v63 = v51:Create()

    function SetText(v64, v65)
        task.spawn(function()
            local v66 = v28.Instances[v64]

            if v66 then
                if not v29 then
                    v66.Text = v65
                else
                    if v66.Text ~= v65 then
                        local v67 = game:GetService("TweenService")
                        local v68 = v67:Create(v66, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1, TextStrokeTransparency = 1})
                        v68:Play()
                        v68.Completed:Wait()
                        v66.Text = v65
                        v67:Create(v66, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0, TextStrokeTransparency = 0}):Play()
                    end
                end
            end
        end)
    end

    game:GetService("Lighting")

    function ToggleUI(v69)
        v30 = v69 or not v30
        local v70 = {v33, MainTextLabel}

        for v71, v72 in pairs(v28.Instances) do
            table.insert(v70, v72)
        end

        local v73 = game:GetService("TweenService")
        local v74 = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
        local v75
        local v76

        if v30 then
            v40.Text = "👁️"
            local v77 = v73:Create(v40, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Rotation = 360})
            v77:Play()
            v77.Completed:Connect(function()
                v40.Rotation = 0
            end)

            for v78, v79 in pairs(v70) do
                v79.TextTransparency = 1
                local v80 = v73:Create(v79, v74, {TextTransparency = 0})

                if v79:FindFirstChildOfClass("UIStroke") then
                    v79:FindFirstChildOfClass("UIStroke").Transparency = 1
                    v73:Create(v79:FindFirstChildOfClass("UIStroke"), v74, {Transparency = 0}):Play()
                end

                v80:Play()
            end

            v75 = v63.SetIntensity
            v76 = 0.4
        else
            v40.Text = "🔍"
            local v81 = v73:Create(v40, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0.3, 0, 0.3, 0)})
            v81:Play()
            v81.Completed:Connect(function()
                v73:Create(v40, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0.7, 0, 0.7, 0)}):Play()
            end)

            for v82, v83 in pairs(v70) do
                local v84 = v73:Create(v83, v74, {TextTransparency = 1})

                if v83:FindFirstChildOfClass("UIStroke") then
                    v73:Create(v83:FindFirstChildOfClass("UIStroke"), v74, {Transparency = 1}):Play()
                end

                v84:Play()
            end

            v75 = v63.SetIntensity
            v76 = 0
        end

        v75(v63, v76)
        v29 = v30
    end

    v28.RegisterForBlur = function(v85)
        v63:RegisterUI(v85)
    end

    v37.MouseButton1Click:Connect(function()
        ToggleUI()
    end)
    v37.MouseEnter:Connect(function()
        local v86 = game:GetService("TweenService")
        ;(function()
            local v87 = v86:Create(v38, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 55, 0, 55)})
            local v88 = v86:Create(v39, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = Color3.fromRGB(0, 255, 255), Thickness = 3})
            v87:Play()
            v88:Play()
        end)()
    end)
    v37.MouseLeave:Connect(function()
        local v89 = game:GetService("TweenService")
        local v90 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v91 = v89:Create(v38, v90, {Size = UDim2.new(0, 50, 0, 50)})
        local v92 = v89:Create(v39, v90, {Color = Color3.fromRGB(9, 255, 248), Thickness = 2})
        v91:Play()
        v92:Play()
    end)

    v28.ToggleInterface = function(v93)
        v30 = v93
        local v94 = game:GetService("TweenService")
        local v95 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v96
        local v97

        if v93 then
            v32.Enabled = false
            v40.Text = "👁️"
            v96 = v63.SetIntensity
            v97 = 0.4
        else
            v40.Text = "🔍"
            v96 = v63.SetIntensity
            v97 = 0
        end

        v96(v63, v97)
        v29 = v93
    end

    ;(function()

    end)()
    ToggleUI(true)
    v28.SetText = SetText
    v28.ToggleUI = ToggleUI
    v28.BlurManager = v63
    local v98 = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
    local v99 = Instance.new("Animation")
    v99.AnimationId = "http://www.roblox.com/asset/?id=1elutruahuabuahd"

    getgenv().alert = function(v100, v101)
        pcall(function()
            v98:Notify({Title = v100, Content = v101, Duration = 5})
        end)
    end

    alert("cac", "Endpoint reached")
    v5 = os.time()

    repeat
        wait()
        pcall(function()
            for v102, v103 in getconnections(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container[Config.Team].Frame.TextButton.Activated) do
                v103.Function()
            end
        end)
        task.wait(3)
        local v104 = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)")
    until not v104

    repeat
        task.wait()
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", Config.Team)
        local v105 = game.Players.LocalPlayer.Character
    until v105

    require(game.ReplicatedStorage.Reparent).Unparent = function()

    end

    alert("team assembed")

    repeat
        wait()
        local v106 = game.Players.LocalPlayer.Character
    until v106

    spawn(function()
        game:GetService("Players").LocalPlayer.PlayerScripts:WaitForChild("NewIslandLOD", 9999):Destroy()
        game:GetService("Players")
        LocalPlayer.PlayerScripts:WaitForChild("IslandLOD", 9999):Destroy()
    end)
    alert("wait 1", "ok")
    StartTick = tick()

    repeat
        task.wait()
        local v107 = SetText
    until v107

    alert("load 2")
    SetText("MainTextLabel", "Initalizing Script...")
    ScriptStorage = {IsInitalized = false, PlayerData = {}, Melees = {}, CurrentMeleeData = {}, Enemies = {}, Tools = {}, Backpack = {}, IgnoreStoreFruits = {}, Connections = {LocalPlayer = {}}, Task = {}, Tracebacks = {}, TaskController = {}, TracebackUpdater = {}, Interface = v28, NPCs = {}, Map = {}}
    Players = game.Players
    LocalPlayer = Players.LocalPlayer
    Character = LocalPlayer.Character
    Humanoid = Character:WaitForChild("Humanoid")
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)
    Lighting = game:GetService("Lighting")
    Services = {}
    local v108 = Services
    local v109 = {}

    v109.__index = function(v110, v111)
        return game:GetService(v111)
    end

    setmetatable(v108, v109)
    local v112 = ScriptStorage.Enemies
    local v113 = {}

    v113.__index = function(v114, v115)
        return Services.Workspace.Enemies:FindFirstChild(v115) or Services.ReplicatedStorage:FindFirstChild(v115)
    end

    setmetatable(v112, v113)
    local v116 = ScriptStorage.Map
    local v117 = {}

    v117.__index = function(v118, v119)
        return Services.Workspace.Map:FindFirstChild(v119) or Services.Workspace:FindFirstChild(v119)
    end

    setmetatable(v116, v117)
    local v120 = ScriptStorage.Tools
    local v121 = {}

    v121.__index = function(v122, v123)
        return LocalPlayer.Character:FindFirstChild(v123) or LocalPlayer.Backpack:FindFirstChild(v123)
    end

    setmetatable(v120, v121)
    local v124 = ScriptStorage.NPCs
    local v125 = {}

    v125.__index = function(v126, v127)
        if not v127 then
            return 
        end

        return workspace.NPCs:FindFirstChild(v127) or game.ReplicatedStorage.NPCs:FindFirstChild(v127)
    end

    setmetatable(v124, v125)

    function CreateTraceback(v128, v129)
        local v130 = ScriptStorage.Tracebacks
        local v131 = GetCurrentDateTime()
        local v132 = DispTime(os.time() - v5, true)
        local v133 = v128 .. " | " .. v129
        local v134 = v128 .. v133
        table.insert(v130, v131 .. " ( " .. v132 .. " ) after execution | " .. v133)
    end

    function SetTask(v135, v136)
        if ScriptStorage.Task[v135] ~= v136 then
            local v137 = {MainTask = "Task1", SubTask = "Task2"}

            if v137[v135] and SetText then
                SetText(v137[v135], v135 .. " : " .. v136)
            end

            ScriptStorage.Task[v135] = v136
            ScriptStorage.Task[v135 .. "-d"] = os.time()
        end
    end

    Remotes = {}
    BindedMeleeNPCNames = {BlackLeg = "Dark Step Teacher", Electro = "Mad Scientist", FishmanKarate = "Water Kung-fu Teacher", DeathStep = "Phoeyu, the Reformed", SharkmanKarate = "Sharkman Teacher", DragonTalon = "Uzoth", ElectricClaw = "Previous Hero", Godhuman = "Ancient Monk"}

    if SeaIndex == 3 then
        BindedMeleeNPCNames.Superhuman = "Martial Arts Master"
    end

    local v138 = {}
    local v139 = Remotes
    local v140 = {}

    v140.__index = function(v141, v142)
        if v142 == "CommF_" then
            local v143 = {}

            v143.InvokeServer = function(self, ...)
                print("remote fired", ...)
                local v144, v145, v146 = ...

                if string.find(v144, "Buy") == 1 and not v145 then
                    local v147 = string.gsub(v144, "Buy", "")

                    if BindedMeleeNPCNames and table.find(v138, v147) then
                        local v148 = ScriptStorage.NPCs[BindedMeleeNPCNames[v147]]

                        if v148 then
                            local v149 = v148.WorldPivot

                            if 10 < CaculateDistance(v149) then
                                repeat
                                    wait(1)
                                    TweenController.Create(v149.Position)
                                    local v150 = CaculateDistance(v149)
                                until v150 < 10
                            end
                        end
                    end
                end

                return Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
            end

            return v143
        end

        print("captured unregistered signal", key)
        return Services.ReplicatedStorage.Remotes[v142]
    end

    setmetatable(v139, v140)
    Tasks = {}

    function AwaitUntilPlayerLoaded(v151)
        repeat
            task.wait()
            local v152 = v151.Character
        until v152

        v151.Character:WaitForChild("Humanoid")

        repeat
            task.wait()
            local v153 = v151.Character.Humanoid.Health
        until 0 < v153
    end

    function AddPoint()
        local v154 = {}

        for v155, v156 in LocalPlayer.Data.Stats:GetChildren() do
            if v156 and v156:FindFirstChild("Level") then
                v154[v156.Name] = v156.Level.Value
            end
        end

        local v157

        if not (v154.Defense < MaxLevel) or not (v154.Defense < ScriptStorage.PlayerData.Level / 80) and not (MaxLevel - v154.Melee < 100) then
            v157 = v154.Melee < MaxLevel and "Melee" or "Sword"
        else
            v157 = "Defense"
        end

        Remotes.CommF_:InvokeServer("AddPoint", v157, 999)
    end

    local v158 = {Currencies = {Level = "#00FF40", Beli = "#FF7800", Fragments = "#6600FF"}, Races = {}}

    function RefreshPlayerData()
        for v159, v160 in LocalPlayer.Data:GetChildren() do
            pcall(function()
                ScriptStorage.PlayerData[v160.Name] = v160.Value
            end)
        end

        local v161 = ""

        for v162, v163 in ScriptStorage.PlayerData, nil, nil do
            local v164 = v158.Currencies[v162]

            if v164 then
                v161 = v161 .. "<font color=\"" .. v164 .. "\">" .. v162 .. "</font>: " .. v163 .. " "
            end
        end

        if ScriptStorage.Interface then
            SetText("Currencies", v161)
        end
    end

    function RefreshRace()
        local v165 = Remotes.CommF_:InvokeServer("Alchemist", "1")
        local v166 = Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        ScriptStorage.PlayerData.RaceLevel = 1

        if LocalPlayer.Character:FindFirstChild("RaceTransformed") then
            ScriptStorage.PlayerData.RaceLevel = 4
        elseif v166 == -2 then
            ScriptStorage.PlayerData.RaceLevel = 3
        elseif v165 == -2 then
            ScriptStorage.PlayerData.RaceLevel = 2
        end
    end

    function RefreshInventory()
        ScriptStorage.Backpack2 = {}

        for v167, v168 in Remotes.CommF_:InvokeServer("getInventory") do
            ScriptStorage.Backpack2[v168.Name] = v168
        end

        ScriptStorage.Backpack = ScriptStorage.Backpack2
    end

    function ResearchMoves(v169)
        if v169 and tostring(v169) == "V" then
            if ScriptStorage.Connections.BurstCheck then
                ScriptStorage.Connections.BurstCheck:Disconnect()
                task.wait(1)
            end

            print("[ Debug ] Registering burst", v169)
            local v170 = ScriptStorage.Connections
            v170.BurstCheck = v169.Cooldown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if not (not not EnablingBurstDebounce and not not (os.time() - EnablingBurstDebounce < 10) or not not not (v169.Cooldown.AbsoluteSize.X < 3)) then
                    EnablingBurstDebounce = os.time()
                    task.wait(5)
                    SendKey("V", 0)
                end
            end)
        end
    end

    function CheckMeleeBurstMove(v171)
        if v171.Name == "Black Leg" or v171.Name == "Death Step" then
            ResearchMoves(PlayerGui:FindFirstChild("Main").Skills:WaitForChild(v171.Name, 9):WaitForChild("V"))
        end
    end

    local v172 = false

    function LoadMelees()
        local v173 = ".Melee-" .. game.Players.LocalPlayer.Name

        if isfile(v173) then
            local v174 = readfile(v173)
            ScriptStorage.Melees = {}

            for v175, v176 in string.gmatch(v174, "([%w%s]+): (%d+) ?") do
                ScriptStorage.Melees[v175] = tonumber(v176)
            end
        end
    end

    function RefreshMelees(v177)
        if not v172 then
            v172 = true
            task.spawn(function()
                LoadMelees()

                if ScriptStorage.Interface then
                    SetText("Melees", RefreshMelees(true))
                end
            end)

            if v177 then
                return "[0]"
            end

            if ScriptStorage.Interface then
                SetText("Melees", "[0]")
            end

            return 
        end

        local v178 = ""

        for v179, v180 in pairs(ScriptStorage.Melees) do
            v178 = v178 .. v179 .. ": " .. v180 .. " "
        end

        local v181 = v178:gsub(" $", "")
        local v182 = v181

        if v181 == "" then
            v182 = "[0]"
        end

        local v183 = ".Melee-" .. game.Players.LocalPlayer.Name
        task.spawn(function()
            writefile(v183, v182)
        end)

        if v177 then
            return v182
        end

        if ScriptStorage.Interface then
            SetText("Melees", v182)
        end
    end

    function MeleeCheck(v184)
        print("Melee check", v184)

        if v184 and typeof(v184) == "Instance" and v184:IsA("Tool") then
            if v184.ToolTip == "Melee" then
                if ScriptStorage.Connections.Melees then
                    ScriptStorage.Connections.Melees:Disconnect()
                end

                ScriptStorage.CurrentMeleeData.Name = v184.Name
                pcall(function()
                    ScriptStorage.Connections.Melees:Destroy()
                end)
                local v185 = ScriptStorage.Connections
                v185.Melees = v184.Level.Changed:Connect(function(v186)
                    ScriptStorage.Melees[v184.Name] = v186
                    RefreshMelees()
                end)
                ScriptStorage.Melees[v184.Name] = v184.Level.Value
                RefreshMelees()
            else
                if string.find(tostring(v184), "Fruit") then
                    task.spawn(function()
                        if not table.find(ScriptStorage.IgnoreStoreFruits, v184:GetAttribute("OriginalName")) then
                            Remotes.CommF_:InvokeServer("StoreFruit", v184:GetAttribute("OriginalName"), v184)
                        end
                    end)
                end
            end
        end
    end

    SetText("MainTextLabel", "Refreshing Player Data")
    MeleeCheck(LocalPlayer.Character:FindFirstChildOfClass("Tool"))
    RefreshPlayerData()

    function RegisterLocalPlayerEventsConnection()
        task.spawn(function()
            task.wait(6)

            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                Remotes.CommF_:InvokeServer("Buso")
            end
        end)

        for v187, v188 in ScriptStorage.Connections.LocalPlayer, nil, nil do
            pcall(function()
                v188:Disconnect()
            end)
        end

        AwaitUntilPlayerLoaded(LocalPlayer)
        LocalPlayer:SetAttribute("IsAvailable", true)
        local v189 = ScriptStorage.Connections.LocalPlayer
        v189.HealthCheck = LocalPlayer.Character:WaitForChild("Humanoid"):GetPropertyChangedSignal("Health"):Connect(function()
            local v190 = LocalPlayer.Character.Humanoid.Health
            LocalPlayer:SetAttribute("IsAvailable", v190 > 10)
            ScriptStorage.LocalPlayerHealth = v190
        end)
        ScriptStorage.Connections.LocalPlayer.Melee = LocalPlayer.Character.ChildAdded:Connect(MeleeCheck)
        ScriptStorage.Connections.LocalPlayer.Fruit = LocalPlayer.Backpack.ChildAdded:Connect(MeleeCheck)
        local v191 = LocalPlayer.Backpack:GetChildren()
        table.foreach(v191, function(v192, v193)
            MeleeCheck(v193)
        end)
        LastIdleCheck = os.time()
        local v194 = ScriptStorage.Connections.LocalPlayer
        v194.PositionChecker = LocalPlayer.Character.HumanoidRootPart:GetPropertyChangedSignal("CFrame"):Connect(function()
            if os.time() ~= LastIdleCheck then
                LastIdleCheck = os.time()

                if not (not not oldPos and not not ((LocalPlayer.Character.HumanoidRootPart.CFrame.p - oldPos).magnitude < 2)) then
                    oldPos = LocalPlayer.Character.HumanoidRootPart.CFrame.p
                    LastIdling = os.time()
                end
            end
        end)
        local v195 = LocalPlayer.Data:WaitForChild("Points")
        local v196 = ScriptStorage.Connections.LocalPlayer
        v196.PointConnection = v195:GetPropertyChangedSignal("Value"):Connect(function()
            local v197 = LocalPlayer.Data:WaitForChild("Points")

            if OldPointValue ~= v197 then
                OldPointValue = v197
                AddPoint()
            end
        end)
    end

    RegisterLocalPlayerEventsConnection(LocalPlayer)
    game.Players.LocalPlayer.CharacterAdded:Connect(function()
        print("[ Debug ] re-registering events")
        RegisterLocalPlayerEventsConnection(LocalPlayer)
    end)
    task.spawn(function()
        task.wait(3)

        if not LocalPlayer.Character:FindFirstChild("HasBuso") then
            Remotes.CommF_:InvokeServer("Buso")
        end
    end)
    print(1)
    MeleesTable = {"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Death Step", "Superhuman", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Superhuman", "Godhuman", "SanguineArt"}
    local v198 = table.create(12)
    v198[1] = "BlackLeg"
    v198[2] = "Electro"
    v198[3] = "FishmanKarate"
    v198[4] = "DragonClaw"
    v198[5] = "DeathStep"
    v198[6] = "Superhuman"
    v198[7] = "SharkmanKarate"
    v198[8] = "ElectricClaw"
    v198[9] = "DragonTalon"
    v198[10] = "Superhuman"
    v198[11] = "Godhuman"
    v198[12] = "SanguineArt"
    MeleesId = v198
    local v199 = {}
    local v200 = {Price = {Beli = 150000}, Id = "BlackLeg", NextLevelRequirement = 400, position = CFrame.new()}

    v200.Requirements = function()
        return true
    end

    v200.Buy = function(v201)
        return BuyMelee("BlackLeg", v201, "Dark Step Teacher")
    end

    v199["Black Leg"] = v200
    local v202 = {Price = {Beli = 500000}, Id = "Electro", NextLevelRequirement = 400}

    v202.Requirements = function()
        return true
    end

    v202.Buy = function(v203)
        return BuyMelee("Electro", v203, "Mad Scientist")
    end

    v199.Electro = v202
    local v204 = {Price = {Beli = 750000}, NextLevelRequirement = 400}

    v204.Requirements = function()
        return true
    end

    v204.Buy = function(v205)
        return BuyMelee("FishmanKarate", v205, "Water Kung-fu Teacher")
    end

    v199["Fishman Karate"] = v204
    local v206 = {Price = {Fragments = 1500}, NextLevelRequirement = 400}

    v206.Requirements = function()
        return true
    end

    v206.Buy = function(v207)
        return BuyMelee("DragonClaw", v207, "Sabi")
    end

    v199["Dragon Claw"] = v206
    local v208 = {Price = {Beli = 3000000}, NextLevelRequirement = 400}

    v208.Requirements = function()
        return true
    end

    v208.Buy = function(v209)
        return BuyMelee("Superhuman", v209, "Martial Arts Master")
    end

    v199.Superhuman = v208
    local v210 = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400}

    v210.Requirements = function()
        return true
    end

    v210.Buy = function(v211)
        return BuyMelee("DeathStep", v211, "Phoeyu, the Reformed")
    end

    v199["Death Step"] = v210
    local v212 = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400}

    v212.Requirements = function()
        return true
    end

    v212.Buy = function(v213)
        return BuyMelee("SharkmanKarate", v213, "Sharkman Teacher")
    end

    v199["Sharkman Karate"] = v212
    local v214 = {Price = {Beli = 3000000, Fragments = 5000}, NextLevelRequirement = 400}

    v214.Requirements = function()
        return true
    end

    v214.Buy = function(v215)
        return BuyMelee("ElectricClaw", v215, "Previous Hero")
    end

    v199["Electric Claw"] = v214
    local v216 = {Price = {Beli = 3000000, Fragments = 5000}, NextLevelRequirement = 400}

    v216.Requirements = function()
        return true
    end

    v216.Buy = function(v217)
        return BuyMelee("DragonTalon", v217, "Uzoth")
    end

    v199["Dragon Talon"] = v216
    local v218 = {Price = {Beli = 5000000, Fragments = 5000}, NextLevelRequirement = 350}

    v218.Requirements = function()
        return true
    end

    v218.Buy = function(v219)
        return BuyMelee("Godhuman", v219, "Ancient Monk")
    end

    v199.Godhuman = v218
    MeleePrices = v199
    local v220 = {}
    v220["Buddy Sword"] = {Sea = 3, Level = 1500, Boss = "Cake Queen"}
    v220.Canvander = {Sea = 3, Level = 1500, Boss = "Beautiful Pirate"}
    v220["Twin Hooks"] = {Sea = 3, Level = 1500, Boss = "Captain Elephant"}
    v220["Venom Bow"] = {Sea = 3, Level = 1500, Boss = "Hydra Leader"}
    DropItemData = v220
    local v221 = {}
    v221["Fish Tail"] = {20, 3, {"Fishman Raider", "Fishman Captain"}, {"DeepForestIsland3", 1, 1775, "Turtle Adventure Quest Giver"}}
    local v222 = table.create(4)
    local v223 = {"Dragon Crew Warrior", "Dragon Crew Archer"}
    local v224 = {"DragonCrewQuest", 1, 1575, "Dragon Crew Quest Giver"}
    v222[1] = 10
    v222[2] = 3
    v222[3] = v223
    v222[4] = v224
    v221["Dragon Scale"] = v222
    local v225 = table.create(4)
    local v226 = {"Magma Ninja"}
    local v227 = {"FireSideQuest", 1, 1100, "Fire Quest Giver"}
    v225[1] = 20
    v225[2] = 2
    v225[3] = v226
    v225[4] = v227
    v221["Magma Ore"] = v225
    local v228 = table.create(4)
    local v229 = {"Sea Soldier", "Water Fighter"}
    local v230 = {"ForgottenQuest", 2, 1425, "Forgotten Quest Giver"}
    v228[1] = 10
    v228[2] = 2
    v228[3] = v229
    v228[4] = v230
    v221["Mystic Droplet"] = v228
    GodhumanMaterials = v221
    SeaIndexes = {"Main", "Dressrosa", "Zou"}
    local v231 = table.create(18)
    v231[1] = "Saber"
    v231[2] = "Tushita"
    v231[3] = "Yama"
    v231[4] = "SoulGuitar"
    v231[5] = "CursedDualKatana"
    v231[6] = "SpecialBossesTask"
    v231[7] = "RaidController"
    v231[8] = "ThirdSeaPuzzle"
    v231[9] = "Trevor"
    v231[10] = "UtillyItemsActivitation"
    v231[11] = "ColosseumPuzzle"
    v231[12] = "Wenlocktoad"
    v231[13] = "ThirdSeaPuzzle"
    v231[14] = "SecondSeaPuzzle"
    v231[15] = "CollectDrops"
    v231[16] = "BossesTask"
    v231[17] = "ExpRedeem"
    v231[18] = "LevelFarm"
    TasksOrder = v231
    MaxLevel = 2800
    placeId = game.PlaceId

    if placeId == 85211729168715 then
        Sea = "Main"
        SeaIndex = 1
    else
        if placeId == 2753915549 then
            Sea = "Main"
            SeaIndex = 1
        else
            if placeId == 79091703265657 then
                Sea = "Dressrosa"
                SeaIndex = 2
            else
                if placeId == 4442272183 then
                    Sea = "Dressrosa"
                    SeaIndex = 2
                else
                    if placeId == 100117331123089 then
                        Sea = "Zou"
                        SeaIndex = 3
                    else
                        if placeId == 7449423635 then
                            Sea = "Zou"
                            SeaIndex = 3
                        end
                    end
                end
            end
        end
    end

    Portals = ({{Vector3.new(-7894.6201171875, 5545.49169921875, -380.246346191406), Vector3.new(-4607.82275390625, 872.5422973632812, -1667.556884765625), Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875), Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875)}, {Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320312), Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625), Vector3.new(923.21252441406, 126.9760055542, 32852.83203125), Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)}, {}})[SeaIndex]
    local v232 = table.create(6)
    v232[1] = "Awakened Ice Admiral"
    v232[2] = "Tide Keeper"
    v232[3] = "Deandre"
    v232[4] = "Urban"
    v232[5] = "Diablo"
    v232[6] = "Cake Prince"
    BossesOrder = v232
    local v233 = {}
    v233["Awakened Ice Admiral"] = 700
    v233["Tide Keeper"] = 700
    v233.Deandre = 1500
    v233.Urban = 1500
    v233.Diablo = 1500
    v233["Cake Prince"] = 1500
    BossesOrderLevel = v233
    local v234 = {Deandre = 1500, Urban = 1500, Diablo = 1500}
    v234["Cake Prince"] = 1500
    v234["Don Swan"] = 1100
    v234["Awakened Ice Admiral"] = 700
    v234["Tide Keeper"] = 700
    BossesOrderWL = v234
    SpecialBossesOrder = {Core = 700, Darkbeard = 700}
    BlankTablets = {"Segment6", "Segment2", "Segment8", "Segment9", "Segment5"}
    Trophy = {Segment1 = "Trophy1", Segment3 = "Trophy2", Segment4 = "Trophy3", Segment7 = "Trophy4", Segment10 = "Trophy5"}
    Pipes = {Part1 = "Really black", Part2 = "Really black", Part3 = "Dusty Rose", Part4 = "Storm blue", Part5 = "Really black", Part6 = "Parsley green", Part7 = "Really black", Part8 = "Dusty Rose", Part9 = "Really black", Part10 = "Storm blue"}

    function GenerateUUID()
        return string.gsub("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx", "[xy]", function()
            return string.format("%x", Idx == "x" and math.random(0, 15) or math.random(8, 11))
        end)
    end

    function CheckIsPlayerAlive(v235)
        local v236 = v235 or LocalPlayer
        return v236 and v236.Character and v236.Character.Humanoid and v236.Character.HumanoidRootPart and v236.Character.Head and v236.Character.Humanoid.Health > 0
    end

    function ConvertTo(v237, v238)
        return v237.new(v238.X, v238.Y, v238.Z)
    end

    function CaculateDistance(v239, v240)
        if not v239 then
            return 0
        end

        local v241 = v240 or game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        return (ConvertTo(Vector3, v239) - ConvertTo(Vector3, v241)).magnitude
    end

    function DispTime(v242, v243)
        local v244 = tonumber(v242)

        if not v244 then
            return "[err]"
        end

        local v245 = math.floor(v244 / 86400)
        local v246 = math.floor(math.fmod(v244, 86400) / 3600)
        local v247 = math.floor(math.fmod(v244, 3600) / 60)
        local v248 = math.floor(math.fmod(v244, 60))
        local v249

        if v243 then
            local v250 = v247 .. "min, " .. v248 .. "sec."
            local v251 = v247 .. v250
            v249 = v246 .. "hrs, " .. v250
        else
            v249 = v246 .. "hrs."
        end

        return v245 .. "day, " .. v249
    end

    function GetCurrentDateTime()
        local v252 = os.date("*t")
        local v253 = v252.hour
        local v254 = v252.min
        local v255 = v252.day
        local v256 = v252.month
        local v257 = v252.year
        local v258 = v252.wday
        return string.format("%02d:%02d ", v253, v254) .. string.format("%s, %s %d %d", ({"Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"})[v258], ({"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"})[v256], v255, v257)
    end

    function RandomArguments(...)
        local v259 = {...}
        return v259[math.random(0, # v259)]
    end

    function RoundVector3Down(v260)
        return Vector3.new(math.floor(v260.X / 10) * 10, math.floor(v260.Y / 10) * 10, math.floor(v260.Z / 10) * 10)
    end

    local v261 = 30
    lastChange = tick()

    function CaculateCircreDirection(v262)
        if 50000 < v261 then
            v261 = 60
        end

        local v263 = v261
        local v264 = tick() - lastChange > 0.4

        if v264 then
            v264 = 80
        elseif not v264 then
            v264 = 0
        end

        v261 = v263 + v264

        if 0.4 < tick() - lastChange then
            lastChange = tick()
        end

        return CFrame.new(RoundVector3Down((v262 + Vector3.new(math.cos(math.rad(v261)) * 40, 0, math.sin(math.rad(v261)) * 40)).p))
    end

    function GetMonAsSortedRange()
        local v265 = {}
        local v266 = Services.Workspace.Enemies:GetChildren()
        table.foreach(v266, function(v267, v268)
            if v268 and v268:FindFirstChild("Humanoid") and v268:FindFirstChild("HumanoidRootPart") and 0 < v268.Humanoid.Health then
                table.insert(v265, v268)
            end
        end)
        local v269 = game.ReplicatedStorage:GetChildren()
        table.foreach(v269, function(v270, v271)
            if v271 and v271:FindFirstChild("Humanoid") and v271:FindFirstChild("HumanoidRootPart") and 0 < v271.Humanoid.Health then
                table.insert(v265, v271)
            end
        end)
        table.sort(v265, function(v272, v273)
            return CaculateDistance(v272.HumanoidRootPart.CFrame) < CaculateDistance(v273.HumanoidRootPart.CFrame)
        end)
        return v265
    end

    print(1.5)

    function GetMeleeIdByName(v274)
        for v275, v276 in MeleesTable, nil, nil do
            if v276 == v274 then
                return MeleesId[v275]
            end
        end
    end

    function getpos(v277)
        for v278, v279 in game:GetService("ReplicatedStorage").NPCs:GetChildren() do
            if v279.Name == v277 then
                return v279.HumanoidRootPart.CFrame
            end
        end

        for v280, v281 in workspace.NPCs:GetChildren() do
            if v281.Name == v277 then
                return v281.HumanoidRootPart.CFrame
            end
        end
    end

    function BuyMelee(v282, v283)
        if workspace.NPCs:FindFirstChild("Sabi") then
            local v284
            local v285
            local v286
            local v287
            local v288

            if v283 then
                if type(Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1") == 1) == "number" and Remotes.CommF_.InvokeServer(Remotes.CommF_, "BlackbeardReward", "DragonClaw", "1") == 1 == 1 and not table.find(v138, v282) then
                    table.insert(v138, v282)
                end

                local v289 = Remotes.CommF_
                v284 = v289
                v285 = v289.InvokeServer
                v286 = "BlackbeardReward"
                v287 = "DragonClaw"
                v288 = "1"
            else
                local v290 = Remotes.CommF_
                v284 = v290
                v285 = v290.InvokeServer
                v286 = "BlackbeardReward"
                v287 = "DragonClaw"
                v288 = "2"
            end

            return v285(v284, v286, v287, v288)
        end

        if v283 and not ScriptStorage.Tools[v282] then
            local v291 = Remotes.CommF_:InvokeServer("Buy" .. v282, true)
            print("Response_", v291 == 1, typeof(v291))

            if type(v291) == "number" and not table.find(v138, v282) then
                table.insert(v138, v282)
            end

            return v291 == 1
        end

        return Remotes.CommF_:InvokeServer("Buy" .. v282)
    end

    function SendKey(v292, v293)
        (function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, v292, false, game)
            task.wait(v293)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, v292, false, game)
        end)()
    end

    function FruitIdToName(v294)
        return string.match(v294, "(((%u)%-?)([^-.]+))$") .. " Fruit"
    end

    function Split(v295, v296)
        if v296 == nil then
            v296 = "%s"
        end

        local v297 = {}

        for v298, v299 in string.gmatch(v295, "([^" .. v296 .. "]+)") do
            table.insert(v297, v298)
        end

        return v297
    end

    function FruitNameToId(v300)
        local v301 = Split(v300)[1]
        return v301 .. "-" .. v301
    end

    local v302 = {CurrentLevel = 2, DoubleQuest = true, CurrentQuests = {}, BlacklistedQuestIds = {BartiloQuest = 1, CitizenQuest = 1, Trainees = 1, MarineQuest = 1, ImpelQuest = 1}}
    require(game.ReplicatedStorage.GuideModule)

    while true do
        task.wait()

        if not game.Players.LocalPlayer.DataLoaded then
            continue
        end

        if ScriptStorage then
            break
        end
    end

    v302.Quests = require(game.ReplicatedStorage.Quests)

    v302.Set = function(v303, v304, v305)
        v303[v304] = v305
    end

    v302.RefreshQuest = function(v306)
        while true do
            if not ScriptStorage.PlayerData.Level then
                task.wait(1)
                print("[ Debug ] Waiting for LocalPlayer datas.")
                continue
            end

            break
        end

        local v307 = 0
        local v308

        for v309, v310 in v302.Quests, nil, nil do
            if not v302.BlacklistedQuestIds[v309] and v307 <= v310[1].LevelReq and v310[1].LevelReq <= ScriptStorage.PlayerData.Level then
                v307 = v310[1].LevelReq
                v308 = v310
                v306.CurrentQuestId = v309

                if not (not (1500 <= ScriptStorage.PlayerData.Level) or not (SeaIndex == 2) or not (v309 == "ForgottenQuest")) then
                    break
                end
            end
        end

        for v311, v312 in v308[# v308].Task, nil, nil do
            if v312 == 1 then
                table.remove(v308, # v308)
            end
        end

        for v313, v314 in require(game.ReplicatedStorage.GuideModule).Data.NPCList, nil, nil do
            for v315, v316 in v314.Levels, nil, nil do
                if v316 == v308[# v308].LevelReq then
                    v306.CurrentNpc = v313.CFrame
                end
            end
        end

        v306.CurrentQuests = v308
    end

    v302.GetCurrentQuest = function(v317)
        local v318 = v317.CurrentQuests[v317.CurrentLevel] and v317.CurrentQuests[v317.CurrentLevel].LevelReq <= ScriptStorage.PlayerData.Level and v317.CurrentLevel or 1

        for v319, v320 in v317.CurrentQuests[v318].Task, nil, nil do
            return v319, v317.CurrentNpc, v317.CurrentQuestId, v318, v317.CurrentQuests[v318].Name
        end
    end

    v302.MarkAsCompleted = function(v321)
        local v322 = v321.CurrentLevel == 2

        if v322 then
            v322 = 1
        elseif not v322 then
            v322 = 2
        end

        v321.CurrentLevel = v322
    end

    v302.AbandonQuest = function()
        print("Abandon quest")
        Remotes.CommF_:InvokeServer("AbandonQuest")
    end

    v302.GetCurrentClaimQuest = function()
        local v323 = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", "%2")
        return type(v323) == "string" and string.gsub(v323, "Military ", "Mil. ") or v323, game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end

    v302.StartQuest = function(v324, v325)
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("ColorsDealer", "2")
        return Remotes.CommF_:InvokeServer("StartQuest", v324, v325)
    end

    game:HttpGet("https://raw.githubusercontent.com/kophaitoi/thangchonguvl/refs/heads/main/caideogivay")
    ScriptStorage.MobRegions = {}

    for v326, v327 in game:GetService("ReplicatedStorage").FortBuilderReplicatedSpawnPositionsFolder:GetChildren() do
        ScriptStorage.MobRegions[tostring(v327)] = ScriptStorage.MobRegions[tostring(v327)] or {}
        table.insert(ScriptStorage.MobRegions[tostring(v327)], v327.CFrame)
    end

    TweenController = {}
    local v328 = {}

    for v329, v330 in workspace._WorldOrigin.PlayerSpawns.Pirates:GetChildren() do
        table.insert(v328, {CFrame = v330:GetModelCFrame(), Name = v330.Name})
    end

    TweenController.Update = function()
        local v331 = game.Players.LocalPlayer.Character.HumanoidRootPart
        HumanoidRootPart = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")

        if 250 < CaculateDistance(v331.CFrame) then
            pcall(function()
                TweenInstance:Cancel()
            end)
            TweenDebounce = true
            v331.CFrame = HumanoidRootPart.CFrame
            TweenDebounce = false
        end

        HumanoidRootPart.CFrame = v331.CFrame + Vector3.new(0, 3, 0)
    end

    function GetPortal(v332)
        local v333 = 9000000000
        local v334 = 0
        local v335

        for v336, v337 in Portals, nil, nil do
            local v338

            if v334 == 0 then
                v338 = CaculateDistance(v337, v332)

                if not (v338 < CaculateDistance(v332) - 300) or not (v338 < v333) then
                    continue
                end
            else
                v338 = CaculateDistance(v337, v332)

                if not (v338 < CaculateDistance(v332) - 300) or not (v338 < v333) then
                    v334 = 1
                    continue
                end
            end

            v333 = v338
            v335 = v337
            v334 = 1
        end

        if v334 == 0 or not v335 then
            return 
        end

        Remotes.CommF_:InvokeServer("requestEntrance", v335)
        return task.wait()
    end

    function GetEntries(v339)
        if not ScriptStorage.Tools["God's Chalice"] and not ScriptStorage.Tools["Sweet Chalice"] and not ScriptStorage.Tools["Special Microchip"] and (not ScriptStorage.Tools["Hallow Essence"] and not ScriptStorage.Tools["Fire Essence"]) then
            local v340 = 9000000000
            local v341 = 0
            local v342
            local v343

            for v344, v345 in v342, nil, nil do
                local v346

                if v341 == 0 then
                    v346 = CaculateDistance(v345.CFrame, v339)

                    if not (v346 < CaculateDistance(v339) - 700) or not (v346 < v340) or not (1000 < CaculateDistance(v345.CFrame)) or not (CaculateDistance(v345.CFrame) < 7500) then
                        continue
                    end
                else
                    v346 = CaculateDistance(v345.CFrame, v339)

                    if not (v346 < CaculateDistance(v339) - 700) or not (v346 < v340) or not (1000 < CaculateDistance(v345.CFrame)) or not (CaculateDistance(v345.CFrame) < 7500) then
                        v341 = 1
                        continue
                    end
                end

                v340 = v346
                v343 = v345
                v341 = 1
            end

            if not (v341 == 0 or not not not v343) then
                while true do
                    task.wait()

                    if not game.Players.LocalPlayer.Character then
                        continue
                    end

                    if game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        break
                    end
                end

                game.Players.LocalPlayer.Character.Humanoid.Health = 0
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v343.CFrame
                Remotes.CommF_:InvokeServer("SetLastSpawnPoint", v343.Name)
            end
        end
    end

    TweenController.Tween2 = function(v347, v348)
        TweenInstance2 = Services.TweenService:Create(v347, TweenInfo.new(CaculateDistance(v347.CFrame, v348) / 50, Enum.EasingStyle.Linear), {CFrame = ConvertTo(CFrame, v348) - Vector3.new(0, 0, 0)})
        TweenInstance2:Play()
    end

    TweenController.Create = function(v349)
        if v349 and not TweenDebounce then
            local v350 = typeof(v349) ~= "CFrame" and ConvertTo(CFrame, v349) or v349

            if TweenInstance then
                pcall(function()
                    TweenInstance:Cancel()
                end)
            end

            for v351, v352 in ipairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                if v352:IsA("BasePart") then
                    v352.CanCollide = false
                end
            end

            local v353 = game.Players.LocalPlayer.Character:WaitForChild("Head")

            if not v353:FindFirstChild("eltrul") then
                local v354 = Instance.new("BodyVelocity")
                v354.Name = "eltrul"
                v354.MaxForce = Vector3.new(0, math.huge, 0)
                v354.Velocity = Vector3.zero
                v354.Parent = v353
            end

            if require(game:GetService("ReplicatedStorage").Util).FPSTracker.FPS < 60 then
                setfpscap(Config.FPS)
            end

            if 500 < CaculateDistance(v350) and not (SeaIndex == 3 and not ScriptStorage.Backpack["Valkyrie Helm"]) and SeaIndex ~= 3 then
                print(v350)
                GetPortal(v350)
            end

            if not (not (CaculateDistance(Vector3.new(11256, -2138, 9888), v350) < CaculateDistance(v350)) or not (SeaIndex == 3)) then
                local v355 = CFrame.new(-16269, 23, 1371)

                if 200 < CaculateDistance(v355) then
                    return TweenController.Create(v355) and task.wait(1)
                end

                require(game.ReplicatedStorage.Modules.Net):RemoteFunction("SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
            end

            if 4500 < CaculateDistance(v350) then
                GetEntries(v350)
            end

            local v356 = CFrame.new(v350.Position)
            local v357 = CaculateDistance(game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame, v356)
            local v358 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v358.x, v356.y, v358.z)
            local v359 = Services.TweenService
            local v360 = v359.Create
            local v361 = v357 < 18

            if v361 then
                v361 = 25
            elseif not v361 then
                v361 = 330
            end

            TweenInstance = v360(v359, game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(v357 / v361, Enum.EasingStyle.Linear), {CFrame = v356})
            TweenInstance:Play()
        end
    end

    local v362 = {}
    local v363 = game:GetService("Players")
    game:GetService("RunService")
    local v364 = game:GetService("ReplicatedStorage")
    game:GetService("Workspace")
    local v365 = game:GetService("VirtualInputManager")
    local v366 = v364:WaitForChild("Modules"):WaitForChild("Net")
    v366:WaitForChild("RE/RegisterAttack")
    v366:WaitForChild("RE/RegisterHit")
    v366:WaitForChild("RE/ShootGunEvent")
    v364:WaitForChild("Remotes"):WaitForChild("Validator2")
    local v367 = game.ReplicatedStorage.Modules.Net
    v367:WaitForChild("RE/RegisterHit")
    v367:WaitForChild("RE/RegisterAttack")
    local v368 = {}

    function GetAllBladeHits()
        bladehits = {}

        for v369, v370 in pairs(workspace.Enemies:GetChildren()) do
            if v370:FindFirstChild("Humanoid") and v370:FindFirstChild("HumanoidRootPart") and 0 < v370.Humanoid.Health and (v370.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                table.insert(bladehits, v370)
            end
        end

        return bladehits
    end

    function Getplayerhit()
        bladehits = {}

        for v371, v372 in pairs(workspace.Characters:GetChildren()) do
            if v372.Name ~= game.Players.LocalPlayer.Name and v372:FindFirstChild("Humanoid") and v372:FindFirstChild("HumanoidRootPart") and (0 < v372.Humanoid.Health and (v372.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65) then
                table.insert(bladehits, v372)
            end
        end

        return bladehits
    end

    local v373 = Services.ReplicatedStorage.Modules.Net
    local v374 = require(v373):RemoteEvent("RegisterAttack", true)
    local v375 = require(v373):RemoteEvent("RegisterHit", true)

    v368.Attack = function()
        local v376 = {}

        for v377, v378 in pairs(GetAllBladeHits()) do
            table.insert(v376, v378)
        end

        for v379, v380 in pairs(Getplayerhit()) do
            table.insert(v376, v380)
        end

        if # v376 ~= 0 then
            local v381 = {}
            v381[1] = nil
            v381[2] = {}
            v381[4] = "078da341"

            for v382, v383 in pairs(v376) do
                v374:FireServer(0)

                if not v381[1] then
                    v381[1] = v383.Head
                end

                table.insert(v381[2], {v383, v383.HumanoidRootPart})
                table.insert(v381[2], v383)
            end

            v375:FireServer(unpack(v381))
        end
    end

    task.spawn(function()
        while task.wait(0.01) do
            if _G.FastAttack ~= os.time() then
                continue
            end

            pcall(function()
                v368:Attack()
            end)
        end
    end)

    v362.Attack = function()
        pcall(function()
            _G.FastAttack = os.time()
        end)
    end

    local v384 = {GRAB = true}
    local v385 = SeaIndex == 1

    if v385 then
        v385 = 250
    elseif not v385 then
        v385 = 350
    end

    v384.GRAB_DISTANCE = v385
    v384.MAX_ATTACK_DURATION = 2
    v384.MAX_ATTACK_DURATION_2 = 60
    v384.LEVITATE_TIME = 0
    v384.CurrentIndex = 1
    CombatController = v384
    LastFound = os.time()

    CombatController.Grab = function(v386)
        pcall(sethiddenproperty, game.Players.LocalPlayer, "SimulationRadius", math.huge)

        if CombatController.GRAB then
            os.time()
        end

        GrabDebounce = os.time()
        local v387 = Vector3.zero
        local v388 = 0
        ForcePosition = nil
        local v389 = {}

        for v390, v391 in Services.Workspace.Enemies:GetChildren() do
            if not (v391.Name ~= v386 or not not not v391:FindFirstChild("Humanoid") or not not not v391:FindFirstChild("HumanoidRootPart") or not not not (0 < v391.Humanoid.Health)) then
                local v392 = v391.HumanoidRootPart.Position

                if v392 and isnetworkowner(v391.PrimaryPart) and not (not not ForcePosition and not (CaculateDistance(v392, ForcePosition) < CombatController.GRAB_DISTANCE)) then
                    v388 = v388 + 1
                    v391:SetAttribute("OldPosition", v391:GetAttribute("OldPosition") or v392)
                    v387 = v387 + v392
                    ForcePosition = ForcePosition or v392
                    table.insert(v389, v391)
                end
            end
        end

        local v393 = CFrame.new(v387 / v388)
        table.foreach(v389, function(v394, v395)
            (function()
                if not v395:GetAttribute("IgnoreGrab") then
                    local v396 = v395:GetAttribute("FailureCount")

                    if not v396 or not (7 < v396) then
                        local v397 = v395:FindFirstChild("HumanoidRootPart")
                        local v398 = v397:FindFirstChild("FarmingVelocity")

                        if not v398 then
                            local v399 = Instance.new("BodyVelocity")
                            v398 = v399
                            v399.Name = "FarmingVelocity"
                            v399.MaxForce = Vector3.new(4000, 4000, 4000)
                            v399.Parent = v397
                        end

                        v398.Velocity = Vector3.new(0, 0, 0)

                        if not v397:FindFirstChild("FarmingPosition") then
                            local v400 = Instance.new("BodyPosition")
                            v400.Name = "FarmingPosition"
                            v400.MaxForce = Vector3.new(4000, 4000, 4000)
                            v400.P = 4.12
                            v400.D = 1000
                            v400.Parent = v397
                        end

                        v395:SetAttribute("IsGrabbed", true)
                        v395.HumanoidRootPart.CFrame = v393
                        v395:SetAttribute("MidPoint", v393)
                    end
                end
            end)()
        end)
    end

    function Sort1(v401)
        return v401 and v401:FindFirstChild("HumanoidRootPart") and math.floor(CaculateDistance(v401.HumanoidRootPart.CFrame))
    end

    CombatController.Search = function(v402)
        local v403 = {}
        local v404, v405, v406 = GetMonAsSortedRange()
        local v412 = coroutine.wrap(function(v407, v408, v409)
            coroutine.yield()

            for v410, v411 in v407, v408, v409 do
                coroutine.yield(true, v410, v411)
            end
        end)
        v412(v404, v405, v406)
        local v413
        local v414
        local v415

        while true do
            local v416
            v416, v413, v414 = v412()

            if v416 then
                v415 = v414

                if table.find(v402, v414.Name) and v414:FindFirstChild("Humanoid") and 0 < v414.Humanoid.Health then
                    local v417 = v414:GetAttribute("FailureCount")

                    if not v417 or v417 < 3 then
                        break
                    end

                    continue
                end

                continue
            end

            table.sort(v403, function(v418, v419)
                return Sort1(v418) < Sort1(v419)
            end)

            for v420, v421 in v402, nil, nil do
                local v422 = game.ReplicatedStorage:FindFirstChild(v421)

                if v422 then
                    return v422
                end
            end

            return 
        end

        repeat
            table.insert(v403, v415)
            local v423 = 1

            while not (v423 < 0) do
                if v423 < 3 then
                    if v423 < 2 then
                        local v424
                        v424, v413, v414 = v412()

                        if v424 then
                            v423 = 2
                            continue
                        end

                        v423 = -1
                        continue
                    end

                    v415 = v414
                    v423 = 3
                    continue
                elseif v423 < 4 then
                    if table.find(v402, v415.Name) and v415:FindFirstChild("Humanoid") and 0 < v415.Humanoid.Health then
                        v423 = 4
                        continue
                    end

                    v423 = 1
                    continue
                else
                    local v425 = v415:GetAttribute("FailureCount")

                    if not v425 or v425 < 3 then
                        v423 = -2
                        continue
                    end

                    v423 = 1
                    continue
                end
            end
        until v423 == -1

        table.sort(v403, function(v426, v427)
            return Sort1(v426) < Sort1(v427)
        end)
        return v403[1]
    end

    CombatController.Attack = function(v428, v429, v430, v431)
        if ScriptStorage.Tools["Sweet Chalice"] and getsenv(game.ReplicatedStorage.GuideModule)._G.InCombat then
            TweenController.Create(Vector3.new(0, 0, 0))
        else
            local v432 = math.huge
            sethiddenproperty(game.Players.LocalPlayer, "SimulationRadius", v432)
            local v433 = type(v428) == "string" and {v428} or (v428 or {})
            local v439 = coroutine.wrap(function(v434, v435, v436)
                coroutine.yield()

                for v437, v438 in v434, v435, v436 do
                    coroutine.yield(true, v437, v438)
                end
            end)
            v439(v433, nil, nil)
            local v440 = 1
            local v441
            local v442
            local v443
            local v444
            local v445
            local v446
            local v447
            local v448
            local v449
            local v450
            local v451
            local v452

            while not (v440 < 0) do
                if v440 < 45 then
                    if v440 < 23 then
                        if v440 < 12 then
                            if v440 < 6 then
                                if v440 < 3 then
                                    if v440 < 2 then
                                        local v453
                                        v453, v441, v442 = v439()

                                        if v453 then
                                            v440 = 2
                                            continue
                                        end

                                        v440 = -1
                                        continue
                                    end

                                    v452 = v442
                                    v440 = 3
                                    continue
                                elseif v440 < 4 then
                                    v443 = v452
                                    v432 = tostring(v452)

                                    if v432 == "Deandre" or v432 == "Urban" then
                                        v440 = 4
                                        continue
                                    end

                                    v440 = 5
                                    continue
                                else
                                    if v440 < 5 then
                                        LastFire12 = os.time()
                                        local v454 = Remotes.CommF_
                                        v444 = v454
                                        v443 = v454.InvokeServer
                                        v445 = "EliteHunter"
                                        v443(v454, "EliteHunter")
                                        v440 = 6
                                        continue
                                    end

                                    if v432 == "Diablo" then
                                        v440 = 86
                                        continue
                                    end

                                    v440 = 6
                                    continue
                                end
                            elseif v440 < 9 then
                                if v440 < 7 then
                                    if v429 then
                                        v440 = 77
                                        continue
                                    end

                                    v440 = 7
                                    continue
                                end

                                if v440 < 8 then
                                    v444 = v433
                                    v443 = CombatController.Search(v433)
                                    v440 = 8
                                    continue
                                end

                                MonResult = v443
                                v440 = 9
                                continue
                            else
                                if v440 < 10 then
                                    v443 = MonResult
                                    v440 = 10
                                    continue
                                end

                                if v440 < 11 then
                                    if v443 then
                                        v440 = 24
                                        continue
                                    end

                                    v440 = 11
                                    continue
                                end

                                if not v429 then
                                    v440 = 12
                                    continue
                                end

                                v440 = 1
                                continue
                            end
                        elseif v440 < 17 then
                            if v440 < 14 then
                                if v440 < 13 then
                                    v444 = LastFound
                                    v443 = os.time() - v444

                                    if 200 < v443 then
                                        v440 = -2
                                        continue
                                    end

                                    v440 = 13
                                    continue
                                end

                                v443 = ScriptStorage.MobRegions[v452]

                                if not v443 then
                                    v440 = 19
                                    continue
                                end

                                v440 = 14
                                continue
                            elseif v440 < 15 then
                                if not v443 then
                                    v440 = -3
                                    continue
                                end

                                v440 = 15
                                continue
                            elseif v440 < 16 then
                                v445 = v443[CombatController.CurrentIndex]

                                if not v445 then
                                    v440 = 18
                                    continue
                                end

                                v440 = 16
                                continue
                            else
                                v444 = v443[CombatController.CurrentIndex]
                                v445 = os.time()
                                TweenController.Create(v444 + Vector3.new(0, 35, 35))
                                local v455 = CaculateDistance
                                v446 = 0
                                v447 = 35
                                v448 = 35
                                v449 = v444 + Vector3.new(0, 35, 35)
                                v450 = v455(v449)

                                if v450 < 15 then
                                    v440 = 17
                                    continue
                                end

                                v440 = 1
                                continue
                            end
                        elseif v440 < 20 then
                            if v440 < 18 then
                                v450 = CombatController
                                v449 = CombatController.CurrentIndex + 1
                                v450.CurrentIndex = v449
                                v440 = 1
                                continue
                            end

                            if v440 < 19 then
                                v445 = CombatController
                                v445.CurrentIndex = 1
                                v440 = 16
                                continue
                            end

                            local v456 = Services.Workspace.Enemies
                            v445 = v456
                            v450 = v452
                            v444 = v456:FindFirstChild(v452)

                            if not v444 then
                                v440 = 23
                                continue
                            end

                            v440 = 20
                            continue
                        elseif v440 < 21 then
                            v445 = v444

                            if v444 then
                                v440 = 22
                                continue
                            end

                            v440 = 21
                            continue
                        else
                            if v440 < 22 then
                                v443 = v445
                                v440 = 14
                                continue
                            end

                            v449 = v444
                            v450 = v444:GetPrimaryPartCFrame().p
                            v445 = {v450}
                            v440 = 21
                            continue
                        end
                    elseif v440 < 34 then
                        if v440 < 28 then
                            if v440 < 25 then
                                if v440 < 24 then
                                    local v457 = game.ReplicatedStorage
                                    v445 = v457
                                    v450 = v452
                                    v444 = v457:FindFirstChild(v452)
                                    v440 = 20
                                    continue
                                end

                                LastFound = os.time()
                                v443 = 0
                                v444 = os.time()
                                v445 = 0
                                v450 = os.time()
                                v440 = 25
                                continue
                            elseif v440 < 26 then
                                v449 = task.wait()

                                if v449 then
                                    v440 = 26
                                    continue
                                end

                                v440 = 1
                                continue
                            elseif v440 < 27 then
                                v449 = _G.Stop

                                if v449 then
                                    v440 = -1
                                    continue
                                end

                                v440 = 27
                                continue
                            else
                                v449 = ScriptStorage.Tools["Sweet Chalice"]

                                if v449 and getsenv(game.ReplicatedStorage.GuideModule)._G.InCombat then
                                    v440 = -4
                                    continue
                                end

                                v440 = 28
                                continue
                            end
                        elseif v440 < 31 then
                            if v440 < 29 then
                                v449 = MonResult:FindFirstChild("Humanoid")
                                local v458 = MonResult
                                v447 = v458
                                v448 = "HumanoidRootPart"
                                v446 = v458:FindFirstChild("HumanoidRootPart")

                                if v449 and not (v449.Health <= 0) then
                                    v440 = 31
                                    continue
                                end

                                v440 = 29
                                continue
                            elseif v440 < 30 then
                                v447 = MonResult.Name

                                if v447 == "Don Swan" then
                                    v440 = 30
                                    continue
                                end

                                v440 = 1
                                continue
                            else
                                local v459 = Storage
                                v448 = v459
                                v447 = v459.Set
                                v451 = "SwanDefeated"
                                v447(v459, "SwanDefeated", true)
                                v440 = 1
                                continue
                            end
                        elseif v440 < 32 then
                            TweenController.Create(CaculateCircreDirection(v446.CFrame) + Vector3.new(0, 35, 0))
                            local v460 = CaculateDistance
                            local v461 = v446.Position
                            v451 = Vector3.new(0, 35, 0)
                            v448 = v461 + v451
                            v447 = v460(v448)

                            if v447 < 150 then
                                v440 = 32
                                continue
                            end

                            v440 = 25
                            continue
                        elseif v440 < 33 then
                            v447 = v431

                            if v431 then
                                v440 = 68
                                continue
                            end

                            v440 = 33
                            continue
                        else
                            v447 = CombatController.Grab
                            v448 = v452

                            if not v452 then
                                v440 = 67
                                continue
                            end

                            v440 = 34
                            continue
                        end
                    elseif v440 < 39 then
                        if v440 < 36 then
                            if v440 < 35 then
                                v447(v448)
                                v447 = MonResult.Name

                                if v447 == "Core" then
                                    v440 = 35
                                    continue
                                end

                                v440 = 36
                                continue
                            end

                            v447 = FarmFruitMastery

                            if not FarmFruitMastery then
                                v440 = 72
                                continue
                            end

                            v440 = 38
                            continue
                        elseif v440 < 37 then
                            v447 = ScriptStorage.PlayerData.Level

                            if 100 < v447 and CombatController.MAX_ATTACK_DURATION_2 <= v445 and v449.Health - v449.MaxHealth == 0 then
                                v440 = 66
                                continue
                            end

                            v440 = 37
                            continue
                        elseif v440 < 38 then
                            v447 = CombatController.MAX_ATTACK_DURATION

                            if v447 <= v443 and v449.Health - v449.MaxHealth == 0 then
                                v440 = 65
                                continue
                            end

                            v440 = 35
                            continue
                        else
                            v448 = os.time()
                            v447 = v447 - v448

                            if v447 < 3 and math.floor(MonResult.Humanoid.Health / MonResult.Humanoid.MaxHealth * 100) < 30 and not FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland.Call(FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland) then
                                v440 = 71
                                continue
                            end

                            v440 = 39
                            continue
                        end
                    elseif v440 < 42 then
                        if v440 < 40 then
                            local v462 = FunctionsHandler.LocalPlayerController.Methods.EquipTool
                            v448 = v462
                            v447 = v462.Call
                            v451 = ScriptStorage.ForceToUseSword

                            if v451 then
                                v440 = 70
                                continue
                            end

                            v440 = 40
                            continue
                        elseif v440 < 41 then
                            if not v451 then
                                v440 = 69
                                continue
                            end

                            v440 = 41
                            continue
                        else
                            v447(v448, v451)
                            v440 = 42
                            continue
                        end
                    elseif v440 < 43 then
                        v451 = MonResult
                        v362:Attack(v451)
                        v447 = os.time()

                        if v447 ~= v450 then
                            v440 = 43
                            continue
                        end

                        v440 = 25
                        continue
                    else
                        if v440 < 44 then
                            v447 = os.time()
                            v450 = v447
                            v443 = v443 + 1
                            v445 = v445 + 1
                            v440 = 44
                            continue
                        end

                        if 30 < v443 and MonResult.Name ~= "Core" then
                            v440 = 76
                            continue
                        end

                        v440 = 45
                        continue
                    end
                elseif v440 < 67 then
                    if v440 < 56 then
                        if v440 < 50 then
                            if v440 < 47 then
                                if v440 < 46 then
                                    v449 = task.wait()

                                    if v449 then
                                        v440 = 46
                                        continue
                                    end

                                    v440 = 1
                                    continue
                                end

                                v449 = _G.Stop

                                if v449 then
                                    v440 = -1
                                    continue
                                end

                                v440 = 47
                                continue
                            elseif v440 < 48 then
                                v449 = ScriptStorage.Tools["Sweet Chalice"]

                                if v449 and getsenv(game.ReplicatedStorage.GuideModule)._G.InCombat then
                                    v440 = -4
                                    continue
                                end

                                v440 = 48
                                continue
                            elseif v440 < 49 then
                                v449 = MonResult:FindFirstChild("Humanoid")
                                local v463 = MonResult
                                v447 = v463
                                v448 = "HumanoidRootPart"
                                v446 = v463:FindFirstChild("HumanoidRootPart")

                                if v449 and not (v449.Health <= 0) then
                                    v440 = 49
                                    continue
                                end

                                v440 = 29
                                continue
                            else
                                TweenController.Create(CaculateCircreDirection(v446.CFrame) + Vector3.new(0, 35, 0))
                                local v464 = CaculateDistance
                                local v465 = v446.Position
                                v451 = Vector3.new(0, 35, 0)
                                v448 = v465 + v451
                                v447 = v464(v448)

                                if v447 < 150 then
                                    v440 = 50
                                    continue
                                end

                                v440 = 45
                                continue
                            end
                        elseif v440 < 53 then
                            if v440 < 51 then
                                v447 = v431

                                if v431 then
                                    v440 = 75
                                    continue
                                end

                                v440 = 51
                                continue
                            elseif v440 < 52 then
                                v447 = CombatController.Grab
                                v448 = v452

                                if not v452 then
                                    v440 = 74
                                    continue
                                end

                                v440 = 52
                                continue
                            else
                                v447(v448)
                                v447 = MonResult.Name

                                if v447 == "Core" then
                                    v440 = 53
                                    continue
                                end

                                v440 = 54
                                continue
                            end
                        elseif v440 < 54 then
                            v447 = FarmFruitMastery

                            if not FarmFruitMastery then
                                v440 = 64
                                continue
                            end

                            v440 = 56
                            continue
                        elseif v440 < 55 then
                            v447 = ScriptStorage.PlayerData.Level

                            if 100 < v447 and CombatController.MAX_ATTACK_DURATION_2 <= v445 and v449.Health - v449.MaxHealth == 0 then
                                v440 = 73
                                continue
                            end

                            v440 = 55
                            continue
                        else
                            v447 = CombatController.MAX_ATTACK_DURATION

                            if v447 <= v443 and v449.Health - v449.MaxHealth == 0 then
                                v440 = 65
                                continue
                            end

                            v440 = 53
                            continue
                        end
                    elseif v440 < 61 then
                        if v440 < 58 then
                            if v440 < 57 then
                                v448 = os.time()
                                v447 = v447 - v448

                                if v447 < 3 and math.floor(MonResult.Humanoid.Health / MonResult.Humanoid.MaxHealth * 100) < 30 and not FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland.Call(FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland) then
                                    v440 = 63
                                    continue
                                end

                                v440 = 57
                                continue
                            end

                            local v466 = FunctionsHandler.LocalPlayerController.Methods.EquipTool
                            v448 = v466
                            v447 = v466.Call
                            v451 = ScriptStorage.ForceToUseSword

                            if v451 then
                                v440 = 62
                                continue
                            end

                            v440 = 58
                            continue
                        elseif v440 < 59 then
                            if not v451 then
                                v440 = 61
                                continue
                            end

                            v440 = 59
                            continue
                        else
                            if v440 < 60 then
                                v447(v448, v451)
                                v440 = 60
                                continue
                            end

                            v451 = MonResult
                            v362:Attack(v451)
                            v447 = os.time()

                            if v447 ~= v450 then
                                v440 = 43
                                continue
                            end

                            v440 = 44
                            continue
                        end
                    elseif v440 < 64 then
                        if v440 < 62 then
                            v451 = "Melee"
                            v440 = 59
                            continue
                        end

                        if v440 < 63 then
                            v451 = "Sword"
                            v440 = 59
                            continue
                        end

                        TweenController.Create(v446.CFrame + Vector3.new(0, 25, 0))
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Blox Fruit")
                        LockAimPositionTo(MonResult.HumanoidRootPart.CFrame.p)
                        v447 = {"Z", "X", "C", "V"}
                        v448 = v447[math.random(1, # v447)]
                        v451 = SendKey
                        v451(v448, 0.31)
                        v440 = 60
                        continue
                    else
                        if v440 < 65 then
                            v447 = math.huge
                            v440 = 56
                            continue
                        end

                        if v440 < 66 then
                            v443 = 0
                            local v467 = MonResult
                            v448 = v467
                            v451 = "OldPosition"
                            v447 = v467:GetAttribute("OldPosition")

                            if v447 then
                                v440 = -5
                                continue
                            end

                            v440 = 35
                            continue
                        end

                        SetTask("SubTask", "Hop Server - Mob Health Unchanged ( " .. v449.Health .. " / " .. v449.MaxHealth .. ")")
                        alert("Stuck", "Mob health unchanged")
                        _G.Stop = true
                        local v468 = game.Players.LocalPlayer
                        v448 = v468
                        v447 = v468.Kick
                        v451 = "Rejoining..."
                        v447(v468, "Rejoining...")
                        v440 = 37
                        continue
                    end
                elseif v440 < 78 then
                    if v440 < 72 then
                        if v440 < 69 then
                            if v440 < 68 then
                                v448 = ""
                                v440 = 34
                                continue
                            end

                            v447 = v431()
                            v440 = 33
                            continue
                        end

                        if v440 < 70 then
                            v451 = "Melee"
                            v440 = 41
                            continue
                        end

                        if v440 < 71 then
                            v451 = "Sword"
                            v440 = 41
                            continue
                        end

                        TweenController.Create(v446.CFrame + Vector3.new(0, 25, 0))
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Blox Fruit")
                        LockAimPositionTo(MonResult.HumanoidRootPart.CFrame.p)
                        v447 = {"Z", "X", "C", "V"}
                        v448 = v447[math.random(1, # v447)]
                        v451 = SendKey
                        v451(v448, 0.31)
                        v440 = 42
                        continue
                    elseif v440 < 75 then
                        if v440 < 73 then
                            v447 = math.huge
                            v440 = 38
                            continue
                        end

                        if v440 < 74 then
                            SetTask("SubTask", "Hop Server - Mob Health Unchanged ( " .. v449.Health .. " / " .. v449.MaxHealth .. ")")
                            alert("Stuck", "Mob health unchanged")
                            _G.Stop = true
                            local v469 = game.Players.LocalPlayer
                            v448 = v469
                            v447 = v469.Kick
                            v451 = "Rejoining..."
                            v447(v469, "Rejoining...")
                            v440 = 55
                            continue
                        end

                        v448 = ""
                        v440 = 52
                        continue
                    else
                        if v440 < 76 then
                            v447 = v431()
                            v440 = 51
                            continue
                        end

                        if v440 < 77 then
                            v447 = alert
                            v448 = "Take more than 30s to attack, cancelling"
                            alert("Take more than 30s to attack, cancelling")
                            v440 = 1
                            continue
                        end

                        v443 = GetMonAsSortedRange()[1]
                        v444 = v443

                        if v443 then
                            v440 = 82
                            continue
                        end

                        v440 = 78
                        continue
                    end
                elseif v440 < 83 then
                    if v440 < 80 then
                        if v440 < 79 then
                            if v444 then
                                v440 = 81
                                continue
                            end

                            v440 = 79
                            continue
                        end

                        if v444 then
                            v440 = 80
                            continue
                        end

                        v440 = 9
                        continue
                    elseif v440 < 81 then
                        v450 = v444
                        v445 = CaculateDistance(v444)

                        if not (v445 < v430) then
                            v440 = 9
                            continue
                        end

                        v440 = 8
                        continue
                    else
                        if v440 < 82 then
                            v444 = v443.HumanoidRootPart.Position
                            v440 = 79
                            continue
                        end

                        v445 = v443
                        v450 = "HumanoidRootPart"
                        v444 = v443:FindFirstChild("HumanoidRootPart")

                        if v444 then
                            v440 = 85
                            continue
                        end

                        v440 = 83
                        continue
                    end
                elseif v440 < 86 then
                    if v440 < 84 then
                        if v444 then
                            v440 = 80
                            continue
                        end

                        v440 = 84
                        continue
                    end

                    if v440 < 85 then
                        v443 = MonResult
                        v440 = 10
                        continue
                    end

                    v444 = v443.HumanoidRootPart.Position
                    v440 = 83
                    continue
                elseif v440 < 87 then
                    v443 = os.time()
                    v444 = LastFire12

                    if not v444 then
                        v440 = 88
                        continue
                    end

                    v440 = 87
                    continue
                elseif v440 < 88 then
                    v443 = v443 - v444

                    if 180 < v443 then
                        v440 = 4
                        continue
                    end

                    v440 = 6
                    continue
                else
                    v444 = 0
                    v440 = 87
                    continue
                end
            end

            if v440 ~= -1 then
                if v440 == -2 then
                    alert("3TN", "Error while farming, rejoin")
                    game.Players.LocalPlayer:Kick("Rejoining...")
                elseif v440 == -3 then
                    Report("[ Game data error ] Mob with name " .. tostring(v452) .. " have no spawn region datas")
                elseif v440 == -4 then
                    TweenController.Create(Vector3.new(0, 0, 0))
                else
                    MonResult:SetPrimaryPartCFrame(CFrame.new(v447))
                    MonResult:SetAttribute("IgnoreGrab", true)
                    MonResult:SetAttribute("FailureCount", (MonResult:GetAttribute("FailureCount") or 0) + 1)
                    alert("Failed to attack", "Returning to the old position ( #" .. MonResult:GetAttribute("FailureCount") .. " )")
                    MonResult.HumanoidRootPart.CFrame = CFrame.new(v447)
                    task.wait()
                end
            end
        end
    end

    LevelFarmTTL = 0
    LastTravel = os.time()
    FunctionsHandler = {Initalized = false}
    print(3000)
    local v470 = FunctionsHandler
    local v471 = {}

    v471.__index = function(v472, v473)
        QueryResult = rawget(v472, v473)
        local v474

        if not QueryResult then
            v474 = {}

            v474.Register = function(v475)
                if v475 ~= false then
                    Result = {CacheListener = {}, RealCache = {}, Methods = {}, Constants = {}, Events = {}, Initalized = true}

                    Result.RegisterMethod = function(v476, v477, v478)
                        local v479 = v476.Methods
                        local v480 = {Name = v477, Callback = v478}

                        v480.Call = function(v481, ...)
                            return v481.Callback(...)
                        end

                        v480.Events = {}
                        v479[v477] = v480
                        return true
                    end

                    local v482 = Result.Constants
                    local v483 = {}

                    v483.__newindex = function()
                        assert(false, "cannot change constant value!")
                    end

                    setmetatable(v482, v483)

                    if v472.Constants[Key] then
                        Result.SaveConstant = function()
                            return assert(false, "constant name was used before!")
                        end

                        rawset(v472.Constants, Key, Value)
                    end

                    Result.Set = function(v484, v485, v486)
                        v484.CacheListener[v485] = v486
                        return v486
                    end

                    Result.Get = function(v487, v488)
                        return v487.Constants[v488] or v487.RealCache[v488]
                    end

                    Result.AddVariableChangeListener = function(v489, v490, v491)
                        v489.Events[v490] = v491
                    end

                    Result.CacheListener.__parent = Result
                    local v492 = Result.CacheListener
                    local v493 = {}

                    v493.__newindex = function(v494, v495, v496)
                        _ = v494.__parent.Events[v495] and v494.__parent.Events[v495](v495, v496)
                        v494.__parent.RealCache[v495] = v496
                    end

                    setmetatable(v492, v493)
                    FunctionsHandler[v473] = Result
                end
            end

            v474.Initalized = false
        else
            v474 = QueryResult
        end

        return v474
    end

    setmetatable(v470, v471)

    FunctionsHandler.SynchorizeUntilModuleLoaded = function(v497, v498)
        local v499 = os.time()

        while true do
            if not v497.Initalized then
                task.wait()
                local v500 = os.time() - v499
                assert(not (v498 and v500 > v498), "timed out")
                continue
            end

            break
        end
    end

    function GetCurrentClaimQuest()
        local v501 = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", "%2")
        return type(v501) == "string" and string.gsub(v501, "Military ", "Mil. ") or v501, game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end

    FunctionsHandler.LocalPlayerController.Register()
    FunctionsHandler.ExpRedeem:Register()
    FunctionsHandler.LevelFarm:Register()
    FunctionsHandler.Saber:Register()
    FunctionsHandler.Rengoku:Register()
    FunctionsHandler.Yama:Register()
    FunctionsHandler.Tushita:Register()
    FunctionsHandler.SpikeyTrident:Register()
    FunctionsHandler.SharkAchor:Register()
    FunctionsHandler.Pole:Register()
    FunctionsHandler.FoxLamp:Register()
    FunctionsHandler.DarkDagger:Register()
    FunctionsHandler.Canvander:Register()
    FunctionsHandler.BuddySword:Register()
    FunctionsHandler.HallowScythe:Register()
    FunctionsHandler.CursedDualKatana:Register()
    FunctionsHandler.AcidumRifle:Register()
    FunctionsHandler.Kabucha:Register()
    FunctionsHandler.VenomBow:Register()
    FunctionsHandler.SoulGuitar:Register()
    FunctionsHandler.DragonStorm:Register()
    FunctionsHandler.InsictV2:Register()
    FunctionsHandler.RainbowSaviour:Register()
    FunctionsHandler.DarkBladeV2:Register()
    FunctionsHandler.SecondSeaPuzzle:Register()
    FunctionsHandler.ColosseumPuzzle:Register()
    FunctionsHandler.Trevor:Register()
    FunctionsHandler.EvoRace:Register()
    FunctionsHandler.Wenlocktoad:Register()
    FunctionsHandler.DarkBladeV3:Register()
    FunctionsHandler.ThirdSeaPuzzle:Register()
    FunctionsHandler.DojoQuest:Register()
    FunctionsHandler.RaceAwakening:Register()
    FunctionsHandler.PirateRaid:Register()
    FunctionsHandler.RaidController:Register()
    FunctionsHandler.MeleesController:Register()
    FunctionsHandler.Superhuman:Register()
    FunctionsHandler.DeathStep:Register()
    FunctionsHandler.SharkmanKarate:Register()
    FunctionsHandler.ElectricClaw:Register()
    FunctionsHandler.DragonTalon:Register()
    FunctionsHandler.Godhuman:Register()
    FunctionsHandler.BossesTask:Register()
    FunctionsHandler.SpecialBossesTask:Register()
    FunctionsHandler.CollectDrops:Register()
    FunctionsHandler.CollectBerries:Register()
    FunctionsHandler.UtillyItemsActivitation:Register()

    local function v502()
        return game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main"):FindFirstChild("Level").Exp.Text:lower():find("2x") ~= nil
    end

    FunctionsHandler.ExpRedeem:RegisterMethod("Refresh", function()
        return ScriptStorage.PlayerData.Level < MaxLevel and not v502() and not Storage:Get("IsCodesRanOut")
    end)
    FunctionsHandler.ExpRedeem:RegisterMethod("Start", function()
        for v503, v504 in {"BANEXPLOIT", "NOMOREHACK", "WildDares", "BossBuild", "GetPranked", "EARN_FRUITS", "Sub2UncleKizaru", "FIGHT4FRUIT", "kittgaming", "TRIPLEABUSE", "Sub2CaptainMaui", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "SUB2GAMERROBOT_EXP1", "Sub2NoobMaster123", "Sub2Daigrock", "Axiore", "TantaiGaming", "StrawHatMaine", "Sub2OfficialNoobie", "TheGreatAce", "SEATROLLING", "24NOADMIN", "ADMIN_TROLL", "NEWTROLL", "SECRET_ADMIN", "staffbattle", "NOEXPLOIT", "NOOB2ADMIN", "CODESLIDE", "fruitconcepts"}, nil, nil do
            SetTask("MainTask", "Code Redemption | " .. v504 .. " | Redeeming...")
            local v505 = Remotes.Redeem:InvokeServer(v504)
            task.wait()
            local v506 = SetTask
            local v507 = v504 .. " | " .. (v505 or "Failed")
            local v508 = v504 .. v507
            v506("MainTask", "Code Redemption | " .. v507)

            if not v502() then
                if v505 and string.find(v505, "SUCC") then
                    return SetTask("MainTask", "Code Redemption | X2 Exp Boost Activated!") and task.wait(1)
                end
            else
                return 
            end
        end

        Storage:Set("IsCodesRanOut", 1)
        Storage:Save()
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Refresh", function()
        local v509 = ScriptStorage.PlayerData.Level
        return (not (10 <= v509) or not (v509 <= 75)) and 4 or 1
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Start", function(v510)
        if SeaIndex == 3 and 50 <= (ScriptStorage.Backpack.Bones or {Count = 0}).Count and (BonesCooldown or 0) < os.time() then
            local v511, v512, v513, v514 = Remotes.CommF_:InvokeServer("Bones", "Check")
            print("State", v513, "Message", v514)

            if tonumber(v513 or 1) == 0 then
                local v515 = Split(v514, ":")
                local v516 = (tonumber(v515[1]) * 60 + tonumber(v515[2])) * 60
                BonesCooldown = os.time() + v516
                print("Next", BonesCooldown)
            else
                print("Roll")
                Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
            end
        end

        local v517 = ScriptStorage.PlayerData.Level
        local v518
        local v519
        local v520

        if GodHumanFlag and 5000000 < ScriptStorage.PlayerData.Beli and 5000 < ScriptStorage.PlayerData.Fragments then
            local v523, v524 = (function()
                getgenv()["     mphm >< <3"] = {}

                for v521, v522 in GodhumanMaterials, nil, nil do
                    if (ScriptStorage.Backpack[v521] or {Count = 0}).Count < v522[1] then
                        getgenv()["     mphm >< <3"] = {v521, v522}
                    end
                end

                return unpack(getgenv()["     mphm >< <3"])
            end)()

            if v523 then
                if SeaIndex ~= v524[2] then
                    alert("Material - " .. v523, "Travelling sea " .. v524[2])
                    SetTask("MainTask", "Sea Travel | Godhuman Materials | Travelling to Sea " .. v524[2])
                    local v525 = Remotes.CommF_
                    v518 = v525
                    v519 = v525.InvokeServer
                    v520 = "Travel" .. SeaIndexes[v524[2]]
                else
                    SetTask("MainTask", "Material Farming | Godhuman | " .. v523 .. " | In Progress")

                    if v524[4][3] <= v517 then
                        local v526, v527 = GetCurrentClaimQuest()

                        if v526 then
                            if not string.find(v527, v524[3][1]) and not string.find(v527, v524[3][2]) then
                                v302.AbandonQuest()
                            else
                                CombatController.Attack(v524[3])
                                return 
                            end
                        else
                            local v528 = ScriptStorage.NPCs[v524[4][4]]
                            local v529 = v528 and v528:GetModelCFrame()

                            if v529 then
                                TweenController.Create(v529 + Vector3.new(0, 5, 3))

                                if CaculateDistance(v529) < 10 then
                                    task.wait(1)
                                    v302.StartQuest(v524[4][1], v524[4][2])
                                end
                            else
                                Report("NPC HauntedQuest2 not found")
                                v302.StartQuest(v524[4][1], v524[4][2])
                            end

                            return 
                        end
                    end

                    CombatController.Attack(v524[3])
                    Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                    Remotes.CommF_:InvokeServer("BuyGodhuman")
                    GodHumanFlag = false
                    return true
                end
            else
                Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                Remotes.CommF_:InvokeServer("BuyGodhuman")
                GodHumanFlag = false
                return true
            end
        else
            if 60 < os.time() - LastTravel then
                LastTravel = os.time()

                if not (1500 <= v517) or SeaIndex ~= 2 then
                    if not (not (700 <= v517) or not (SeaIndex == 1)) then
                        SetTask("MainTask", "Sea Travel | Teleporting to Second Sea")
                        Remotes.CommF_:InvokeServer("TravelDressrosa")
                    end
                else
                    if not (not not Config.Settings.StayInSea2UntilHaveDarkFragments and not ScriptStorage.Backpack["Dark Fragment"] or not not Services.Workspace.Map.IceCastle.Hall.LibraryDoor.FindFirstChild(Services.Workspace.Map.IceCastle.Hall.LibraryDoor, "PhoeyuDoor")) then
                        Remotes.CommF_:InvokeServer("TravelZou")
                        SetTask("MainTask", "Sea Travel | Teleporting to Third Sea")
                    end
                end
            end

            if ScriptStorage.Tools["God's Chalice"] and not ScriptStorage.Tools["Mirror Fractal"] then
                if (ScriptStorage.Backpack["Conjured Cocoa"] or {Count = 0}).Count < 10 then
                    SetTask("MainTask", "Material Farming | Conjured Cocoa | Need 10x | Farming...")
                    CombatController.Attack({"Cocoa Warrior", "Chocolate Bar Battler"})
                    return 
                end

                Remotes.CommF_:InvokeServer("SweetChaliceNpc")
            end

            if not ScriptStorage.Tools["Sweet Chalice"] then
                local v530
                local v531
                local v532
                local v533
                local v534
                local v535

                if v517 ~= MaxLevel then
                    if not (not (2025 <= v517) or not not v502() and not not not (v517 <= MaxLevel)) and (ScriptStorage.Backpack.Bones or {Count = 0}).Count < 500 then
                        SetTask("MainTask", "Resource Farming | Bones | For X2 Mastery/Beli")
                        CurrentClaimQuest3 = GetCurrentClaimQuest(true)

                        if CurrentClaimQuest3 then
                            if not string.find(CurrentClaimQuest3, "Demonic") then
                                v302.AbandonQuest()
                            else
                                CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
                            end
                        else
                            print("StartQuest", CurrentClaimQuest3)
                            local v536 = ScriptStorage.NPCs["Haunted Castle Quest Giver 2"]
                            v530 = v536 and v536:GetModelCFrame()

                            if v530 then
                                TweenController.Create(v530 + Vector3.new(0, 5, 3))

                                if CaculateDistance(v530) < 20 then
                                    task.wait(1)
                                    v302.StartQuest("HauntedQuest2", 1)
                                end
                            else
                                Report("NPC HauntedQuest2 not found")
                                v302.StartQuest("HauntedQuest2", 1)
                            end
                        end

                        return 
                    end

                    if v510 == 1 then
                        SetTask("MainTask", "Level Farming | Skip Mode | Floor " .. v510)
                        CombatController.Attack("Royal Soldier")
                    elseif v510 == 4 then
                        v531, v532, v533, v534, v535 = v302:GetCurrentQuest()
                        CurrentClaimQuest1 = GetCurrentClaimQuest()

                        if CurrentClaimQuest1 then
                            if CurrentClaimQuest1 ~= v535 and CurrentClaimQuest1 ~= v535 .. "s" then
                                return v302.AbandonQuest()
                            end

                            SetTask("MainTask", "Level Farming | " .. v531 .. " | Defeating Enemies")
                            local v537 = os.time()
                            CombatController.Attack(v531)
                            LevelFarmTTL = LevelFarmTTL + os.time() - v537
                        else
                            if not v532 then
                                return v302:RefreshQuest() and Report("failed to get npc position quest 528")
                            end

                            TweenController.Create(v532 + Vector3.new(0, 5, 3))
                            SetTask("MainTask", "Level Farming | " .. v531 .. " | Claiming Quest")

                            if not (10 < CaculateDistance(v532)) then
                                task.wait(2)
                                LevelFarmTTL = 0
                                v302.StartQuest(v533, v534)
                                task.wait(1)
                                SetTask("MainTask", "Level Farming | " .. v531 .. " | Defeating Enemies")
                                local v538 = os.time()
                                CombatController.Attack(v531)
                                LevelFarmTTL = LevelFarmTTL + os.time() - v538
                            end
                        end
                    end

                    return 
                end

                if not (500 <= (ScriptStorage.Backpack.Bones or {Count = 0}).Count) then
                    if not (not (2025 <= v517) or not not v502() and not not not (v517 <= MaxLevel)) and (ScriptStorage.Backpack.Bones or {Count = 0}).Count < 500 then
                        SetTask("MainTask", "Resource Farming | Bones | For X2 Mastery/Beli")
                        CurrentClaimQuest3 = GetCurrentClaimQuest(true)

                        if CurrentClaimQuest3 then
                            if not string.find(CurrentClaimQuest3, "Demonic") then
                                v302.AbandonQuest()
                            else
                                CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
                            end
                        else
                            print("StartQuest", CurrentClaimQuest3)
                            local v539 = ScriptStorage.NPCs["Haunted Castle Quest Giver 2"]
                            v530 = v539 and v539:GetModelCFrame()

                            if v530 then
                                TweenController.Create(v530 + Vector3.new(0, 5, 3))

                                if CaculateDistance(v530) < 20 then
                                    task.wait(1)
                                    v302.StartQuest("HauntedQuest2", 1)
                                end
                            else
                                Report("NPC HauntedQuest2 not found")
                                v302.StartQuest("HauntedQuest2", 1)
                            end
                        end

                        return 
                    end

                    if v510 == 1 then
                        SetTask("MainTask", "Level Farming | Skip Mode | Floor " .. v510)
                        CombatController.Attack("Royal Soldier")
                    elseif v510 == 4 then
                        v531, v532, v533, v534, v535 = v302:GetCurrentQuest()
                        CurrentClaimQuest1 = GetCurrentClaimQuest()

                        if CurrentClaimQuest1 then
                            if CurrentClaimQuest1 ~= v535 and CurrentClaimQuest1 ~= v535 .. "s" then
                                return v302.AbandonQuest()
                            end

                            SetTask("MainTask", "Level Farming | " .. v531 .. " | Defeating Enemies")
                            local v540 = os.time()
                            CombatController.Attack(v531)
                            LevelFarmTTL = LevelFarmTTL + os.time() - v540
                        else
                            if not v532 then
                                return v302:RefreshQuest() and Report("failed to get npc position quest 528")
                            end

                            TweenController.Create(v532 + Vector3.new(0, 5, 3))
                            SetTask("MainTask", "Level Farming | " .. v531 .. " | Claiming Quest")

                            if not (10 < CaculateDistance(v532)) then
                                task.wait(2)
                                LevelFarmTTL = 0
                                v302.StartQuest(v533, v534)
                                task.wait(1)
                                SetTask("MainTask", "Level Farming | " .. v531 .. " | Defeating Enemies")
                                local v541 = os.time()
                                CombatController.Attack(v531)
                                LevelFarmTTL = LevelFarmTTL + os.time() - v541
                            end
                        end
                    end

                    return 
                end
            end

            SetTask("MainTask", "Fragments Farming | Cake Prince | Dough King")

            if ScriptStorage.Tools["Sweet Chalice"] and not (not not SpawnReflect and not not not (10 < os.time() - SpawnReflect)) then
                task.spawn(function()
                    while true do
                        if not ScriptStorage.Enemies["Dough King"] and task.wait() and ScriptStorage.Tools["Sweet Chalice"] then
                            SpawnReflect = os.time()
                            Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                            continue
                        end

                        break
                    end
                end)
            end

            CombatController.Attack({"Head Baker", "Baking Staff", "Cookie Crafter", "Cake Guard"})

            if not (2200 <= v517) then
                print("attack ohoo")
                return 
            end

            local v542, v543 = GetCurrentClaimQuest()

            if v542 then
                if not string.find(v543, "Cookie") then
                    v302.AbandonQuest()
                    print("attack ohoo")
                    return 
                end

                local v544 = Remotes.CommF_
                v518 = v544
                v519 = v544.InvokeServer
                v520 = "CakePrinceSpawner"
            else
                print("Start Quest")
                local v545 = ScriptStorage.NPCs["Cake Quest Giver 1"]
                local v546 = v545 and v545:GetModelCFrame()

                if v546 then
                    TweenController.Create(v546 + Vector3.new(0, 5, 3))

                    if CaculateDistance(v546) < 10 then
                        task.wait(1)
                        v302.StartQuest("CakeQuest1", 1)
                    end
                else
                    Report("NPC HauntedQuest2 not found")
                    v302.StartQuest("CakeQuest1", 1)
                end

                return 
            end
        end

        v519(v518, v520)
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("EquipTool", function(v547)
        if Humanoid then
            for v548, v549 in LocalPlayer.Backpack:GetChildren() do
                if v549:IsA("Tool") and v549.Name ~= "Tool" and not (v549.Name ~= tostring(v547) and v549.ToolTip ~= v547) then
                    LocalPlayer.Character:WaitForChild("Humanoid"):EquipTool(v549)
                end
            end
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("ToggleAbilities", function(v550, v551)
        if v550 == "Buso" and (LocalPlayer:HasTag("Buso") and not v551 or v551) then
            Remotes.CommF_:InvokeServer("Buso")
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("ConfigurationAbilitiesToggle", function()
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call("Buso", SCRIPT_CONFIG.BUSO)
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call("Observation", SCRIPT_CONFIG.OBSERVATION)
    end)
    print(3)
    FunctionsHandler.Saber:RegisterMethod("Refresh", function()
        if not (not Config.Items.Saber or not (SeaIndex == 1) or not Config.Items.Saber) and not (not not ScriptStorage.Backpack.Saber or not not (ScriptStorage.PlayerData.Level < 200)) then
            local v552 = Remotes.CommF_:InvokeServer("ProQuestProgress")
            local v553 = 0
            local v554

            for v555, v556 in v552.Plates, nil, nil do
                if v553 == 0 then
                    if v556 ~= false then
                        continue
                    end
                elseif v556 ~= false then
                    v553 = 1
                    continue
                end

                v554 = 1
                v553 = 1
            end

            if v553 == 0 then
                if not v552.UsedTorch then
                    v554 = 2
                else
                    if not v552.UsedCup then
                        v554 = 3
                    else
                        if not v552.TalkedSon then
                            v554 = 4
                        else
                            if not v552.KilledMob then
                                v554 = 5
                            else
                                if not v552.UsedRelic then
                                    v554 = 6
                                else
                                    if not v552.KilledShanks and ScriptStorage.Enemies["Saber Expert"] then
                                        v554 = 7
                                    end
                                end
                            end
                        end
                    end
                end
            end

            FunctionsHandler.Saber:Set("CurrentProgressLevel", v554)
            FunctionsHandler.Saber:Set("LastestRefreshSenque", os.time())
            return v554
        end
    end)
    FunctionsHandler.Saber:RegisterMethod("GetQuestplates", function()
        local v557 = FunctionsHandler.Saber:Get("QuestplatesCache")

        if v557 then
            return v557
        end

        local v558 = {}
        local v559 = Services.Workspace.Map.Jungle.QuestPlates:GetChildren()
        table.foreach(v559, function(v560, v561)
            if v561:FindFirstChild("Button") then
                table.insert(v558, v561)
            end
        end)
        FunctionsHandler.Saber:Get("QuestplatesCache", v558)
        return v558
    end)
    FunctionsHandler.Saber:RegisterMethod("Start", function()
        local v562 = FunctionsHandler.Saber:Get("CurrentProgressLevel")
        local v563 = FunctionsHandler.Saber:Get("LastestRefreshSenque")
        alert("[ Debug ] Saber quest indexes", v562)
        local v564

        if not v562 then
            FunctionsHandler.Saber.Methods.Refresh:Call()
            v564 = FunctionsHandler.Saber.Methods
        else
            if v562 == 0 then
                return 
            end

            if 60 < os.time() - v563 then
                FunctionsHandler.Saber.Methods.Refresh:Call()
                v564 = FunctionsHandler.Saber.Methods
            else
                if v562 == 1 then
                    for v565, v566 in FunctionsHandler.Saber.Methods.GetQuestplates:Call(), nil, nil do
                        SetTask("MainTask", "Saber Quest | Quest Plates | Touching " .. v565 .. "/5")

                        while true do
                            if 20 < CaculateDistance(v566.Button.CFrame) then
                                task.wait()
                                TweenController.Create(v566.Button.CFrame)
                                continue
                            end

                            break
                        end

                        task.wait(1)
                    end
                else
                    if v562 == 2 then
                        SetTask("MainTask", "Saber Quest | Torch Puzzle | Using Torch")
                        Remotes.CommF_:InvokeServer("ProQuestProgress", "GetTorch")
                        task.wait(1)
                        Remotes.CommF_:InvokeServer("ProQuestProgress", "DestroyTorch")
                    elseif v562 == 3 then
                        SetTask("MainTask", "Saber Quest | Sick Man | Helping with Cup")
                        Remotes.CommF_:InvokeServer("ProQuestProgress", "GetCup")

                        if ScriptStorage.Tools.Cup then
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Cup")
                            task.wait(1)
                            Remotes.CommF_:InvokeServer("ProQuestProgress", "FillCup", LocalPlayer.Character.Cup)
                        end

                        Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                    elseif v562 == 4 then
                        SetTask("MainTask", "Saber Quest | Rich Son | Getting Information")
                        Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                    else
                        if v562 == 5 then
                            SetTask("MainTask", "Saber Quest | Mob Leader | Defeating Boss")
                            CombatController.Attack("Mob Leader")
                        elseif v562 == 6 then
                            SetTask("MainTask", "Saber Quest | Relic | Placing at Location")
                            Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                            Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
                        elseif v562 == 7 then
                            SetTask("MainTask", "Saber Quest | Saber Expert | Final Battle")
                            CombatController.Attack("Saber Expert")
                        end
                    end
                end

                return 
            end
        end

        return v564.Start:Call()
    end)
    Remotes.RefreshQuestPro.OnClientEvent:Connect(FunctionsHandler.Saber.Methods.Refresh.Callback)
    MeleeLastCursor = 1
    FirstCall = true
    CanPurchase = {}
    FunctionsHandler.MeleesController:RegisterMethod("Start", function()
        local v567
        local v568
        local v569
        local v570
        local v571

        for v572, v573 in MeleesTable, nil, nil do
            if v573 ~= "SanguineArt" then
                if not Config.Items.AutoFullyMelees then
                    break
                end

                Data = MeleePrices[v573]

                if not CanPurchase[v573] then
                    CanPurchase[v573] = Data.Buy(1)
                    print("CanBuy", v573, Data.Buy(1))
                end

                local v574 = CanPurchase[v573]

                if not Data then
                    v567 = print
                    v568 = "no m1 data"
                else
                    local v575

                    if v573 == "Dragon Talon" then
                        IsFireEssenceGave = (function()
                            if IsFireEssenceGave ~= nil then
                                return IsFireEssenceGave
                            end

                            local v576 = Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
                            alert("Dragon Talon Purchased", tostring(typeof(v576) ~= "string"))
                            local v577 = typeof(v576) ~= "string"

                            if v577 then
                                v577 = true
                            elseif not v577 then
                                v577 = false
                            end

                            return v577
                        end)()
                        print("IsFireEssenceGave", IsFireEssenceGave)

                        if not IsFireEssenceGave then
                            v567 = print
                            v568 = "no fire essence provided"
                        else
                            if v573 == "Godhuman" and not GodHumanFlag then
                                local v578 = ScriptStorage.Melees["Dragon Talon"]

                                if not (not v578 or not (not not (399 < v578) and not ScriptStorage.Melees.Godhuman) or not not not (5000000 < ScriptStorage.PlayerData.Beli)) then
                                    Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                                    Remotes.CommF_:InvokeServer("BuyGodhuman")
                                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                                    if not ScriptStorage.Melees.Godhuman then
                                        GodHumanFlag = true
                                        return 
                                    end
                                end
                            end

                            if ScriptStorage.Melees[v573] and not ((ScriptStorage.Melees[v573] or 0) < Data.NextLevelRequirement) then
                                if not FirstCall then
                                    MeleeLastCursor = v572 + 1
                                    continue
                                end

                                continue
                            end

                            local v579 = GetMeleeIdByName(v573)
                            v575 = ScriptStorage.PlayerData

                            if not v579 then
                                v569 = print
                                v570 = "[ Debug ] Failed to get melee id of"
                                v571 = v573
                            else
                                MSet = false

                                if not v574 then
                                    for v580, v581 in Data.Price, nil, nil do
                                        if not (not (v575[v580] < v581) or not not FirstCall) then
                                            if not ScriptStorage.Melees[v573] then
                                                MSet = true
                                                SetTask("SubTask", "Farming Until Enough " .. v580 .. " ( " .. v581 .. " ) For " .. v573)
                                            end

                                            return 
                                        end
                                    end
                                end

                                if not MSet and ScriptStorage.Melees[v573] and ScriptStorage.Melees[v573] < Data.NextLevelRequirement then
                                    SetTask("SubTask", "Farming Until Enough Mastery For " .. v573 .. " ( " .. ScriptStorage.Melees[v573] .. " / " .. Data.NextLevelRequirement .. " ).")

                                    if not ScriptStorage.Tools[v573] then
                                        print("no m1 found, buy")
                                        Data.Buy()
                                    end

                                    return 
                                end

                                if not FirstCall and (Data.Requirements() and not ScriptStorage.Tools[v573]) then
                                    if v573 == "Dragon Talon" and not IsFireEssenceGave then
                                        alert("IsFireEssenceGave", tostring(IsFireEssenceGave))
                                        v569 = SetTask
                                        v570 = "SubTask"
                                        v571 = "Waiting until have fire essence for dragon talon."
                                    else
                                        Data.Buy()
                                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                                        if not ScriptStorage.Tools[v573] then
                                            task.wait()

                                            if not ScriptStorage.Tools[v573] then
                                                if (v573 == "Death Step" or v573 == "Sharkman Karate") and SeaIndex ~= 2 then
                                                    alert("Go Back To Second Sea", "Water Key / Library Key")
                                                    Remotes.CommF_:InvokeServer("TravelDressrosa")
                                                    continue
                                                end

                                                continue
                                            end
                                        end

                                        MeleeLastCursor = v572 + 1
                                        return 
                                    end
                                else
                                    continue
                                end
                            end

                            return v569(v570, v571)
                        end
                    else
                        if v573 == "Godhuman" and not GodHumanFlag then
                            local v582 = ScriptStorage.Melees["Dragon Talon"]

                            if not (not v582 or not (not not (399 < v582) and not ScriptStorage.Melees.Godhuman) or not not not (5000000 < ScriptStorage.PlayerData.Beli)) then
                                Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                                Remotes.CommF_:InvokeServer("BuyGodhuman")
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                                if not ScriptStorage.Melees.Godhuman then
                                    GodHumanFlag = true
                                    return 
                                end
                            end
                        end

                        if ScriptStorage.Melees[v573] and not ((ScriptStorage.Melees[v573] or 0) < Data.NextLevelRequirement) then
                            if not FirstCall then
                                MeleeLastCursor = v572 + 1
                                continue
                            end

                            continue
                        end

                        local v583 = GetMeleeIdByName(v573)
                        v575 = ScriptStorage.PlayerData

                        if not v583 then
                            v569 = print
                            v570 = "[ Debug ] Failed to get melee id of"
                            v571 = v573
                        else
                            MSet = false

                            if not v574 then
                                for v584, v585 in Data.Price, nil, nil do
                                    if not (not (v575[v584] < v585) or not not FirstCall) then
                                        if not ScriptStorage.Melees[v573] then
                                            MSet = true
                                            SetTask("SubTask", "Farming Until Enough " .. v584 .. " ( " .. v585 .. " ) For " .. v573)
                                        end

                                        return 
                                    end
                                end
                            end

                            if not MSet and ScriptStorage.Melees[v573] and ScriptStorage.Melees[v573] < Data.NextLevelRequirement then
                                SetTask("SubTask", "Farming Until Enough Mastery For " .. v573 .. " ( " .. ScriptStorage.Melees[v573] .. " / " .. Data.NextLevelRequirement .. " ).")

                                if not ScriptStorage.Tools[v573] then
                                    print("no m1 found, buy")
                                    Data.Buy()
                                end

                                return 
                            end

                            if not FirstCall and (Data.Requirements() and not ScriptStorage.Tools[v573]) then
                                if v573 == "Dragon Talon" and not IsFireEssenceGave then
                                    alert("IsFireEssenceGave", tostring(IsFireEssenceGave))
                                    v569 = SetTask
                                    v570 = "SubTask"
                                    v571 = "Waiting until have fire essence for dragon talon."
                                else
                                    Data.Buy()
                                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                                    if not ScriptStorage.Tools[v573] then
                                        task.wait()

                                        if not ScriptStorage.Tools[v573] then
                                            if (v573 == "Death Step" or v573 == "Sharkman Karate") and SeaIndex ~= 2 then
                                                alert("Go Back To Second Sea", "Water Key / Library Key")
                                                Remotes.CommF_:InvokeServer("TravelDressrosa")
                                                continue
                                            end

                                            continue
                                        end
                                    end

                                    MeleeLastCursor = v572 + 1
                                    return 
                                end
                            else
                                continue
                            end
                        end

                        return v569(v570, v571)
                    end
                end

                v567(v568)
                break
            end
        end

        if FirstCall then
            FirstCall = false
        else
            FarmingItem = nil

            for v586, v587 in ScriptStorage.Backpack, nil, nil do
                if v587.Type == "Sword" then
                    if v587.Name == "Yama" or v587.Name == "Tushita" then
                        MasteryRequirement = 350
                    else
                        for v588, v589 in v587.MasteryRequirements, nil, nil do
                            MasteryRequirement = v589
                        end
                    end

                    if not (not (v587.Mastery < MasteryRequirement) or not (v587.Name == "Yama" or v587.Name == "Tushita")) then
                        FarmingItem = {v587.Name, v587.Mastery, MasteryRequirement}
                        break
                    end
                end
            end

            if FarmingItem then
                SetTask("SubTask", "Farming mastery for " .. FarmingItem[1] .. " ( " .. FarmingItem[2] .. " / " .. FarmingItem[3] .. " )")

                if not ScriptStorage.Tools[FarmingItem[1]] then
                    Remotes.CommF_:InvokeServer("LoadItem", FarmingItem[1])
                end

                ScriptStorage.ForceToUseSword = FarmingItem
            end
        end
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod("Refresh", function()
        if not (ScriptStorage.PlayerData.Level < 700) and SeaIndex == 1 and not FunctionsHandler.SecondSeaPuzzle.Get(FunctionsHandler.SecondSeaPuzzle, "IsCompleted") then
            local v590 = Remotes.CommF_:InvokeServer("DressrosaQuestProgress")
            print(959, v590.TalkedDetective, v590.KilledIceBoss)

            if not v590.TalkedDetective then
                Result = 1
            else
                if not v590.KilledIceBoss then
                    Result = 2
                else
                    FunctionsHandler.SecondSeaPuzzle:Set("IsCompleted", true)
                end
            end

            FunctionsHandler.SecondSeaPuzzle:Set("CurrentProgressLevel", Result)
            FunctionsHandler.SecondSeaPuzzle:Set("LastestRefreshSenque", os.time())
            return Result
        end
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod("Start", function()
        local v591 = FunctionsHandler.SecondSeaPuzzle:Get("CurrentProgressLevel")
        FunctionsHandler.SecondSeaPuzzle:Get("LastestRefreshSenque")
        FunctionsHandler.SecondSeaPuzzle:Set("CurrentProgressLevel", nil)

        if not v591 then
            FunctionsHandler.SecondSeaPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.SecondSeaPuzzle.Methods.Start:Call()
        end

        if v591 == 1 then
            SetTask("MainTask", "Auto Second Sea - Talk To Detective")
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            task.wait(1)
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "UseKey")
        elseif v591 == 2 then
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            task.wait(1)
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "UseKey")
            SetTask("MainTask", "Auto Second Sea - Defeating Ice Admiral")
            CombatController.Attack("Ice Admiral")
            Remotes.CommF_:InvokeServer("TravelDressrosa")
        end
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod("Refresh", function()
        if SeaIndex == 2 and not (ScriptStorage.PlayerData.Level < 850) and not ScriptStorage.Backpack["Warrior Helmet"] then
            local v592 = Remotes.CommF_:InvokeServer("BartiloQuestProgress")

            if not v592.KilledBandits then
                Result = 1
            else
                if not v592.KilledSpring then
                    if ScriptStorage.Enemies.Jeremy then
                        Result = 2
                    end
                else
                    if not v592.DidPlates then
                        Result = 3
                    end
                end
            end

            FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", Result)
            FunctionsHandler.ColosseumPuzzle:Set("LastestRefreshSenque", os.time())
            return Result
        end
    end)
    print(4)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod("Start", function()
        local v593 = FunctionsHandler.ColosseumPuzzle:Get("CurrentProgressLevel")
        FunctionsHandler.ColosseumPuzzle:Get("LastestRefreshSenque")
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", nil)
        print("Progress", v593)

        if not v593 then
            FunctionsHandler.ColosseumPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.ColosseumPuzzle.Methods.Start:Call()
        end

        if v593 == 1 then
            SetTask("MainTask", "Auto Bartilo Quest - Defeating 50x Swan Pirate")
            local v594, v595 = v302:GetCurrentClaimQuest()

            if v594 then
                if not string.find(v595, "50") then
                    v302.AbandonQuest()
                else
                    CombatController.Attack("Swan Pirate")
                end
            else
                v302.StartQuest("BartiloQuest", 1)
            end
        elseif v593 == 2 then
            SetTask("MainTask", "Auto Bartilo Quest - Defeating Jeremy")
            CombatController.Attack("Jeremy")
        elseif v593 == 3 then
            SetTask("MainTask", "Auto Bartilo Quest - Doing Puzzle")

            if 10 < CaculateDistance(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566)) then
                alert("tween to")
                TweenController.Create(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566))
            else
                LocalPlayer = game.Players.LocalPlayer
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1836, 11, 1714)
                alert("1")
                task.wait(0.5)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1850.49329, 13.1789551, 1750.89685)
                alert("2")
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.87305, 19.3777466, 1712.01807)
                alert("3")
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1803.94324, 16.5789185, 1750.89685)
                task.wait(1)
                alert("4")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.55835, 16.8604317, 1724.79541)
                task.wait(1)
                alert("5")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1869.54224, 15.987854, 1681.00659)
                task.wait(1)
                alert("6")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1800.0979, 16.4978027, 1684.52368)
                task.wait(1)
                alert("7")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1819.26343, 14.795166, 1717.90625)
                task.wait(1)
                alert("8")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1813.51843, 14.8604736, 1724.79541)
            end
        end
    end)
    FunctionsHandler.EvoRace:RegisterMethod("Refresh", function()
        if not Config.Items.RaceV2 or SeaIndex ~= 2 or getsenv(game.ReplicatedStorage.GuideModule)._G.ServerData.ExpBoost ~= 0 or not (not (ScriptStorage.PlayerData.Level < 900) and not (ScriptStorage.PlayerData.Beli < 1000000)) or ScriptStorage.PlayerData.RaceLevel ~= 1 then
            return 
        end

        return true
    end)
    FunctionsHandler.EvoRace:RegisterMethod("Start", function()
        Remotes.CommF_:InvokeServer("Alchemist", "1")
        Remotes.CommF_:InvokeServer("Alchemist", "2")

        for v596 = 1, 2, 1 do
            local v597 = ScriptStorage.Tools["Flower " .. v596]
            local v598 = Services.Workspace:FindFirstChild("Flower" .. v596)

            if not v597 and v598 and v598.Transparency == 0 then
                SetTask("MainTask", "Auto Race V2 - Collecting Flower " .. v596)

                while true do
                    if not ScriptStorage.Tools["Flower " .. v596] then
                        task.wait()
                        TweenController.Create(v598.CFrame + Vector3.new(0, math.random(-1, 2), 0))
                        continue
                    end

                    break
                end
            end
        end

        if not ScriptStorage.Tools["Flower 3"] then
            SetTask("MainTask", "Auto Race V2 - Collecting Flower 3")
            CombatController.Attack("Swan Pirate")
        else
            SetTask("MainTask", "Auto Race V2 - Idling")

            if LocalPlayer.Character.HumanoidRootPart.CFrame.Y < 50000 then
                TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 50, 0))
            end

            Remotes.CommF_:InvokeServer("Alchemist", "3")
            RefreshRace()
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod("Refresh", function()
        if not ScriptStorage.Tools["God's Chalice"] and not ScriptStorage.Tools["Sweet Chalice"] and not ScriptStorage.Tools["Special Microchip"] and not ScriptStorage.Tools["Hallow Essence"] then
            local v599 = ScriptStorage.Tools["Fire Essence"]

            if not v599 then
                local v600 = 0
                local v601

                for v602, v603 in BossesOrder, nil, nil do
                    if v600 == 0 then
                        if BossesOrderLevel[v603] <= ScriptStorage.PlayerData.Level then
                            v601 = ScriptStorage.Enemies[v603]

                            if not (not not v601 and not not v601:FindFirstChild("Humanoid") and not not (0 < v601.Humanoid.Health)) then
                                continue
                            end
                        else
                            continue
                        end
                    else
                        if BossesOrderLevel[v603] <= ScriptStorage.PlayerData.Level then
                            v601 = ScriptStorage.Enemies[v603]

                            if not (not not v601 and not not v601:FindFirstChild("Humanoid") and not not (0 < v601.Humanoid.Health)) then
                                v600 = 1
                                continue
                            end
                        else
                            v600 = 1
                            continue
                        end
                    end

                    v599 = v601
                    v600 = 1
                end

                if not (v600 == 0 or not not not v599) then
                    local v604 = CaculateDistance(v599.HumanoidRootPart.CFrame)
                    local v605 = SeaIndex == 2

                    if v605 then
                        v605 = 3000
                    elseif not v605 then
                        v605 = 5000
                    end

                    if not (not (v604 < v605) and not BossesOrderWL[tostring(v599)] and ScriptStorage.PlayerData.Level ~= MaxLevel) then
                        return v599
                    end
                end
            end
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod("Start", function(v606)
        if v606 then
            SetTask("MainTask", "Auto Farm Boss - Defeating " .. v606.Name)
            CombatController.Attack(tostring(v606), null, null, function()
                SpecialItems = nil
            end)
            SpecialItems = nil
        end
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod("Refresh", function()
        if not ScriptStorage.Tools["God's Chalice"] and not ScriptStorage.Tools["Sweet Chalice"] and not ScriptStorage.Tools["Special Microchip"] and (not ScriptStorage.Tools["Hallow Essence"] and not ScriptStorage.Tools["Fire Essence"]) then
            local v607

            for v608, v609 in SpecialBossesOrder, nil, nil do
                if v609 <= ScriptStorage.PlayerData.Level then
                    local v610 = ScriptStorage.Enemies[v608]

                    if v610 and v610:FindFirstChild("Humanoid") and 0 < v610.Humanoid.Health then
                        v607 = v610
                    end
                end
            end

            return v607
        end
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod("Start", function(v611)
        if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
            pcall(function()
                LocalPlayer.Character.Humanoid.Health = 0
            end)
        end

        if v611 then
            SetTask("MainTask", "Auto Farm Boss - Defeating " .. v611.Name)
            CombatController.Attack(tostring(v611))
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod("RefreshRaidType", function()
        for v612, v613 in require(game.ReplicatedStorage.Raids).raids, nil, nil do
            if string.find(ScriptStorage.PlayerData.DevilFruit, v613) then
                FunctionsHandler.RaidController:Set("CurrentChip", v613)
                return 
            end
        end

        FunctionsHandler.RaidController:Set("CurrentChip", "Flame")
    end)
    FunctionsHandler.RaidController:RegisterMethod("GetRaidableFruit", function()
        for v614, v615 in ScriptStorage.Backpack, nil, nil do
            if string.find(FruitIdToName(v615.Name), " Fruit") and v615.Value and v615.Value < 1000000 then
                return v615
            end
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod("GetCurrentRaidIsland", function()
        PlayerPosition = LocalPlayer.Character.HumanoidRootPart.CFrame
        IslandsList = {{}, {}, {}, {}, {}}

        for v616, v617 in workspace._WorldOrigin.Locations:GetChildren() do
            if string.find(v617.Name, "Island ") and 7000 < CaculateDistance(v617.Position, Vector3.new(0, 0, 0)) then
                (function()
                    table.insert(IslandsList[tonumber((string.gsub(v617.Name, "Island ", "")))], v617)
                end)()
            end
        end

        for v618 = 5, 1, -1 do
            for v619, v620 in IslandsList[v618], nil, nil do
                if CaculateDistance(v620.Position) < 2000 then
                    return v620
                end
            end
        end
    end)

    function CheckSpecialMicrochip()
        for v621, v622 in {LocalPlayer.Character:GetChildren(), LocalPlayer.Backpack:GetChildren()}, nil, nil do
            for v623, v624 in v622, nil, nil do
                if v622.Name == "Special Microchip" then
                    return v622
                end
            end
        end
    end

    FunctionsHandler.RaidController:RegisterMethod("Refresh", function()
        local v625 = ScriptStorage.PlayerData.Level
        local v626 = ScriptStorage.PlayerData.Fragments

        if not (v625 < 1300) and SeaIndex ~= 1 and not (not not (v625 < 1500) and not not (2000 < v626)) then
            if not (v625 < MaxLevel) then
                if not (10000 < v626) then
                    local v627 = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()

                    if v627 then
                        FunctionsHandler.RaidController:Set("CurrentProgressLevel", v627)
                    end

                    return v627 or FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() or CheckSpecialMicrochip()
                end
            elseif not (5000 < v626) then
                local v628 = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()

                if v628 then
                    FunctionsHandler.RaidController:Set("CurrentProgressLevel", v628)
                end

                return v628 or FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() or CheckSpecialMicrochip()
            end
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod("Start", function()
        if not FunctionsHandler.RaidController:Get("CurrentChip") then
            FunctionsHandler.RaidController.Methods.RefreshRaidType:Call()
        end

        local v629 = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        RefreshInventory()
        FunctionsHandler.RaidController:Set("CurrentProgressLevel", nil)

        if not v629 then
            SetTask("MainTask", "Auto Raid - Buying Chip - " .. FunctionsHandler.RaidController:Get("CurrentChip"))

            if not ScriptStorage.Tools["Special Microchip"] then
                local v630 = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()
                table.insert(ScriptStorage.IgnoreStoreFruits, v630.Name)
                alert("Load Fruit", v630.Name)
                Remotes.CommF_:InvokeServer("LoadFruit", v630.Name)
                Remotes.CommF_:InvokeServer("RaidsNpc", "Select", FunctionsHandler.RaidController:Get("CurrentChip"))
                task.wait(2)
            end

            local v631 = ({nil, "CircleIsland", "Boat Castle"})[SeaIndex]

            if not ScriptStorage.Map[v631] and not ScriptStorage.Map[v631] then
                task.wait(1)
                game.Players.LocalPlayer:Kick("Rejoining...")
            end

            if not ScriptStorage.Map[v631]:FindFirstChild("RaidSummon2") then
                task.wait(1)

                repeat
                    task.wait()
                    TweenController.Create(ScriptStorage.Map[v631]:GetModelCFrame() or ScriptStorage.Map[v631]:GetModelCFrame())
                    local v632 = CaculateDistance(ScriptStorage.Map[v631]:GetModelCFrame() or ScriptStorage.Map[v631]:GetModelCFrame())
                until v632 < 30
            end

            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Special Microchip")
            fireclickdetector((ScriptStorage.Map[v631] or workspace.Map:FindFirstChild(v631) or workspace:FindFirstChild(v631)).RaidSummon2.Button.Main.ClickDetector)
            local v633 = os.time()
            SetTask("MainTask", "Auto Raid - Waiting Until Raid Is Started")

            repeat
                task.wait()
                local v634 = os.time() - (LastRaidAlert2 or 0)
            until not (not (v634 < 20) and not (30 < os.time() - v633))

            TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)

            repeat
                task.wait()
                local v635 = os.time() - (LastRaidAlert or 0)
            until not (not (v635 < 20) and not (30 < os.time() - v633))

            alert("cac", "Tween Paused")
            task.wait(0.5)

            if 30 < os.time() - v633 then
                game.Players.LocalPlayer:Kick("Rejoining...")
                SetTask("MainTask", "Auto Raid - Raid Is Not Stared?")
                Report("[ Raid Error ] Time Limit Reached")
            end

            LastRaidAlert = 0
        else
            SetTask("MainTask", "Auto Raid - " .. v629.Name .. " / 5")
            local v636, v637, v638 = GetMonAsSortedRange()
            local v639 = 0
            local v640

            for v641, v642 in v636, v637, v638 do
                local v643 = 1

                while not (v643 < 0) do
                    if v643 < 4 then
                        if v643 < 2 then
                            if v639 == 0 then
                                v643 = 3
                                continue
                            end

                            v643 = 6
                            continue
                        end

                        if v643 < 3 then
                            v639 = 1
                            v643 = -1
                            continue
                        end

                        v640 = os.time()

                        if v642 and v642:FindFirstChild("HumanoidRootPart") and 0 < v642.Humanoid.Health and (CaculateDistance(v642.HumanoidRootPart.Position) < 1000 and os.time() - v640 < 60) and task.wait(0.05) then
                            v643 = 4
                            continue
                        end

                        v643 = -1
                        continue
                    end

                    if v643 < 5 then
                        string.find(v642.Name, "Master")
                        CombatController.Attack(v642.Name)
                        v643 = 5
                        continue
                    end

                    if v643 < 6 then
                        if v642 and v642:FindFirstChild("HumanoidRootPart") and 0 < v642.Humanoid.Health and (CaculateDistance(v642.HumanoidRootPart.Position) < 1000 and os.time() - v640 < 60) and task.wait(0.05) then
                            v643 = 4
                            continue
                        end

                        v643 = 2
                        continue
                    end

                    v640 = os.time()
                    v643 = 5
                end
            end

            if v639 == 0 then
                TweenController.Create(v629.Position + Vector3.new(0, 100, 0))
            end
        end
    end)
    FunctionsHandler.CollectDrops:RegisterMethod("Refresh", function()
        if not ScriptStorage.Tools["God's Chalice"] and not ScriptStorage.Tools["Sweet Chalice"] and not ScriptStorage.Tools["Special Microchip"] and (not ScriptStorage.Tools["Hallow Essence"] and not ScriptStorage.Tools["Fire Essence"]) then
            local v644 = {}

            for v645, v646 in ScriptStorage.Backpack, nil, nil do
                v644[FruitIdToName(v645)] = v645
            end

            for v647, v648 in workspace:GetChildren() do
                if string.find(v648.Name, "Fruit") and not v363:FindFirstChild(v648.Name) and v648:FindFirstChild("Handle") and (not v644[tostring(v648)] and not ScriptStorage.Backpack[FruitNameToId(tostring(v648))]) then
                    FunctionsHandler.CollectDrops:Set("CurrentProgressLevel", v648)
                    return v648
                end
            end
        end
    end)
    FunctionsHandler.CollectDrops:RegisterMethod("Start", function()
        local v649 = FunctionsHandler.CollectDrops:Get("CurrentProgressLevel")
        FunctionsHandler.CollectDrops:Set("CurrentProgressLevel", nil)

        if v649 then
            SetTask("MainTask", "Auto Collect Drop Items - " .. tostring(v649))
            TweenController.Create(v649:GetModelCFrame())
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod("Refresh", function()
        print(1)

        if not (os.time() - v5 < 20) then
            print(2)

            if not SpecialItems then
                SpecialItems = {}
                local v650 = {}
                IceAdmiralPassed = true

                if not ScriptStorage.Backpack.Rengoku then
                    table.insert(SpecialItems, "Hidden Key")
                    IceAdmiralPassed = false
                end

                print(3)

                if SeaIndex == 2 and Services.Workspace.Map.IceCastle.Hall.LibraryDoor.FindFirstChild(Services.Workspace.Map.IceCastle.Hall.LibraryDoor, "PhoeyuDoor") then
                    table.insert(SpecialItems, "Library Key")
                    IceAdmiralPassed = false
                end

                print(4)

                if IceAdmiralPassed then
                    table.insert(v650, "Awakened Ice Admiral")
                end

                print(5)
                local v651 = not ScriptStorage.Melees["Sharkman Karate"] and Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
                print(6)
                SharkmanPassed = typeof(v651) == "string"
                local v652
                local v653
                local v654

                if typeof(v651) == "string" then
                    v652 = table.insert
                    v653 = SpecialItems
                    v654 = "Water Key"
                else
                    TidePassed = true
                    v652 = table.insert
                    v653 = v650
                    v654 = "Tide Keeper"
                end

                v652(v653, v654)
                print(7)

                if ScriptStorage.Backpack.Yama then
                    print("Elite")
                    table.insert(v650, "Deandre")
                    table.insert(v650, "Urban")
                    table.insert(v650, "Diablo")
                end

                print(8)

                local function v655()
                    local v656 = {}
                    local v657

                    for v658, v659 in BossesOrder, nil, nil do
                        local v660 = 0

                        for v661, v662 in v657, nil, nil do
                            if not (v660 == 0 and v662 ~= v659) then
                                v660 = 1
                            end
                        end

                        if v660 == 0 then
                            v657 = table.insert
                            v657(v656, v659)
                        end
                    end

                    local v663 = # v656

                    for v664 = 1, v663 - 1, 1 do
                        for v665 = 1, v663 - v664, 1 do
                            local v666 = key and tostring(v656[v665][key]):lower() or tostring(v656[v665]):lower()

                            if (key and tostring(v656[v665 + 1][key]):lower() or tostring(v656[v665 + 1]):lower()) < v666 then
                                local v667 = v665 + 1
                                local v668 = v656[v665 + 1]
                                local v669 = v656[v665]
                                v656[v665] = v668
                                v656[v667] = v669
                            end
                        end
                    end

                    return v656
                end

                print(9)
                BossesOrder = v655()
                print(10)

                if FunctionsHandler.Trevor:Get("IsCompleted") and not Storage:Get("SwanDefeated") then
                    print("Added Don Swan to boss orser list")
                    BossesOrderLevel["Don Swan"] = 1100
                    table.insert(BossesOrder, "Don Swan")
                    print(ScriptStorage.PlayerData.Level, ScriptStorage.Enemies["Don Swan"])

                    if SeaIndex == 2 and (1500 < ScriptStorage.PlayerData.Level and not ScriptStorage.Enemies["Don Swan"]) then
                        print("hop")
                        alert("Don Swan", "Hopping for don swan")
                        Hop()
                    end
                end
            end

            print(11)

            for v670, v671 in SpecialItems, nil, nil do
                if ScriptStorage.Tools[v671] then
                    FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", v671)
                    return v671
                end
            end

            print(12)

            if SeaIndex == 3 then
                local v672 = ScriptStorage.Melees["Death Step"]

                if not (not v672 or not (400 <= v672)) then
                    local v673 = ScriptStorage.Melees["Sharkman Karate"]

                    if not (not v673 or not (400 <= v673)) then
                        local v674 = ScriptStorage.Melees.Superhuman

                        if not (not v674 or not (400 <= v674) or (not (3000000 <= ScriptStorage.PlayerData.Beli) or (not (5000 <= ScriptStorage.PlayerData.Fragments) or not not ScriptStorage.Melees["Electric Claw"]))) then
                            FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Previous Hero")
                            return "Previous Hero"
                        end
                    end
                end
            end

            print(13)

            if ScriptStorage.Tools["Red Key"] then
                FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Red Key")
                return "Red Key"
            end

            print(14)

            if ScriptStorage.Tools["Hallow Essence"] then
                FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Soul Reaper Spawner")
                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fire Essence")
                return "Soul Reaper Spawner"
            end

            print(15)

            if ScriptStorage.Tools["Fire Essence"] then
                FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Uzoth")
                return "Uzoth"
            end

            print(16)
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod("Start", function()
        local v675 = FunctionsHandler.UtillyItemsActivitation:Get("CurrentProgressLevel")
        FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", nil)
        local v676
        local v677
        local v678

        if v675 == "Hidden Key" then
            local v679 = Remotes.CommF_
            v676 = v679
            v677 = v679.InvokeServer
            v678 = "OpenRengoku"
        elseif v675 == "Water Key" then
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Water Key")
            Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            local v680 = Remotes.CommF_
            v676 = v680
            v677 = v680.InvokeServer
            v678 = "BuySharkmanKarate"
        else
            local v681
            local v682

            if v675 == "Library Key" then
                Remotes.CommF_:InvokeServer("OpenLibrary")
                v681 = Services.Workspace.Map.IceCastle.Hall.LibraryDoor:FindFirstChild("PhoeyuDoor")
            elseif v675 == "Red Key" then
                alert("Red key", "Sumbitting red key to the scienctist.")
                Remotes.CommF_:InvokeServer("CakeScientist", "Check")
                v681 = ScriptStorage.Tools["Red Key"]
            else
                local v683

                if v675 == "Previous Hero" then
                    Remotes.CommF_:InvokeServer("BuyElectricClaw", "Start")
                    task.wait(3)

                    repeat
                        task.wait()
                        TweenController.Create(CFrame.new(-12548, 332.378 + math.random(-2, 2), -7617))
                        local v684 = CaculateDistance(CFrame.new(-12548, 332.378, -7617))
                    until v684 < 30

                    Remotes.CommF_:InvokeServer("BuyElectricClaw")
                    local v685 = LocalPlayer
                    v683 = v685
                    v682 = v685.Kick
                elseif v675 == "Uzoth" then
                    print("Use Fire Essence")
                    Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
                    Remotes.CommF_:InvokeServer("BuyDragonTalon")
                    IsFireEssenceGave = true
                    v682 = Report
                    v683 = "Fire Essence Used"
                elseif v675 == "Soul Reaper Spawner" then
                    print("Use Hallow Essence")

                    if CaculateDistance(workspace.Map["Haunted Castle"].Summoner.Detection.CFrame) < 100 then
                        SpecialItems = nil
                    end

                    v682 = TweenController.Create
                    v683 = workspace.Map["Haunted Castle"].Summoner.Detection.CFrame
                else
                    return 
                end

                v682(v683)
                return 
            end

            v681:Destroy()
            return 
        end

        v677(v676, v678)
    end)
    FunctionsHandler.Trevor:RegisterMethod("GetFruit", function()
        for v686, v687 in ScriptStorage.Backpack, nil, nil do
            if string.find(FruitIdToName(v687.Name), " Fruit") and v687.Value and 1000000 <= v687.Value and v687.Value <= 2500000 then
                return v687
            end
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod("Refresh", function()
        if not (ScriptStorage.PlayerData.Level < 1300) and SeaIndex == 2 then
            local v688 = FunctionsHandler.Trevor.Methods.GetFruit:Call()

            if v688 then
                FunctionsHandler.Trevor:Set("Fruit", v688)
            end

            TrevorDebounce = os.time()

            if not FunctionsHandler.Trevor:Get("IsCompleted") then
                print("Update IsCompleted")
                FunctionsHandler.Trevor:Set("IsCompleted", Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0)
                print("Update IsCompleted", FunctionsHandler.Trevor:Get("IsCompleted"), Remotes.CommF_:InvokeServer("TalkTrevor", "1"), Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0)
            end

            return not FunctionsHandler.Trevor:Get("IsCompleted") and v688
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod("Start", function()
        local v689 = FunctionsHandler.Trevor:Get("Fruit")
        FunctionsHandler.Trevor:Set("Fruit", nil)
        alert("[ cac ]", "Pulling fruit for trevor...")
        table.insert(ScriptStorage.IgnoreStoreFruits, v689.Name)
        Remotes.CommF_:InvokeServer("LoadFruit", v689.Name)
        task.wait()
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(FruitIdToName(v689.Name))
        Remotes.CommF_:InvokeServer("TalkTrevor", "1")
        Remotes.CommF_:InvokeServer("TalkTrevor", "2")
        Remotes.CommF_:InvokeServer("TalkTrevor", "3")
        task.wait(1)
        FunctionsHandler.Trevor:Set("IsCompleted", true)
    end)
    print(4)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod("Refresh", function()
        if not (ScriptStorage.PlayerData.Level < 1500) and SeaIndex == 2 then
            if FunctionsHandler.ThirdSeaPuzzle:Get("State") == nil then
                ZQuestProgress = Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
                print("ZQuestProgress", ZQuestProgress)
                FunctionsHandler.ThirdSeaPuzzle:Set("State", ZQuestProgress == 0)
            end

            return FunctionsHandler.ThirdSeaPuzzle:Get("State")
        end
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod("Start", function()
        local v690 = FunctionsHandler.ThirdSeaPuzzle:Get("State")
        FunctionsHandler.ThirdSeaPuzzle:Set("CurrentProgressLevel", nil)
        alert("1093", "start")

        if v690 then
            alert("1095", "case test")

            repeat
                task.wait(1)
                alert("1096", "fire")
                Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                print("StartResponse", Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin"))
                local v691 = CaculateDistance(Vector3.new(0, 0, 0))
            until 20000 < v691

            task.spawn(function()
                alert("1102", "rejoin")
                task.wait(30)
                LocalPlayer:Kick()
            end)
            local v692 = alert
            local v693 = "attack"

            while true do
                v692(v693)

                if task.wait() then
                    v692 = CombatController.Attack
                    v693 = "rip_indra"
                    continue
                end

                break
            end
        end
    end)
    FunctionsHandler.Yama:RegisterMethod("Refresh", function()
        if SeaIndex == 3 and not (ScriptStorage.PlayerData.Level < MaxLevel) and not ScriptStorage.Backpack.Yama then
            if not FunctionsHandler.Yama:Get("EliteCount") then
                FunctionsHandler.Yama:Set("EliteCount", Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
            end

            if 30 <= FunctionsHandler.Yama:Get("EliteCount") then
                return true
            end
        end
    end)
    FunctionsHandler.Yama:RegisterMethod("Start", function()
        while true do
            task.wait()
            TweenController.Create(ScriptStorage.Map.Waterfall:GetModelCFrame())

            if not workspace.Map:FindFirstChild("Waterfall") then
                continue
            end

            if workspace.Map.Waterfall:FindFirstChild("SealedKatana") then
                break
            end
        end

        fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Refresh", function()
        local v694 = FunctionsHandler.PirateRaid:Get("Senque")
        return v694 and os.time() - v694 < 500
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Start", function()
        local v695 = GetMonAsSortedRange()
        local v696 = Vector3.new(-5543.5327148438, 313.80062866211, -2964.2585449219)

        if v695[1] then
            local v697 = v695[1]:FindFirstChild("Humanoid")
            local v698 = v695[1]:FindFirstChild("HumanoidRootPart")

            if v698 and v697 and 0 < v697.Health and CaculateDistance(v698.CFrame, v696) < 500 then
                CombatController.Attack(v695[1].Name)
            else
                TweenController.Create(v696)
            end
        else
            TweenController.Create(v696)
        end
    end)

    function CheckFullMoon(v699)
        if Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
            return v699 and true or (Lighting.ClockTime > 18 or Lighting.ClockTime < 5)
        end
    end

    FunctionsHandler.SoulGuitar:RegisterMethod("Refresh", function()
        if not (not Config.Items.SoulGuitar or not not (ScriptStorage.PlayerData.Level < MaxLevel) or not not (ScriptStorage.PlayerData.Fragments < 5000) or (not not ScriptStorage.Backpack["Skull Guitar"] or not ScriptStorage.Backpack["Dark Fragment"])) then
            local v700 = (ScriptStorage.Backpack.Ectoplasm or {Count = 0}).Count
            local v701 = (ScriptStorage.Backpack.Bones or {Count = 0}).Count

            if v700 < 250 then
                return 2
            end

            if SeaIndex == 3 then
                SoulGuitarProcess = Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")

                if not SoulGuitarProcess then
                    Remotes.CommF_:InvokeServer("gravestoneEvent", 2)

                    if not CheckFullMoon() then
                        SetTask("MainTask", "Hopping for full moon ( soul guitar )")
                        Hop("Moon")
                    end

                    return 8
                end

                if not SoulGuitarProcess.Swamp then
                    return 3
                end

                if not SoulGuitarProcess.Gravestones then
                    return 4
                end

                if not SoulGuitarProcess.Ghost then
                    return 5
                end

                if not SoulGuitarProcess.Trophies then
                    return 6
                end

                if not SoulGuitarProcess.Pipes then
                    return 7
                end

                if not (not (500 <= v701) or not not ScriptStorage.Backpack["Skull Guitar"]) then
                    return 9
                end
            end
        end
    end)
    FunctionsHandler.SoulGuitar:RegisterMethod("Start", function(v702)
        FunctionsHandler.SoulGuitar:Set("CurrentProgressLevel", nil)

        if v702 == 8 then
            while true do
                if 5 < CaculateDistance(CFrame.new(-8654, 140, 6167)) then
                    task.wait()
                    TweenController.Create(CFrame.new(-8654, 140, 6167))
                    continue
                end

                break
            end

            SoulGuitarProcess = Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
        elseif v702 == 2 then
            if SeaIndex == 2 then
                SetTask("MainTask", "Farming ectoplasms for soul guitar")
                CombatController.Attack({"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"})
            else
                SetTask("MainTask", "Teleport to second sea to farm ectoplasm")
                return Remotes.CommF_:InvokeServer("TravelDressrosa")
            end
        elseif v702 == 3 then
            TTL9 = TTL9 or 0

            if os.time() ~= LastestTime1 then
                TTL9 = TTL9 + 1
                LastestTime1 = os.time()
            end

            if 60 < TTL9 then
                return Hop()
            end

            local v703 = {}

            for v704, v705 in Services.Workspace.Enemies:GetChildren() do
                if v705.name == "Living Zombie" then
                    table.insert(v703, v705)
                end
            end

            if # v703 < 6 then
                SetTask("MainTask", "Soul Guitar task 1 / 5: waiting until entity spawn")
                TweenController.Create(ScriptStorage.MobRegions["Living Zombie"][1] + Vector3.new(0, 30, 0))
            else
                local v706 = os.time()

                for v707, v708 in v703, nil, nil do
                    while true do
                        if task.wait() and 7000 < v708.Humanoid.Health then
                            SetTask("MainTask", "Soul Guitar task 1 / 5: Hit mob " .. v707 .. " / 6")
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee")

                            if 60 < os.time() - v706 then
                                Hop()
                            end

                            TweenController.Create(v708.HumanoidRootPart.CFrame + Vector3.new(0, 50, 0))
                            v362:Attack()
                            continue
                        end

                        break
                    end
                end

                SetTask("MainTask", "Soul Guitar task 1 / 5: Attack")

                while workspace.Enemies:FindFirstChild("Living Zombie") do
                    if task.wait() then
                        if 60 < os.time() - v706 then
                            Hop()
                        end

                        CombatController.Attack("Living Zombie")
                        continue
                    end

                    break
                end
            end
        elseif v702 == 4 then
            local v709 = workspace.Map["Haunted Castle"]

            while true do
                if 10 < CaculateDistance(CFrame.new(-8800, 178, 6033)) then
                    task.wait()
                    SetTask("MainTask", "Soul Guitar task 2 / 5: completing placards")
                    TweenController.Create(CFrame.new(-8800, 178, 6033))
                    continue
                end

                break
            end

            for v710, v711 in {Placard1 = "Right", Placard2 = "Right", Placard3 = "Left", Placard4 = "Right", Placard5 = "Left", Placard6 = "Left", Placard7 = "Left"}, nil, nil do
                fireclickdetector(v709[v710][v711].ClickDetector)
            end
        elseif v702 == 5 then
            Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
        elseif v702 == 6 then
            if 30 < CaculateDistance(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) then
                TweenController.Create(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
            else
                local v712 = workspace.Map["Haunted Castle"].Tablet

                for v713, v714 in pairs(BlankTablets) do
                    local v715 = v712[v714]

                    while true do
                        if v715.Line.Rotation.Z == 0 then
                            break
                        end

                        task.wait()
                        fireclickdetector(v715.ClickDetector)
                    end
                end

                for v716, v717 in pairs(Trophy) do
                    local v718 = tostring(workspace.Map["Haunted Castle"].Trophies.Quest[v717].Handle.CFrame):split(", ")[4]
                    local v719 = "180"

                    if v718 == "1" or v718 == "-1" then
                        v719 = "90"
                    end

                    if not string.find(tostring(v712[v716].Line.Rotation.Z), v719) then
                        repeat
                            task.wait()
                            fireclickdetector(v712[v716].ClickDetector)
                            local v720 = string.find(tostring(v712[v716].Line.Rotation.Z), v719)
                        until v720
                    end
                end
            end
        else
            if v702 == 7 then
                for v721, v722 in pairs(Pipes) do
                    pcall(function()
                        local v723 = workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[v721]

                        while true do
                            if v723.BrickColor.Name ~= v722 then
                                task.wait()
                                fireclickdetector(v723.ClickDetector)
                                continue
                            end

                            break
                        end
                    end)
                end

                Remotes.CommF_:InvokeServer("soulGuitarBuy")
            elseif v702 == 9 then
                Remotes.CommF_:InvokeServer("soulGuitarBuy")
            end
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod("Refresh", function()
        if not (not not ScriptStorage.Backpack.Tushita or not not (ScriptStorage.PlayerData.Level < 2000) or not (SeaIndex == 3)) then
            TushitaProgress = TushitaProgress or Remotes.CommF_:InvokeServer("TushitaProgress")

            if not TushitaProgress.OpenedDoor then
                if ScriptStorage.Enemies["rip_indra True Form"] then
                    TushitaProgress = nil
                    return 1
                end
            else
                if ScriptStorage.Enemies.Longma then
                    TushitaProgress = nil
                    return 2
                end
            end
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod("Start", function(v724)
        if v724 == 1 then
            alert("Auto Tushita", "Placing torches...")
            TweenController.Create(CFrame.new(5714, math.random(19, 21), 256))

            if ScriptStorage.Tools["Holy Torch"] then
                for v725 = 1, 5, 1 do
                    Remotes.CommF_:InvokeServer("TushitaProgress", "Torch", v725)
                end

                return true
            end
        elseif v724 == 2 then
            alert("Auto Tushita", "Defeating Longma")
            CombatController.Attack("Longma")
        end
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Refresh", function()
        if Config.Items.CursedDualKatana then
            local v726 = ScriptStorage.Backpack

            if not (ScriptStorage.PlayerData.Level < MaxLevel) and not v726["Cursed Dual Katana"] and v726.Tushita and (not (v726.Tushita.Mastery < 350) and v726.Yama) and not (not not (v726.Yama.Mastery < 350) or not (SeaIndex == 3)) then
                local v727 = CdkProgess or Remotes.CommF_:InvokeServer("CDKQuest", "Progress")

                if not (not v727 or not not not v727 or v727 == "uwu") then
                    if workspace.Map.Turtle.Cursed:FindFirstChild("Breakable") then
                        alert("Cursed Dual Katana", "Open Door")
                        return {"break"}
                    end

                    local v728 = {Good = "Tushita", Evil = "Yama"}

                    if v727.Good == 4 and v727.Evil == 4 then
                        print("burn 2")
                        local v729 = table.create(1)
                        v729[1] = "burn 2"
                        return v729
                    end

                    if v727.Good == 3 or v727.Evil == 3 then
                        print("burn 1")
                        local v730 = table.create(1)
                        v730[1] = "burn"
                        return v730
                    end

                    if v727.Opened then
                        for v731, v732 in v727, nil, nil do
                            if not (v731 == "Opened" or v731 == "Finished" or not not not (v732 < 3)) then
                                print(v731, v732)
                                ScriptStorage.CdkCache = {v731, v732 + 1}

                                if not ScriptStorage.Tools[v728[v731]] then
                                    Remotes.CommF_:InvokeServer("LoadItem", v728[v731])
                                end

                                alert("Cursed Dual Katana", "Start " .. tostring(v728[v731]) .. " " .. tostring(v731))
                                Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", v731)
                                SetTask("MainTask", "Cursed Dual Katana - " .. tostring(v728[v731]) .. " " .. tostring(v731))
                                return false
                            end
                        end
                    end

                    local v733 = ScriptStorage.CdkCache

                    if v733 then
                        local v734 = v733[1]
                        local v735 = v733[2]

                        if v734 == "Evil" and v735 == 3 then
                            if not ScriptStorage.Enemies["Soul Reaper"] then
                                ForceToRollBone = true
                            else
                                return v733
                            end
                        elseif v734 == "Good" then
                            if v735 == 2 then
                                SetTask("SubTask", "CDK Quest / Waiting until pirate raid started")
                                FunctionsHandler.PirateRaid.Methods.Start:Call()
                            elseif v735 == 3 and not ScriptStorage.Enemies["Cake Queen"] then
                                Hop()
                                SetTask("SubTask", "CDK Quest / Waiting until Cake Queen boss spawned")
                            else
                                return v733
                            end
                        else
                            return v733
                        end
                    end
                end
            end
        end
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("GetHazeMon", function()
        local v736 = {}

        for v737, v738 in LocalPlayer.QuestHaze:GetChildren() do
            if 0 < v738.Value then
                table.insert(v736, v738)
            end
        end

        table.sort(v736, function(v739, v740)
            return CaculateDistance(v739:GetAttribute("Position")) < CaculateDistance(v740:GetAttribute("Position"))
        end)
        return tostring(v736[1])
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("DoDimension", function(v741)
        local v742 = string.gsub(v741, " ", "")
        local v743 = os.time()

        while true do
            task.wait()
            TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)

            if 60 < os.time() - v743 then
                break
            end

            if os.time() - TorchEnabledTime < 10 then
                repeat
                    task.wait()
                    local v744 = workspace.Map:WaitForChild(v742, 10)

                    if v744 then
                        for v745, v746 in v744:GetChildren() do
                            if v746 and string.find(v746.Name, "Torch") and v746:FindFirstChild("ProximityPrompt") and v746.ProximityPrompt.Enabled then
                                LocalPlayer.Character.HumanoidRootPart.CFrame = v746.CFrame
                                v746.ProximityPrompt.HoldDuration = 0
                                task.wait(1)
                                local v747 = game:GetService("VirtualInputManager")
                                v747:SendKeyEvent(true, "E", 0, game)
                                v747:SendKeyEvent(false, "E", 0, game)
                                fireproximityprompt(workspace.Map:WaitForChild(v742, 10):FindFirstChild(tostring(v746)).ProximityPrompt)
                            end

                            for v748, v749 in workspace.Enemies:GetChildren() do
                                local v750 = v749:FindFirstChild("HumanoidRootPart")
                                local v751 = v749:FindFirstChild("Humanoid")

                                if v750 and v751 and CaculateDistance(v750.CFrame) < 1000 then
                                    CombatController.Attack(v749.Name)
                                end
                            end
                        end

                        ExitDoor = v744:FindFirstChild("Exit")
                        print("exit door", ExitDoor)

                        if ExitDoor then
                            PortalBrick = tostring(ExitDoor.BrickColor)
                            print("Brick color", ExitDoor, ExitDoor.BrickColor, PortalBrick)
                        end
                    else
                        print("no island idk wt-")
                    end

                    print("loop damn", PortalBrick)
                    local v752 = PortalBrick
                until v752 == "Olivine" or PortalBrick == "Cloudy grey"

                print("leave")

                while true do
                    if 15 < os.time() - DoneCdkTick then
                        TweenController.Create(ExitDoor.CFrame + Vector3.new(0, math.random(1, 5), 0))
                        task.wait()
                        continue
                    end

                    break
                end

                Hop()
                break
            end
        end
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Start", function(v753)
        local v754
        local v755
        local v756

        if v753[1] == "break" then
            TweenController.Create(workspace.Map.Turtle.Cursed.Breakable.CFrame)
            Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
            Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
            local v757 = workspace.Map.Turtle.Cursed.Breakable
            v754 = v757
            v755 = v757.Destroy
        else
            if v753[1] == "burn 2" then
                if workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt.Enabled then
                    fireproximityprompt(workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt)
                    task.wait(1)
                    pcall(function()
                        LocalPlayer.Character.Humanoid.Health = 0
                    end)
                    task.wait(10)
                else
                    CDKAttempts = (CDKAttempts or 0) + 1
                    TweenController.Create(CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125))
                    task.wait(5)
                    pcall(function()
                        LocalPlayer.Character.Humanoid.Health = 0
                    end)
                    task.wait(5)

                    if 5 < CDKAttempts then
                        Hop()
                    end

                    CdkProgess = v756
                end

                return 
            end

            if v753[1] == "burn" then
                for v758 = 1, 3, 1 do
                    workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. v758)

                    if workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. v758).ProximityPrompt.Enabled then
                        repeat
                            task.wait()
                            TweenController.Create(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. v758).CFrame)
                            local v759 = CaculateDistance(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. v758).CFrame)
                        until v759 < 5

                        fireproximityprompt(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. v758).ProximityPrompt)
                        task.wait(3)
                        pcall(function()
                            LocalPlayer.Character.Humanoid.Health = 0
                        end)
                    end

                    CdkProgess = v756
                end

                return 
            end

            if v753[1] == "Evil" then
                if v753[2] == 1 then
                    local v760 = ScriptStorage.Enemies["Forest Pirate"]
                    TweenController.Create(v760 and v760.HumanoidRootPart.CFrame or ScriptStorage.MobRegions["Forest Pirate"][0])
                    CdkProgess = v756
                    return 
                end

                if v753[2] == 2 then
                    CombatController.Attack(FunctionsHandler.CursedDualKatana.Methods.GetHazeMon:Call())
                    CdkProgess = v756
                    return 
                end

                if v753[2] == 3 then
                    Report("found cdk yama 3")

                    while true do
                        if not (os.time() - TorchEnabledTime < 100) and ScriptStorage.Enemies["Soul Reaper"] then
                            print("tweening to soul reaper ")
                            task.wait()

                            if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
                                pcall(function()
                                    LocalPlayer.Character.Humanoid.Health = 0
                                end)
                            end

                            TweenController.Create(ScriptStorage.Enemies["Soul Reaper"]:GetModelCFrame())
                            continue
                        end

                        break
                    end

                    if not ScriptStorage.Enemies["Soul Reaper"] then
                        return 
                    end

                    v755 = FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback
                    v754 = "Hell Dimension"
                else
                    return 
                end
            else
                if v753[2] == 1 then
                    local v761, v762, v763 = game.ReplicatedStorage.NPCs:GetChildren()
                    local v769 = coroutine.wrap(function(v764, v765, v766)
                        coroutine.yield()

                        for v767, v768 in v764, v765, v766 do
                            coroutine.yield(true, v767, v768)
                        end
                    end)
                    v769(v761, v762, v763)
                    local v770 = 1
                    local v771
                    local v772
                    local v773
                    local v774
                    local v775
                    local v776

                    while not (v770 < 0) do
                        if v770 < 6 then
                            if v770 < 3 then
                                if v770 < 2 then
                                    local v777
                                    v777, v771, v772 = v769()

                                    if v777 then
                                        v770 = 3
                                        continue
                                    end

                                    v770 = -2
                                    continue
                                end

                                v775 = v774
                                v770 = 8
                                continue
                            end

                            if v770 < 4 then
                                v763 = v772
                                v770 = 4
                                continue
                            end

                            if v770 < 5 then
                                if v763.Name == "Luxury Boat Dealer" then
                                    v770 = 5
                                    continue
                                end

                                v770 = 1
                                continue
                            end

                            task.wait()

                            if os.time() - DoneCdkTick < 15 then
                                v770 = -1
                                continue
                            end

                            v770 = 6
                            continue
                        elseif v770 < 9 then
                            if v770 < 7 then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v763:GetModelCFrame()
                                RealNPC = v756
                                local v778
                                local v779
                                v778, v779, v775 = workspace.NPCs:GetChildren()
                                v776 = coroutine.wrap(function(v780, v781, v782)
                                    coroutine.yield()

                                    for v783, v784 in v780, v781, v782 do
                                        coroutine.yield(true, v783, v784)
                                    end
                                end)
                                v776(v778, v779, v775)
                                v770 = 7
                                continue
                            end

                            if v770 < 8 then
                                local v785
                                v785, v773, v774 = v776()

                                if v785 then
                                    v770 = 2
                                    continue
                                end

                                v770 = 9
                                continue
                            end

                            if CaculateDistance(v775:GetModelCFrame(), v763:GetModelCFrame()) < 20 then
                                v770 = 11
                                continue
                            end

                            v770 = 7
                            continue
                        elseif v770 < 10 then
                            v775 = v763

                            if CaculateDistance(v763:GetModelCFrame()) < 5 and RealNPC then
                                v770 = 10
                                continue
                            end

                            v770 = 5
                            continue
                        else
                            if v770 < 11 then
                                v775 = "CDKQuest"
                                Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", RealNPC)
                                v770 = 1
                                continue
                            end

                            RealNPC = v775
                            v770 = 9
                            continue
                        end
                    end

                    if v770 ~= -1 then
                        CdkProgess = v756
                    end

                    return 
                end

                if v753[2] == 3 then
                    while true do
                        task.wait()
                        print("attacking cake queen")
                        CombatController.Attack("Cake Queen")

                        if not (os.time() - TorchEnabledTime < 10) then
                            if not ScriptStorage.Enemies["Cake Queen"] then
                                break
                            end

                            continue
                        end

                        break
                    end

                    TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
                    Report("Cake Queen")
                    v755 = FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback
                    v754 = "Heavenly Dimension"
                else
                    return 
                end
            end
        end

        v755(v754)
        CdkProgess = v756
    end)
    local v786 = {Listeners = {}}
    TorchEnabledTime = 0
    DoneCdkTick = 0

    getgenv().NotificationCallBack = function(v787)
        for v788, v789 in v786.Listeners, nil, nil do
            if string.find(string.lower(v787), string.lower(v788)) then
                v789(v787)
            end
        end
    end

    v786.RegisterNotifyListener = function(v790, v791, v792)
        v786.Listeners[v791] = v792
    end

    v786:RegisterNotifyListener("go!", function()
        LastRaidAlert = os.time()
    end)
    v786:RegisterNotifyListener("oadi", function()
        LastRaidAlert2 = os.time()
    end)
    v786:RegisterNotifyListener("been spotted approaching", function()
        FunctionsHandler.PirateRaid:Set("Senque", os.time())
    end)
    v786:RegisterNotifyListener("job", function()
        FunctionsHandler.PirateRaid:Set("Senque", 0)
    end)
    v786:RegisterNotifyListener("level", function()
        AddPoint()
    end)
    v786:RegisterNotifyListener("torch", function()
        TorchEnabledTime = os.time()
    end)
    v786:RegisterNotifyListener("scroll reacts", function()
        DoneCdkTick = os.time()
    end)
    v786:RegisterNotifyListener("elite", function()
        FunctionsHandler.Yama:Set("EliteCount", Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
        alert("[3TN] ", "Elite defeated: " .. tostring(FunctionsHandler.Yama:Get("EliteCount") or "n/a"))
    end)
    v786:RegisterNotifyListener("the raid with", function()
        if not (ScriptStorage.PlayerData.Level < MaxLevel) then
            Remotes.CommF_:InvokeServer("Awakener", "Awaken")
        end
    end)
    v786:RegisterNotifyListener("quest completed", function()
        v302:RefreshQuest()
        task.wait()

        if not v302:GetCurrentClaimQuest() then
            v302:MarkAsCompleted()
        end
    end)
    local v793
    ;(function()
        v793 = hookfunction(require(game.ReplicatedStorage.Notification).new, function(v794, v795)
            local v796 = tostring(tostring(v794 or "") .. tostring(v795 or "")) or ""
            getgenv().NotificationCallBack(v796)
            return v793(v794, v795)
        end)
    end)()

    function IfTableHaveIndex(v797)
        for v798, v799 in v797, nil, nil do
            return true
        end
    end

    print(1)

    function GetServers()
        if LastServersDataPulled and os.time() - LastServersDataPulled < 60 then
            return CachedServers
        end

        for v800 = 1, 100, 1 do
            local v801 = game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer(v800)

            if IfTableHaveIndex(v801) then
                LastServersDataPulled = os.time()
                CachedServers = v801
                return v801
            end
        end
    end

    spawn(function()
        repeat
            GetServers()
            local v802 = task.wait(180)
        until not v802
    end)

    function Hop(v803, v804)
        local v805 = {}

        for v806, v807 in GetServers(), nil, nil do
            table.insert(v805, {JobId = v806, Players = v807.Count, LastUpdate = v807.__LastUpdate, Region = v807.Region})
        end

        print(# v805, "servers received")

        for v808 = 1, # v805, 1 do
            while task.wait() do
                ServerData = v805[math.random(1, # v805)]

                if ServerData and not (not not v803 and not (ServerData.Players < v803)) and not (not not v804 and ServerData.Regoin ~= v804) then
                    print("Found Server:", ServerData.JobId, "Player Count:", ServerData.Players, "Region:", ServerData.Region)
                    break
                end
            end

            print("Teleporting to", ServerData.JobId, "...")
            game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer("teleport", ServerData.JobId)
        end
    end

    function LowHop()
        local v809 = {}
        local v810 = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true")
        local v811 = game:GetService("HttpService"):JSONDecode(v810)

        if v811 and v811.data then
            for v812, v813 in next, v811.data, nil do
                if type(v813) == "table" and tonumber(v813.playing) and tonumber(v813.maxPlayers) and not (not (v813.playing < v813.maxPlayers) or not (v813.id ~= JobId)) then
                    table.insert(v809, 1, v813.id)
                end
            end
        end

        if 0 < # v809 then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, v809[math.random(1, # v809)], game.Players.LocalPlayer)
            return 
        end

        return alert("Serverhop", "Couldn't find a server.")
    end

    Storage = {WRITE_DELAY = 0.5, Data = {}}
    Services = {}
    local v814 = Services
    local v815 = {}

    v815.__index = function(v816, v817)
        return game:GetService(v817)
    end

    setmetatable(v814, v815)
    LocalPlayer = game.Players.LocalPlayer
    local v818 = ".storage_u_" .. tostring(LocalPlayer)

    function Decode(v819)
        return Services.HttpService:JSONDecode(v819)
    end

    function Encode(v820)
        return Services.HttpService:JSONEncode(v820)
    end

    print(5)

    Storage.Set = function(v821, v822, v823)
        v821.Data[v822] = v823
    end

    Storage.Get = function(v824, v825)
        return v824.Data[v825]
    end

    Storage.Save = function(v826)
        writefile(v818, Encode(v826.Data))
    end

    if not isfile(v818) then
        writefile(v818, "{}")
        task.wait(1)
    end

    Storage.Data = {}
    pcall(function()
        Storage.Data = Decode(readfile(v818) or "{}")
    end)
    CreateTraceback("Initalize", "Initalizing script...")
    local v827 = {}
    SetTask("MainTask", "n/a")
    SetTask("SubTask", "n/a")
    ParsingTimes = 0

    function RefreshTasksData()
        if not _G.Stop then
            for v828, v829 in TasksOrder, nil, nil do
                local v830 = FunctionsHandler[v829]

                if not v830.Initalized then
                    if not v827[v829] then
                        print("[ Debug ] Task", Name, "is not registered yet")
                        v827[v829] = true
                    end
                else
                    local v831 = v830.Methods.Refresh
                    local v832 = v830.Methods.Start

                    if v831 then
                        local v833 = v831:Call(ParsingTimes < 100)
                        ParsingTimes = ParsingTimes + 1

                        if v833 and 100 < ParsingTimes then
                            CurrentTask = CurrentTask ~= v829
                            CurrentTask = v829
                            ScriptStorage.Interface.SetText("DebugLine", v829)
                            v832:Call(v833)
                            break
                        end
                    end
                end
            end
        end
    end

    SetText("MainTextLabel", "Refreshing Player Items...")
    print("[Debug] 1. AddPoint")
    pcall(AddPoint)
    print("[Debug] 2. RefreshQuest")
    v302:RefreshQuest()
    print("[Debug] 3. RefreshInventory")
    RefreshInventory()
    print("[Debug] 4. CommE")
    Remotes.CommE.OnClientEvent:Connect(function(...)
        if string.find(({...})[1], "Item") then
            RefreshInventory()
        end
    end)
    print("[Debug] 5. RefreshRace")
    pcall(RefreshRace)
    print("[Debug] 6. Idled")
    v363.LocalPlayer.Idled:Connect(function()
        Services.VirtualUser:CaptureController()
        Services.VirtualUser:ClickButton2(Vector2.new())
    end)
    print("[Debug] 7. Loaded!")
    SetText("MainTextLabel", "Loaded In " .. tick() - (StartTick or tick()) .. "ms!")
    QueueList = {}

    function NearbyHopHandler()

    end

    task.spawn(function()
        while task.wait() do
            if not _G.Stop then
                if SeaIndex ~= 1 then
                    Remotes.CommF_:InvokeServer("Cousin", "Buy")
                end

                if LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Sit then
                    LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                game:GetService("ReplicatedStorage").Assets.GUI.DamageCounter.Enabled = false
                LocalPlayer.PlayerGui.Notifications.Enabled = false
                pcall(RefreshPlayerData)
                local v834 = os.time() - v5

                if ScriptStorage.Interface then
                    SetText("LiveTime", "Total Elapsed Time: " .. DispTime(v834, true) .. " Elapsed Time: " .. DispTime(v834, true))
                end

                RefreshDebounce = os.time()
                continue
            end
        end
    end)
    AddPoint()
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
    task.spawn(function()
        task.wait(Config.Configuration.AutoHopDelay)

        if not Config.Configuration.AutoHop then
            Hop("Autohop")
        end
    end)

    while task.wait() do
        if Config.Configuration.HopWhenIdle and LastIdling and 300 < os.time() - LastIdling then
            SetTask("MainTask", "Rejoinjng due idle in 10 min!")
            local v835 = task.wait
            local v836 = 1

            while true do
                v835(v836)

                if task.wait() then
                    local v837 = game:GetService("TeleportService")
                    v836 = v837
                    v835 = v837.TeleportReconnect
                    continue
                end

                break
            end
        end

        if not (not not AnimationDelay and not not not (60 < os.time() - AnimationDelay)) then
            AnimationDelay = os.time()
            LocalPlayer.Character:WaitForChild("Humanoid"):LoadAnimation(v99):Play()
        end

        FunctionsHandler.MeleesController.Methods.Start:Call()
        local v838, v839 = xpcall(RefreshTasksData, debug.traceback)

        if not v838 then
            Report(v839)
            continue
        end
    end
end

mmb = v26
local v840, v841 = xpcall(v26, debug.traceback)

if not v840 then
    v21(v841)
end
