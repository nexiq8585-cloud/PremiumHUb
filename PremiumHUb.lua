local Player = game.Players.LocalPlayer
local Gui = Instance.new("ScreenGui", game:GetService("CoreGui"))
Gui.Name = "PremiumHub"

-- Главное окно
local MainFrame = Instance.new("Frame", Gui)
MainFrame.Size = UDim2.new(0, 380, 0, 480)
MainFrame.Position = UDim2.new(0.3,0,0.25,0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = true

-- Скругление и обводка
local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0,12)
local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(120,0,200)

-- Заголовок
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1,0,0,50)
Title.BackgroundColor3 = Color3.fromRGB(60,0,120)
Title.Text = "Premium Hub"
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Title).CornerRadius = UDim.new(0,12)

-- Универсальная функция для кнопок
local function MakeButton(text,pos,size,parent)
    local btn = Instance.new("TextButton", parent)
    btn.Size = size
    btn.Position = pos
    btn.Text = text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextScaled = true
    btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    btn.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Thickness = 1.5
    stroke.Color = Color3.fromRGB(150,0,255)
    return btn
end

-- Поле Speed
local SpeedBox = Instance.new("TextBox", MainFrame)
SpeedBox.Size = UDim2.new(0,140,0,40)
SpeedBox.Position = UDim2.new(0,20,0,70)
SpeedBox.Text = "16"
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.TextScaled = true
SpeedBox.BackgroundColor3 = Color3.fromRGB(70,70,70)
SpeedBox.TextColor3 = Color3.new(1,1,1)
SpeedBox.ClearTextOnFocus = false
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0,8)

local SpeedBtn = MakeButton("Set Speed",UDim2.new(0,180,0,70),UDim2.new(0,140,0,40),MainFrame)
SpeedBtn.MouseButton1Click:Connect(function()
    local s = tonumber(SpeedBox.Text) or 16
    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        Player.Character.Humanoid.WalkSpeed = s
    end
end)

-- Кнопка телепорта
local TapBtn = MakeButton("Press E to TP",UDim2.new(0,25,0,120),UDim2.new(0,300,0,40),MainFrame)
TapBtn.MouseButton1Click:Connect(function()
    local hum = Player.Character:WaitForChild("HumanoidRootPart")
    local mouse = Player:GetMouse()
    mouse.KeyDown:Connect(function(key)
        if key == "e" and mouse.Target then
            hum.CFrame = CFrame.new(mouse.Hit.x, mouse.Hit.y+5, mouse.Hit.z)
        end
    end)
end)

-- Список игроков
local PlayerList = Instance.new("ScrollingFrame", MainFrame)
PlayerList.Size = UDim2.new(0,300,0,150)
PlayerList.Position = UDim2.new(0,25,0,180)
PlayerList.BackgroundColor3 = Color3.fromRGB(45,45,45)
PlayerList.CanvasSize = UDim2.new(0,0,0,0)
Instance.new("UICorner", PlayerList).CornerRadius = UDim.new(0,8)

local function RefreshPlayers()
    PlayerList:ClearAllChildren()
    local y = 0
    for _,plr in pairs(game.Players:GetPlayers()) do
        if plr ~= Player then
            local btn = MakeButton(plr.Name,UDim2.new(0,10,0,y),UDim2.new(0,280,0,30),PlayerList)
            y = y + 35
            btn.MouseButton1Click:Connect(function()
                local hum = Player.Character:WaitForChild("HumanoidRootPart")
                if plr.Character and plr.Character:FindFirstChild("Head") then
                    hum.CFrame = plr.Character.Head.CFrame + Vector3.new(0,0,5)
                end
            end)
        end
    end
    PlayerList.CanvasSize = UDim2.new(0,0,0,y)
end
RefreshPlayers()
game.Players.PlayerAdded:Connect(RefreshPlayers)
game.Players.PlayerRemoving:Connect(RefreshPlayers)

-- Кнопка преследовать
local FollowBtn = MakeButton("Follow Selected Player",UDim2.new(0,25,0,340),UDim2.new(0,300,0,40),MainFrame)
local following = nil
FollowBtn.MouseButton1Click:Connect(function()
    if following then
        following = nil
        FollowBtn.Text = "Follow Selected Player"
    else
        local plr = game.Players:GetPlayers()[2]
        if plr and plr.Character then
            following = plr
            FollowBtn.Text = "Stop Following"
            spawn(function()
                while following == plr do
                    task.wait(0.1)
                    if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("HumanoidRootPart") then
                        Player.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0,0,-3)
                    end
                end
            end)
        end
    end
