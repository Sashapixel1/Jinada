--[[
    Banana Hub config (2800+CDK) -> adapted for OUR Bounty Hunt script (pzdc.lua)
    ---------------------------------------------------------------------------
    Old config (Config = {...}, getgenv().Key, __BANANA_SCRIPT_ROUTE, banana.lua
    loader) belonged to the Banana Hub "kaitunbf" script. Our script does NOT
    read `Config`: it reads getgenv().config with different keys, so all the
    old settings were simply ignored -> script did nothing / died.

    This file:
      1) keeps the original Config table for reference;
      2) builds getgenv().config in the format our script expects
         (mapping is commented line by line);
      3) loads our script from GitHub (pzdc.lua) via loadstring.
]]
repeat wait() until game:IsLoaded() and game.Players.LocalPlayer
local lp = game.Players.LocalPlayer

-- ===== original Banana Hub config (kept for reference) =====
Config = {
    Team = "Pirates",
    FastTween = true,
    ["Hide UI"] = false,
    ["Reset Teleport"] = {
        ["Enabled"] = false,
        ["Delay Reset"] = 3,
        ["Item Dont Reset"] = {
            ["Fruit"] = {
                ["Enabled"] = true,
                ["All Fruit"] = true,
                ["Select Fruit"] = {
                    ["Enabled"] = false,
                    ["Fruit"] = {},
                },
            },
        },
    },
    ["White Screen"] = false,
    ["Lock Fps"] = {
        ["Enabled"] = true,
        ["FPS"] = 20,
    },
    ["Get Items"] = {
        ["Saber"] = true,
        ["Godhuman"] = true,
        ["Skull Guitar"] = true,
        ["Mirror Fractal"] = true,
        ["Cursed Dual Katana"] = true,
        ["Upgrade Race V2-V3"] = true,
        ["Auto Pull Lever"] = true,
        ["Shark Anchor"] = true
    },
    ["Get Rare Items"] = {
        ["Rengoku"] = false,
        ["Dragon Trident"] = true,
        ["Pole (1st Form)"] = true,
        ["Gravity Blade"] = true
    },
    ["Farm Fragments"] = {
        ["Enabled"] = true,
        ["Fragment"] = 50000
    },
    ["Auto Chat"] = {
        ["Enabled"] = false,
        ["Text"] = ""
    },
    ["Auto Summon Rip Indra"] = true,
    ["Select Hop"] = {
        ["Hop Server If Have Player Near"] = false,
        ["Hop Find Rip Indra Get Valkyrie Helm or Get Tushita"] = true,
        ["Hop Find Dough King Get Mirror Fractal"] = true,
        ["Hop Find Raids Castle [CDK]"] = true,
        ["Hop Find Cake Queen [CDK]"] = true,
        ["Hop Find Soul Reaper [CDK]"] = true,
        ["Hop Find Darkbeard [SG]"] = true,
        ["Hop Find Mirage [ Pull Lever ]"] = true
    },
    ["Farm Mastery"] = {
        ["Melee"] = true,
        ["Sword"] = true
    },
    ["Buy Haki"] = {
        ["Enhancement"] = true,
        ["Skyjump"] = true,
        ["Flash Step"] = true,
        ["Observation"] = true
    },
    ["Sniper Fruit Shop"] = {
        ["Enabled"] = true,
        ["Fruit"] = {"Leopard-Leopard","Kitsune-Kitsune","Dragon-Dragon","Yeti-Yeti","Gas-Gas"}
    },
    ["Lock Fruit"] = {},
    ["Webhook"] = {
        ["Enabled"] = false,
        ["WebhookUrl"] = ""
    }
}

-- =====================================================================
--  ADAPTATION:  Config  ->  getgenv().config   (what pzdc.lua reads)
-- =====================================================================

-- current fruit / max HP are needed for the script's own gates
local currentFruit = ""
pcall(function()
    currentFruit = tostring(lp.Data.DevilFruit.Value or "")
end)

local maxHp = 100
pcall(function()
    local ch = lp.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if hum then
        maxHp = hum.MaxHealth
    end
end)

getgenv().config = {
    -- Config.Team
    team = Config.Team,
    -- Config.FastTween
    bltween = Config.FastTween,
    -- Config["White Screen"]
    blackScreen = Config["White Screen"],
    -- Config["Lock Fps"].Enabled  (applyFpsBoost: lowest graphics)
    boostfps = Config["Lock Fps"].Enabled,
    -- Config.Webhook
    webhookEnable = Config.Webhook.Enabled,
    webhookurl = Config.Webhook.WebhookUrl,
    webhookSendMinutes = 5,

    -- hunt mode: 1 = normal teleport-hunt; 2/3 = "die & respawn"
    -- (that self-kill loop is disabled in the script; keep 1)
    mode = 1,
    region = "Singapore",
    sea = 3,

    hpTimeout = 15,
    targetTimeout = 20,
    -- escape thresholds are relative to max HP, otherwise a low-level
    -- character (max HP < 4000) escapes forever and never fights
    lowHealth = math.max(50, math.floor(maxHp * 0.30)),
    safeHealth = math.max(100, math.floor(maxHp * 0.60)),

    attackSpeed = 0.001,
    -- [melee] what KillAura auto-equips: "Melee" = fighting style (Black Leg /
    -- Electro / Fishman Karate / Godhuman / Sanguine Art ...),
    -- "Blox Fruit" = fruit (old behaviour), "Sword", "Gun",
    -- or "any" = do not auto-equip, use whatever is in your hand
    attackTool = "Melee",
    -- Gas-Gas skill spam (F / X keys) - not needed for melee
    useSkill = false,
    trans = false,
    bpsit = true,
    belowMode = false,
    equipPaleScarf = false,
    autoV4 = false,

    autoEatFruit = false,
    autoEatFruitNames = currentFruit,
    -- script patch: do not block at start waiting for T-Rex/Gas/Dragon/etc.
    skipFruitWait = true,
    speedcf = 1e-09,
}

getgenv().KillAuraEnabled = true
getgenv().SkipPlayer = false
getgenv().IgnoreBoss = getgenv().IgnoreBoss or {}

-- =====================================================================
--  LOAD OUR SCRIPT
-- =====================================================================
local ok, err = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Sashapixel1/Jinada/refs/heads/main/pzdc.lua"))()
end)

if not ok then
    warn("[banana] failed to load pzdc.lua:", err)
    return
end

-- Config["Hide UI"] -> hide our HUD after load (optional)
if Config["Hide UI"] and getgenv().BananaBounty and getgenv().BananaBounty.toggleUI then
    pcall(getgenv().BananaBounty.toggleUI)
end
