--[[
    Blox Fruits — Chest Farm v2.1 [AFK Safe]
    ------------------------------------------------------------
    Что нового в этой версии:
      * Ползунок скорости в интерфейсе (20–600 studs/s, шаг 5).
        Значение читается каждый кадр, поэтому применяется мгновенно,
        в том числе прямо посреди полёта.
      * Полёт переписан с TweenService на пошаговое перемещение HRP:
        плавный разгон и торможение, шаг по dt кадра — персонажа
        больше не откидывает физикой.
      * HRP якорится на время полёта (anchorWhileFlying), сбрасываются
        скорости сборки, Humanoid ставится в PlatformStand.
      * Остальное из v2: gethui()-фолбэк, анти-АФК, engineId-токен,
        кэш сундуков, счётчики, прогресс-бар, RightShift, «×».

    ВАЖНО: координаты островов — те же магические числа, что и в
    исходнике. Если они неверные, персонаж улетит в океан.
]]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- ===== Конфиг =====
local CONFIG = {
    speed = 120,            -- стартовая скорость полёта (регулируется ползунком)
    speedMin = 20,          -- нижняя граница ползунка
    speedMax = 600,         -- верхняя граница ползунка
    speedStep = 5,          -- шаг ползунка
    accel = 260,            -- ускорение/торможение, studs/s^2 (мягкий старт и стоп)
    minSpeed = 8,           -- минимальная скорость на торможении
    arriveEpsilon = 2.5,    -- дистанция, считающаяся прибытием
    anchorWhileFlying = true, -- якорить HRP в полёте, чтобы физика не откидывала
    searchRadius = 1600,    -- радиус поиска сундуков от персонажа
    idleTimeout = 4,        -- сек без новых сундуков -> следующий остров
    chestWait = 0.18,       -- пауза у сундука (игра открывает касанием)
    gridSize = 12,          -- сетка ключей «посещённых» сундуков
    antiAfkInterval = 50,   -- сек между пингами анти-АФК
    chestCacheTtl = 1.2,    -- сек жизни кэша сундуков
    keybind = Enum.KeyCode.RightShift,
    islands = {
        { name = "Port Town",         pos = Vector3.new(-12463, 331, -7552) },
        { name = "Hydra Island",      pos = Vector3.new(-380, 331, 5336) },
        { name = "Great Tree",        pos = Vector3.new(5734, 609, -704) },
        { name = "Floating Turtle",   pos = Vector3.new(2884, 43, -3253) },
        { name = "Castle on the Sea", pos = Vector3.new(-5029, 315, -5356) },
        { name = "Haunted Castle",    pos = Vector3.new(5314, 22, 1047) },
        { name = "Peanut Island",     pos = Vector3.new(-9515, 147, 5636) },
        { name = "Ice Cream Island",  pos = Vector3.new(-11025, 103, 8780) },
        { name = "Cake Land",         pos = Vector3.new(-12224, 5, 10515) },
        { name = "Chocolate Island",  pos = Vector3.new(-10467, 73, -1257) },
    },
}

-- ===== Анти-АФК =====
if not getgenv().BF_ChestFarm_AntiKick then
    getgenv().BF_ChestFarm_AntiKick = true
    task.spawn(function()
        while task.wait(CONFIG.antiAfkInterval) do
            pcall(function()
                if type(getconnections) ~= "function" then return end
                for _, conn in ipairs(getconnections(Player.Idled)) do
                    local disabled = pcall(function() conn:Disable() end)
                    if not disabled then
                        pcall(function() conn:Disconnect() end)
                    end
                end
            end)
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end)
end

-- ===== Куда вешать GUI =====
local function resolveGuiParent()
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and typeof(hui) == "Instance" then
            return hui
        end
    end
    local ok, cg = pcall(function()
        local probe = Instance.new("Folder")
        probe.Parent = CoreGui
        probe:Destroy()
        return CoreGui
    end)
    if ok and cg then
        return cg
    end
    return Player:WaitForChild("PlayerGui")
end

local guiParent = resolveGuiParent()

