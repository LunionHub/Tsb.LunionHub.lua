--[[
    Lunion Hub - Чистый визуал
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

-- Конфигурация для функций
local config = {
    killStealEnabled = false,
    ultFarmEnabled = false,
    ultUserEnabled = false,
    targetPlayer = nil,
    dummy = nil
}

-- Настройки для Ult Farm
local ULT_FARM_SETTINGS = {
    clicksPerCycle = 3,
    maxCycles = 4,
    skill1Key = "1",
    skill2Key = "2",
    teleportDistance = 3 -- расстояние за спиной
}

-- Создаем GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LunionHub"
ScreenGui.Parent = game.CoreGui

-- Главный фрейм
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 260) -- Увеличил высоту
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Lunion Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = MainFrame

-- Линия
local Line = Instance.new("Frame")
Line.Size = UDim2.new(1, -24, 0, 1)
Line.Position = UDim2.new(0, 12, 0, 50)
Line.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
Line.BorderSizePixel = 0
Line.Parent = MainFrame

-- Текст благодарности
local ThanksText = Instance.new("TextLabel")
ThanksText.Size = UDim2.new(1, -24, 0, 20)
ThanksText.Position = UDim2.new(0, 12, 0, 54)
ThanksText.BackgroundTransparency = 1
ThanksText.Text = "Спасибо за использование Lunion Hub!"
ThanksText.TextColor3 = Color3.fromRGB(180, 180, 200)
ThanksText.TextSize = 11
ThanksText.Font = Enum.Font.GothamMedium
ThanksText.TextXAlignment = Enum.TextXAlignment.Left
ThanksText.Parent = MainFrame

-- Фрейм для вкладок
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(1, -24, 0, 28)
TabFrame.Position = UDim2.new(0, 12, 0, 78)
TabFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TabFrame.BorderSizePixel = 0
TabFrame.Parent = MainFrame

-- Вкладка Main
local MainTab = Instance.new("TextButton")
MainTab.Size = UDim2.new(0.5, -2, 0, 28)
MainTab.Position = UDim2.new(0, 0, 0, 0)
MainTab.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
MainTab.BorderSizePixel = 0
MainTab.Text = "Main"
MainTab.TextColor3 = Color3.fromRGB(255, 255, 255)
MainTab.TextSize = 13
MainTab.Font = Enum.Font.GothamBold
MainTab.Parent = TabFrame

local MainTabCorner = Instance.new("UICorner")
MainTabCorner.CornerRadius = UDim.new(0, 5)
MainTabCorner.Parent = MainTab

-- Вкладка Visual
local VisualTab = Instance.new("TextButton")
VisualTab.Size = UDim2.new(0.5, -2, 0, 28)
VisualTab.Position = UDim2.new(0.5, 2, 0, 0)
VisualTab.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
VisualTab.BorderSizePixel = 0
VisualTab.Text = "Visual"
VisualTab.TextColor3 = Color3.fromRGB(180, 180, 200)
VisualTab.TextSize = 13
VisualTab.Font = Enum.Font.GothamBold
VisualTab.Parent = TabFrame

local VisualTabCorner = Instance.new("UICorner")
VisualTabCorner.CornerRadius = UDim.new(0, 5)
VisualTabCorner.Parent = VisualTab

-- Ширма левая
local LeftCurtain = Instance.new("Frame")
LeftCurtain.Size = UDim2.new(0, 0, 1, -160)
LeftCurtain.Position = UDim2.new(0, 12, 0, 160)
LeftCurtain.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
LeftCurtain.BorderSizePixel = 0
LeftCurtain.ZIndex = 10
LeftCurtain.Parent = MainFrame

-- Ширма правая
local RightCurtain = Instance.new("Frame")
RightCurtain.Size = UDim2.new(0, 0, 1, -160)
RightCurtain.Position = UDim2.new(1, 12, 0, 160)
RightCurtain.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
RightCurtain.BorderSizePixel = 0
RightCurtain.ZIndex = 10
RightCurtain.Parent = MainFrame

-- Контент Main
local MainContent = Instance.new("Frame")
MainContent.Size = UDim2.new(1, -24, 0, 120)
MainContent.Position = UDim2.new(0, 12, 0, 110)
MainContent.BackgroundTransparency = 1
MainContent.Parent = MainFrame

-- Кнопка Kill Steal
local KillStealButton = Instance.new("TextButton")
KillStealButton.Size = UDim2.new(1, 0, 0, 30)
KillStealButton.Position = UDim2.new(0, 0, 0, 10)
KillStealButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
KillStealButton.BorderSizePixel = 0
KillStealButton.Text = "Kill Steal (Выкл)"
KillStealButton.TextColor3 = Color3.fromRGB(255, 100, 100)
KillStealButton.TextSize = 13
KillStealButton.Font = Enum.Font.GothamBold
KillStealButton.Parent = MainContent

local KSCorner = Instance.new("UICorner")
KSCorner.CornerRadius = UDim.new(0, 5)
KSCorner.Parent = KillStealButton

-- Кнопка Ult Farm
local UltFarmButton = Instance.new("TextButton")
UltFarmButton.Size = UDim2.new(1, 0, 0, 30)
UltFarmButton.Position = UDim2.new(0, 0, 0, 50)
UltFarmButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
UltFarmButton.BorderSizePixel = 0
UltFarmButton.Text = "Ult Farm (Выкл)"
UltFarmButton.TextColor3 = Color3.fromRGB(100, 255, 100)
UltFarmButton.TextSize = 13
UltFarmButton.Font = Enum.Font.GothamBold
UltFarmButton.Parent = MainContent

local UFCorner = Instance.new("UICorner")
UFCorner.CornerRadius = UDim.new(0, 5)
UFCorner.Parent = UltFarmButton

-- Контент Visual
local VisualContent = Instance.new("Frame")
VisualContent.Size = UDim2.new(1, -24, 0, 120)
VisualContent.Position = UDim2.new(0, 12, 0, 110)
VisualContent.BackgroundTransparency = 1
VisualContent.Visible = false
VisualContent.Parent = MainFrame

-- Кнопка Ult User
local UltUserButton = Instance.new("TextButton")
UltUserButton.Size = UDim2.new(1, 0, 0, 30)
UltUserButton.Position = UDim2.new(0, 0, 0, 10)
UltUserButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
UltUserButton.BorderSizePixel = 0
UltUserButton.Text = "Ult User (Выкл)"
UltUserButton.TextColor3 = Color3.fromRGB(100, 200, 255)
UltUserButton.TextSize = 13
UltUserButton.Font = Enum.Font.GothamBold
UltUserButton.Parent = VisualContent

local UUCorner = Instance.new("UICorner")
UUCorner.CornerRadius = UDim.new(0, 5)
UUCorner.Parent = UltUserButton

-- Информационный текст
local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, 0, 0, 60)
InfoText.Position = UDim2.new(0, 0, 0, 50)
InfoText.BackgroundTransparency = 1
InfoText.Text = "Ult User: Подсвечивает\nигрока, активировавшего ульту"
InfoText.TextColor3 = Color3.fromRGB(150, 150, 180)
InfoText.TextSize = 11
InfoText.Font = Enum.Font.GothamMedium
InfoText.TextXAlignment = Enum.TextXAlignment.Center
InfoText.TextYAlignment = Enum.TextYAlignment.Center
InfoText.Parent = VisualContent

