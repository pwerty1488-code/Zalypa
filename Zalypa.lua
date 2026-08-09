-- =================================================================
-- ★ ZALYPA ULTIMATE HUB V3 [FULL COMPILATION] ★
-- =================================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Захист від повторного запуску
if game.CoreGui:FindFirstChild("ZalypaHubFinal") then
    game.CoreGui.ZalypaHubFinal:Destroy()
end

-- Основний контейнер
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZalypaHubFinal"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- 1. КРУГЛА ПЛАВАЮЧА КНОПКА-КІТ
local MenuButton = Instance.new("ImageButton")
MenuButton.Size = UDim2.new(0, 65, 0, 65)
MenuButton.Position = UDim2.new(0.02, 0, 0.4, 0)
MenuButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MenuButton.BackgroundTransparency = 0.5
MenuButton.Image = "rbxassetid://137682283085579" -- ID нашого круглого кота з картинки
MenuButton.ZIndex = 5
MenuButton.Parent = ScreenGui

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(1, 0) -- Ідеальне коло
ButtonCorner.Parent = MenuButton

-- Драг кнопки (перетягування мишкою)
local dragging, dragInput, dragStart, startPos
MenuButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = MenuButton.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MenuButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- 2. ПИЗДАТЕ ГОЛОВНЕ МЕНЮ
local MainFrame = Instance.new("ImageLabel")
MainFrame.Size = UDim2.new(0, 320, 0, 350)
MainFrame.Position = UDim2.new(0.35, 0, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Image = "rbxassetid://137682283085579" -- Кіт на весь фон меню!
MainFrame.ImageTransparency = 0.65 -- Прозорість фону, щоб кнопки було чітко видно
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

-- Заголовок меню
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "★ ZALYPA HUB RAGE V3 ★"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.TextSize = 15
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

-- Логіка кліку по коту для відкриття
MenuButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- КОЛО FOV ДЛЯ АІМУ (Вбудований GUI круг замість Drawing)
local FovGui = Instance.new("Frame")
FovGui.Size = UDim2.new(0, 200, 0, 200)
FovGui.AnchorPoint = Vector2.new(0.5, 0.5)
FovGui.BackgroundTransparency = 1
FovGui.Visible = false
FovGui.Parent = ScreenGui

local FovStroke = Instance.new("UIStroke")
FovStroke.Color = Color3.fromRGB(255, 0, 0)
FovStroke.Thickness = 1.5
FovStroke.Transparency = 0.5
FovStroke.Parent = FovGui

local FovCorner = Instance.new("UICorner")
FovCorner.CornerRadius = UDim.new(1, 0)
FovCorner.Parent = FovGui

-- Функція створення функціональних кнопок всередині фрейму
local function createButton(text, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 32)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    btn.BackgroundTransparency = 0.1
    btn.Text = text .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 13
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = MainFrame
    
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = btn
    return btn
end

-- Спавн кнопок у списку меню
local EspBtn   = createButton("1. Wallhack (ESP)", 45)
local AimBtn   = createButton("2. Silent Aimbot", 82)
local RageBtn  = createButton("3. Rage RPG / Weapons", 119)
local FlyBtn   = createButton("4. Real Fly (Політ)", 156)
local RGBBtn   = createButton("5. Rainbow Weapon (Glow)", 193)
local ViewBtn  = createButton("6. 3rd Person View (3 Лице)", 230)

-- Слайдер радіусу FOV
local SliderFrame = Instance.new("Frame")
SliderFrame.Size = UDim2.new(0.9, 0, 0, 25)
SliderFrame.Position = UDim2.new(0.05, 0, 0, 275)
SliderFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SliderFrame.Parent = MainFrame
local sc = Instance.new("UICorner") sc.CornerRadius = UDim.new(0, 5) sc.Parent = SliderFrame

local SliderBar = Instance.new("Frame")
SliderBar.Size = UDim2.new(0.4, 0, 1, 0)
SliderBar.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
SliderBar.Parent = SliderFrame
local sbc = Instance.new("UICorner") sbc.CornerRadius = UDim.new(0, 5) sbc.Parent = SliderBar

local SliderText = Instance.new("TextLabel")
SliderText.Size = UDim2.new(1, 0, 1, 0)
SliderText.BackgroundTransparency = 1
SliderText.Text = "Aimbot FOV Radius: 100"
SliderText.TextColor3 = Color3.fromRGB(255, 255, 255)
SliderText.TextSize = 12
SliderText.Font = Enum.Font.SourceSansBold
SliderText.Parent = SliderFrame

-- Логічні стани
local espOn, aimOn, rageOn, flyOn, rgbOn, viewOn = false, false, false, false, false, false
local fovRadius = 100

-- Логіка роботи повзунка слайдера
local function updateSlider(input)
    local scale = math.clamp((input.Position.X - SliderFrame.AbsolutePosition.X) / SliderFrame.AbsoluteSize.X, 0, 1)
    SliderBar.Size = UDim2.new(scale, 0, 1, 0)
    fovRadius = math.floor(scale * 400) + 30
    SliderText.Text = "Aimbot FOV Radius: " .. tostring(fovRadius)
    FovGui.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
end
SliderFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        updateSlider(input)
        local moveCon; moveCon = UserInputService.InputChanged:Connect(function(moveInput)
            if moveInput.UserInputType == Enum.UserInputType.MouseMovement then updateSlider(moveInput) end
        end)
        UserInputService.InputEnded:Connect(function(endInput)
            if endInput.UserInputType == Enum.MouseButton1 or endInput.UserInputType == Enum.UserInputType.MouseButton1 then moveCon:Disconnect() end
        end)
    end
end)

