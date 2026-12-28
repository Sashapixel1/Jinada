-- ============================================================
--  LORE HUB — красивый лаунчер (обёртка над LORE)
--  Грузит LORE (обычный Lua с GitHub) и даёт быстрые кнопки.
-- ============================================================
local LORE_URL = "https://raw.githubusercontent.com/Jadelly/VectorHub/main/LORE"
local genv = (getgenv and getgenv()) or _G
if genv.LoreUI then pcall(function() genv.LoreUI:Destroy() end) end

local UIS      = game:GetService("UserInputService")
local CoreGui  = (gethui and gethui()) or game:GetService("CoreGui")

local COL = {
    bg      = Color3.fromRGB(16, 16, 22),
    bg2     = Color3.fromRGB(26, 26, 38),
    row     = Color3.fromRGB(22, 22, 32),
    stroke  = Color3.fromRGB(56, 56, 82),
    accent1 = Color3.fromRGB(124, 92, 255),
    accent2 = Color3.fromRGB(255, 92, 160),
    green   = Color3.fromRGB(64, 220, 130),
    red     = Color3.fromRGB(255, 90, 90),
    text    = Color3.fromRGB(236, 236, 246),
    dim     = Color3.fromRGB(148, 148, 172),
}
local FONT  = Enum.Font.GothamMedium
local FONTB = Enum.Font.GothamBold

local function inst(cls, props, parent)
    local o = Instance.new(cls)
    for k, v in pairs(props) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end
local function corner(px, parent)
    return inst("UICorner", { CornerRadius = UDim.new(0, px) }, parent)
end

local gui = inst("ScreenGui", {
    Name = "LoreUI", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, CoreGui)
genv.LoreUI = gui

local main = inst("Frame", {
    Name = "Main", Size = UDim2.fromOffset(300, 116), Position = UDim2.new(0, 24, 0, 110),
    BackgroundColor3 = COL.bg, BorderSizePixel = 0,
}, gui)
corner(14, main)
inst("UIStroke", { Color = COL.stroke, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, main)

local header = inst("Frame", {
    Name = "Header", Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = COL.bg,
    BorderSizePixel = 0, Active = true,
}, main)
inst("Frame", { Name = "Bar", Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = COL.accent1, BorderSizePixel = 0 }, header)
local barGrad = inst("UIGradient", {}, header.Bar)
barGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, COL.accent1), ColorSequenceKeypoint.new(1, COL.accent2) })

inst("TextLabel", {
    Name = "Title", Text = "LORE HUB", Font = FONTB, TextSize = 20,
    TextColor3 = COL.text, BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 12), Size = UDim2.fromOffset(200, 22), TextXAlignment = Enum.TextXAlignment.Left,
}, header)
inst("TextLabel", {
    Name = "Sub", Text = "красивый лаунчер · нажми «Запустить»", Font = FONT, TextSize = 12,
    TextColor3 = COL.dim, BackgroundTransparency = 1,
    Position = UDim2.fromOffset(16, 32), Size = UDim2.fromOffset(230, 14), TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local minBtn = inst("TextButton", {
    Name = "Minimize", Text = "–", Font = FONTB, TextSize = 22, TextColor3 = COL.text,
    BackgroundColor3 = COL.bg2, BorderSizePixel = 0, AutoButtonColor = true,
    Position = UDim2.new(1, -44, 0, 12), Size = UDim2.fromOffset(30, 28),
}, header)
corner(8, minBtn)

local statusDot = inst("Frame", {
    Name = "Dot", Size = UDim2.fromOffset(8, 8), Position = UDim2.fromOffset(16, 64),
    BackgroundColor3 = COL.dim, BorderSizePixel = 0,
}, main)
corner(4, statusDot)
local statusLbl = inst("TextLabel", {
    Name = "Status", Text = "не загружено", Font = FONT, TextSize = 13, TextColor3 = COL.dim,
    BackgroundTransparency = 1, Position = UDim2.fromOffset(30, 58), Size = UDim2.fromOffset(250, 20),
    TextXAlignment = Enum.TextXAlignment.Left,
}, main)

local loadBtn = inst("TextButton", {
    Name = "Load", Text = "▶   ЗАПУСТИТЬ LORE", Font = FONTB, TextSize = 16, TextColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundColor3 = COL.accent1, BorderSizePixel = 0, AutoButtonColor = true,
    Position = UDim2.fromOffset(16, 84), Size = UDim2.new(1, -32, 0, 38),
}, main)
corner(10, loadBtn)
local loadGrad = inst("UIGradient", {}, loadBtn)
loadGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, COL.accent1), ColorSequenceKeypoint.new(1, COL.accent2) })

-- ---------- быстрые кнопки (флаги _G, которые читает LORE) ----------
local EXPANDED  = UDim2.fromOffset(300, 548)
local COLLAPSED = UDim2.fromOffset(300, 52)
main.Size = EXPANDED

local togglesBox = inst("Frame", {
    Name = "Toggles", Position = UDim2.fromOffset(0, 134), Size = UDim2.new(1, 0, 1, -146),
    BackgroundTransparency = 1,
}, main)