-- Анимация ширмы
local isAnimating = false

local function switchTab(tabName)
    if isAnimating then return end
    isAnimating = true
    
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    
    local leftClose = TweenService:Create(LeftCurtain, tweenInfo, {Size = UDim2.new(0.5, 0, 1, -160)})
    local rightClose = TweenService:Create(RightCurtain, tweenInfo, {Size = UDim2.new(0.5, 0, 1, -160), Position = UDim2.new(0.5, 12, 0, 160)})
    
    leftClose:Play()
    rightClose:Play()
    leftClose.Completed:Wait()
    
    if tabName == "Main" then
        MainContent.Visible = true
        VisualContent.Visible = false
        MainTab.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
        MainTab.TextColor3 = Color3.fromRGB(255, 255, 255)
        VisualTab.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        VisualTab.TextColor3 = Color3.fromRGB(180, 180, 200)
    else
        MainContent.Visible = false
        VisualContent.Visible = true
        VisualTab.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
        VisualTab.TextColor3 = Color3.fromRGB(255, 255, 255)
        MainTab.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        MainTab.TextColor3 = Color3.fromRGB(180, 180, 200)
    end
    
    task.wait(0.05)
    
    local leftOpen = TweenService:Create(LeftCurtain, tweenInfo, {Size = UDim2.new(0, 0, 1, -160)})
    local rightOpen = TweenService:Create(RightCurtain, tweenInfo, {Size = UDim2.new(0, 0, 1, -160), Position = UDim2.new(1, 12, 0, 160)})
    
    leftOpen:Play()
    rightOpen:Play()
    rightOpen.Completed:Wait()
    
    isAnimating = false
