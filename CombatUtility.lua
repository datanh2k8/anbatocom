-- CombatUtility.lua - Aimbot (Mouse), Hitbox Expander, Player ESP
repeat task.wait(0.2) until game:IsLoaded()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

pcall(function()
    local old = CoreGui:FindFirstChild("CombatUtilityUI")
    if old then old:Destroy() end
end)

local State = {
    Aimbot = false,
    AimPart = "Head",
    TeamCheck = true,
    FovRadius = 160,
    Smoothness = 0.25,
    ShowFov = true,
    Hitbox = false,
    HitboxSize = 12,
    Esp = false,
}

-- Optional FOV Circle (Drawing API)
local FovCircle = nil
pcall(function()
    if Drawing and Drawing.new then
        FovCircle = Drawing.new("Circle")
        FovCircle.Thickness = 1.5
        FovCircle.NumSides = 64
        FovCircle.Radius = State.FovRadius
        FovCircle.Filled = false
        FovCircle.Color = Color3.fromRGB(240, 185, 11)
        FovCircle.Visible = false
    end
end)

-- ==========================================
-- MINI UI (Dark + Gold)
-- ==========================================
local Gui = Instance.new("ScreenGui")
Gui.Name = "CombatUtilityUI"
Gui.ResetOnSpawn = false
Gui.Parent = CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 230, 0, 265)
Frame.Position = UDim2.new(0, 20, 0.5, -132)
Frame.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = Gui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", Frame)
stroke.Color = Color3.fromRGB(240, 185, 11)
stroke.Thickness = 1.5

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, -16, 0, 28)
Title.Position = UDim2.new(0, 10, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "Combat Utility (RightCtrl)"
Title.TextColor3 = Color3.fromRGB(240, 185, 11)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left

local List = Instance.new("Frame", Frame)
List.Size = UDim2.new(1, -16, 1, -38)
List.Position = UDim2.new(0, 8, 0, 34)
List.BackgroundTransparency = 1
local layout = Instance.new("UIListLayout", List)
layout.Padding = UDim.new(0, 6)

local RefreshButtons = {}
local function AddToggle(label, key, onChange)
    local btn = Instance.new("TextButton", List)
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(24, 26, 34)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local function refresh()
        btn.Text = string.format("  [%s] %s", State[key] and "ON" or "OFF", label)
        btn.TextColor3 = State[key] and Color3.fromRGB(240, 185, 11) or Color3.fromRGB(210, 210, 210)
    end
    RefreshButtons[key] = refresh
    refresh()

    btn.MouseButton1Click:Connect(function()
        State[key] = not State[key]
        refresh()
        if onChange then onChange(State[key]) end
    end)
end

AddToggle("Aimbot (LeftShift)", "Aimbot")
AddToggle("Team Check", "TeamCheck")
AddToggle("Show FOV Circle", "ShowFov")
AddToggle("Hitbox Expander (12)", "Hitbox", function(on)
    if not on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = p.Character.HumanoidRootPart
                hrp.Size = Vector3.new(2, 2, 1)
                hrp.Transparency = 1
                hrp.CanCollide = true
            end
        end
    end
end)
AddToggle("ESP Player", "Esp", function(on)
    if not on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character then
                local hl = p.Character:FindFirstChild("CU_Highlight")
                if hl then hl:Destroy() end
                local head = p.Character:FindFirstChild("Head")
                local bb = head and head:FindFirstChild("CU_ESP")
                if bb then bb:Destroy() end
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        Frame.Visible = not Frame.Visible
    elseif input.KeyCode == Enum.KeyCode.LeftShift then
        State.Aimbot = not State.Aimbot
        if RefreshButtons.Aimbot then RefreshButtons.Aimbot() end
    end
end)

-- ==========================================
-- CORE LOOPS
-- ==========================================
local function IsEnemy(player)
    if player == LocalPlayer then return false end
    if State.TeamCheck and LocalPlayer.Team and player.Team == LocalPlayer.Team then
        return false
    end
    return true
end

local function GetClosestToMouse()
    local mousePos = UserInputService:GetMouseLocation()
    local bestPart, bestDist = nil, State.FovRadius
    for _, p in ipairs(Players:GetPlayers()) do
        if IsEnemy(p) and p.Character then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            local part = p.Character:FindFirstChild(State.AimPart) or p.Character:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and part then
                local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    if dist < bestDist then
                        bestDist = dist
                        bestPart = part
                    end
                end
            end
        end
    end
    return bestPart
end

-- Aimbot + FOV RenderStepped
RunService.RenderStepped:Connect(function()
    if FovCircle then
        FovCircle.Position = UserInputService:GetMouseLocation()
        FovCircle.Radius = State.FovRadius
        FovCircle.Visible = State.Aimbot and State.ShowFov
    end

    if State.Aimbot then
        local target = GetClosestToMouse()
        if target then
            local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
            if onScreen and mousemoverel then
                local mousePos = UserInputService:GetMouseLocation()
                local dx = (screenPos.X - mousePos.X) * State.Smoothness
                local dy = (screenPos.Y - mousePos.Y) * State.Smoothness
                mousemoverel(dx, dy)
            end
        end
    end
end)

-- Hitbox Expander + ESP Loop
task.spawn(function()
    while task.wait(0.25) do
        pcall(function()
            local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _, p in ipairs(Players:GetPlayers()) do
                if IsEnemy(p) and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local head = p.Character:FindFirstChild("Head")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")

                    if State.Hitbox and hrp and hum and hum.Health > 0 then
                        hrp.Size = Vector3.new(State.HitboxSize, State.HitboxSize, State.HitboxSize)
                        hrp.Transparency = 0.7
                        hrp.BrickColor = BrickColor.new("Bright yellow")
                        hrp.Material = Enum.Material.Neon
                        hrp.CanCollide = false
                    end

                    if State.Esp and head and hum and hum.Health > 0 then
                        if not p.Character:FindFirstChild("CU_Highlight") then
                            local hl = Instance.new("Highlight")
                            hl.Name = "CU_Highlight"
                            hl.FillColor = Color3.fromRGB(240, 185, 11)
                            hl.FillTransparency = 0.65
                            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            hl.Parent = p.Character
                        end
                        local bb = head:FindFirstChild("CU_ESP")
                        if not bb then
                            bb = Instance.new("BillboardGui")
                            bb.Name = "CU_ESP"
                            bb.Size = UDim2.new(0, 140, 0, 32)
                            bb.StudsOffset = Vector3.new(0, 2.5, 0)
                            bb.AlwaysOnTop = true
                            bb.Parent = head
                            local lbl = Instance.new("TextLabel", bb)
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundTransparency = 1
                            lbl.Font = Enum.Font.GothamBold
                            lbl.TextSize = 12
                            lbl.TextColor3 = Color3.fromRGB(240, 185, 11)
                            lbl.TextStrokeTransparency = 0.3
                        end
                        local lbl = bb:FindFirstChildOfClass("TextLabel")
                        if lbl then
                            local dist = myRoot and math.floor((myRoot.Position - head.Position).Magnitude) or 0
                            lbl.Text = string.format("%s [%dm]", p.Name, dist)
                        end
                    end
                end
            end
        end)
    end
end)
