--========================================================
--  M1 RANGE TEST (пробник)
--  Виснем над мобом (как AutoCDK: HoverOffset = (0,10,-3))
--  и бьём настоящим M1. Проверяем, попадёт ли M1 с этой
--  высоты и какие способы расширения радиуса дают урон.
--  Ничего не меняет в AutoCDK. Кнопка ON/OFF + лог.
--========================================================

print("[M1Test] loading")

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInput = game:GetService("VirtualInputManager")

local LocalPlayer = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

local HoverOffset = CFrame.new(0, 10, -3)   -- как в AutoCDK
local MinFlightHeight = 3
local AttackInterval = 0.15
local ReFireRadius = 70

local Methods = { "M1", "M1 + магнит", "M1 + хитбокс", "M1 + ре-фаер", "M1 + всё" }
local methodIndex = 1
local Enabled = false
local RespawnGraceUntil = 0
local currentTarget = nil
local anchorCF = nil
local lastHp = nil
local lastClick = 0
local lastStatsLog = 0
local clicks, gameAttacks, gameHits = 0, 0, 0
local lastBusoAttempt = 0

local UI = { Logs = {}, MaxLogs = 200, Dirty = false, Alive = true }
local LogBaseTick = tick()
local LogBaseTime = os.time()

local function AddLog(msg)
    if not UI.Alive then return end
    local el = tick() - LogBaseTick
    local stamp = os.date("%H:%M:%S", LogBaseTime + math.floor(el))
        .. string.format(".%03d", math.floor((el % 1) * 1000))
    local line = "["..stamp.."] "..tostring(msg)
    table.insert(UI.Logs, 1, line)
    if #UI.Logs > UI.MaxLogs then table.remove(UI.Logs) end
    UI.Dirty = true
    print(line)
end

local LogThrottle = {}
local function AddLogThrottled(key, interval, msg)
    local now = tick()
    if now - (LogThrottle[key] or 0) < interval then return end
    LogThrottle[key] = now
    AddLog(msg)
end

local function MethodHas(word)
    return string.find(Methods[methodIndex], word, 1, true) ~= nil
end

local function ClampFlightCFrame(cf)
    local lift = MinFlightHeight - cf.Position.Y
    if lift > 0 then return cf + Vector3.new(0, lift, 0) end
    return cf
end

local function SetHitbox(on)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hrp then return end
    local box = char:FindFirstChild("M1RangeHitbox")
    if on then
        if not box then
            box = Instance.new("Part")
            box.Name = "M1RangeHitbox"
            box.Size = Vector3.new(40, 40, 40)
            box.Transparency = 1
            box.Anchored = false
            box.CanCollide = false
            box.Massless = true
            box.CanTouch = true
            box.CanQuery = true
            box.CFrame = hrp.CFrame
            box.Parent = char
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = hrp
            weld.Part1 = box
            weld.Parent = box
        end
    else
        if box then box:Destroy() end
    end
end

local function ResetState()
    currentTarget = nil
    anchorCF = nil
    lastHp = nil
    SetHitbox(false)
end

local function FindTarget(maxDist)
    maxDist = maxDist or math.huge
    local enemies = Workspace:FindFirstChild("Enemies")
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (enemies and hrp) then return nil end
    local best, bestD = nil, maxDist
    for _, m in ipairs(enemies:GetChildren()) do
        local h = m:FindFirstChild("Humanoid")
        local r = m:FindFirstChild("HumanoidRootPart")
        if h and r and h.Health > 0 then
            local d = (r.Position - hrp.Position).Magnitude
            if d < bestD then bestD, best = d, m end
        end
    end
    return best
end