end

MainTab.MouseButton1Click:Connect(function()
    if MainContent.Visible then return end
    switchTab("Main")
end)

VisualTab.MouseButton1Click:Connect(function()
    if VisualContent.Visible then return end
    switchTab("Visual")
end)

-- Перетаскивание за заголовок
local dragging, dragStart, startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ========== ФУНКЦИИ ==========

-- Функция для поиска цели с низким здоровьем
local function findLowHealthTarget()
    local lowestHealth = math.huge
    local target = nil
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("Humanoid") then
            local humanoid = player.Character.Humanoid
            if humanoid.Health > 0 and humanoid.Health < 100 then -- Задаем порог
                if humanoid.Health < lowestHealth then
                    lowestHealth = humanoid.Health
                    target = player
                end
            end
        end
    end
    
    return target
end

-- Функция для телепортации к цели
local function teleportToTarget(target)
    if not target or not target.Character then return end
    
    local targetPos = target.Character.HumanoidRootPart.Position
    local char = Player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(targetPos + Vector3.new(0, 0, 2))
    end
end

-- Функция для нажатия клавиши
local function pressKey(key)
    VirtualInputManager:SendKeyEvent(true, key, false, nil)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, key, false, nil)
end

-- Функция для клика мышью
local function clickMouse()
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, nil, 0)
    task.wait(0.05)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, nil, 0)
end

-- Kill Steal функция
local killStealConnection
local function startKillSteal()
    if killStealConnection then return end
    
    config.killStealEnabled = true
    KillStealButton.Text = "Kill Steal (Вкл)"
    KillStealButton.TextColor3 = Color3.fromRGB(100, 255, 100)
    KillStealButton.BackgroundColor3 = Color3.fromRGB(60, 40, 40)
    
    killStealConnection = RunService.Heartbeat:Connect(function()
        if not config.killStealEnabled then return end
        if config.ultFarmEnabled then return end -- Отключаем если включен Ult Farm
        
        local target = findLowHealthTarget()
        if target then
            teleportToTarget(target)
            task.wait(0.1)
            pressKey("2") -- Прожимаем 2 скилл
        end
    end)
end

local function stopKillSteal()
    config.killStealEnabled = false
    if killStealConnection then
        killStealConnection:Disconnect()
        killStealConnection = nil
    end
    KillStealButton.Text = "Kill Steal (Выкл)"
    KillStealButton.TextColor3 = Color3.fromRGB(255, 100, 100)
    KillStealButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
end

-- Ult Farm функция
local ultFarmConnection
local ultFarmRunning = false