-- 1. ЛОГІКА: ESP WALLHACK
EspBtn.MouseButton1Click:Connect(function()
    espOn = not espOn
    EspBtn.Text = "1. Wallhack (ESP): " .. (espOn and "ON" or "OFF")
    EspBtn.BackgroundColor3 = espOn and Color3.fromRGB(0, 120, 200) or Color3.fromRGB(35, 35, 35)
end)
RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hl = p.Character:FindFirstChild("ZalypaESP")
            if espOn and p.Character:FindFirstChild("HumanoidRootPart") then
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "ZalypaESP"
                    hl.FillColor = (p.Team == LocalPlayer.Team and LocalPlayer.Team ~= nil) and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                    hl.Adornee = p.Character hl.Parent = p.Character
                end
            else if hl then hl:Destroy() end end
        end
    end
end)

-- 2. ЛОГІКА: SILENT AIMBOT + FOV MOUSE TRACKING
AimBtn.MouseButton1Click:Connect(function()
    aimOn = not aimOn
    AimBtn.Text = "2. Silent Aimbot: " .. (aimOn and "ON" or "OFF")
    AimBtn.BackgroundColor3 = aimOn and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(35, 35, 35)
    FovGui.Visible = aimOn
end)
RunService.RenderStepped:Connect(function()
    if aimOn then FovGui.Position = UDim2.new(0, UserInputService:GetMouseLocation().X, 0, UserInputService:GetMouseLocation().Y) end
end)
local function getClosestToMouse()
    local target = nil local minDist = fovRadius
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
            if p.Team ~= LocalPlayer.Team or LocalPlayer.Team == nil then
                local pos, onScreen = Camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                if onScreen then
                    local mouseDist = (Vector2.new(pos.X, pos.Y) - UserInputService:GetMouseLocation()).Magnitude
                    if mouseDist < minDist then minDist = mouseDist target = p.Character.HumanoidRootPart end
                end
            end
        end
    end
    return target
end
local oldNamecall; oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod() local args = {...}
    if aimOn and (method == "Raycast" or method == "FindPartOnRay") then
        local t = getClosestToMouse()
        if t then
            if method == "Raycast" then args = (t.Position - args).Unit * 6000
            elseif method == "FindPartOnRay" then args = Ray.new(Camera.CFrame.Position, (t.Position - Camera.CFrame.Position).Unit * 6000) end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)

-- 3. ЛОГІКА: RAGE RPG MOD (No Reload & Fast Ammo Shoot)
RageBtn.MouseButton1Click:Connect(function()
    rageOn = not rageOn
    RageBtn.Text = "3. Rage RPG / Weapons: " .. (rageOn and "ON" or "OFF")