end)

-- Поле JumpPower
local JumpBox = Instance.new("TextBox", MainFrame)
JumpBox.Size = UDim2.new(0,140,0,40)
JumpBox.Position = UDim2.new(0,20,0,390)
JumpBox.Text = "50"
JumpBox.Font = Enum.Font.Gotham
JumpBox.TextScaled = true
JumpBox.BackgroundColor3 = Color3.fromRGB(70,70,70)
JumpBox.TextColor3 = Color3.new(1,1,1)
JumpBox.ClearTextOnFocus = false
Instance.new("UICorner", JumpBox).CornerRadius = UDim.new(0,8)

-- Кнопка бесконечного прыжка
local JumpBtn = MakeButton("Enable Infinite Jump",UDim2.new(0,180,0,390),UDim2.new(0,140,0,40),MainFrame)
local infJumpEnabled = false
JumpBtn.MouseButton1Click:Connect(function()
    infJumpEnabled = not infJumpEnabled
    JumpBtn.Text = infJumpEnabled and "Disable Infinite Jump" or "Enable Infinite Jump"
end)

-- Логика бесконечного прыжка
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input,gp)
    if not gp and input.KeyCode == Enum.KeyCode.Space and infJumpEnabled then
        local hum = Player.Character and Player.Character:FindFirstChild("Humanoid")
        if hum then
            local jp = tonumber(JumpBox.Text) or 50
            hum.UseJumpPower = true
            hum.JumpPower = jp
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Открытие/закрытие меню на LeftAlt
UIS.InputBegan:Connect(function(input,gp)
    if not gp and input.KeyCode == Enum.KeyCode.LeftAlt then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Перетаскивание меню
local dragging, dragInput, dragStart, startPos
MainFrame.Active = true
MainFrame.Draggable = false
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
-- Перетаскивание меню
local dragging, dragInput, dragStart, startPos
MainFrame.Active = true
MainFrame.Draggable = false

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)
-- Поле AIM Speed (чувствительность наведения)
local AimBox = Instance.new("TextBox", MainFrame)
AimBox.Size = UDim2.new(0,140,0,40)
AimBox.Position = UDim2.new(0,20,0,440)
AimBox.Text = "0.2" -- скорость наведения (чем меньше, тем плавнее)
AimBox.Font = Enum.Font.Gotham
AimBox.TextScaled = true
AimBox.BackgroundColor3 = Color3.fromRGB(70,70,70)
AimBox.TextColor3 = Color3.new(1,1,1)
AimBox.ClearTextOnFocus = false
Instance.new("UICorner", AimBox).CornerRadius = UDim.new(0,8)

-- Кнопка AIM
local AimBtn = MakeButton("Enable AIM",UDim2.new(0,180,0,440),UDim2.new(0,140,0,40),MainFrame)
local aimEnabled = false
local aimTarget = nil

AimBtn.MouseButton1Click:Connect(function()
    aimEnabled = not aimEnabled
    AimBtn.Text = aimEnabled and "Disable AIM" or "Enable AIM"
end)

-- Логика AIM
game:GetService("RunService").RenderStepped:Connect(function()
    if aimEnabled then
        local mouse = Player:GetMouse()
        local cam = workspace.CurrentCamera
        local speed = tonumber(AimBox.Text) or 0.2

        -- выбираем ближайшего игрока к прицелу
        local closest, dist = nil, math.huge
        for _,plr in pairs(game.Players:GetPlayers()) do
            if plr ~= Player and plr.Character and plr.Character:FindFirstChild("Head") then
                local headPos = cam:WorldToViewportPoint(plr.Character.Head.Position)
                local mPos = Vector2.new(mouse.X, mouse.Y)
                local hPos = Vector2.new(headPos.X, headPos.Y)
                local d = (mPos - hPos).Magnitude
                if d < dist then
                    dist = d
                    closest = plr
                end
            end
        end

        if closest and closest.Character and closest.Character:FindFirstChild("Head") then
            local headPos = cam:WorldToViewportPoint(closest.Character.Head.Position)
            local targetPos = Vector2.new(headPos.X, headPos.Y)
            local currentPos = Vector2.new(mouse.X, mouse.Y)

            -- плавное наведение
            local newPos = currentPos:Lerp(targetPos, speed)
            mouse.Icon = "rbxassetid://0" -- можно поставить кастомный прицел
            -- перемещаем камеру
            cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, closest.Character.Head.Position), speed)
        end
    end
end)