-- Чистим хвосты старых версий
for _, root in ipairs({ guiParent, CoreGui, Player.PlayerGui }) do
    for _, name in ipairs({ "ProChestGUI", "ChestFarmUI" }) do
        local old = root:FindFirstChild(name)
        if old then
            pcall(function() old:Destroy() end)
        end
    end
end

local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props) do
        inst[k] = v
    end
    if parent then
        inst.Parent = parent
    end
    return inst
end

local function accentGradient()
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 98, 255)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(96, 140, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 198, 160)),
    })
end

local State = {
    farming = false,
    engineId = 0,
    visited = {},
    chests = 0,
    islandIndex = 0,
    speed = CONFIG.speed,
}

-- ===== GUI =====
local ScreenGui = new("ScreenGui", {
    Name = "ChestFarmUI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
if syn and syn.protect_gui then
    pcall(syn.protect_gui, ScreenGui)
end
ScreenGui.Parent = guiParent

local Card = new("Frame", {
    Size = UDim2.fromOffset(276, 212),
    Position = UDim2.new(0.06, 0, 0.22, 0),
    BackgroundColor3 = Color3.fromRGB(17, 17, 24),
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
new("UICorner", { CornerRadius = UDim.new(0, 14) }, Card)
local CardStroke = new("UIStroke", { Thickness = 1, Transparency = 0.45 }, Card)
new("UIGradient", { Color = accentGradient() }, CardStroke)

local Header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 40),
    BackgroundTransparency = 1,
    Active = true,
    Parent = Card,
})

local Badge = new("Frame", {
    Size = UDim2.fromOffset(24, 24),
    Position = UDim2.fromOffset(12, 8),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    Parent = Header,
})
new("UICorner", { CornerRadius = UDim.new(0, 7) }, Badge)
new("UIGradient", { Color = accentGradient(), Rotation = 45 }, Badge)
new("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "✦",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    Font = Enum.Font.GothamBold,
    Parent = Badge,
})

new("TextLabel", {
    Position = UDim2.fromOffset(44, 6),
    Size = UDim2.fromOffset(170, 16),
    BackgroundTransparency = 1,
    Text = "Chest Farm",
    TextColor3 = Color3.fromRGB(245, 245, 255),
    TextSize = 14,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Header,
})
new("TextLabel", {
    Position = UDim2.fromOffset(44, 22),
    Size = UDim2.fromOffset(170, 12),
    BackgroundTransparency = 1,
    Text = "Blox Fruits · Third Sea",
    TextColor3 = Color3.fromRGB(130, 130, 155),
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Header,
})

local CloseButton = new("TextButton", {
    Size = UDim2.fromOffset(24, 24),
    Position = UDim2.new(1, -34, 0, 8),
    BackgroundColor3 = Color3.fromRGB(34, 34, 46),
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "×",
    TextColor3 = Color3.fromRGB(190, 190, 210),
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    Parent = Header,
})
new("UICorner", { CornerRadius = UDim.new(0, 7) }, CloseButton)
CloseButton.MouseEnter:Connect(function()
    CloseButton.BackgroundColor3 = Color3.fromRGB(58, 58, 78)
    CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
end)
CloseButton.MouseLeave:Connect(function()
    CloseButton.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
    CloseButton.TextColor3 = Color3.fromRGB(190, 190, 210)
end)

new("Frame", {
    Size = UDim2.new(1, -24, 0, 1),
    Position = UDim2.fromOffset(12, 40),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
    Parent = Card,
})