local function EquipMelee()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local eq = char:FindFirstChildOfClass("Tool")
    if eq and eq.ToolTip == "Melee" then return end
    local wanted = char:FindFirstChild("Godhuman")
        or (LocalPlayer:FindFirstChild("Backpack") and LocalPlayer.Backpack:FindFirstChild("Godhuman"))
    if not wanted then
        for _, c in ipairs({char, LocalPlayer:FindFirstChild("Backpack")}) do
            if c then
                for _, t in ipairs(c:GetChildren()) do
                    if t:IsA("Tool") and t.ToolTip == "Melee" then wanted = t break end
                end
            end
        end
    end
    if wanted and wanted:IsA("Tool") then
        pcall(function() hum:UnequipTools() end)
        task.wait(0.05)
        pcall(function() hum:EquipTool(wanted) end)
    end
end

local function EnsureBuso(char)
    if char:FindFirstChild("HasBuso") then return end
    if tick() - lastBusoAttempt < 3 then return end
    lastBusoAttempt = tick()
    local ok, res = pcall(function() return remote:InvokeServer("Buso") end)
    AddLog("Buso: ok="..tostring(ok)..", ответ="..tostring(res))
end

local function DoM1Click()
    local char = LocalPlayer.Character
    if not char then return end
    local cam = Workspace.CurrentCamera
    local view = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local cx, cy = view.X / 2, view.Y / 2
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(cx, cy))
    end)
    pcall(function()
        VirtualInput:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
    end)
    task.wait(0.03)
    pcall(function()
        VirtualInput:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
    end)
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    clicks = clicks + 1
end

-- ====================== ХУК-ДИАГНОСТИКА ======================
local Hooked = false
local function InstallHook()
    if Hooked then return end
    if not (hookmetamethod and getnamecallmethod and checkcaller and newcclosure) then
        AddLog("hook API недоступен — диагностика/ре-фаер не работают")
        return
    end
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        if getnamecallmethod() == "FireServer" and not checkcaller()
            and typeof(self) == "Instance" and self:IsA("RemoteEvent") then
            local nm = tostring(self.Name)
            if nm:find("RegisterAttack", 1, true) or nm:find("RegisterHit", 1, true) then
                local a = table.pack(...)
                local parts = {}
                for i = 1, math.min(a.n, 5) do
                    parts[#parts + 1] = type(a[i]) == "string"
                        and ("\""..tostring(a[i]).."\"") or tostring(a[i])
                end
                if nm:find("RegisterAttack", 1, true) then
                    gameAttacks = gameAttacks + 1
                    AddLogThrottled("diag_attack", 1.5, "Игра: RegisterAttack | "..table.concat(parts, " | "))
                else
                    gameHits = gameHits + 1
                    AddLogThrottled("diag_hit", 1.5, "Игра: RegisterHit | "..table.concat(parts, " | "))
                    local hitId, hitPart
                    for i = 1, a.n do
                        if type(a[i]) == "string" and a[i] ~= "" then hitId = a[i] end
                        if typeof(a[i]) == "Instance" and a[i]:IsA("BasePart") then hitPart = a[i] end
                    end
                    if hitId and MethodHas("ре-фаер") then
                        task.spawn(function()
                            local enemies = Workspace:FindFirstChild("Enemies")
                            local char = LocalPlayer.Character
                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                            if not (enemies and hrp) then return end
                            local n = 0
                            for _, ex in ipairs(enemies:GetChildren()) do
                                local eh = ex:FindFirstChild("Humanoid")
                                local er = ex:FindFirstChild("HumanoidRootPart")
                                if eh and er and eh.Health > 0 and er ~= hitPart
                                    and (er.Position - hrp.Position).Magnitude <= ReFireRadius then
                                    pcall(function() self:FireServer(er, {}, nil, hitId) end)
                                    n = n + 1
                                end
                            end
                            if n > 0 then
                                AddLogThrottled("refire", 1.5,
                                    "Ре-фаер: разослал hitId "..tostring(hitId).." на "..n.." моба(ов)")
                            end
                        end)
                    end
                end
            end
        end
        return old(self, ...)
    end))
    Hooked = true
    AddLog("Хук установлен, ловлю RegisterAttack/RegisterHit игры")
end