local function performUltFarmCycle()
    if not config.ultFarmEnabled or ultFarmRunning then return end
    ultFarmRunning = true
    
    local dummy = config.dummy
    if not dummy or not dummy.Character then
        -- Ищем дамми в игре (обычно это NPC)
        for _, obj in pairs(game.Workspace:GetChildren()) do
            if obj.Name:lower():find("dummy") or obj.Name:lower():find("target") then
                config.dummy = obj
                dummy = obj
                break
            end
        end
        if not dummy then
            print("Дамми не найден!")
            ultFarmRunning = false
            return
        end
    end
    
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    -- Телепортируемся за спину дамми
    if dummy.Character and dummy.Character:FindFirstChild("HumanoidRootPart") then
        local dummyPos = dummy.Character.HumanoidRootPart.Position
        local lookVector = dummy.Character.HumanoidRootPart.CFrame.LookVector
        local behindPos = dummyPos - lookVector * ULT_FARM_SETTINGS.teleportDistance
        char.HumanoidRootPart.CFrame = CFrame.new(behindPos, dummyPos)
        task.wait(0.2)
    end
    
    -- Выполняем циклы
    for cycle = 1, ULT_FARM_SETTINGS.maxCycles do
        if not config.ultFarmEnabled then break end
        
        -- 3 клика
        for i = 1, ULT_FARM_SETTINGS.clicksPerCycle do
            if not config.ultFarmEnabled then break end
            clickMouse()
            task.wait(0.1)
        end
        
        if not config.ultFarmEnabled then break end
        
        -- Используем 1 скилл
        pressKey("1")
        task.wait(0.3)
        
        if not config.ultFarmEnabled then break end
        
        -- Еще 3 клика
        for i = 1, ULT_FARM_SETTINGS.clicksPerCycle do
            if not config.ultFarmEnabled then break end
            clickMouse()
            task.wait(0.1)
        end
        
        if not config.ultFarmEnabled then break end
        
        -- Используем 2 скилл
        pressKey("2")
        task.wait(0.3)
    end
    
    ultFarmRunning = false
end

local function startUltFarm()
    if ultFarmConnection then return end
    
    config.ultFarmEnabled = true
    UltFarmButton.Text = "Ult Farm (Вкл)"
    UltFarmButton.TextColor3 = Color3.fromRGB(255, 255, 100)
    UltFarmButton.BackgroundColor3 = Color3.fromRGB(40, 60, 40)
    
    -- Отключаем Kill Steal если включен
    if config.killStealEnabled then
        stopKillSteal()
    end
    
    -- Запускаем цикл
    ultFarmConnection = RunService.Heartbeat:Connect(function()
        if not config.ultFarmEnabled then return end
        if not ultFarmRunning then
            task.spawn(performUltFarmCycle)
        end
    end)
end

local function stopUltFarm()
    config.ultFarmEnabled = false
    if ultFarmConnection then
        ultFarmConnection:Disconnect()
        ultFarmConnection = nil
    end
    ultFarmRunning = false
    UltFarmButton.Text = "Ult Farm (Выкл)"
    UltFarmButton.TextColor3 = Color3.fromRGB(100, 255, 100)
    UltFarmButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
end

-- Ult User функция (подсветка игрока, активировавшего ульту)
local ultUserConnection
local highlightedPlayer = nil
local highlightParts = {}