-- Тумблер
local Track = new("TextButton", {
    Size = UDim2.fromOffset(46, 24),
    Position = UDim2.fromOffset(14, 50),
    BackgroundColor3 = Color3.fromRGB(50, 50, 66),
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    Parent = Card,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)
local Knob = new("Frame", {
    Size = UDim2.fromOffset(18, 18),
    Position = UDim2.new(0, 3, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(235, 235, 245),
    BorderSizePixel = 0,
    Parent = Track,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

new("TextLabel", {
    Position = UDim2.fromOffset(70, 48),
    Size = UDim2.fromOffset(130, 14),
    BackgroundTransparency = 1,
    Text = "Auto Farm",
    TextColor3 = Color3.fromRGB(235, 235, 245),
    TextSize = 13,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Card,
})
new("TextLabel", {
    Position = UDim2.fromOffset(70, 62),
    Size = UDim2.fromOffset(130, 12),
    BackgroundTransparency = 1,
    Text = "AFK-safe · anti-kick on",
    TextColor3 = Color3.fromRGB(120, 120, 145),
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Card,
})
local StateText = new("TextLabel", {
    Position = UDim2.new(1, -66, 0, 50),
    Size = UDim2.fromOffset(52, 24),
    BackgroundTransparency = 1,
    Text = "OFF",
    TextColor3 = Color3.fromRGB(130, 130, 150),
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Right,
    Parent = Card,
})

-- Регулятор скорости
new("TextLabel", {
    Position = UDim2.fromOffset(14, 80),
    Size = UDim2.fromOffset(80, 14),
    BackgroundTransparency = 1,
    Text = "Speed",
    TextColor3 = Color3.fromRGB(120, 120, 145),
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Card,
})
local SpeedValue = new("TextLabel", {
    Position = UDim2.new(1, -150, 0, 80),
    Size = UDim2.fromOffset(136, 14),
    BackgroundTransparency = 1,
    Text = string.format("%d studs/s", State.speed),
    TextColor3 = Color3.fromRGB(0, 220, 165),
    TextSize = 11,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Right,
    Parent = Card,
})
local SliderHit = new("TextButton", {
    Size = UDim2.new(1, -28, 0, 22),
    Position = UDim2.fromOffset(14, 94),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Parent = Card,
})
local SliderTrack = new("Frame", {
    Size = UDim2.new(1, 0, 0, 6),
    Position = UDim2.new(0, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(34, 34, 46),
    BorderSizePixel = 0,
    Parent = SliderHit,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, SliderTrack)
local SliderFill = new("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    Parent = SliderTrack,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, SliderFill)
new("UIGradient", { Color = accentGradient() }, SliderFill)
local SliderKnob = new("Frame", {
    Size = UDim2.fromOffset(14, 14),
    Position = UDim2.new(0, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(245, 245, 255),
    BorderSizePixel = 0,
    Parent = SliderHit,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, SliderKnob)

do
    local function paint(f)
        SliderFill.Size = UDim2.new(f, 0, 1, 0)
        SliderKnob.Position = UDim2.new(f, 0, 0.5, 0)
        SpeedValue.Text = string.format("%d studs/s", State.speed)
    end

    local function setSpeedFromX(x)
        local absX = SliderHit.AbsolutePosition.X
        local width = math.max(SliderHit.AbsoluteSize.X, 1)
        local frac = math.clamp((x - absX) / width, 0, 1)
        local raw = CONFIG.speedMin + frac * (CONFIG.speedMax - CONFIG.speedMin)
        local value = math.floor(raw / CONFIG.speedStep + 0.5) * CONFIG.speedStep
        value = math.clamp(value, CONFIG.speedMin, CONFIG.speedMax)
        State.speed = value
        paint((value - CONFIG.speedMin) / (CONFIG.speedMax - CONFIG.speedMin))
    end

    paint((State.speed - CONFIG.speedMin) / (CONFIG.speedMax - CONFIG.speedMin))

    local sliding = false
    SliderHit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            setSpeedFromX(input.Position.X)
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    sliding = false
                end
            end)
        end
    end)
    SliderHit.InputChanged:Connect(function(input)
        if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setSpeedFromX(input.Position.X)
        end
    end)
end

-- Статус
local StatusLabel = new("TextLabel", {
    Position = UDim2.fromOffset(14, 118),
    Size = UDim2.new(1, -28, 0, 14),
    BackgroundTransparency = 1,
    Text = "Idle",
    TextColor3 = Color3.fromRGB(168, 168, 192),
    TextSize = 11,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = Card,
})

-- Счётчики
local function makeStatBox(x, title)
    local box = new("Frame", {
        Size = UDim2.fromOffset(118, 34),
        Position = UDim2.fromOffset(x, 138),
        BackgroundColor3 = Color3.fromRGB(26, 26, 36),
        BorderSizePixel = 0,
        Parent = Card,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 8) }, box)
    new("TextLabel", {
        Position = UDim2.fromOffset(10, 4),
        Size = UDim2.fromOffset(98, 10),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Color3.fromRGB(118, 118, 142),
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = box,
    })
    return new("TextLabel", {
        Position = UDim2.fromOffset(10, 14),
        Size = UDim2.fromOffset(98, 16),
        BackgroundTransparency = 1,
        Text = "0",
        TextColor3 = Color3.fromRGB(240, 240, 250),
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = box,
    })
end

local ChestValue = makeStatBox(14, "Chests reached")
local IslandValue = makeStatBox(144, "Island")

-- Прогресс-бар
local ProgressTrack = new("Frame", {
    Size = UDim2.new(1, -28, 0, 5),
    Position = UDim2.fromOffset(14, 180),
    BackgroundColor3 = Color3.fromRGB(30, 30, 42),
    BorderSizePixel = 0,
    Parent = Card,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, ProgressTrack)
local ProgressFill = new("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    Parent = ProgressTrack,
})
new("UICorner", { CornerRadius = UDim.new(1, 0) }, ProgressFill)
new("UIGradient", { Color = accentGradient() }, ProgressFill)

new("TextLabel", {
    Position = UDim2.fromOffset(14, 190),
    Size = UDim2.new(1, -28, 0, 12),
    BackgroundTransparency = 1,
    Text = "RightShift — toggle · drag header to move",
    TextColor3 = Color3.fromRGB(95, 95, 120),
    TextSize = 9,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = Card,
})

-- Перетаскивание за шапку
do
    local dragging, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Card.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    Header.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Card.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- ===== Логика =====
local function setStatus(text)
    if StatusLabel.Text ~= text then
        StatusLabel.Text = text
    end
end

local function updateStats()
    ChestValue.Text = tostring(State.chests)
    IslandValue.Text = string.format("%d/%d", State.islandIndex, #CONFIG.islands)
    ProgressFill.Size = UDim2.new(State.islandIndex / #CONFIG.islands, 0, 1, 0)
end

local function applyToggleVisuals(on)
    TweenService:Create(Knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = on and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
    }):Play()
    TweenService:Create(Track, TweenInfo.new(0.18), {
        BackgroundColor3 = on and Color3.fromRGB(0, 190, 140) or Color3.fromRGB(50, 50, 66),
    }):Play()
    StateText.Text = on and "ON" or "OFF"
    StateText.TextColor3 = on and Color3.fromRGB(0, 220, 165) or Color3.fromRGB(130, 130, 150)
end

-- Полёт: пошаговое перемещение HRP вместо TweenService.
-- Скорость читается из State.speed каждый кадр, поэтому ползунок
-- действует мгновенно, в том числе посреди полёта.
-- HRP якорится и Humanoid ставится в PlatformStand, чтобы физика
-- не откидывала персонажа.
local function smoothMove(targetPos, token)
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local wasAnchored = hrp.Anchored
    local wasPlatformStand = humanoid and humanoid.PlatformStand or false

    if CONFIG.anchorWhileFlying then
        pcall(function()
            hrp.Anchored = true
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end)
    end
    if humanoid then
        pcall(function() humanoid.PlatformStand = true end)
    end

    local rotation = hrp.CFrame - hrp.CFrame.Position
    local currentSpeed = 0
    local arrived = false

    while true do
        if not State.farming or State.engineId ~= token then break end
        if not hrp.Parent then break end

        local dt = math.min(task.wait(), 0.1)
        local pos = hrp.Position
        local delta = targetPos - pos
        local dist = delta.Magnitude

        if dist <= CONFIG.arriveEpsilon then
            arrived = true
            break
        end

        local targetSpeed = State.speed
        local brakeDist = (targetSpeed * targetSpeed) / (2 * CONFIG.accel)
        if dist < brakeDist then
            targetSpeed = math.max(CONFIG.minSpeed, math.sqrt(2 * CONFIG.accel * dist))
        end

        if currentSpeed < targetSpeed then
            currentSpeed = math.min(targetSpeed, currentSpeed + CONFIG.accel * dt)
        else
            currentSpeed = targetSpeed
        end

        local step = math.min(currentSpeed * dt, dist)
        hrp.CFrame = CFrame.new(pos + delta.Unit * step) * rotation
    end

    if hrp.Parent then
        if CONFIG.anchorWhileFlying then
            pcall(function()
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
                hrp.Anchored = wasAnchored
            end)
        end
        if humanoid then
            pcall(function() humanoid.PlatformStand = wasPlatformStand end)
        end
    end

    return arrived
end

-- Кэш сундуков
local chestCache = { parts = {}, stamp = -math.huge }

local function refreshChests()
    local parts = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        local name = obj.Name
        if name:lower():find("chest", 1, true) then
            local part
            if obj:IsA("BasePart") then
                part = obj
            elseif obj:IsA("Model") then
                part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
            end
            if part and part.Parent then
                parts[#parts + 1] = part
            end
        end
    end
    chestCache.parts = parts
    chestCache.stamp = os.clock()
    return parts
end

local function chestKey(pos)
    return math.floor(pos.X / CONFIG.gridSize) .. ":" .. math.floor(pos.Z / CONFIG.gridSize)
end

local function findChest(fromPos)
    local parts = chestCache.parts
    if os.clock() - chestCache.stamp > CONFIG.chestCacheTtl then
        parts = refreshChests()
    end
    local best, bestDist = nil, CONFIG.searchRadius
    for _, part in ipairs(parts) do
        if part.Parent then
            local pos = part.Position
            local dist = (fromPos - pos).Magnitude
            if dist < bestDist then
                local key = chestKey(pos)
                if not State.visited[key] then
                    bestDist = dist
                    best = { part = part, key = key }
                end
            end
        end
    end
    return best
end

-- ===== Движок =====
local function startEngine()
    State.engineId += 1
    local token = State.engineId
    State.visited = {}
    State.chests = 0
    State.islandIndex = 0
    updateStats()
    refreshChests()

    task.spawn(function()
        while State.farming and State.engineId == token do
            for index, island in ipairs(CONFIG.islands) do
                if not State.farming or State.engineId ~= token then break end
                State.islandIndex = index
                updateStats()
                setStatus("Traveling · " .. island.name)

                if not smoothMove(island.pos + Vector3.new(0, 40, 0), token) then break end

                setStatus("Scanning · " .. island.name)
                local idleSince = os.clock()
                while State.farming and State.engineId == token do
                    local char = Player.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp then break end

                    local chest = findChest(hrp.Position)
                    if chest then
                        State.visited[chest.key] = true
                        setStatus(string.format("Looting chest #%d · %s", State.chests + 1, island.name))
                        local reached = smoothMove(chest.part.Position + Vector3.new(0, 2, 0), token)
                        if not reached then break end
                        task.wait(CONFIG.chestWait)
                        State.chests += 1
                        updateStats()
                        idleSince = os.clock()
                    else
                        if os.clock() - idleSince > CONFIG.idleTimeout then break end
                        task.wait(0.35)
                    end
                end
            end

            if State.farming and State.engineId == token then
                setStatus("Cycle complete · restarting")
                State.visited = {}
                task.wait(1)
            end
        end

        if State.engineId == token then
            State.islandIndex = 0
            updateStats()
            setStatus("Idle")
        end
    end)
end

local function setFarming(on)
    if on == State.farming then return end
    State.farming = on
    applyToggleVisuals(on)
    if on then
        setStatus("Starting engine")
        startEngine()
    else
        State.engineId += 1
        State.islandIndex = 0
        updateStats()
        setStatus("Idle")
    end
end

-- ===== Привязки =====
Track.MouseButton1Click:Connect(function()
    setFarming(not State.farming)
end)

CloseButton.MouseButton1Click:Connect(function()
    State.farming = false
    State.engineId += 1
    pcall(function() ScreenGui:Destroy() end)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if not ScreenGui.Parent then return end
    if input.KeyCode == CONFIG.keybind then
        setFarming(not State.farming)
    end
end)

applyToggleVisuals(false)
updateStats()
setStatus("Idle · press RightShift or the toggle")