-- ====================== ИНТЕРФЕЙС ======================
local function CreateMainGui()
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    local old = pg:FindFirstChild("M1RangeTestGui")
    if old then old:Destroy() end

    local theme = {
        Background = Color3.fromRGB(20,18,28),
        Surface = Color3.fromRGB(43,39,56),
        Field = Color3.fromRGB(16,14,24),
        Accent = Color3.fromRGB(191,153,255),
        Text = Color3.fromRGB(240,235,255),
        Muted = Color3.fromRGB(166,155,191),
        Border = Color3.fromRGB(91,75,116),
    }
    local function make(cls, props, parent)
        local o = Instance.new(cls)
        for k, v in pairs(props) do o[k] = v end
        o.Parent = parent
        return o
    end
    local function corner(o, r) make("UICorner", {CornerRadius = UDim.new(0, r)}, o) end
    local function stroke(o, c, t)
        return make("UIStroke", {Color = c or theme.Border, Thickness = 1, Transparency = t or 0}, o)
    end

    local gui = make("ScreenGui", {Name = "M1RangeTestGui", ResetOnSpawn = false,
        IgnoreGuiInset = true, DisplayOrder = 95}, pg)
    UI.Gui = gui

    local frame = make("Frame", {Name = "Window", Size = UDim2.fromOffset(380, 320),
        Position = UDim2.fromOffset(24, 120), BackgroundColor3 = theme.Background,
        BorderSizePixel = 0, Active = true, ClipsDescendants = true}, gui)
    corner(frame, 14)
    stroke(frame, theme.Accent, 0.35)

    make("TextLabel", {Size = UDim2.new(1, -36, 0, 26), Position = UDim2.fromOffset(14, 8),
        BackgroundTransparency = 1, Text = "M1 RANGE TEST",
        TextColor3 = theme.Accent, Font = Enum.Font.GothamBold, TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left}, frame)
    make("TextLabel", {Size = UDim2.new(1, -36, 0, 16), Position = UDim2.fromOffset(14, 32),
        BackgroundTransparency = 1, Text = "висит над мобом (0,10,-3), бьёт M1; метод переключается",
        TextColor3 = theme.Muted, Font = Enum.Font.Gotham, TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left}, frame)

    local function button(text, pos, size)
        local b = make("TextButton", {Size = size, Position = pos,
            BackgroundColor3 = theme.Surface, BorderSizePixel = 0, Text = text,
            TextColor3 = theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12,
            AutoButtonColor = false}, frame)
        corner(b, 8)
        return b
    end

    UI.ToggleBtn = button("▶ ВКЛ", UDim2.fromOffset(14, 56), UDim2.fromOffset(110, 32))
    UI.MethodBtn = button("МЕТОД: "..Methods[methodIndex], UDim2.fromOffset(134, 56), UDim2.fromOffset(232, 32))

    local logCard = make("Frame", {Size = UDim2.new(1, -28, 1, -104),
        Position = UDim2.fromOffset(14, 96), BackgroundColor3 = theme.Field,
        BorderSizePixel = 0, ClipsDescendants = true}, frame)
    corner(logCard, 10)
    stroke(logCard, theme.Border, 0.5)

    local scroll = make("ScrollingFrame", {Size = UDim2.new(1, -12, 1, -12),
        Position = UDim2.fromOffset(6, 6), BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4,
        ScrollBarImageColor3 = theme.Accent, ClipsDescendants = true}, logCard)
    UI.Scroll = scroll
    UI.LogsText = make("TextLabel", {BackgroundTransparency = 1, Size = UDim2.new(1, -12, 0, 0),
        Position = UDim2.fromOffset(0, 0), Text = "", TextColor3 = theme.Muted,
        Font = Enum.Font.Code, TextSize = 11, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        AutomaticSize = Enum.AutomaticSize.Y}, scroll)
    UI.LogsText.LineHeight = 1.2

    UI.ToggleBtn.MouseButton1Click:Connect(function()
        Enabled = not Enabled
        UI.ToggleBtn.Text = Enabled and "■ ВЫКЛ" or "▶ ВКЛ"
        UI.ToggleBtn.BackgroundColor3 = Enabled and theme.Accent or theme.Surface
        UI.ToggleBtn.TextColor3 = Enabled and theme.Field or theme.Text
        AddLog(Enabled and "Включено" or "Выключено")
        if not Enabled then ResetState() end
    end)

    UI.MethodBtn.MouseButton1Click:Connect(function()
        methodIndex = methodIndex % #Methods + 1
        UI.MethodBtn.Text = "МЕТОД: "..Methods[methodIndex]
        AddLog("Метод: "..Methods[methodIndex])
        ResetState()
    end)