local function createHighlight(player)
    -- Удаляем старую подсветку
    for _, part in pairs(highlightParts) do
        if part.Parent then
            part:Destroy()
        end
    end
    highlightParts = {}
    
    if not player or not player.Character then return end
    
    -- Создаем подсветку для всех частей тела
    for _, part in pairs(player.Character:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            local highlight = Instance.new("Highlight")
            highlight.Adornee = part
            highlight.FillColor = Color3.fromRGB(255, 200, 0)
            highlight.FillTransparency = 0.5
            highlight.OutlineColor = Color3.fromRGB(255, 150, 0)
            highlight.OutlineTransparency = 0.3
            highlight.Parent = part
            table.insert(highlightParts, highlight)
        end
    end
    
    -- Добавляем специальный эффект на голову
    if player.Character:FindFirstChild("Head") then
        local head = player.Character.Head
        local billboard = Instance.new("BillboardGui")
        billboard.Size = UDim2.new(0, 60, 0, 30)
        billboard.Adornee = head
        billboard.AlwaysOnTop = true
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = "⚡ULT⚡"
        label.TextColor3 = Color3.fromRGB(255, 200, 0)
        label.TextSize = 14
        label.Font = Enum.Font.GothamBold
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.TextStrokeTransparency = 0.5
        label.Parent = billboard
        
        billboard.Parent = head
        table.insert(highlightParts, billboard)
    end
end

local function startUltUser()
    if ultUserConnection then return end
    
    config.ultUserEnabled = true
    UltUserButton.Text = "Ult User (Вкл)"
    UltUserButton.TextColor3 = Color3.fromRGB(255, 255, 100)
    UltUserButton.BackgroundColor3 = Color3.fromRGB(40, 60, 60)
    
    -- Следим за использованием ульты (пример - отслеживаем использование скилла 4 или специальное событие)
    -- В реальном скрипте нужно адаптировать под конкретную игру
    ultUserConnection = RunService.Heartbeat:Connect(function()
        if not config.ultUserEnabled then return end
        
        -- Ищем игрока, который активировал ульту
        -- Пример: ищем игрока, у которого есть эффект или анимация ульты
        -- Здесь нужно адаптировать под конкретную игру
        
        -- Демонстрационный пример: подсвечиваем игрока с наибольшим количеством убийств
        -- Или просто подсвечиваем рандомного игрока для демонстрации
        local players = Players:GetPlayers()
        if #players > 1 then
            for _, player in pairs(players) do
                if player ~= Player and player.Character and player.Character:FindFirstChild("Humanoid") then
                    -- Проверяем, есть ли у игрока эффект ульты
                    -- Например, проверяем наличие определенного объекта в персонаже
                    -- Это зависит от игры
                    
                    -- Для демонстрации просто подсвечиваем первого попавшегося игрока
                    if highlightedPlayer ~= player then
                        highlightedPlayer = player
                        createHighlight(player)
                    end
                    break
                end
            end
        end
    end)
end

local function stopUltUser()
    config.ultUserEnabled = false
    if ultUserConnection then
        ultUserConnection:Disconnect()
        ultUserConnection = nil
    end
    
    -- Удаляем подсветку
    for _, part in pairs(highlightParts) do
        if part.Parent then
            part:Destroy()
        end
    end
    highlightParts = {}
    highlightedPlayer = nil
    
    UltUserButton.Text = "Ult User (Выкл)"
    UltUserButton.TextColor3 = Color3.fromRGB(100, 200, 255)
    UltUserButton.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
end

-- ========== ОБРАБОТЧИКИ КНОПОК ==========

KillStealButton.MouseButton1Click:Connect(function()
    if config.killStealEnabled then
        stopKillSteal()
    else
        startKillSteal()
    end
end)

UltFarmButton.MouseButton1Click:Connect(function()
    if config.ultFarmEnabled then
        stopUltFarm()
    else
        startUltFarm()
    end
end)

UltUserButton.MouseButton1Click:Connect(function()
    if config.ultUserEnabled then
        stopUltUser()
    else
        startUltUser()
    end
end)

-- Очистка при выключении
game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
    -- Обновляем ссылки на персонажа
    Character = Player.Character or Player.CharacterAdded:Wait()
    Humanoid = Character:WaitForChild("Humanoid")
end)

-- Если скрипт выгружается, отключаем все функции
game:GetService("RunService").Heartbeat:Connect(function()
    if not ScreenGui.Parent then
        stopKillSteal()
        stopUltFarm()
        stopUltUser()
    end
end)

print("Lunion Hub загружен!")
```