local ROWS = {
    { name = "Авто-фарм уровня",        flags = { "AutoFarm" } },
    { name = "Фарм ближайшего моба",    flags = { "AutoFarmNearest" } },
    { name = "Аимбот (оружие + скилл)", flags = { "Aimbot_Gun", "Aimbot_Skill" } },
    { name = "Авто-Haki",               flags = { "AUTOHAKI" } },
    { name = "Авто Elite Hunter",       flags = { "AutoEliteHunter" } },
    { name = "Авто Factory",            flags = { "AutoFactory" } },
    { name = "Авто Второе море",        flags = { "AutoSecondSea" } },
    { name = "Авто Раса",               flags = { "AutoRace" } },
    { name = "Авто Death Step",         flags = { "AutoDeathStep" } },
    { name = "Авто-режойн",             flags = { "AutoRejoin" } },
}

local rowWidgets = {}
for i, r in ipairs(ROWS) do
    local row = inst("TextButton", {
        Name = "Row" .. i, Text = "", AutoButtonColor = false,
        BackgroundColor3 = COL.row, BorderSizePixel = 0,
        Position = UDim2.fromOffset(16, (i - 1) * 39), Size = UDim2.new(1, -32, 0, 34),
    }, togglesBox)
    corner(8, row)
    inst("UIStroke", { Color = COL.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, row)
    inst("TextLabel", {
        Text = r.name, Font = FONT, TextSize = 13, TextColor3 = COL.text, BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -76, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    local pill = inst("TextLabel", {
        Text = "OFF", Font = FONTB, TextSize = 12, TextColor3 = COL.dim, BackgroundColor3 = COL.bg2,
        BorderSizePixel = 0, Position = UDim2.new(1, -56, 0, 6), Size = UDim2.fromOffset(46, 22),
        TextXAlignment = Enum.TextXAlignment.Center,
    }, row)
    corner(7, pill)
    rowWidgets[i] = { row = row, pill = pill, flags = r.flags }
end

local function isOn(rw)
    for _, f in ipairs(rw.flags) do
        if _G[f] then return true end
    end
    return false
end

local function refresh()
    for _, rw in ipairs(rowWidgets) do
        local on = isOn(rw)
        rw.pill.Text = on and "ON" or "OFF"
        rw.pill.TextColor3 = on and Color3.fromRGB(255, 255, 255) or COL.dim
        rw.pill.BackgroundColor3 = on and COL.green or COL.bg2
    end
end

for _, rw in ipairs(rowWidgets) do
    rw.row.MouseButton1Click:Connect(function()
        local nv = not isOn(rw)
        for _, f in ipairs(rw.flags) do _G[f] = nv end
        refresh()
    end)
end

local function setStatus(txt, col)
    statusLbl.Text = txt
    statusDot.BackgroundColor3 = col or COL.dim
    statusLbl.TextColor3 = (col == COL.dim or col == nil) and COL.dim or COL.text
end

local loading = false
loadBtn.MouseButton1Click:Connect(function()
    if loading then return end
    loading = true
    loadBtn.Text = "… ЗАГРУЗКА"
    setStatus("PlaceId " .. tostring(game.PlaceId) .. " · загрузка LORE…", COL.accent2)
    task.spawn(function()
        local ok, err = pcall(function()
            local src = game:HttpGet(LORE_URL, true)
            -- fix: LORE сам кикает ("Do not Support, Please wait..."), если PlaceId не из 3 мест Blox Fruits
            src = src:gsub(
                'else%s+game:GetService%("Players"%)%.LocalPlayer:Kick%("Do not Support, Please wait%.%.%."%)',
                'else World1 = true')
            -- fix2: в новых местах Blox Fruits нет PlayerScripts.CombatFramework — не падаем на top-level require
            local needle = 'CombatFrameworkR = require(game:GetService("Players").LocalPlayer.PlayerScripts.CombatFramework)\ny = debug.getupvalues(CombatFrameworkR)[2]'
            local repl = 'local _cf = game:GetService("Players").LocalPlayer.PlayerScripts:FindFirstChild("CombatFramework")\nif _cf then CombatFrameworkR = require(_cf); y = debug.getupvalues(CombatFrameworkR)[2] end'
            local a, b = string.find(src, needle, 1, true)
            if a then src = string.sub(src, 1, a - 1) .. repl .. string.sub(src, b + 1) end
            loadstring(src)()
        end)
        loading = false
        loadBtn.Text = "▶   ЗАПУСТИТЬ LORE"
        if ok then
            genv.LoreLoaded = true
            setStatus("✔ LORE загружен — управление в его окне", COL.green)
            refresh()
        else
            setStatus("✖ Ошибка: " .. tostring(err):sub(1, 110), COL.red)
        end
    end)
end)

local minimized = false
local function setMin(v)
    minimized = v
    main.Size = minimized and COLLAPSED or EXPANDED
    statusDot.Visible  = not minimized
    statusLbl.Visible  = not minimized
    loadBtn.Visible    = not minimized
    togglesBox.Visible = not minimized
    minBtn.Text = minimized and "+" or "–"
end
minBtn.MouseButton1Click:Connect(function() setMin(not minimized) end)

-- перетаскивание за шапку
local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local d = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

refresh()
task.spawn(function()
    while gui.Parent do
        task.wait(0.3)
        if not minimized then refresh() end
    end
end)