end

CreateMainGui()

task.spawn(function()
    while UI.Alive do
        task.wait(0.2)
        if UI.Dirty and UI.LogsText then
            UI.Dirty = false
            UI.LogsText.Text = table.concat(UI.Logs, "\n")
            if UI.Scroll then UI.Scroll.CanvasPosition = Vector2.new(0, 0) end
        end
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    RespawnGraceUntil = tick() + 3
    ResetState()
    AddLog("Персонаж возрождён, пауза 3с")
end)

spawn(function()
    while UI.Alive do
        task.wait(0.1)
        local char = LocalPlayer.Character
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        end
    end
end)

InstallHook()
AddLog("M1 Range Test готов. Нажми ВКЛ. Метод по умолчанию: "..Methods[methodIndex])
AddLog("В логе важно: 'Игра: RegisterHit', 'Цель получила урон'. Если их нет — M1 не попадает.")

task.spawn(function()
    while UI.Alive do
        task.wait(0.05)
        if Enabled then
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if char and hrp and hum and hum.Health > 0 and tick() >= RespawnGraceUntil then
                if not (currentTarget and currentTarget.Parent
                    and currentTarget:FindFirstChild("Humanoid")
                    and currentTarget.Humanoid.Health > 0) then
                    currentTarget = FindTarget(2000)
                    anchorCF = nil
                    lastHp = nil
                    if currentTarget then
                        AddLog("Цель: "..currentTarget.Name.." (HP "
                            ..math.floor(currentTarget.Humanoid.Health)..")")
                    end
                end
                if currentTarget then
                    local troot = currentTarget:FindFirstChild("HumanoidRootPart")
                    local thum = currentTarget:FindFirstChild("Humanoid")
                    if troot and thum then
                        EnsureBuso(char)
                        EquipMelee()
                        if MethodHas("магнит") then
                            if not anchorCF then
                                anchorCF = ClampFlightCFrame(troot.CFrame * HoverOffset)
                            end
                            hrp.CFrame = ClampFlightCFrame(anchorCF)
                            pcall(function()
                                thum.WalkSpeed = 0
                                thum.JumpPower = 0
                                troot.CanCollide = false
                                troot.CFrame = CFrame.new(anchorCF.Position + Vector3.new(0, -6, 0))
                            end)
                        else
                            hrp.CFrame = ClampFlightCFrame(troot.CFrame * HoverOffset)
                        end
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                        if MethodHas("хитбокс") then SetHitbox(true) end
                        local now = tick()
                        if now - lastClick >= AttackInterval then
                            lastClick = now
                            DoM1Click()
                        end
                        if lastHp and thum.Health < lastHp then
                            AddLog(string.format("Цель получила урон: -%d HP (осталось %d)",
                                math.floor(lastHp - thum.Health), math.floor(thum.Health)))
                        end
                        lastHp = thum.Health
                    end
                else
                    AddLogThrottled("noTarget", 2, "Мобов рядом нет")
                end
                if tick() - lastStatsLog >= 2 then
                    lastStatsLog = tick()
                    AddLog(string.format("стат: кликов=%d, RegisterAttack=%d, RegisterHit=%d за ~2с",
                        clicks, gameAttacks, gameHits))
                    clicks, gameAttacks, gameHits = 0, 0, 0
                end
            end
        end
    end
end)
