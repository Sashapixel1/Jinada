-- ---- 01_cdk_config.lua ----
local WeaponName         = "Godhuman"       -- предпочитаемый стиль; иначе доступный Tool с ToolTip == "Melee"
local SwordYamaName      = "Yama"
local SwordTushitaName   = "Tushita"
local SwordCDKName       = "Cursed Dual Katana"
local MasteryTarget      = 350

local TeleportSpeed      = 150             -- скорость полёта, stud/сек
local MinFlightHeight    = 3               -- запас над минимальным Y=2
local MasteryFinishHealth = 0.20           -- стиль до 20% HP, затем нужный меч
local SoulReaperFlight = {Speed = 90, Direct = true, MaxSegmentDistance = math.huge}
local HellDimensionFlight = {Speed = 90, Direct = true, MaxSegmentDistance = 120, PauseBetweenSegments = 0.2}
-- Только для исходных точек патруля Yama2 #1–5.
local Yama2PatrolFlight = {Speed = 90, CruiseHeight = 120, Clearance = 40,
    MaxSegmentDistance = 180, PauseBetweenSegments = 0.1}
local FarmOffset         = CFrame.new(0, 10, -3)

-- Castle on the Sea (Elite Hunter) для Yama1
local CastleOnSeaCFrame  = CFrame.new(-5494.08154, 313.794739, -2874.36621)

-- Haunted Castle / Death King (для мастери и Yama3)
local HauntedFallback    = CFrame.new(-9515.129, 142.233, 6200.441)

-- Soul Reaper spawn (Yama3)
local SoulReaperSpawnCF  = CFrame.new(-9570.033203125, 315.9346923828125, 6726.89306640625)

-- Максимум роллов костей в Yama3 (как в AutoBones)
local MaxRollsPerWindow  = 10
local RollWindowDuration = 2*60*60 + 5*60
local MinBonesToRoll     = 500

local Yama2PatrolPoints = {

    -- === СТАРЫЕ (валидные, не в воде) ===
    CFrame.new(-2293.2937, 38.3638916, -10241.7725), -- #1
    CFrame.new(5249.16113, 17.3900623, 400.869446), -- #2
    CFrame.new(-187.3301544189453, 86.23987579345703, 6013.513671875), -- #3
    CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125), -- #4
    CFrame.new(-12361.7060546875, 603.3547973632812, -6550.5341796875), -- #5
    CFrame.new(-13451.46484375, 543.712890625, -6961.0029296875), -- #6
    CFrame.new(-13274.478515625, 332.3781433105469, -7769.58056640625), -- #7
    CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125), -- #8
    CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375), -- #9
    CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625), -- #10
    CFrame.new(-1887.8099365234375, 77.6185073852539, -12998.3505859375), -- #11
    CFrame.new(-21.55328369140625, 80.57499694824219, -12352.3876953125), -- #12
    CFrame.new(582.590576171875, 77.18809509277344, -12463.162109375), -- #13
    CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375), -- #14
    CFrame.new(-16587.896484375, 154.21299743652344, 1533.40966796875), -- #15
    CFrame.new(-16885.203125, 114.12911224365234, 1627.949951171875), -- #16

    -- === CASTLE ON THE SEA (суша) ===
    CFrame.new(-5472.1201171875, 313.3, -2931.77), -- #17
    CFrame.new(-4890.1103515625, 320.0, -2980.21), -- #18
    CFrame.new(-5180.330078125, 316.7, -3400.88), -- #19

    -- === HAUNTED CASTLE — все точки сухие ===
    CFrame.new(-9515.129, 142.233, 6200.441), -- #20
    CFrame.new(-9450.55, 144.0, 6025.11), -- #21
    CFrame.new(-9605.98, 144.5, 6350.27), -- #22
    CFrame.new(-9705.44, 146.2, 6150.88), -- #23

    -- === CAKE QUEEN ISLAND (суша) ===
    CFrame.new(-709.31, 381.6, -11011.39), -- #24
    CFrame.new(-580.55, 380.9, -10840.22), -- #25
    CFrame.new(-840.77, 382.2, -11180.55), -- #26


    -- === MANSION / HYDRA PASS AREA ===
    CFrame.new(-12240.55, 332.0, -9850.77), -- #31
    CFrame.new(-11980.33, 332.0, -9450.88), -- #32
    CFrame.new(-11800.77, 332.0, -10120.55), -- #33

    -- === HYDRA ISLAND (новые ТОЛЬКО суша!) ===
    CFrame.new(-17100.55, 210.3, 1380.88), -- #34
    CFrame.new(-16910.33, 198.0, 1050.22), -- #36

    -- === FLOATING TURTLE (новые ТОЛЬКО суша!) ===
    CFrame.new(-10943.77, 333.4, -9128.55), -- #37
    CFrame.new(-11320.22, 379.3, -10010.33), -- #38
    CFrame.new(-11600.11, 450.2, -10340.44), -- #39
    CFrame.new(-11220.88, 390.8, -9600.77), -- #40
}
-- Исходные номера сохранены для логов и адресных настроек маршрута.
local Yama2PatrolPointIds = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 31, 32, 33, 34, 36, 37, 38, 39, 40}


-- Координаты из mob-spawns.json; наличие спавна не означает наличие HazeESP.
local Yama2ExtraSpawns = {
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1980.43701171875, 34.665008544921875, -12983.8408203125)}, -- D1
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1828.801025390625, 34.665008544921875, -12699.4384765625)}, -- D2
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1774.0780029296875, 34.665008544921875, -12850.4521484375)}, -- D3
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1847.177978515625, 34.665008544921875, -13132.50390625)}, -- D4
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1759.2860107421875, 34.665008544921875, -12994.83984375)}, -- D5
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1720.8509521484375, 34.665008544921875, -13087.125)}, -- D6
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1531.4110107421875, 35.21900939941406, -12132.439453125)}, -- D7
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1418.510986328125, 35.21900939941406, -12255.71875)}, -- D8
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1693.97998046875, 35.21900939941406, -12436.84375)}, -- D9
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1471.1280517578125, 35.21900939941406, -12436.84375)}, -- D10
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1736.5439453125, 35.21900939941406, -12249.060546875)}, -- D11
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1332.675048828125, 24.343002319335938, -14327.3603515625)}, -- D12
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1428.1529541015625, 36.40699768066406, -14637.896484375)}, -- D13
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1378.656982421875, 38.02400207519531, -14802.8837890625)}, -- D14
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1440.3260498046875, 32.49299621582031, -14435.9345703125)}, -- D15
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1226.7869873046875, 36.300994873046875, -14777.587890625)}, -- D16
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1255.7989501953125, 33.46699523925781, -14507.0966796875)}, -- D17
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(220.3780059814453, 26.582000732421875, -12913.9658203125)}, -- D18
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(47.923004150390625, 25.582000732421875, -13029.240234375)}, -- D19
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(-72.12899780273438, 25.582000732421875, -12940.32421875)}, -- D20
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(166.82000732421875, 25.582000732421875, -13035.345703125)}, -- D21
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(52.99800109863281, 26.582000732421875, -12851.67578125)}, -- D22
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(833.197998046875, 25.582000732421875, -12671.404296875)}, -- D23
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(701.31201171875, 25.582000732421875, -12708.21484375)}, -- D24
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(717.5150146484375, 25.582000732421875, -12557.6708984375)}, -- D25
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(806.958984375, 25.582000732421875, -12773.078125)}, -- D26
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(598.8330078125, 25.582000732421875, -12395.12109375)}, -- D27
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(582.8289794921875, 25.582000732421875, -12550.7041015625)}, -- D28
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(-128.6699981689453, 26.225006103515625, -12249.8134765625)}, -- D29
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(-125.00700378417969, 26.225006103515625, -12345.80859375)}, -- D30
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(167.97900390625, 26.225006103515625, -12238.8740234375)}, -- D31
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(6.332000732421875, 26.225006103515625, -12305.208984375)}, -- D32
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(34.84400939941406, 26.225006103515625, -12169.6630859375)}, -- D33
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2423.39892578125, 37.0050048828125, -12265.7666015625)}, -- D34
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2464.47705078125, 37.0050048828125, -12049.9326171875)}, -- D35
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2499.1689453125, 37.0050048828125, -12165.0185546875)}, -- D36
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2212.889892578125, 37.0050048828125, -11969.2568359375)}, -- D37
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2246.3740234375, 37.0050048828125, -12126.94140625)}, -- D38
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2321.7119140625, 37.0050048828125, -12216.7841796875)}, -- D39
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2342.873046875, 37.0050048828125, -12009.23828125)}, -- D40
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10824.5439453125, -2087.294677734375, 9357.2314453125)}, -- D41
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10733.1787109375, -2087.297119140625, 9411.109375)}, -- D42
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10646.8447265625, -2087.3017578125, 9304.1689453125)}, -- D43
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10703.7099609375, -2087.296630859375, 9255.3818359375)}, -- D44
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10839.4765625, -2087.299072265625, 9486.078125)}, -- D45
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6582.80517578125, 521.322998046875, 505.2640075683594)}, -- D46
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6948.4580078125, 482.8789978027344, 185.0229949951172)}, -- D47
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6668.76220703125, 481.37701416015625, 329.12200927734375)}, -- D48
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6762.4970703125, 481.37701416015625, 110.77000427246094)}, -- D49
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6818.5888671875, 482.8789978027344, 512.7269897460938)}, -- D50
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6615.23193359375, 52.34400939941406, -978.9359741210938)}, -- D51
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6709.76416015625, 52.34400939941406, -1139.030029296875)}, -- D52
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6998.794921875, 53.73100280761719, -519.4089965820312)}, -- D53
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6473.1640625, 52.34400939941406, -1231.7779541015625)}, -- D54
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6919.080078125, 57.73100280761719, -940.8389892578125)}, -- D55
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(7217.787109375, 56.57000732421875, -680.75)}, -- D56
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10117.947265625, 332.6029968261719, -8174.68603515625)}, -- D57
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10523.755859375, 332.6029968261719, -8597.5888671875)}, -- D58
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10223.1142578125, 332.6029968261719, -8482.5458984375)}, -- D59
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10853.8564453125, 332.6029968261719, -8425.240234375)}, -- D60
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10603.64453125, 332.6029968261719, -8309.1259765625)}, -- D61
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10391.73828125, 332.6029968261719, -8212.2763671875)}, -- D62
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13345.5419921875, 332.22601318359375, -7630.7578125)}, -- D63
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13279.54296875, 332.22601318359375, -7897.7578125)}, -- D64
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13600.54296875, 332.22601318359375, -7741.7578125)}, -- D65
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13513.54296875, 332.22601318359375, -8008.7578125)}, -- D66
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13105.54296875, 332.22601318359375, -7705.7568359375)}, -- D67
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13651.54296875, 332.22601318359375, -7894.7578125)}, -- D68
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5307.18994140625, 10.304000854492188, 427.5159912109375)}, -- D69
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5192.47021484375, 10.304000854492188, 438.9729919433594)}, -- D70
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5253.05712890625, 10.304000854492188, 393.9670104980469)}, -- D71
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5306.24609375, 10.304000854492188, 490.10400390625)}, -- D72
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5206.94580078125, 10.304000854492188, 496.4630126953125)}, -- D73
    {Name = "Grand Devotee [Lv. 2725]", CFrame = CFrame.new(9608.927734375, -1994.3975830078125, 9956.375)}, -- D74
    {Name = "Grand Devotee [Lv. 2725]", CFrame = CFrame.new(9719.8828125, -1989.8616943359375, 10134.220703125)}, -- D75
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2251.575927734375, 51.00999450683594, -13033.3974609375)}, -- D76
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2263.35400390625, 51.00999450683594, -12711.3916015625)}, -- D77
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2389.22900390625, 51.00999450683594, -13018.3349609375)}, -- D78
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2369.090087890625, 51.00999450683594, -12807.921875)}, -- D79
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2100.705078125, 51.00999450683594, -12720.9658203125)}, -- D80
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2151.3779296875, 51.00999450683594, -13033.3974609375)}, -- D81
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9854.435546875, -1995.0880126953125, 9963.9375)}, -- D82
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9886.435546875, -1995.0880126953125, 9629.9375)}, -- D83
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9778.435546875, -1995.0880126953125, 9876.9375)}, -- D84
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9778.435546875, -1995.0880126953125, 9720.9375)}, -- D85
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9835.435546875, -1995.0880126953125, 9533.9375)}, -- D86
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4456.4228515625, 1008.4530029296875, 418.8370056152344)}, -- D87
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4581.51904296875, 1003.1519775390625, 704.93701171875)}, -- D88
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4462.65283203125, 1005.1019897460938, 551.0059814453125)}, -- D89
    {Name = "Hydra Leader [Lv. 1675] [Boss]", CFrame = CFrame.new(5888.77392578125, 1020.1489868164062, -117.81500244140625)}, -- D90
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-966.2890014648438, 64.55900573730469, -10973.5576171875)}, -- D91
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-931.7449951171875, 64.55900573730469, -11146.73046875)}, -- D92
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-797.031005859375, 64.55900573730469, -10790.724609375)}, -- D93
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-1109.2869873046875, 64.55900573730469, -10931.265625)}, -- D94
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-502.4100036621094, 64.55900573730469, -10873.794921875)}, -- D95
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-715.4340209960938, 64.55900573730469, -10920.435546875)}, -- D96
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-366.81298828125, 64.65299987792969, -11094.4228515625)}, -- D97
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-657.5499877929688, 129.74099731445312, -11215.7919921875)}, -- D98
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-675.0969848632812, 67.66700744628906, -11371.724609375)}, -- D99
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-528.7490234375, 65.47900390625, -11348.9228515625)}, -- D100
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-883.6300048828125, 70.14100646972656, -11485.525390625)}, -- D101
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-770.4149780273438, 125.61100769042969, -11159.8408203125)}, -- D102
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16991.73046875, 12.766998291015625, -186.18299865722656)}, -- D103
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16883.048828125, 23.347000122070312, -250.87399291992188)}, -- D104
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16736.21875, 22.171005249023438, -131.7209930419922)}, -- D105
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16661.57421875, 57.37200927734375, -252.96299743652344)}, -- D106
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16905.3046875, 13.093994140625, -73.50700378417969)}, -- D107
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16735.67578125, 23.34600830078125, 1110.5849609375)}, -- D108
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16940.798828125, 14.1929931640625, 1070.865966796875)}, -- D109
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16901.23046875, 12.451004028320312, 969.968994140625)}, -- D110
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16787.3203125, 25.205001831054688, 992.1320190429688)}, -- D111
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16618.74609375, 58.37800598144531, 1099.509033203125)}, -- D112
    {Name = "Isle Outlaw [Lv. 2450]", CFrame = CFrame.new(-16433.71875, 57.22100830078125, -195.47300720214844)}, -- D113
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11612.466796875, 335.8219909667969, -10489.4091796875)}, -- D114
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11708.431640625, 331.875, -10700.0517578125)}, -- D115
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11918.103515625, 332.51800537109375, -10744.08984375)}, -- D116
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12306.3486328125, 331.0719909667969, -10352.8779296875)}, -- D117
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11902.2734375, 331.2919921875, -10432.0673828125)}, -- D118
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12321.3115234375, 331.43701171875, -10669.2548828125)}, -- D119
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12142.458984375, 331.6029968261719, -10419.9111328125)}, -- D120
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10170.90234375, 141.1750030517578, 6159.626953125)}, -- D121
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10293.1015625, 152.9530029296875, 5960.93017578125)}, -- D122
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10184.1015625, 152.9530029296875, 5741.93017578125)}, -- D123
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-9956.1015625, 140.9530029296875, 5966.93017578125)}, -- D124
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10061.90234375, 140.1750030517578, 6038.626953125)}, -- D125
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10205.1015625, 151.9530029296875, 5861.93017578125)}, -- D126
    {Name = "Longma [Lv. 2000] [Boss]", CFrame = CFrame.new(-10156.22265625, 337.77801513671875, -9445.865234375)}, -- D127
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(3222.4169921875, 75.61000061035156, -7820.55712890625)}, -- D128
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2685.39990234375, 75.61000061035156, -8066.0498046875)}, -- D129
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2995.3798828125, 75.61000061035156, -8054.45703125)}, -- D130
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2497.77490234375, 81.84700012207031, -7356.93896484375)}, -- D131
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2367.907958984375, 75.61000061035156, -7794.9560546875)}, -- D132
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2577.25390625, 75.61000061035156, -7739.8720703125)}, -- D133
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3753.5029296875, 123.91200256347656, -7403.22021484375)}, -- D134
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3465.18408203125, 123.91200256347656, -7181.7841796875)}, -- D135
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3761.81005859375, 123.91200256347656, -6823.52197265625)}, -- D136
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3920.06103515625, 146.2259979248047, -7175.2060546875)}, -- D137
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3973.738037109375, 123.91200256347656, -6931.93701171875)}, -- D138
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13417.6435546875, 391.3940124511719, -9962.2958984375)}, -- D139
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13337.8818359375, 472.06201171875, -9698.6611328125)}, -- D140
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13198.6435546875, 391.3940124511719, -9602.2958984375)}, -- D141
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13556.078125, 391.3940124511719, -9735.9443359375)}, -- D142
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13270.8818359375, 472.06201171875, -9860.6611328125)}, -- D143
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13075.6435546875, 391.3940124511719, -9890.2958984375)}, -- D144
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13514.8681640625, 403.40399169921875, -9866.51953125)}, -- D145
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13320.0302734375, 519.10302734375, -6785.01806640625)}, -- D146
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13456.0498046875, 469.4330139160156, -7039.9638671875)}, -- D147
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13221.0302734375, 519.10302734375, -6902.01806640625)}, -- D148
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13732.0478515625, 469.4330139160156, -6826.96484375)}, -- D149
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13221.03125, 519.10302734375, -6689.01611328125)}, -- D150
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13876.0478515625, 469.4330139160156, -7009.96484375)}, -- D151
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11129.7890625, -2007.7989501953125, 10051.47265625)}, -- D152
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(10861.970703125, -2006.6168212890625, 10245.21484375)}, -- D153
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11003.326171875, -2007.0257568359375, 10225.0625)}, -- D154
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11111.55078125, -2007.3404541015625, 10201.5078125)}, -- D155
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(10924.234375, -1998.9224853515625, 10121.0537109375)}, -- D156
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1874.362060546875, 37.22200012207031, -10596.576171875)}, -- D157
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2395.1240234375, 87.37600708007812, -10456.306640625)}, -- D158
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2247.47607421875, 87.322998046875, -10440.8681640625)}, -- D159
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1993.406005859375, 37.22200012207031, -10682.9052734375)}, -- D160
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1996.0699462890625, 37.22200012207031, -10496.9267578125)}, -- D161
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2311.987060546875, 87.322998046875, -10609.3427734375)}, -- D162
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2377.282958984375, 37.951995849609375, -10308.21875)}, -- D163
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2250.19091796875, 8.854995727539062, -9948.8388671875)}, -- D164
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2294.248046875, 37.23699951171875, -10176.12109375)}, -- D165
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2065.347900390625, 34.951995849609375, -10066.810546875)}, -- D166
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2078.091064453125, 12.854995727539062, -9997.103515625)}, -- D167
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-1924.0009765625, 37.272003173828125, -10199.6630859375)}, -- D168
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-1865.427001953125, 8.854995727539062, -10086.232421875)}, -- D169
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-62.602996826171875, 55.48699951171875, 5803.47119140625)}, -- D170
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-593.177001953125, 55.48699951171875, 5511.45703125)}, -- D171
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-751.5700073242188, 55.48199462890625, 5637.533203125)}, -- D172
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-543.8140258789062, 56.69200134277344, 5653.96923828125)}, -- D173
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-232.9199981689453, 57.042999267578125, 5757.8330078125)}, -- D174
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-118.80900573730469, 55.48699951171875, 5649.169921875)}, -- D175
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(40.05999755859375, 85.27200317382812, 6114.2978515625)}, -- D176
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-188.14300537109375, 84.70899963378906, 6337.041015625)}, -- D177
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-185.6929931640625, 84.70899963378906, 6103.626953125)}, -- D178
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-54.811004638671875, 83.77000427246094, 5947.8408203125)}, -- D179
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-739.5330200195312, 84.63400268554688, 5833.05712890625)}, -- D180
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-903.1690063476562, 84.63400268554688, 5891.01123046875)}, -- D181
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-666.77099609375, 84.94400024414062, 6008.337890625)}, -- D182
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-852.8909912109375, 69.99700927734375, 6175.2958984375)}, -- D183
    {Name = "Posessed Mummy [Lv. 2050]", CFrame = CFrame.new(-9759.3515625, 26.9530029296875, 6051.97412109375)}, -- D184
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4452.81689453125, 1220.821044921875, 698.9119873046875)}, -- D185
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4674.9267578125, 1134.8270263671875, 996.3090209960938)}, -- D186
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4443.046875, 1237.0240478515625, 335.8599853515625)}, -- D187
}
-- Точки со скриншота перенесены в основной маршрут перед остальными D-точками.
-- Справочник спавнов остаётся неизменным для определения места убийства.
local Yama2MainSpawnIds = {60, 49, 47, 48}
local Yama2MainSpawnSet = {}
for _, i in ipairs(Yama2MainSpawnIds) do
    local spawn = Yama2ExtraSpawns[i]
    Yama2MainSpawnSet[i] = true
    table.insert(Yama2PatrolPoints, spawn.CFrame)
    table.insert(Yama2PatrolPointIds, "D"..i.." / "..spawn.Name)
end
for i, spawn in ipairs(Yama2ExtraSpawns) do
    if not Yama2MainSpawnSet[i] then
        table.insert(Yama2PatrolPoints, spawn.CFrame)
        table.insert(Yama2PatrolPointIds, "D"..i.." / "..spawn.Name)
    end
end

-- Приоритетные спавны со скриншотов; переносим, не дублируем в конце маршрута.
for priority, spawnId in ipairs({172, 173, 171}) do
    local label = "D"..spawnId.." / "..Yama2ExtraSpawns[spawnId].Name
    for index, id in ipairs(Yama2PatrolPointIds) do
        if id == label then
            table.insert(Yama2PatrolPoints, priority, table.remove(Yama2PatrolPoints, index))
            table.insert(Yama2PatrolPointIds, priority, table.remove(Yama2PatrolPointIds, index))
            break
        end
    end
end

-- Tushita Q1 (BoatQuest)
local TushitaQ1Points = {
    CFrame.new(-9546.990234375, 21.139892578125, 4686.1142578125),
    CFrame.new(-9533.2392578125, 7.254445552825928, -8372.69921875),
    CFrame.new(-6032.48486, 16.7328072, -2044.63171),
}

-- Tushita Q2
local TushitaQ2Center         = CFrame.new(-5539.3115, 313.8005, -2972.3723)
local TushitaQ2InZoneRadius   = 500
local TushitaQ2MaxMobDistance = 2000

-- Tushita Q3 (Cake Queen + HeavenlyDimension)
local CakeQueenIsland = CFrame.new(-709.3132934570312, 381.6005859375, -11011.396484375)
local CakeQueenOffset = CFrame.new(0, 20, -3)

-- Финальный этап CDK после шести фрагментов.
local CDKPrepPos = CFrame.new(-12389.3994, 603.632812, -6596.36475)
local CDKAltarPos = CFrame.new(-12361.7060546875, 603.3547973632812, -6550.5341796875)
local CDKAfterPos = CFrame.new(-12253.5419921875, 598.8999633789062, -6546.8388671875)

-- ---- 02_core.lua ----
------------------------------------------------------------
-- 02 CORE: services, state, UI-bridge, remotes
------------------------------------------------------------

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace         = game:GetService("Workspace")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local VirtualUser       = game:GetService("VirtualUser")
local VirtualInput      = game:GetService("VirtualInputManager")
local HttpService       = game:GetService("HttpService")
local Lighting          = game:GetService("Lighting")
local TeleportService   = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local LP          = LocalPlayer
local unpack      = table.unpack or unpack

local Remotes = ReplicatedStorage:WaitForChild("Remotes", 30)
local remote  = Remotes and Remotes:WaitForChild("CommF_", 30)

local First_Sea, Second_Sea, Third_Sea = false, false, false
do
    local id = game.PlaceId
    if id == 2753915549 then First_Sea = true
    elseif id == 4442272183 then Second_Sea = true
    elseif id == 7449423635 then Third_Sea = true end
end

--========================================================
-- СОСТОЯНИЯ (движок Auto CDK + фичи хаба)
--========================================================
local AutoCDK         = false
local CurrentStage    = -1
local NeedMastery     = true
local DoorOpened      = false
local IsTeleporting   = false
local StopTween       = false
local NoclipEnabled   = false
local AutoYama1, AutoYama2, AutoYama3 = false, false, false
local AutoTushita1, AutoTushita2, AutoTushita3 = false, false, false
local AutoCDKFinal    = false
local CDKFinalStarted = false
local LastMasteryCheck = 0
local Yama2PatrolIndex, Yama2PatrolHold, Yama2LastPatrolHop = 1, 0, 0
local Yama2IsFighting = false
local HazeStats = {Total = 0, Rows = {}, Order = {}, Watching = {}}
local BonesCount, RollsUsed, IsFightingBones, lastRollAttempt = 0, 0, false, 0
local HasHallow, RollWindowStart = false, os.time()
local T3_HeavenlyStage, T3_HeavenlyWaitSince, T3_HeavenlyInstance = 0, nil, nil
local CDKTrialModule = {}
local lastTickError  = {}

-- Общие флаги фич
local Flags = {
    AntiAFK = true,
    AntiKick = false,
    NoClip = false,
    InfiniteJump = false,
    WalkOnWater = false,
    RemoveFog = false,
    WhiteScreen = false,
    DodgeNoCD = false,
    InfEnergy = false,
    InfGeppo = false,
    InfSoru = false,
    AlwaysDay = false,
    HideNotification = false,
    DisableAudio = false,
    BusoHaki = true,
    KenHaki = false,
    AutoSetSpawn = false,
    FastAttack = false,
    BringMob = true,
    BypassTP = false,
    EnablePvp = false,
}

------------------------------------------------------------
-- УТИЛИТЫ
------------------------------------------------------------
function round(n) return math.floor((tonumber(n) or 0) + 0.5) end

local function InvokeComm(...)
    if not remote then return nil end
    local args = table.pack(...)
    local ok, res = pcall(function()
        return remote:InvokeServer(unpack(args, 1, args.n))
    end)
    if ok then return res end
    return nil
end

local Net = {Attack = nil, Hit = nil, Gun = nil, GetAll = nil}
local function RefreshNet()
    local mods = ReplicatedStorage:FindFirstChild("Modules")
    local net  = mods and mods:FindFirstChild("Net")
    if not net then return false end
    Net.Attack = net:FindFirstChild("RE/RegisterAttack") or Net.Attack
    Net.Hit    = net:FindFirstChild("RE/RegisterHit")    or Net.Hit
    Net.Gun    = net:FindFirstChild("RE/ShootGunEvent")  or Net.Gun
    Net.GetAll = net:FindFirstChild("RF/GetAllItemValues") or Net.GetAll
    return Net.Attack ~= nil and Net.Hit ~= nil
end
task.spawn(function()
    while task.wait(3) do
        pcall(RefreshNet)
    end
end)

function AutoClick() end
function AutoClick2()
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(1280, 672))
    end)
end

-- ---- 02_core_b.lua ----

------------------------------------------------------------
-- ЛОГ / СТАТУС / HAZE (мост движок CDK <-> новый UI)
------------------------------------------------------------
local UI = {
    Closed = false, Connections = {}, CollisionState = {}, FollowLogs = true, Minimized = false,
    StatusLabel = nil, AFLabel = nil, FragmentFill = nil, YamaValue = nil, YamaFill = nil,
    TushitaValue = nil, TushitaFill = nil, HazeTotal = nil, HazeRows = nil,
    LogText = nil, LogHolder = nil, RefreshLogs = nil, RenderRunning = nil, LastStatus = nil,
}
local GuiAlive = true
local StatusLogs = {}
local MaxLogs = 250

function UI.RestoreCollision()
    for part, canCollide in pairs(UI.CollisionState) do
        if part.Parent then pcall(function() part.CanCollide = canCollide end) end
    end
    UI.CollisionState = {}
end

function AddLog(msg)
    local line = "["..os.date("%H:%M:%S").."] "..tostring(msg)
    table.insert(StatusLogs, 1, line)
    if #StatusLogs > MaxLogs then table.remove(StatusLogs) end
    if UI.RefreshLogs then UI.RefreshLogs() end
    pcall(print, line)
end

local function UpdateStatus(text)
    if UI.Closed then return end
    if UI.StatusLabel then UI.StatusLabel.Text = tostring(text) end
    if UI.LastStatus ~= text then
        UI.LastStatus = text
        AddLog("Статус: "..tostring(text))
    end
end

local function UpdateAFLabel(count)
    if UI.AFLabel then UI.AFLabel.Text = (count ~= nil and tostring(count) or "?").." / 6" end
    if UI.FragmentFill then
        UI.FragmentFill.Size = UDim2.fromScale(math.clamp((count or 0) / 6, 0, 1), 1)
    end
end

local function UpdateMasteryLabel(yamaM, tushM)
    for _, item in ipairs({{UI.YamaValue, UI.YamaFill, yamaM}, {UI.TushitaValue, UI.TushitaFill, tushM}}) do
        if item[1] then item[1].Text = item[3] ~= nil and tostring(item[3]) or "?" end
        if item[2] then item[2].Size = UDim2.fromScale(math.clamp((item[3] or 0) / MasteryTarget, 0, 1), 1) end
    end
end

function UI.ClearHazeWatchers()
    for target, watch in pairs(HazeStats.Watching) do
        for _, connection in ipairs(watch.Connections) do
            pcall(function() connection:Disconnect() end)
        end
        HazeStats.Watching[target] = nil
    end
end

function UI.RefreshHazeStats()
    if UI.Closed then return end
    if UI.HazeTotal then UI.HazeTotal.Text = "Убито HAZE: "..HazeStats.Total end
    if not UI.HazeRows then return end
    local lines = {}
    for _, key in ipairs(HazeStats.Order) do
        local row = HazeStats.Rows[key]
        table.insert(lines, row.Count.." x "..row.Name.."\n   "..row.Location)
    end
    UI.HazeRows.Text = #lines > 0 and table.concat(lines, "\n\n") or "Пока нет подтверждённых убийств."
end

function UI.WatchHaze(target, hum, position)
    if HazeStats.Watching[target] then return HazeStats.Watching[target] end
    local location, nearest = nil, math.huge
    for i, spawn in ipairs(Yama2ExtraSpawns) do
        local distance = (spawn.CFrame.Position - position).Magnitude
        if distance < nearest then
            nearest = distance
            local p = spawn.CFrame.Position
            location = string.format("D%d / %s / XYZ %.0f / %.0f / %.0f", i, spawn.Name, p.X, p.Y, p.Z)
        end
    end
    if nearest > 600 then
        location = string.format("XYZ %.0f / %.0f / %.0f", position.X, position.Y, position.Z)
    end
    local watch = {Connections = {}, Armed = false, Counted = false}
    local name = target.Name
    local function confirmDeath()
        if watch.Counted or not watch.Armed or hum.Health > 0
            or not AutoCDK or not AutoYama2 or UI.Closed then return end
        watch.Counted = true
        local key = name.." @ "..location
        if not HazeStats.Rows[key] then
            HazeStats.Rows[key] = {Name = name, Location = location, Count = 0}
            table.insert(HazeStats.Order, key)
        end
        HazeStats.Rows[key].Count = HazeStats.Rows[key].Count + 1
        HazeStats.Total = HazeStats.Total + 1
        UI.RefreshHazeStats()
        AddLog("HAZE убит: "..name.." / "..location.."; всего "..HazeStats.Total)
    end
    table.insert(watch.Connections, hum.Died:Connect(confirmDeath))
    table.insert(watch.Connections, target.AncestryChanged:Connect(function()
        if target.Parent then return end
        confirmDeath()
        for _, connection in ipairs(watch.Connections) do pcall(function() connection:Disconnect() end) end
        HazeStats.Watching[target] = nil
    end))
    watch.ConfirmDeath = confirmDeath
    HazeStats.Watching[target] = watch
    return watch
end

-- ---- 02_core_c.lua ----

------------------------------------------------------------
-- БОЕВОЙ ГЕЙТ + ПЕРЕМЕЩЕНИЕ (Tween)
------------------------------------------------------------
local function ClampFlightCFrame(target)
    local lift = MinFlightHeight - target.Position.Y
    if lift > 0 then return target + Vector3.new(0, lift, 0) end
    return target
end

-- Хелперы позиций (безопасно для Model/Part/Character)
function MyRootPos()
    local char = game:GetService("Players").LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp and hrp:IsA("BasePart") then return hrp.Position end
    return Vector3.zero
end

function ESPosition(inst)
    if not inst then return Vector3.zero end
    if inst:IsA("BasePart") then return inst.Position end
    if inst:IsA("Model") then
        local ok, cf = pcall(function() return inst:GetPivot() end)
        if ok and cf then return cf.Position end
        local part = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart")
        if part then return part.Position end
    end
    local part = inst:FindFirstChildWhichIsA("BasePart")
    if part then return part.Position end
    return Vector3.zero
end

-- Атака разрешена, если активен Auto CDK либо любой фарм/бой хаба
local function CombatActive()
    return AutoCDK or Flags.FastAttack
        or (LevelFarmQuest == true) or (LevelFarmNoQuest == true)
        or (SelectMonster_Quest_Farm == true) or (SelectMonster_NoQuest_Farm == true)
        or (Nearest_Farm == true) or (Farm_Bone == true) or (Farm_Ectoplasm == true)
end

-- Скорость движения хаба (stud/сек). Выше ~200 игра начинает откидывать персонажа
MoveSpeed = 160
local MaxStepDistance = 180
local _hubTween = nil
local _lastTweenAt = 0

--// Tween игрока: плавно и отрезками (защита от откидывания анти-читом)
function Tween(P1)
    if not P1 then return end
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local from = hrp.CFrame
    local delta = P1.Position - from.Position
    local distance = delta.Magnitude
    if distance < 1 then
        hrp.CFrame = P1
        return
    end
    local now = tick()
    if now - _lastTweenAt < 0.08 then return end
    _lastTweenAt = now
    local speed = math.clamp(tonumber(MoveSpeed) or 160, 20, 220)
    local goal
    if distance > MaxStepDistance then
        local pos = from.Position + delta.Unit * MaxStepDistance
        goal = CFrame.new(pos) * (from - from.Position)
        distance = MaxStepDistance
    else
        goal = P1
    end
    if _hubTween then pcall(function() _hubTween:Cancel() end) end
    _hubTween = TweenService:Create(hrp,
        TweenInfo.new(math.max(distance / speed, 0.05), Enum.EasingStyle.Linear),
        {CFrame = goal})
    _hubTween:Play()
    if _G.StopTween then _hubTween:Cancel() end
end

--// TP2: твин + ожидание прибытия
function TP2(P1)
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not (hrp and P1) then return end
    local distance = (P1.Position - hrp.Position).Magnitude
    Tween(P1)
    _G.Clip2 = true
    task.wait(math.max(distance / math.max(MoveSpeed, 1), 0.01))
    _G.Clip2 = false
end

--// Bypass Teleport: телепорт через респавн головы на дальних дистанциях
function BTP(Tarpos)
    if not Tarpos then return end
    local char = LP.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    local head = char and char:FindFirstChild("Head")
    if not hrp then return end
    local distance = (Tarpos.Position - hrp.Position).Magnitude
    if distance > 2000 and head then
        char = LP.Character
        head = char and char:FindFirstChild("Head")
        if head then head:Destroy() end
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame = Tarpos end
        InvokeComm("SetSpawnPoint")
        task.wait(1)
        char = LP.Character
        root = char and char:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame = Tarpos end
        InvokeComm("SetSpawnPoint")
        task.wait(7)
    else
        Tween(Tarpos)
    end
end

function CancelTween(state)
    if not state then
        _G.StopTween = true
        task.wait(0.1)
        local char = LP.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then Tween(hrp.CFrame) end
        task.wait(0.1)
        _G.StopTween = false
    end
end

------------------------------------------------------------
-- ФОНОВЫЕ ЦИКЛЫ (noclip, anti-afk, haki и пр.)
------------------------------------------------------------
spawn(function()
    while task.wait(0.1) and GuiAlive do
        if NoclipEnabled or Flags.NoClip then
            local char = LP.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if UI.CollisionState[part] == nil then UI.CollisionState[part] = part.CanCollide end
                        part.CanCollide = false
                    end
                end
            end
        elseif next(UI.CollisionState) then
            UI.RestoreCollision()
        end
    end
end)

LP.Idled:Connect(function()
    if not Flags.AntiAFK then return end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end)

spawn(function()
    while task.wait(60) and GuiAlive do
        if Flags.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end
end)

spawn(function()
    while task.wait(0.3) and GuiAlive do
        pcall(function()
            local char = LP.Character
            if not char then return end
            if Flags.BusoHaki and not char:FindFirstChild("HasBuso") then
                InvokeComm("Buso")
            end
            if Flags.KenHaki and not char:FindFirstChild("Highlight") then
                VirtualInput:SendKeyEvent(true, "K", false, game)
                task.wait(0.1)
                VirtualInput:SendKeyEvent(false, "K", false, game)
            end
            if Flags.AutoSetSpawn then InvokeComm("SetSpawnPoint") end
        end)
    end
end)

spawn(function()
    while task.wait(1) and GuiAlive do
        pcall(function()
            if Flags.AlwaysDay then Lighting.ClockTime = 12 end
            if Flags.RemoveFog then Lighting.FogEnd = 9e9 end
        end)
    end
end)

-- ---- 03_attack.lua ----
local function GetFarmWeaponName()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local fallback
    for _, container in pairs({char, backpack}) do
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Melee" then
                if string.lower(tool.Name) == string.lower(WeaponName) then return tool.Name end
                fallback = fallback or tool.Name
            end
        end
    end
    return fallback
end

local AttackModule = { LastAttack = 0, LastError = 0, _combo = 0 }

function AttackModule:GetCombatCFrame(enemyModel, targetRoot, offset)
    return ClampFlightCFrame(targetRoot.CFrame * (offset or FarmOffset))
end

do
local M, LP, RS = AttackModule, LocalPlayer, ReplicatedStorage
M._core = {
    info = function(...) AddLog("Атака: " .. table.concat({...}, " ")) end,
    warn = function(...) AddLog("Атака: " .. table.concat({...}, " ")) end,
}
local function net()
    local mods = RS:FindFirstChild("Modules")
    local n = mods and mods:FindFirstChild("Net")
    if not n then return end
    return n:FindFirstChild("RE/RegisterAttack"), n:FindFirstChild("RE/RegisterHit")
end
local function isFishingRod(t)
    if not t then return false end
    local tip = t.ToolTip
    return (tip and (tostring(tip):find("Fishing") or tostring(tip):find("Rod"))) or t.Name:find("Rod") ~= nil
end
-- A fishing rod hijacks the RegisterAttack hook, so hits never land: unequip it before attacking.
local function ensureNotRod()
    local ch = LP.Character
    local eq = ch and ch:FindFirstChildOfClass("Tool")
    if eq and isFishingRod(eq) then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum:UnequipTools() end) end
    end
end

-- Steal a valid hitId from the game's own RegisterHit call. A forged id is rejected on fresh
-- accounts, so we hook __namecall and read the real one the client sends.
function M.installCapture()
    if M._hooked then return end
    if not (hookmetamethod and getnamecallmethod and checkcaller and newcclosure) then
        if M._core then M._core.warn("no hook API: hitId capture unavailable") end
        return
    end
    local _, RegisterHit = net()
    M._capturing = true
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        if GuiAlive and M._capturing and not checkcaller() and getnamecallmethod() == "FireServer" and self == RegisterHit then
            local a = table.pack(...)
            if a[4] ~= nil then M.lastHitId = a[4]
            elseif a.n == 1 and type(a[1]) == "string" then M.lastHitId = a[1] end
        end
        return old(self, ...)
    end))
    M._hooked = true
end

local function isRaidChip(t) return t.Name:find("Microchip") ~= nil end
local function reequipWeapon()
    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local tool = ch:FindFirstChildOfClass("Tool")
    if tool and (isFishingRod(tool) or isRaidChip(tool)) then tool = nil end
    if not tool then
        local bp = LP:FindFirstChild("Backpack")
        if bp then for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and not isFishingRod(t) and not isRaidChip(t) then tool = t; break end
        end end
    end
    if tool then
        pcall(function() hum:UnequipTools() end)
        task.wait(0.15)
        pcall(function() hum:EquipTool(tool) end)
    end
end
function M.setupHitId()
    M.installCapture()
    M.SetupThread = task.spawn(function()
        local character = LP.Character
        ensureNotRod()
        reequipWeapon()
        task.wait(0.5)
        if not GuiAlive or not CombatActive() or LP.Character ~= character then return end
        if M.lastHitId then
            if M._core then M._core.info("hitId captured", tostring(M.lastHitId)) end
            return
        end
        local _, RegisterHit = net()
        if RegisterHit then
            local id = tostring(LP.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15)
            pcall(function() RegisterHit:FireServer(id) end)
            M.lastHitId = id
            if M._core then M._core.warn("hitId fallback generated", tostring(id)) end
        end
    end)
end

function M.attackOnce(enemy)
    ensureNotRod()
    local RegisterAttack, RegisterHit = net()
    if not (RegisterAttack and RegisterHit and enemy) then return end
    local part = enemy:FindFirstChild("HumanoidRootPart") or enemy.PrimaryPart
        or enemy:FindFirstChildWhichIsA("BasePart")
    if not part then return end
    M._combo = (M._combo % 4) + 1
    RegisterAttack:FireServer(0.4, M._combo)
    RegisterHit:FireServer(part, {}, nil, M.lastHitId)   -- 4th arg = captured hitId; without it the hit is ignored
end

end

function AttackModule:AttackEnemyModel(enemyModel, weaponName)
    if not GuiAlive or not CombatActive() or StopTween or not enemyModel or not enemyModel.Parent then return false end
    local char = LocalPlayer.Character
    local playerHum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hrp = enemyModel:FindFirstChild("HumanoidRootPart") or enemyModel.PrimaryPart
        or enemyModel:FindFirstChildWhichIsA("BasePart")
    local hum = enemyModel:FindFirstChildOfClass("Humanoid")
    local tool = char and char:FindFirstChildOfClass("Tool")
    if weaponName and char then
        tool = nil
        for _, candidate in ipairs(char:GetChildren()) do
            if candidate:IsA("Tool") and string.lower(candidate.Name) == string.lower(weaponName) then
                tool = candidate
                break
            end
        end
    end
    if not (root and playerHum and playerHum.Health > 0 and hrp and hum and hum.Health > 0 and tool) then
        return false
    end
    if (root.Position - hrp.Position).Magnitude > 60 then return false end
    if tool.Name:find("Rod") or tool.Name:find("Microchip")
        or tostring(tool.ToolTip):find("Fishing") or tostring(tool.ToolTip):find("Rod") then return false end

    local ok, result = pcall(function()
        if self.SetupCharacter ~= char then
            if self.SetupThread then pcall(task.cancel, self.SetupThread) end
            self.lastHitId = nil
            self.ReadyAt = tick() + 0.7
            self.setupHitId()
            self.SetupCharacter = char
            return false
        end
        -- Как в рабочем Farm Bones: готовим hitId отдельно и ждём перед первым ударом.
        if tick() < self.ReadyAt or tick() - self.LastAttack < 0.15 then return false end
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if not (net and net:FindFirstChild("RE/RegisterAttack") and net:FindFirstChild("RE/RegisterHit")) then
            return false
        end
        self.attackOnce(enemyModel)
        self.LastAttack = tick()
        return true
    end)
    if not ok and tick() - self.LastError > 3 then
        self.LastError = tick()
        AddLog("Ошибка атаки: "..tostring(result))
    end
    return ok and result
end

-- ---- 04_equip.lua ----
local function AutoHaki()
    local char = LocalPlayer.Character
    if not char then return end
    if not char:FindFirstChild("HasBuso") then
        pcall(function()
            remote:InvokeServer("Buso")
        end)
    end
end

local lastEquipFailLog = 0

local function IsToolEquipped(name)
    if not name then return false end
    local char = LocalPlayer.Character
    if not char then return false end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("Tool") and string.lower(obj.Name) == string.lower(name) then
            return true
        end
    end
    return false
end

local function EquipToolByName(name)
    if not name then
        if tick() - lastEquipFailLog > 3 then
            AddLog("⚠️ Не найден боевой стиль (Melee) в персонаже или рюкзаке.")
            lastEquipFailLog = tick()
        end
        return
    end
    if IsToolEquipped(name) then return end

    local p   = LocalPlayer
    if not p then return end

    local char = p.Character or p.CharacterAdded:Wait()
    local hum  = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local nameLower = string.lower(name)
    local toolFound

    local function findToolIn(container)
        if not container then return nil end
        for _, obj in ipairs(container:GetChildren()) do
            if obj:IsA("Tool") and string.lower(obj.Name) == nameLower then
                return obj
            end
        end
        for _, obj in ipairs(container:GetDescendants()) do
            if obj:IsA("Tool") and string.lower(obj.Name) == nameLower then
                return obj
            end
        end
        return nil
    end

    local backpack = p:FindFirstChild("Backpack")
    if backpack then
        toolFound = findToolIn(backpack)
    end
    if not toolFound and char then
        toolFound = findToolIn(char)
    end

    if toolFound then
        hum:UnequipTools()
        hum:EquipTool(toolFound)
        AddLog("⚔️ Экипирован: "..toolFound.Name)
    else
        if tick() - lastEquipFailLog > 3 then
            AddLog("⚠️ Не удалось найти оружие: "..name)
            lastEquipFailLog = tick()
        end
    end
end

-- ---- 05_move_core.lua ----
local function SimpleTeleport(targetCFrame, label, shouldInterrupt, profile)
    if not AutoCDK or StopTween or IsTeleporting then return false end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 then return false end

    hrp.CFrame = ClampFlightCFrame(hrp.CFrame)
    targetCFrame = ClampFlightCFrame(targetCFrame)
    IsTeleporting = true
    local tween
    local ok, result = pcall(function()
        local speed = math.max(TeleportSpeed, 1)
        local pause = 0
        local route = {}
        local function appendLeg(from, goal)
            local distance = (from.Position - goal.Position).Magnitude
            local segments = profile and math.max(1, math.ceil(distance / math.max(profile.MaxSegmentDistance or 180, 1))) or 1
            for index = 1, segments do
                route[#route + 1] = segments == 1 and goal or from:Lerp(goal, index / segments)
            end
        end
        if profile and profile.Direct then
            speed = math.min(speed, math.max(profile.Speed or speed, 1))
            pause = math.clamp(profile.PauseBetweenSegments or 0, 0, 2)
            appendLeg(hrp.CFrame, targetCFrame)
        elseif profile then
            speed = math.min(speed, math.max(profile.Speed or speed, 1))
            pause = math.clamp(profile.PauseBetweenSegments or 0, 0, 2)
            local start = hrp.CFrame
            local cruiseY = math.max(MinFlightHeight, profile.CruiseHeight or MinFlightHeight,
                start.Position.Y + (profile.Clearance or 0), targetCFrame.Position.Y + (profile.Clearance or 0))
            local aboveStart = start + Vector3.new(0, cruiseY - start.Position.Y, 0)
            local aboveGoal = targetCFrame + Vector3.new(0, cruiseY - targetCFrame.Position.Y, 0)
            appendLeg(start, aboveStart)
            appendLeg(aboveStart, aboveGoal)
            appendLeg(aboveGoal, targetCFrame)
            AddLog(string.format("%s: маршрут с подъёмом, Y=%.0f, скорость %.0f, участков %d",
                label or "Полёт", cruiseY, speed, #route))
        else
            appendLeg(hrp.CFrame, targetCFrame)
        end
        local function interrupted()
            return StopTween or not AutoCDK or LocalPlayer.Character ~= char
                or not hrp.Parent or hum.Health <= 0 or (shouldInterrupt and shouldInterrupt())
        end
        local function keepAboveWater()
            if hrp.Position.Y < MinFlightHeight then
                hrp.CFrame = ClampFlightCFrame(hrp.CFrame)
                local velocity = hrp.AssemblyLinearVelocity
                if velocity.Y < 0 then hrp.AssemblyLinearVelocity = Vector3.new(velocity.X, 0, velocity.Z) end
            end
        end
        for index, goal in ipairs(route) do
            if interrupted() then AddLog("Полёт прерван."); return false end
            local distance = (hrp.Position - goal.Position).Magnitude
            local travelTime = math.max(distance / speed, 0.1)
            if not profile then
                AddLog(string.format("Полёт к %s (%.0f stud, %.0f stud/сек, t=%.1f)",
                    label or "цели", distance, speed, travelTime))
            end
            tween = TweenService:Create(hrp, TweenInfo.new(travelTime, Enum.EasingStyle.Linear), {CFrame = goal})
            tween:Play()
            while tween.PlaybackState == Enum.PlaybackState.Playing do
                if interrupted() then AddLog("Полёт прерван."); return false end
                keepAboveWater()
                task.wait(0.05)
            end
            if tween.PlaybackState ~= Enum.PlaybackState.Completed then return false end
            keepAboveWater()
            if pause > 0 and index < #route then
                local untilTime = tick() + pause
                while tick() < untilTime do
                    if interrupted() then AddLog("Полёт прерван."); return false end
                    keepAboveWater()
                    task.wait(0.05)
                end
            end
        end
        return true
    end)
    if tween and tween.PlaybackState ~= Enum.PlaybackState.Completed then tween:Cancel() end
    IsTeleporting = false
    if not ok then AddLog("Ошибка полёта: "..tostring(result)); return false end
    -- No rollback detection, delayed retries or forced destination snaps.
    return result
end

local GetInventory, GetCountMaterials, HasLocalTool, EnsureSwordAvailable, QuestSwordName
local HasOwnedWeapon, ReadToolMastery, GetWeaponMastery, LoadSwordForMastery
do
-- ---- 06_inventory.lua ----
function GetInventory()
    local ok, inv = pcall(function()
        return remote:InvokeServer("getInventory")
    end)
    if ok and type(inv) == "string" then
        local decoded, data = pcall(function()
            return game:GetService("HttpService"):JSONDecode(inv)
        end)
        if decoded then inv = data end
    end
    if ok and type(inv) == "table" then
        return inv, true
    end
    return {}, false, ok and ("тип ответа: "..type(inv)) or tostring(inv)
end

-- Current inventory protocol, verified in the running client:
-- RF/GetAllItemValues -> { { ItemId = 578, Key = "Quantity", Value = 2 }, ... }
-- Names/IDs come from Generated.Configs[*].Index.StorageKey / Index.ItemId.
local MaterialIds = {}
local InventoryItemIds = {}
local MaterialIdLoadTime = -math.huge
local MaterialQuantities = nil
local MaterialScanTime = -math.huge
local MaterialSuccessTime = -math.huge
local MaterialScanBusy = false
local LastMaterialWarning = -math.huge
local MaterialSourceLogged = false

local function NormalizeMaterialName(name)
    local normalized = string.lower(tostring(name)):gsub("[^%w]", "")
    if normalized == "alucardfragments" then return "alucardfragment" end
    return normalized
end

local function GetMaterialId(materialName)
    local wanted = NormalizeMaterialName(materialName)
    if MaterialIds[wanted] then return MaterialIds[wanted] end
    if tick() - MaterialIdLoadTime >= 10 then
        MaterialIdLoadTime = tick()
        local itemConfig = ReplicatedStorage:FindFirstChild("ItemConfig")
        local generated = itemConfig and itemConfig:FindFirstChild("Generated")
        local module = generated and generated:FindFirstChild("Configs")
        if module then
            local ok, data = pcall(require, module)
            if ok and type(data) == "table" and type(data.Configs) == "table" then
                for _, config in pairs(data.Configs) do
                    local index = type(config) == "table" and config.Index
                    if type(index) == "table" and type(index.StorageKey) == "string" and tonumber(index.ItemId) then
                        local key = NormalizeMaterialName(index.StorageKey)
                        InventoryItemIds[key] = tonumber(index.ItemId)
                        if index.IdType == "Material" then MaterialIds[key] = tonumber(index.ItemId) end
                    end
                end
            end
        end
    end
    return MaterialIds[wanted]
end

local function ParseItemQuantities(rows)
    if type(rows) ~= "table" then return nil, "ответ не является таблицей" end
    local items, validRecords = {}, false
    for _, row in pairs(rows) do
        if type(row) == "table" and tonumber(row.ItemId) and type(row.Key) == "string" then
            validRecords = true
            -- IsOwned/Mastery/Upgrade are independent properties, never quantities.
            if row.Key == "Quantity" then
                local value = tonumber(row.Value)
                if not value or value ~= value or value < 0 or value >= math.huge or value % 1 ~= 0 then
                    return nil, "неверное Quantity у ItemId="..tostring(row.ItemId)
                end
                local id = tonumber(row.ItemId)
                local uid = row.NetworkedUID or "aggregate"
                items[id] = items[id] or {}
                items[id][uid] = value
            end
        end
    end
    if not validRecords then return nil, "пустой или неизвестный формат GetAllItemValues" end
    local counts = {}
    for id, instances in pairs(items) do
        local total = 0
        for _, quantity in pairs(instances) do total = total + quantity end
        counts[id] = total
    end
    return counts
end

function GetCountMaterials(materialName)
    local id = GetMaterialId(materialName)
    if not id then
        if tick() - LastMaterialWarning >= 10 then
            LastMaterialWarning = tick()
            AddLog("Материалы: нет ItemId для "..materialName.." в ItemConfig.Generated.Configs")
        end
        return nil
    end
    if not MaterialScanBusy and tick() - MaterialScanTime >= 1 then
        MaterialScanBusy = true
        MaterialScanTime = tick()
        local ok, counts, err = pcall(function()
            local modules = ReplicatedStorage:FindFirstChild("Modules")
            local net = modules and modules:FindFirstChild("Net")
            local getValues = net and net:FindFirstChild("RF/GetAllItemValues")
            if not getValues then return nil, "RF/GetAllItemValues не найден" end
            return ParseItemQuantities(getValues:InvokeServer())
        end)
        MaterialScanBusy = false
        if ok and counts then
            MaterialQuantities = counts
            MaterialSuccessTime = tick()
            if not MaterialSourceLogged then
                MaterialSourceLogged = true
                AddLog("Материалы: RF/GetAllItemValues, количество из Quantity по ItemId")
            end
        elseif tick() - LastMaterialWarning >= 10 then
            LastMaterialWarning = tick()
            AddLog("Материалы: "..tostring(ok and err or counts))
        end
    end
    -- A failed request must not reset the quest to stage zero.
    if not MaterialQuantities or tick() - MaterialSuccessTime > 5 then return nil end
    return MaterialQuantities[id] or 0
end

function HasLocalTool(name)
    for _, container in pairs({LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")}) do
        if container then
            local tool = container:FindFirstChild(name)
            if tool and tool:IsA("Tool") then return true end
        end
    end
    return false
end

local SwordLoadState = {Busy = false, LastAttempt = -math.huge}
function EnsureSwordAvailable(name)
    if HasLocalTool(name) then return true end
    if SwordLoadState.Busy or tick() - SwordLoadState.LastAttempt < 3 then return false end
    SwordLoadState.Busy = true
    SwordLoadState.LastAttempt = tick()
    local ok, err = pcall(function() remote:InvokeServer("LoadItem", name) end)
    SwordLoadState.Busy = false
    if not ok then AddLog("Не удалось загрузить меч "..name..": "..tostring(err)) end
    return HasLocalTool(name)
end

function QuestSwordName()
    if AutoYama1 or AutoYama2 or AutoYama3 then return SwordYamaName end
    if AutoTushita1 or AutoTushita2 or AutoTushita3 then return SwordTushitaName end
end

function HasOwnedWeapon(name)
    if HasLocalTool(name) then return true end
    -- The same verified snapshot contains sword quantities as well as materials.
    if GetCountMaterials("Alucard Fragment") == nil then return nil end
    local id = InventoryItemIds[NormalizeMaterialName(name)]
    if not id or not MaterialQuantities or tick() - MaterialSuccessTime > 5 then return nil end
    return (MaterialQuantities[id] or 0) > 0
end

local MasteryCache = {}
local LastMasteryLoad = -math.huge

function ReadToolMastery(tool)
    for _, key in ipairs({"Level", "Mastery", "MasteryLevel"}) do
        local value = tool:FindFirstChild(key)
        local number = value and value:IsA("ValueBase") and tonumber(value.Value)
        if number and number >= 0 then return number end
        local attribute = tool:GetAttribute(key)
        number = tonumber(attribute)
        if number and number >= 0 then return number end
    end
    return nil
end

function GetWeaponMastery(name)
    local best = MasteryCache[name]
    local function remember(value)
        local number = tonumber(value)
        if number and number >= 0 then
            best = math.max(best or 0, number)
        end
    end
    -- Equipped weapons live in Character; unequipped weapons live in Backpack.
    for _, containerName in ipairs({"Character", "Backpack"}) do
        local container = containerName == "Character" and LocalPlayer.Character
            or LocalPlayer:FindFirstChild("Backpack")
        if container then
            for _, tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") and string.lower(tool.Name) == string.lower(name) then
                    remember(ReadToolMastery(tool))
                end
            end
        end
    end
    -- Inventory responses may omit mastery entirely. Missing data is not level 0.
    if best == nil then
        for _, item in pairs(GetInventory()) do
            if type(item) == "table" and item.Name == name then
                remember(item.Mastery)
                remember(item.Level)
                remember(item.MasteryLevel)
            end
        end
    end
    MasteryCache[name] = best
    return best
end

function LoadSwordForMastery(name)
    if tick() - LastMasteryLoad < 3 then return end
    LastMasteryLoad = tick()
    UpdateStatus("Читаю мастери: "..name)
    local ok, err = pcall(function()
        remote:InvokeServer("LoadItem", name)
    end)
    if not ok then AddLog("Не удалось загрузить "..name..": "..tostring(err)) end
end

end
local Window
do
-- ---- 07_ui_a.lua ----
------------------------------------------------------------
-- 07 UI: самописная библиотека
--   полупрозрачное окно, вкладки, перетаскивание, resize,
--   сворачивание в кнопку, переключение прозрачности
------------------------------------------------------------
local Theme = {
    Bg      = Color3.fromRGB(17, 16, 25),
    Panel   = Color3.fromRGB(26, 24, 37),
    Card    = Color3.fromRGB(37, 34, 52),
    Field   = Color3.fromRGB(13, 12, 20),
    Accent  = Color3.fromRGB(178, 140, 255),
    Accent2 = Color3.fromRGB(110, 220, 255),
    Text    = Color3.fromRGB(238, 233, 250),
    Muted   = Color3.fromRGB(155, 145, 182),
    Border  = Color3.fromRGB(98, 82, 128),
    Good    = Color3.fromRGB(115, 240, 175),
    Bad     = Color3.fromRGB(255, 118, 128),
}
local BgAlpha = 0.12

local function New(class, props, parent)
    local obj = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            obj[k] = v
        end
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = obj
    return c
end

local function Stroke(obj, color, trans, thick)
    local s = Instance.new("UIStroke")
    s.Color = color or Theme.Border
    s.Transparency = trans or 0.5
    s.Thickness = thick or 1
    s.Parent = obj
    return s
end

local function Pad(obj, top, bottom, left, right)
    local p = Instance.new("UIPadding")
    p.PaddingTop = UDim.new(0, top or 0)
    p.PaddingBottom = UDim.new(0, bottom or 0)
    p.PaddingLeft = UDim.new(0, left or 0)
    p.PaddingRight = UDim.new(0, right or 0)
    p.Parent = obj
    return p
end

local prevSession = (type(getgenv) == "function" and getgenv().__BTHubSession) or nil
if type(prevSession) == "table" and type(prevSession.Close) == "function" then
    pcall(prevSession.Close, true)
end

local playerGui = LP:WaitForChild("PlayerGui")
local oldGui = playerGui:FindFirstChild("BTHubGui")
if oldGui then oldGui:Destroy() end

local ScreenGui = New("ScreenGui", {
    Name = "BTHubGui",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 95,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local MainFrame = New("Frame", {
    Name = "Window",
    Size = UDim2.fromOffset(760, 520),
    Position = UDim2.fromOffset(70, 80),
    BackgroundColor3 = Theme.Bg,
    BackgroundTransparency = BgAlpha,
    BorderSizePixel = 0,
    Active = true,
    ClipsDescendants = true,
}, ScreenGui)
Corner(MainFrame, 14)
Stroke(MainFrame, Theme.Accent, 0.45, 1)

local Header = New("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 46),
    BackgroundColor3 = Theme.Panel,
    BackgroundTransparency = 0.18,
    BorderSizePixel = 0,
    Active = true,
}, MainFrame)
Corner(Header, 14)

local logo = New("TextLabel", {
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.fromOffset(12, 8),
    BackgroundColor3 = Theme.Field,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Text = "BT",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
}, Header)
Corner(logo, 9)
Stroke(logo, Theme.Border, 0.3)

New("TextLabel", {
    Size = UDim2.new(0, 260, 0, 18),
    Position = UDim2.fromOffset(50, 5),
    BackgroundTransparency = 1,
    Text = "BLACKTRAP  x  AUTO CDK",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Header)

New("TextLabel", {
    Size = UDim2.new(0, 320, 0, 14),
    Position = UDim2.fromOffset(50, 24),
    BackgroundTransparency = 1,
    Text = "хаб + CDK: фарм, ESP, телепорт, квесты",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Header)

-- ---- 07_ui_b.lua ----

local function HeaderButton(text, xOffset)
    local btn = New("TextButton", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, xOffset, 0, 9),
        BackgroundColor3 = Theme.Card,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = text,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 16,
    }, Header)
    Corner(btn, 8)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Theme.Border}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Theme.Card}):Play()
    end)
    return btn
end

local btnClose    = HeaderButton("x", -38)
local btnMinimize = HeaderButton("-", -70)
local btnAlpha    = HeaderButton("o", -102)

local Sidebar = New("ScrollingFrame", {
    Name = "Sidebar",
    Size = UDim2.new(0, 152, 1, -64),
    Position = UDim2.fromOffset(10, 54),
    BackgroundColor3 = Theme.Panel,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = Theme.Accent,
    ClipsDescendants = true,
}, MainFrame)
Corner(Sidebar, 10)
Pad(Sidebar, 6, 6, 6, 6)
New("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
}, Sidebar)

local Content = New("ScrollingFrame", {
    Name = "Content",
    Size = UDim2.new(1, -176, 1, -66),
    Position = UDim2.fromOffset(168, 54),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Theme.Accent,
    ClipsDescendants = true,
}, MainFrame)
New("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, Content)
Pad(Content, 0, 12, 0, 8)

local statusBar = New("TextLabel", {
    Name = "StatusBar",
    Size = UDim2.new(1, -24, 0, 16),
    Position = UDim2.new(0, 14, 1, -22),
    BackgroundTransparency = 1,
    Text = "готов",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.Code,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, MainFrame)

local ResizeGrip = New("TextButton", {
    Name = "ResizeGrip",
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -28, 1, -28),
    BackgroundTransparency = 1,
    Text = "//",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false,
    ZIndex = 5,
}, MainFrame)

local Launcher = New("TextButton", {
    Name = "Launcher",
    Size = UDim2.fromOffset(150, 40),
    Position = UDim2.fromOffset(40, 120),
    BackgroundColor3 = Theme.Panel,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "BLACKTRAP  <->",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    Visible = false,
    ZIndex = 6,
}, ScreenGui)
Corner(Launcher, 10)
Stroke(Launcher, Theme.Accent, 0.35)

-- Расширение блока со статусом из ядра
UI.StatusLabel = statusBar

-- ---- 07_ui_c.lua ----

------------------------------------------------------------
-- ВКЛАДКИ
------------------------------------------------------------
local Tabs, TabIndex = {}, 0
local CurrentTab = nil
local MakeSection

local function PaintTabButton(btn, active)
    TweenService:Create(btn, TweenInfo.new(0.14), {
        BackgroundColor3 = active and Theme.Accent or Theme.Card,
        BackgroundTransparency = active and 0.1 or 0.35,
        TextColor3 = active and Theme.Field or Theme.Text,
    }):Play()
end

local function SelectTab(name)
    for key, tab in pairs(Tabs) do
        local active = (key == name)
        tab.Page.Visible = active
        PaintTabButton(tab.Button, active)
    end
    CurrentTab = name
end

local function MakeTab(name)
    TabIndex = TabIndex + 1
    local btn = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = Theme.Card,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = name,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        LayoutOrder = TabIndex,
    }, Sidebar)
    Corner(btn, 8)
    local page = New("Frame", {
        Name = "Page",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Visible = false,
        LayoutOrder = TabIndex,
    }, Content)
    New("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)
    local tab = {Button = btn, Page = page, Name = name, SectionIndex = 0}
    function tab:Section(title)
        return MakeSection(self, title)
    end
    Tabs[name] = tab
    btn.Activated:Connect(function() SelectTab(name) end)
    return tab
end

------------------------------------------------------------
-- СЕКЦИИ
------------------------------------------------------------
MakeSection = function(tab, title)
    tab.SectionIndex = tab.SectionIndex + 1
    local sec = New("Frame", {
        Name = "Section",
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.42,
        BorderSizePixel = 0,
        LayoutOrder = tab.SectionIndex,
    }, tab.Page)
    Corner(sec, 10)
    New("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, sec)
    Pad(sec, 8, 8, 8, 8)
    if title then
        local head = New("TextLabel", {
            Size = UDim2.new(1, 0, 0, 18),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Accent2,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = 1,
        }, sec)
        head.Name = "SectionTitle"
    end
    local api = {}
    local order = 1
    local function nextOrder()
        order = order + 1
        return order
    end

-- ---- 07_ui_d.lua ----

    function api:Toggle(text, default, callback)
        local row = New("Frame", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
        }, sec)
        Corner(row, 8)
        New("TextLabel", {
            Size = UDim2.new(1, -62, 1, 0),
            Position = UDim2.fromOffset(10, 0),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
        local sw = New("Frame", {
            Size = UDim2.fromOffset(36, 18),
            Position = UDim2.new(1, -46, 0.5, -9),
            BackgroundColor3 = Theme.Field,
            BorderSizePixel = 0,
        }, row)
        Corner(sw, 9)
        local knob = New("Frame", {
            Size = UDim2.fromOffset(14, 14),
            Position = UDim2.fromOffset(2, 2),
            BackgroundColor3 = Theme.Muted,
            BorderSizePixel = 0,
        }, sw)
        Corner(knob, 7)
        local state = default == true
        local function render()
            TweenService:Create(sw, TweenInfo.new(0.14), {
                BackgroundColor3 = state and Theme.Accent or Theme.Field,
            }):Play()
            TweenService:Create(knob, TweenInfo.new(0.14), {
                Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
                BackgroundColor3 = state and Theme.Bg or Theme.Muted,
            }):Play()
        end
        render()
        local hit = New("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
        }, row)
        hit.Activated:Connect(function()
            state = not state
            render()
            task.spawn(function()
                local ok, err = pcall(callback or function() end, state)
                if not ok then AddLog("Ошибка ["..tostring(text).."]: "..tostring(err)) end
            end)
        end)
        return {Set = function(_, v) state = v == true; render() end}
    end

    function api:Button(text, callback)
        local btn = New("TextButton", {
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            LayoutOrder = nextOrder(),
        }, sec)
        Corner(btn, 8)
        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Theme.Border}):Play()
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Theme.Card}):Play()
        end)
        btn.Activated:Connect(function()
            task.spawn(function()
                local ok, err = pcall(callback or function() end)
                if not ok then AddLog("Ошибка ["..tostring(text).."]: "..tostring(err)) end
            end)
        end)
        return btn
    end

    function api:Textbox(text, default, callback)
        local row = New("Frame", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
        }, sec)
        Corner(row, 8)
        New("TextLabel", {
            Size = UDim2.new(1, -110, 1, 0),
            Position = UDim2.fromOffset(10, 0),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
        local box = New("TextBox", {
            Size = UDim2.fromOffset(90, 24),
            Position = UDim2.new(1, -98, 0.5, -12),
            BackgroundColor3 = Theme.Field,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            Text = tostring(default),
            TextColor3 = Theme.Accent,
            Font = Enum.Font.Code,
            TextSize = 12,
        }, row)
        Corner(box, 6)
        box.FocusLost:Connect(function()
            task.spawn(function()
                local ok, err = pcall(callback or function() end, box.Text)
                if not ok then AddLog("Ошибка ["..tostring(text).."]: "..tostring(err)) end
            end)
        end)
        return box
    end

-- ---- 07_ui_e.lua ----

    function api:Dropdown(text, default, options, callback)
        local row = New("Frame", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
        }, sec)
        Corner(row, 8)
        New("TextLabel", {
            Size = UDim2.new(0.5, -10, 0, 32),
            Position = UDim2.fromOffset(10, 0),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
        local valueLbl = New("TextLabel", {
            Size = UDim2.new(0.5, -18, 0, 32),
            Position = UDim2.new(0.5, 8, 0, 0),
            BackgroundTransparency = 1,
            Text = tostring(default),
            TextColor3 = Theme.Accent,
            Font = Enum.Font.GothamMedium,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, row)
        local list = New("ScrollingFrame", {
            Size = UDim2.new(1, -16, 0, 0),
            Position = UDim2.fromOffset(8, 36),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            Visible = false,
            ClipsDescendants = true,
        }, row)
        New("UIListLayout", {
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, list)
        local opts, open, state = {}, false, default
        local function close()
            open = false
            list.Visible = false
            row.Size = UDim2.new(1, 0, 0, 32)
        end
        local function build()
            for _, child in ipairs(list:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for index, option in ipairs(opts) do
                local ob = New("TextButton", {
                    Size = UDim2.new(1, -8, 0, 26),
                    BackgroundColor3 = Theme.Field,
                    BackgroundTransparency = 0.15,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Text = tostring(option),
                    TextColor3 = Theme.Text,
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    LayoutOrder = index,
                }, list)
                Corner(ob, 6)
                ob.Activated:Connect(function()
                    state = option
                    valueLbl.Text = tostring(option)
                    close()
                    task.spawn(function()
                        local ok, err = pcall(callback or function() end, option)
                        if not ok then AddLog("Ошибка ["..tostring(text).."]: "..tostring(err)) end
                    end)
                end)
            end
        end
        local hit = New("TextButton", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 2,
        }, row)
        hit.Activated:Connect(function()
            open = not open
            if open then
                local h = math.min(math.max(#opts, 1), 6) * 30
                list.Visible = true
                list.Size = UDim2.new(1, -16, 0, h)
                row.Size = UDim2.new(1, 0, 0, 40 + h)
            else
                close()
            end
        end)
        local api2 = {}
        function api2:Refresh(newOptions)
            opts = newOptions or {}
            build()
            if open then
                local h = math.min(math.max(#opts, 1), 6) * 30
                list.Size = UDim2.new(1, -16, 0, h)
                row.Size = UDim2.new(1, 0, 0, 40 + h)
            end
        end
        function api2:Get() return state end
        api2:Refresh(options)
        return api2
    end

-- ---- 07_ui_f.lua ----

    function api:Label(text)
        local lbl = New("TextLabel", {
            Size = UDim2.new(1, 0, 0, 18),
            BackgroundTransparency = 1,
            Text = tostring(text or ""),
            TextColor3 = Theme.Muted,
            Font = Enum.Font.Code,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = nextOrder(),
        }, sec)
        local obj = {Label = lbl}
        function obj:Set(v) lbl.Text = tostring(v) end
        function obj:Refresh(v) lbl.Text = tostring(v) end
        return obj
    end

    function api:Divider()
        return New("Frame", {
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = Theme.Border,
            BackgroundTransparency = 0.6,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
        }, sec)
    end

    function api:Log(height)
        local holder = New("ScrollingFrame", {
            Size = UDim2.new(1, 0, 0, height or 150),
            BackgroundColor3 = Theme.Field,
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            CanvasSize = UDim2.fromOffset(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            LayoutOrder = nextOrder(),
        }, sec)
        Corner(holder, 8)
        local txt = New("TextLabel", {
            Size = UDim2.new(1, -12, 0, 0),
            Position = UDim2.fromOffset(6, 4),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Text = "",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.Code,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
        }, holder)
        UI.LogText = txt
        UI.LogHolder = holder
        return holder
    end

    return api
end

-- Журнал: обновление панели логов
local logPending = false
function UI.RefreshLogs()
    if UI.Closed or not UI.LogText or not UI.LogText.Parent then return end
    if logPending then return end
    logPending = true
    task.defer(function()
        logPending = false
        if UI.Closed or not UI.LogText or not UI.LogText.Parent then return end
        UI.LogText.Text = table.concat(StatusLogs, "\n")
    end)
end

-- ---- 07_ui_g.lua ----

------------------------------------------------------------
-- ПЕРЕТАСКИВАНИЕ / РАЗМЕР / СВОРАЧИВАНИЕ / ЗАКРЫТИЕ
------------------------------------------------------------
local Connections = {}
local Session = {}
local function Track(conn)
    table.insert(Connections, conn)
    return conn
end

local function viewport()
    local cam = Workspace.CurrentCamera
    return cam and cam.ViewportSize or Vector2.new(1280, 720)
end

local function FitWindow(w, h, x, y)
    local view = viewport()
    local maxW, maxH = math.max(1, view.X - 16), math.max(1, view.Y - 16)
    w = math.clamp(w, math.min(420, maxW), maxW)
    h = math.clamp(h, math.min(260, maxH), maxH)
    MainFrame.Size = UDim2.fromOffset(w, h)
    MainFrame.Position = UDim2.fromOffset(
        math.clamp(x, 8, math.max(8, view.X - w - 8)),
        math.clamp(y, 8, math.max(8, view.Y - h - 8)))
end

local gesture
local function begin(input, target, mode)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    gesture = {
        Input = input, Target = target, Mode = mode,
        Start = Vector2.new(input.Position.X, input.Position.Y),
        Position = target.Position, Size = target.Size,
    }
    if target == Launcher then Session.LauncherMoved = false end
end

Track(Header.InputBegan:Connect(function(input)
    if input.Position.X < Header.AbsolutePosition.X + Header.AbsoluteSize.X - 112 then
        begin(input, MainFrame, "drag")
    end
end))
Track(ResizeGrip.InputBegan:Connect(function(input) begin(input, MainFrame, "resize") end))
Track(Launcher.InputBegan:Connect(function(input) begin(input, Launcher, "drag") end))

Track(UserInputService.InputChanged:Connect(function(input)
    if not gesture then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= gesture.Input then return end
    local delta = Vector2.new(input.Position.X, input.Position.Y) - gesture.Start
    local start, size = gesture.Position, gesture.Size
    if gesture.Target == Launcher then
        if delta.Magnitude > 5 then Session.LauncherMoved = true end
        local view = viewport()
        Launcher.Position = UDim2.fromOffset(
            math.clamp(start.X.Offset + delta.X, 8, math.max(8, view.X - 160)),
            math.clamp(start.Y.Offset + delta.Y, 8, math.max(8, view.Y - 48)))
    elseif gesture.Mode == "resize" then
        local view = viewport()
        FitWindow(
            math.min(size.X.Offset + delta.X, view.X - start.X.Offset - 8),
            math.min(size.Y.Offset + delta.Y, view.Y - start.Y.Offset - 8),
            start.X.Offset, start.Y.Offset)
    else
        FitWindow(size.X.Offset, size.Y.Offset, start.X.Offset + delta.X, start.Y.Offset + delta.Y)
    end
end))

Track(UserInputService.InputEnded:Connect(function(input)
    if gesture and input == gesture.Input then gesture = nil end
end))

local function SetMinimized(value)
    if UI.Closed then return end
    MainFrame.Visible = not value
    Launcher.Visible = value
    UI.Minimized = value
    if not value then
        FitWindow(MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset,
            MainFrame.Position.X.Offset, MainFrame.Position.Y.Offset)
    end
end

Track(btnMinimize.Activated:Connect(function() SetMinimized(true) end))
Track(Launcher.Activated:Connect(function()
    if not Session.LauncherMoved then SetMinimized(false) end
end))

local ALPHAS = {0.12, 0.0, 0.30, 0.45}
local alphaIndex = 1
Track(btnAlpha.Activated:Connect(function()
    alphaIndex = (alphaIndex % #ALPHAS) + 1
    BgAlpha = ALPHAS[alphaIndex]
    MainFrame.BackgroundTransparency = BgAlpha
    Header.BackgroundTransparency = math.min(BgAlpha + 0.06, 0.6)
    Sidebar.BackgroundTransparency = math.min(BgAlpha + 0.22, 0.72)
end))

Track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        SetMinimized(not UI.Minimized)
    end
end))

Session.Close = function(destroyGui)
    if UI.Closed then return end
    UI.Closed = true
    GuiAlive = false
    UI.ClearHazeWatchers()
    for _, conn in ipairs(Connections) do pcall(function() conn:Disconnect() end) end
    Connections = {}
    if destroyGui ~= false and ScreenGui and ScreenGui.Parent then ScreenGui:Destroy() end
    if type(getgenv) == "function" and getgenv().__BTHubSession == Session then
        getgenv().__BTHubSession = nil
    end
end
Track(btnClose.Activated:Connect(function() Session.Close(true) end))
Track(ScreenGui.Destroying:Connect(function() Session.Close(false) end))

Window = {}
function Window:Tab(name) return MakeTab(name) end
function Window:Select(name) SelectTab(name) end
function Window:Minimize(value) SetMinimized(value == true) end
function Window:Close() Session.Close(true) end
Window.Session = Session

if type(getgenv) == "function" then getgenv().__BTHubSession = Session end
FitWindow(MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset, MainFrame.Position.X.Offset, MainFrame.Position.Y.Offset)

end
-- ---- 08_checklevel.lua ----
function CheckLevel()
    local Lv = game:GetService("Players").LocalPlayer.Data.Level.Value
    if First_Sea then
        if Lv == 1 or Lv <= 9 or _G.SelectMonster == "Bandit [Lv. 5]" then -- Bandit
            Ms = "Bandit"
            NameQuest = "BanditQuest1"
            QuestLv = 1
            NameMon = "Bandit"
            CFrameQ = CFrame.new(1060.9383544922, 16.455066680908, 1547.7841796875)
            CFrameMon = CFrame.new(1038.5533447266, 41.296249389648, 1576.5098876953)
        elseif Lv == 10 or Lv <= 14 or _G.SelectMonster == "Monkey [Lv. 14]" then -- Monkey
            Ms = "Monkey"
            NameQuest = "JungleQuest"
            QuestLv = 1
            NameMon = "Monkey"
            CFrameQ = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            CFrameMon = CFrame.new(-1448.1446533203, 50.851993560791, 63.60718536377)
        elseif Lv == 15 or Lv <= 29 or _G.SelectMonster == "Gorilla [Lv. 20]" then -- Gorilla
            Ms = "Gorilla"
            NameQuest = "JungleQuest"
            QuestLv = 2
            NameMon = "Gorilla"
            CFrameQ = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            CFrameMon = CFrame.new(-1142.6488037109, 40.462348937988, -515.39227294922)
        elseif Lv == 30 or Lv <= 39 or _G.SelectMonster == "Pirate [Lv. 35]" then -- Pirate
            Ms = "Pirate"
            NameQuest = "BuggyQuest1"
            QuestLv = 1
            NameMon = "Pirate"
            CFrameQ = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
            CFrameMon = CFrame.new(-1201.0881347656, 40.628940582275, 3857.5966796875)
        elseif Lv == 40 or Lv <= 59 or _G.SelectMonster == "Brute [Lv. 45]" then -- Brute
            Ms = "Brute"
            NameQuest = "BuggyQuest1"
            QuestLv = 2
            NameMon = "Brute"
            CFrameQ = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
            CFrameMon = CFrame.new(-1387.5324707031, 24.592035293579, 4100.9575195313)
        elseif Lv == 60 or Lv <= 74 or _G.SelectMonster == "Desert Bandit [Lv. 60]" then -- Desert Bandit
            Ms = "Desert Bandit"
            NameQuest = "DesertQuest"
            QuestLv = 1
            NameMon = "Desert Bandit"
            CFrameQ = CFrame.new(896.51721191406, 6.4384617805481, 4390.1494140625)
            CFrameMon = CFrame.new(984.99896240234, 16.109552383423, 4417.91015625)
        elseif Lv == 75 or Lv <= 89 or _G.SelectMonster == "Desert Officer [Lv. 70]" then -- Desert Officer
            Ms = "Desert Officer"
            NameQuest = "DesertQuest"
            QuestLv = 2
            NameMon = "Desert Officer"
            CFrameQ = CFrame.new(896.51721191406, 6.4384617805481, 4390.1494140625)
            CFrameMon = CFrame.new(1547.1510009766, 14.452038764954, 4381.8002929688)
        elseif Lv == 90 or Lv <= 99 or _G.SelectMonster == "Snow Bandit [Lv. 90]" then -- Snow Bandit
            Ms = "Snow Bandit"
            NameQuest = "SnowQuest"
            QuestLv = 1
            NameMon = "Snow Bandit"
            CFrameQ = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
            CFrameMon = CFrame.new(1356.3028564453, 105.76865386963, -1328.2418212891)
        elseif Lv == 100 or Lv <= 119 or _G.SelectMonster == "Snowman [Lv. 100]" then -- Snowman
            Ms = "Snowman"
            NameQuest = "SnowQuest"
            QuestLv = 2
            NameMon = "Snowman"
            CFrameQ = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
            CFrameMon = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)
        elseif Lv == 120 or Lv <= 149 or _G.SelectMonster == "Chief Petty Officer [Lv. 120]" then -- Chief Petty Officer
            Ms = "Chief Petty Officer"
            NameQuest = "MarineQuest2"
            QuestLv = 1
            NameMon = "Chief Petty Officer"
            CFrameQ = CFrame.new(-5035.49609375, 28.677835464478, 4324.1840820313)
            CFrameMon = CFrame.new(-4931.1552734375, 65.793113708496, 4121.8393554688)
        elseif Lv == 150 or Lv <= 174 or _G.SelectMonster == "Sky Bandit [Lv. 150]" then -- Sky Bandit
            Ms = "Sky Bandit"
            NameQuest = "SkyQuest"
            QuestLv = 1
            NameMon = "Sky Bandit"
            CFrameQ = CFrame.new(-4842.1372070313, 717.69543457031, -2623.0483398438)
            CFrameMon = CFrame.new(-4955.6411132813, 365.46365356445, -2908.1865234375)
        elseif Lv == 175 or Lv <= 189 or _G.SelectMonster == "Dark Master [Lv. 175]" then -- Dark Master
            Ms = "Dark Master"
            NameQuest = "SkyQuest"
            QuestLv = 2
            NameMon = "Dark Master"
            CFrameQ = CFrame.new(-4842.1372070313, 717.69543457031, -2623.0483398438)
            CFrameMon = CFrame.new(-5148.1650390625, 439.04571533203, -2332.9611816406)
        elseif Lv == 190 or Lv <= 209 or _G.SelectMonster == "Prisoner [Lv. 190]" then -- Prisoner
            Ms = "Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 1
            NameMon = "Prisoner"
            CFrameQ = CFrame.new(5310.60547, 0.350014925, 474.946594, 0.0175017118, 0, 0.999846935, 0, 1, 0, -0.999846935, 0, 0.0175017118)
            CFrameMon = CFrame.new(4937.31885, 0.332031399, 649.574524, 0.694649816, 0, -0.719348073, 0, 1, 0, 0.719348073, 0, 0.694649816)
        elseif Lv == 210 or Lv <= 249 or _G.SelectMonster == "Dangerous Prisoner [Lv. 210]" then -- Dangerous Prisoner
            Ms = "Dangerous Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 2
            NameMon = "Dangerous Prisoner"
            CFrameQ = CFrame.new(5310.60547, 0.350014925, 474.946594, 0.0175017118, 0, 0.999846935, 0, 1, 0, -0.999846935, 0, 0.0175017118)
            CFrameMon = CFrame.new(5099.6626, 0.351562679, 1055.7583, 0.898906827, 0, -0.438139856, 0, 1, 0, 0.438139856, 0, 0.898906827)
        elseif Lv == 250 or Lv <= 274 or _G.SelectMonster == "Toga Warrior [Lv. 250]" then -- Toga Warrior
            Ms = "Toga Warrior"
            NameQuest = "ColosseumQuest"
            QuestLv = 1
            NameMon = "Toga Warrior"
            CFrameQ = CFrame.new(-1577.7890625, 7.4151420593262, -2984.4838867188)
            CFrameMon = CFrame.new(-1872.5166015625, 49.080215454102, -2913.810546875)
        elseif Lv == 275 or Lv <= 299 or _G.SelectMonster == "Gladiator [Lv. 275]" then -- Gladiator
            Ms = "Gladiator"
            NameQuest = "ColosseumQuest"
            QuestLv = 2
            NameMon = "Gladiator"
            CFrameQ = CFrame.new(-1577.7890625, 7.4151420593262, -2984.4838867188)
            CFrameMon = CFrame.new(-1521.3740234375, 81.203170776367, -3066.3139648438)
        elseif Lv == 300 or Lv <= 324 or _G.SelectMonster == "Military Soldier [Lv. 300]" then -- Military Soldier
            Ms = "Military Soldier"
            NameQuest = "MagmaQuest"
            QuestLv = 1
            NameMon = "Military Soldier"
            CFrameQ = CFrame.new(-5316.1157226563, 12.262831687927, 8517.00390625)
            CFrameMon = CFrame.new(-5369.0004882813, 61.24352645874, 8556.4921875)
        elseif Lv == 325 or Lv <= 374 or _G.SelectMonster == "Military Spy [Lv. 325]" then -- Military Spy
            Ms = "Military Spy"
            NameQuest = "MagmaQuest"
            QuestLv = 2
            NameMon = "Military Spy"
            CFrameQ = CFrame.new(-5316.1157226563, 12.262831687927, 8517.00390625)
            CFrameMon = CFrame.new(-5787.00293, 75.8262634, 8651.69922, 0.838590562, 0, -0.544762194, 0, 1, 0, 0.544762194, 0, 0.838590562)
        elseif Lv == 375 or Lv <= 399 or _G.SelectMonster == "Fishman Warrior [Lv. 375]" then -- Fishman Warrior 
            Ms = "Fishman Warrior"
            NameQuest = "FishmanQuest"
            QuestLv = 1
            NameMon = "Fishman Warrior"
            CFrameQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(60844.10546875, 98.462875366211, 1298.3985595703)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif Lv == 400 or Lv <= 449 or _G.SelectMonster == "Fishman Commando [Lv. 400]" then -- Fishman Commando
            Ms = "Fishman Commando"
            NameQuest = "FishmanQuest"
            QuestLv = 2
            NameMon = "Fishman Commando"
            CFrameQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(61738.3984375, 64.207321166992, 1433.8375244141)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif Lv == 450 or Lv <= 474 or _G.SelectMonster == "God's Guard [Lv. 450]" then -- God's Guard
            Ms = "God's Guard"
            NameQuest = "SkyExp1Quest"
            QuestLv = 1
            NameMon = "God's Guard"
            CFrameQ = CFrame.new(-4721.8603515625, 845.30297851563, -1953.8489990234)
            CFrameMon = CFrame.new(-4628.0498046875, 866.92877197266, -1931.2352294922)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-4607.82275, 872.54248, -1667.55688))
            end
        elseif Lv == 475 or Lv <= 524 or _G.SelectMonster == "Shanda [Lv. 475]" then -- Shanda
            Ms = "Shanda"
            NameQuest = "SkyExp1Quest"
            QuestLv = 2
            NameMon = "Shanda"
            CFrameQ = CFrame.new(-7863.1596679688, 5545.5190429688, -378.42266845703)
            CFrameMon = CFrame.new(-7685.1474609375, 5601.0751953125, -441.38876342773)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047))
            end
        elseif Lv == 525 or Lv <= 549 or _G.SelectMonster == "Royal Squad [Lv. 525]" then -- Royal Squad
            Ms = "Royal Squad"
            NameQuest = "SkyExp2Quest"
            QuestLv = 1
            NameMon = "Royal Squad"
            CFrameQ = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
            CFrameMon = CFrame.new(-7654.2514648438, 5637.1079101563, -1407.7550048828)
        elseif Lv == 550 or Lv <= 624 or _G.SelectMonster == "Royal Soldier [Lv. 550]" then -- Royal Soldier
            Ms = "Royal Soldier"
            NameQuest = "SkyExp2Quest"
            QuestLv = 2
            NameMon = "Royal Soldier"
            CFrameQ = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
            CFrameMon = CFrame.new(-7760.4106445313, 5679.9077148438, -1884.8112792969)
        elseif Lv == 625 or Lv <= 649 or _G.SelectMonster == "Galley Pirate [Lv. 625]" then -- Galley Pirate
            Ms = "Galley Pirate"
            NameQuest = "FountainQuest"
            QuestLv = 1
            NameMon = "Galley Pirate"
            CFrameQ = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
            CFrameMon = CFrame.new(5557.1684570313, 152.32717895508, 3998.7758789063)
        elseif Lv >= 650 or _G.SelectMonster == "Galley Captain [Lv. 650]" then -- Galley Captain
            Ms = "Galley Captain"
            NameQuest = "FountainQuest"
            QuestLv = 2
            NameMon = "Galley Captain"
            CFrameQ = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
            CFrameMon = CFrame.new(5677.6772460938, 92.786109924316, 4966.6323242188)
        end
    end
    if Second_Sea then
        if Lv == 700 or Lv <= 724 or _G.SelectMonster == "Raider [Lv. 700]" then -- Raider
            Ms = "Raider"
            NameQuest = "Area1Quest"
            QuestLv = 1
            NameMon = "Raider"
            CFrameQ = CFrame.new(-427.72567749023, 72.99634552002, 1835.9426269531)
            CFrameMon = CFrame.new(68.874565124512, 93.635643005371, 2429.6752929688)
        elseif Lv == 725 or Lv <= 774 or _G.SelectMonster == "Mercenary [Lv. 725]" then -- Mercenary
            Ms = "Mercenary"
            NameQuest = "Area1Quest"
            QuestLv = 2
            NameMon = "Mercenary"
            CFrameQ = CFrame.new(-427.72567749023, 72.99634552002, 1835.9426269531)
            CFrameMon = CFrame.new(-864.85009765625, 122.47104644775, 1453.1505126953)
        elseif Lv == 775 or Lv <= 799 or _G.SelectMonster == "Swan Pirate [Lv. 775]" then -- Swan Pirate
            Ms = "Swan Pirate"
            NameQuest = "Area2Quest"
            QuestLv = 1
            NameMon = "Swan Pirate"
            CFrameQ = CFrame.new(635.61151123047, 73.096351623535, 917.81298828125)
            CFrameMon = CFrame.new(1065.3669433594, 137.64012145996, 1324.3798828125)
        elseif Lv == 800 or Lv <= 874 or _G.SelectMonster == "Factory Staff [Lv. 800]" then -- Factory Staff
            Ms = "Factory Staff"
            NameQuest = "Area2Quest"
            QuestLv = 2
            NameMon = "Factory Staff"
            CFrameQ = CFrame.new(635.61151123047, 73.096351623535, 917.81298828125)
            CFrameMon = CFrame.new(533.22045898438, 128.46876525879, 355.62615966797)
        elseif Lv == 875 or Lv <= 899 or _G.SelectMonster == "Marine Lieutenant [Lv. 875]" then -- Marine Lieutenant
            Ms = "Marine Lieutenant"
            NameQuest = "MarineQuest3"
            QuestLv = 1
            NameMon = "Marine Lieutenant"
            CFrameQ = CFrame.new(-2440.9934082031, 73.04190826416, -3217.7082519531)
            CFrameMon = CFrame.new(-2489.2622070313, 84.613594055176, -3151.8830566406)
        elseif Lv == 900 or Lv <= 949 or _G.SelectMonster == "Marine Captain [Lv. 900]" then -- Marine Captain
            Ms = "Marine Captain"
            NameQuest = "MarineQuest3"
            QuestLv = 2
            NameMon = "Marine Captain"
            CFrameQ = CFrame.new(-2440.9934082031, 73.04190826416, -3217.7082519531)
            CFrameMon = CFrame.new(-2335.2026367188, 79.786659240723, -3245.8674316406)
        elseif Lv == 950 or Lv <= 974 or _G.SelectMonster == "Zombie [Lv. 950]" then -- Zombie
            Ms = "Zombie"
            NameQuest = "ZombieQuest"
            QuestLv = 1
            NameMon = "Zombie"
            CFrameQ = CFrame.new(-5494.3413085938, 48.505931854248, -794.59094238281)
            CFrameMon = CFrame.new(-5536.4970703125, 101.08577728271, -835.59075927734)
        elseif Lv == 975 or Lv <= 999 or _G.SelectMonster == "Vampire [Lv. 975]" then -- Vampire
            Ms = "Vampire"
            NameQuest = "ZombieQuest"
            QuestLv = 2
            NameMon = "Vampire"
            CFrameQ = CFrame.new(-5494.3413085938, 48.505931854248, -794.59094238281)
            CFrameMon = CFrame.new(-5806.1098632813, 16.722528457642, -1164.4384765625)
        elseif Lv == 1000 or Lv <= 1049 or _G.SelectMonster == "Snow Trooper [Lv. 1000]" then -- Snow Trooper
            Ms = "Snow Trooper"
            NameQuest = "SnowMountainQuest"
            QuestLv = 1
            NameMon = "Snow Trooper"
            CFrameQ = CFrame.new(607.05963134766, 401.44781494141, -5370.5546875)
            CFrameMon = CFrame.new(535.21051025391, 432.74209594727, -5484.9165039063)
        elseif Lv == 1050 or Lv <= 1099 or _G.SelectMonster == "Winter Warrior [Lv. 1050]" then -- Winter Warrior
            Ms = "Winter Warrior"
            NameQuest = "SnowMountainQuest"
            QuestLv = 2
            NameMon = "Winter Warrior"
            CFrameQ = CFrame.new(607.05963134766, 401.44781494141, -5370.5546875)
            CFrameMon = CFrame.new(1234.4449462891, 456.95419311523, -5174.130859375)
        elseif Lv == 1100 or Lv <= 1124 or _G.SelectMonster == "Lab Subordinate [Lv. 1100]" then -- Lab Subordinate
            Ms = "Lab Subordinate"
            NameQuest = "IceSideQuest"
            QuestLv = 1
            NameMon = "Lab Subordinate"
            CFrameQ = CFrame.new(-6061.841796875, 15.926671981812, -4902.0385742188)
            CFrameMon = CFrame.new(-5720.5576171875, 63.309471130371, -4784.6103515625)
        elseif Lv == 1125 or Lv <= 1174 or _G.SelectMonster == "Horned Warrior [Lv. 1125]" then -- Horned Warrior
            Ms = "Horned Warrior"
            NameQuest = "IceSideQuest"
            QuestLv = 2
            NameMon = "Horned Warrior"
            CFrameQ = CFrame.new(-6061.841796875, 15.926671981812, -4902.0385742188)
            CFrameMon = CFrame.new(-6292.751953125, 91.181983947754, -5502.6499023438)
        elseif Lv == 1175 or Lv <= 1199 or _G.SelectMonster == "Magma Ninja [Lv. 1175]" then -- Magma Ninja
            Ms = "Magma Ninja"
            NameQuest = "FireSideQuest"
            QuestLv = 1
            NameMon = "Magma Ninja"
            CFrameQ = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
            CFrameMon = CFrame.new(-5461.8388671875, 130.36347961426, -5836.4702148438)
        elseif Lv == 1200 or Lv <= 1249 or _G.SelectMonster == "Lava Pirate [Lv. 1200]" then -- Lava Pirate
            Ms = "Lava Pirate"
            NameQuest = "FireSideQuest"
            QuestLv = 2
            NameMon = "Lava Pirate"
            CFrameQ = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
            CFrameMon = CFrame.new(-5251.1889648438, 55.164535522461, -4774.4096679688)
        elseif Lv == 1250 or Lv <= 1274 or _G.SelectMonster == "Ship Deckhand [Lv. 1250]" then -- Ship Deckhand
            Ms = "Ship Deckhand"
            NameQuest = "ShipQuest1"
            QuestLv = 1
            NameMon = "Ship Deckhand"
            CFrameQ = CFrame.new(1040.2927246094, 125.08293151855, 32911.0390625)
            CFrameMon = CFrame.new(921.12365722656, 125.9839553833, 33088.328125)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif Lv == 1275 or Lv <= 1299 or _G.SelectMonster == "Ship Engineer [Lv. 1275]" then -- Ship Engineer
            Ms = "Ship Engineer"
            NameQuest = "ShipQuest1"
            QuestLv = 2
            NameMon = "Ship Engineer"
            CFrameQ = CFrame.new(1040.2927246094, 125.08293151855, 32911.0390625)
            CFrameMon = CFrame.new(886.28179931641, 40.47790145874, 32800.83203125)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif Lv == 1300 or Lv <= 1324 or _G.SelectMonster == "Ship Steward [Lv. 1300]" then -- Ship Steward
            Ms = "Ship Steward"
            NameQuest = "ShipQuest2"
            QuestLv = 1
            NameMon = "Ship Steward"
            CFrameQ = CFrame.new(971.42065429688, 125.08293151855, 33245.54296875)
            CFrameMon = CFrame.new(943.85504150391, 129.58183288574, 33444.3671875)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif Lv == 1325 or Lv <= 1349 or _G.SelectMonster == "Ship Officer [Lv. 1325]" then -- Ship Officer
            Ms = "Ship Officer"
            NameQuest = "ShipQuest2"
            QuestLv = 2
            NameMon = "Ship Officer"
            CFrameQ = CFrame.new(971.42065429688, 125.08293151855, 33245.54296875)
            CFrameMon = CFrame.new(955.38458251953, 181.08335876465, 33331.890625)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif Lv == 1350 or Lv <= 1374 or _G.SelectMonster == "Arctic Warrior [Lv. 1350]" then -- Arctic Warrior
            Ms = "Arctic Warrior"
            NameQuest = "FrostQuest"
            QuestLv = 1
            NameMon = "Arctic Warrior"
            CFrameQ = CFrame.new(5668.1372070313, 28.202531814575, -6484.6005859375)
            CFrameMon = CFrame.new(5935.4541015625, 77.26016998291, -6472.7568359375)
            if (LevelFarmQuest or LevelFarmNoQuest or SelectMonster_Quest_Farm or SelectMonster_NoQuest_Farm or DevilMastery_Farm) and (CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422))
            end
        elseif Lv == 1375 or Lv <= 1424 or _G.SelectMonster == "Snow Lurker [Lv. 1375]" then -- Snow Lurker
            Ms = "Snow Lurker"
            NameQuest = "FrostQuest"
            QuestLv = 2
            NameMon = "Snow Lurker"
            CFrameQ = CFrame.new(5668.1372070313, 28.202531814575, -6484.6005859375)
            CFrameMon = CFrame.new(5628.482421875, 57.574996948242, -6618.3481445313)
        elseif Lv == 1425 or Lv <= 1449 or _G.SelectMonster == "Sea Soldier [Lv. 1425]" then -- Sea Soldier
            Ms = "Sea Soldier"
            NameQuest = "ForgottenQuest"
            QuestLv = 1
            NameMon = "Sea Soldier"
            CFrameQ = CFrame.new(-3054.5827636719, 236.87213134766, -10147.790039063)
            CFrameMon = CFrame.new(-3185.0153808594, 58.789089202881, -9663.6064453125)
        elseif Lv >= 1450 or _G.SelectMonster == "Water Fighter [Lv. 1450]" then -- Water Fighter
            Ms = "Water Fighter"
            NameQuest = "ForgottenQuest"
            QuestLv = 2
            NameMon = "Water Fighter"
            CFrameQ = CFrame.new(-3054.5827636719, 236.87213134766, -10147.790039063)
            CFrameMon = CFrame.new(-3262.9301757813, 298.69036865234, -10552.529296875)
        end
    end
    if Third_Sea then
        if Lv == 1500 or Lv <= 1524 or _G.SelectMonster == "Pirate Millionaire [Lv. 1500]" then -- Pirate Millionaire
            Ms = "Pirate Millionaire"
            NameQuest = "PiratePortQuest"
            QuestLv = 1
            NameMon = "Pirate Millionaire"
            CFrameQ = CFrame.new(-289.61752319336, 43.819011688232, 5580.0903320313)
            CFrameMon = CFrame.new(-435.68109130859, 189.69866943359, 5551.0756835938)
        elseif Lv == 1525 or Lv <= 1574 or _G.SelectMonster == "Pistol Billionaire [Lv. 1525]" then -- Pistol Billoonaire
            Ms = "Pistol Billionaire"
            NameQuest = "PiratePortQuest"
            QuestLv = 2
            NameMon = "Pistol Billionaire"
            CFrameQ = CFrame.new(-289.61752319336, 43.819011688232, 5580.0903320313)
            CFrameMon = CFrame.new(-236.53652954102, 217.46676635742, 6006.0883789063)
        elseif Lv == 1575 or Lv <= 1599 or _G.SelectMonster == "Dragon Crew Warrior [Lv. 1575]" then -- Dragon Crew Warrior
            Ms = "Dragon Crew Warrior"
            NameQuest = "DragonCrewQuest"
            QuestLv = 1
            NameMon = "Dragon Crew Warrior"
            CFrameQ = CFrame.new(6735.11084, 126.990463, -711.097961, 0.629286051, -0, -0.777173758, 0, 1, -0, 0.777173758, 0, 0.629286051)
            CFrameMon = CFrame.new(6301.9975585938, 104.77153015137, -1082.6075439453)
        elseif Lv == 1600 or Lv <= 1624 or _G.SelectMonster == "Dragon Crew Archer [Lv. 1600]" then -- Dragon Crew Archer
            Ms = "Dragon Crew Archer"
            NameQuest = "DragonCrewQuest"
            QuestLv = 2
            NameMon = "Dragon Crew Archer"
            CFrameQ = CFrame.new(6735.11084, 126.990463, -711.097961, 0.629286051, -0, -0.777173758, 0, 1, -0, 0.777173758, 0, 0.629286051)
            CFrameMon = CFrame.new(6831.1171875, 441.76708984375, 446.58615112305)
        elseif Lv == 1625 or Lv <= 1649 or _G.SelectMonster == "Hydra Enforcer [Lv. 1625]" then -- Female Islander 
            Ms = "Hydra Enforcer"
            NameQuest = "VenomCrewQuest"
            QuestLv = 1
            NameMon = "Hydra Enforcer"
            CFrameQ = CFrame.new(5214.33936, 1003.46765, 759.507324, 0.998771548, 0, 0.0495514274, 0, 1, 0, -0.0495514274, 0, 0.9987715)
            CFrameMon = CFrame.new(5195.61182, 1089.23682, 617.974304, -0.546986341, -1.6157415e-08, 0.837141514, -3.3323051e-08, 1, -2.47250798e-09, -0.837141514, -2.92485378e-08, -0.546986341)
        elseif Lv == 1650 or Lv <= 1699 or _G.SelectMonster == "Venomous Assailant [Lv. 1650]" then -- Giant Islander
            Ms = "Venomous Assailant"
            NameQuest = "VenomCrewQuest"
            QuestLv = 2
            NameMon = "Venomous Assailant"
            CFrameQ = CFrame.new(5214.33936, 1003.46765, 759.507324, 0.998771548, 0, 0.0495514274, 0, 1, 0, -0.0495514274, 0, 0.9987715)
            CFrameMon = CFrame.new(5195.61182, 1089.23682, 617.974304, -0.546986341, -1.6157415e-08, 0.837141514, -3.3323051e-08, 1, -2.47250798e-09, -0.837141514, -2.92485378e-08, -0.546986341)
        elseif Lv == 1700 or Lv <= 1724 or _G.SelectMonster == "Marine Commodore [Lv. 1700]" then -- Marine Commodore
            Ms = "Marine Commodore"
            NameQuest = "MarineTreeIsland"
            QuestLv = 1
            NameMon = "Marine Commodore"
            CFrameQ = CFrame.new(2179.98828125, 28.731239318848, -6740.0551757813)
            CFrameMon = CFrame.new(2198.0063476563, 128.71075439453, -7109.5043945313)
        elseif Lv == 1725 or Lv <= 1774 or _G.SelectMonster == "Marine Rear Admiral [Lv. 1725]" then -- Marine Rear Admiral
            Ms = "Marine Rear Admiral"
            NameQuest = "MarineTreeIsland"
            QuestLv = 2
            NameMon = "Marine Rear Admiral"
            CFrameQ = CFrame.new(2179.98828125, 28.731239318848, -6740.0551757813)
            CFrameMon = CFrame.new(3294.3142089844, 385.41125488281, -7048.6342773438)
        elseif Lv == 1775 or Lv <= 1799 or _G.SelectMonster == "Fishman Raider [Lv. 1775]" then -- Fishman Raide
            Ms = "Fishman Raider"
            NameQuest = "DeepForestIsland3"
            QuestLv = 1
            NameMon = "Fishman Raider"
            CFrameQ = CFrame.new(-10582.759765625, 331.78845214844, -8757.666015625)
            CFrameMon = CFrame.new(-10553.268554688, 521.38439941406, -8176.9458007813)
        elseif Lv == 1800 or Lv <= 1824 or _G.SelectMonster == "Fishman Captain [Lv. 1800]" then -- Fishman Captain
            Ms = "Fishman Captain"
            NameQuest = "DeepForestIsland3"
            QuestLv = 2
            NameMon = "Fishman Captain"
            CFrameQ = CFrame.new(-10583.099609375, 331.78845214844, -8759.4638671875)
            CFrameMon = CFrame.new(-10789.401367188, 427.18637084961, -9131.4423828125)
        elseif Lv == 1825 or Lv <= 1849 or _G.SelectMonster == "Forest Pirate [Lv. 1825]" then -- Forest Pirate
            Ms = "Forest Pirate"
            NameQuest = "DeepForestIsland"
            QuestLv = 1
            NameMon = "Forest Pirate"
            CFrameQ = CFrame.new(-13232.662109375, 332.40396118164, -7626.4819335938)
            CFrameMon = CFrame.new(-13489.397460938, 400.30349731445, -7770.251953125)
        elseif Lv == 1850 or Lv <= 1899 or _G.SelectMonster == "Mythological Pirate [Lv. 1850]" then -- Mythological Pirate
            Ms = "Mythological Pirate"
            NameQuest = "DeepForestIsland"
            QuestLv = 2
            NameMon = "Mythological Pirate"
            CFrameQ = CFrame.new(-13232.662109375, 332.40396118164, -7626.4819335938)
            CFrameMon = CFrame.new(-13508.616210938, 582.46228027344, -6985.3037109375)
        elseif Lv == 1900 or Lv <= 1924 or _G.SelectMonster == "Jungle Pirate [Lv. 1900]" then -- Jungle Pirate
            Ms = "Jungle Pirate"
            NameQuest = "DeepForestIsland2"
            QuestLv = 1
            NameMon = "Jungle Pirate"
            CFrameQ = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
            CFrameMon = CFrame.new(-12267.103515625, 459.75262451172, -10277.200195313)
        elseif Lv == 1925 or Lv <= 1974 or _G.SelectMonster == "Musketeer Pirate [Lv. 1925]" then -- Musketeer Pirate
            Ms = "Musketeer Pirate"
            NameQuest = "DeepForestIsland2"
            QuestLv = 2
            NameMon = "Musketeer Pirate"
            CFrameQ = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
            CFrameMon = CFrame.new(-13291.5078125, 520.47338867188, -9904.638671875)
        elseif Lv == 1975 or Lv <= 1999 or _G.SelectMonster == "Reborn Skeleton [Lv. 1975]" then
            Ms = "Reborn Skeleton"
            NameQuest = "HauntedQuest1"
            QuestLv = 1
            NameMon = "Reborn Skeleton"
            CFrameQ = CFrame.new(-9480.80762, 142.130661, 5566.37305, -0.00655503059, 4.52954225e-08, -0.999978542, 2.04920472e-08, 1, 4.51620679e-08, 0.999978542, -2.01955679e-08, -0.00655503059)
            CFrameMon = CFrame.new(-8761.77148, 183.431747, 6168.33301, 0.978073597, -1.3950732e-05, -0.208259016, -1.08073925e-06, 1, -7.20630269e-05, 0.208259016, 7.07080399e-05, 0.978073597)
        elseif Lv == 2000 or Lv <= 2024 or _G.SelectMonster == "Living Zombie [Lv. 2000]" then
            Ms = "Living Zombie"
            NameQuest = "HauntedQuest1"
            QuestLv = 2
            NameMon = "Living Zombie"
            CFrameQ = CFrame.new(-9480.80762, 142.130661, 5566.37305, -0.00655503059, 4.52954225e-08, -0.999978542, 2.04920472e-08, 1, 4.51620679e-08, 0.999978542, -2.01955679e-08, -0.00655503059)
            CFrameMon = CFrame.new(-10103.7529, 238.565979, 6179.75977, 0.999474227, 2.77547141e-08, 0.0324240364, -2.58006327e-08, 1, -6.06848474e-08, -0.0324240364, 5.98163865e-08, 0.999474227)
        elseif Lv == 2025 or Lv <= 2049 or _G.SelectMonster == "Demonic Soul [Lv. 2025]" then
            Ms = "Demonic Soul"
            NameQuest = "HauntedQuest2"
            QuestLv = 1
            NameMon = "Demonic Soul"
            CFrameQ = CFrame.new(-9516.9931640625, 178.00651550293, 6078.4653320313)
            CFrameMon = CFrame.new(-9712.03125, 204.69589233398, 6193.322265625)
        elseif Lv == 2050 or Lv <= 2074 or _G.SelectMonster == "Posessed Mummy [Lv. 2050]" then
            Ms = "Posessed Mummy"
            NameQuest = "HauntedQuest2"
            QuestLv = 2
            NameMon = "Posessed Mummy"
            CFrameQ = CFrame.new(-9516.9931640625, 178.00651550293, 6078.4653320313)
            CFrameMon = CFrame.new(-9545.7763671875, 69.619895935059, 6339.5615234375)
        elseif Lv == 2075 or Lv <= 2099 or _G.SelectMonster == "Peanut Scout [Lv. 2075]" then
            Ms = "Peanut Scout"
            NameQuest = "NutsIslandQuest"
            QuestLv = 1
            NameMon = "Peanut Scout"
            CFrameQ = CFrame.new(-2105.53198, 37.2495995, -10195.5088, -0.766061664, 0, -0.642767608, 0, 1, 0, 0.642767608, 0, -0.766061664)
            CFrameMon = CFrame.new(-2150.587890625, 122.49767303467, -10358.994140625)
        elseif Lv == 2100 or Lv <= 2124 or _G.SelectMonster == "Peanut President [Lv. 2100]" then
            Ms = "Peanut President"
            NameQuest = "NutsIslandQuest"
            QuestLv = 2
            NameMon = "Peanut President"
            CFrameQ = CFrame.new(-2105.53198, 37.2495995, -10195.5088, -0.766061664, 0, -0.642767608, 0, 1, 0, 0.642767608, 0, -0.766061664)
            CFrameMon = CFrame.new(-2150.587890625, 122.49767303467, -10358.994140625)
        elseif Lv == 2125 or Lv <= 2149 or _G.SelectMonster == "Ice Cream Chef [Lv. 2125]" then
            Ms = "Ice Cream Chef"
            NameQuest = "IceCreamIslandQuest"
            QuestLv = 1
            NameMon = "Ice Cream Chef"
            CFrameQ = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
            CFrameMon = CFrame.new(-789.941528, 209.382889, -11009.9805, -0.0703101531, -0, -0.997525156, -0, 1.00000012, -0, 0.997525275, 0, -0.0703101456)
        elseif Lv == 2150 or Lv <= 2199 or _G.SelectMonster == "Ice Cream Commander [Lv. 2150]" then
            Ms = "Ice Cream Commander"
            NameQuest = "IceCreamIslandQuest"
            QuestLv = 2
            NameMon = "Ice Cream Commander"
            CFrameQ = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
            CFrameMon = CFrame.new(-789.941528, 209.382889, -11009.9805, -0.0703101531, -0, -0.997525156, -0, 1.00000012, -0, 0.997525275, 0, -0.0703101456)
        elseif Lv == 2200 or Lv <= 2224 or _G.SelectMonster == "Cookie Crafter [Lv. 2200]" then
            Ms = "Cookie Crafter"
            NameQuest = "CakeQuest1"
            QuestLv = 1
            NameMon = "Cookie Crafter"
            CFrameQ = CFrame.new(-2022.29858, 36.9275894, -12030.9766, -0.961273909, 0, -0.275594592, 0, 1, 0, 0.275594592, 0, -0.961273909)
            CFrameMon = CFrame.new(-2321.71216, 36.699482, -12216.7871, -0.780074954, 0, 0.625686109, 0, 1, 0, -0.625686109, 0, -0.780074954)
        elseif Lv == 2225 or Lv <= 2249 or _G.SelectMonster == "Cake Guard [Lv. 2225]" then
            Ms = "Cake Guard"
            NameQuest = "CakeQuest1"
            QuestLv = 2
            NameMon = "Cake Guard"
            CFrameQ = CFrame.new(-2022.29858, 36.9275894, -12030.9766, -0.961273909, 0, -0.275594592, 0, 1, 0, 0.275594592, 0, -0.961273909)
            CFrameMon = CFrame.new(-1418.11011, 36.6718941, -12255.7324, 0.0677844882, 0, 0.997700036, 0, 1, 0, -0.997700036, 0, 0.0677844882)
        elseif Lv == 2250 or Lv <= 2274 or _G.SelectMonster == "Baking Staff [Lv. 2250]" then
            Ms = "Baking Staff"
            NameQuest = "CakeQuest2"
            QuestLv = 1
            NameMon = "Baking Staff"
            CFrameQ = CFrame.new(-1928.31763, 37.7296638, -12840.626, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-1980.43848, 36.6716766, -12983.8418, -0.254443765, 0, -0.967087567, 0, 1, 0, 0.967087567, 0, -0.254443765)
        elseif Lv == 2275 or Lv <= 2299 or _G.SelectMonster == "Head Baker [Lv. 2275]" then
            Ms = "Head Baker"
            NameQuest = "CakeQuest2"
            QuestLv = 2
            NameMon = "Head Baker"
            CFrameQ = CFrame.new(-1928.31763, 37.7296638, -12840.626, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-2251.5791, 52.2714615, -13033.3965, -0.991971016, 0, -0.126466095, 0, 1, 0, 0.126466095, 0, -0.991971016)
        elseif Lv == 2300 or Lv <= 2324 or _G.SelectMonster == "Cocoa Warrior [Lv. 2300]" then
            Ms = "Cocoa Warrior"
            NameQuest ="ChocQuest1"
            QuestLv = 1
            NameMon = "Cocoa Warrior"
            CFrameQ = CFrame.new(231.75, 23.9003029, -12200.292, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            CFrameMon = CFrame.new(167.978516, 26.2254658, -12238.874, -0.939700961, 0, 0.341998369, 0, 1, 0, -0.341998369, 0, -0.939700961)
        elseif Lv == 2325 or Lv <= 2349 or _G.SelectMonster == "Chocolate Bar Battler [Lv. 2325]" then
            Ms = "Chocolate Bar Battler"
            NameQuest = "ChocQuest1"
            QuestLv = 2
            NameMon = "Chocolate Bar Battler"
            CFrameQ = CFrame.new(231.75, 23.9003029, -12200.292, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            CFrameMon = CFrame.new(701.312073, 25.5824986, -12708.2148, -0.342042685, 0, -0.939684391, 0, 1, 0, 0.939684391, 0, -0.342042685)
        elseif Lv == 2350 or Lv <= 2374 or _G.SelectMonster == "Sweet Thief [Lv. 2350]" then
            Ms = "Sweet Thief"
            NameQuest = "ChocQuest2"
            QuestLv = 1
            NameMon = "Sweet Thief"
            CFrameQ = CFrame.new(151.198242, 23.8907146, -12774.6172, 0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, 0.422592998)
            CFrameMon = CFrame.new(-140.258301, 25.5824986, -12652.3115, 0.173624337, -0, -0.984811902, 0, 1, -0, 0.984811902, 0, 0.173624337)
        elseif Lv == 2375 or Lv <= 2400 or _G.SelectMonster == "Candy Rebel [Lv. 2375]" then
            Ms = "Candy Rebel"
            NameQuest = "ChocQuest2"
            QuestLv = 2
            NameMon = "Candy Rebel"
            CFrameQ = CFrame.new(151.198242, 23.8907146, -12774.6172, 0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, 0.422592998)
            CFrameMon = CFrame.new(47.9231453, 25.5824986, -13029.2402, -0.819156051, 0, -0.573571265, 0, 1, 0, 0.573571265, 0, -0.819156051)
        elseif Lv == 2400 or Lv <= 2424 or _G.SelectMonster == "Candy Pirate [Lv. 2400]" then
            Ms = "Candy Pirate"
            NameQuest = "CandyQuest1"
            QuestLv = 1
            NameMon = "Candy Pirate"
            CFrameQ = CFrame.new(-1149.328, 13.5759039, -14445.6143, -0.156446099, 0, -0.987686574, 0, 1, 0, 0.987686574, 0, -0.156446099)
            CFrameMon = CFrame.new(-1437.56348, 17.1481285, -14385.6934, 0.173624337, -0, -0.984811902, 0, 1, -0, 0.984811902, 0, 0.173624337)
        elseif Lv == 2425 or Lv <= 2449 or _G.SelectMonster == "Snow Demon [Lv. 2425]" then
            Ms = "Snow Demon"
            NameQuest = "CandyQuest1"
            QuestLv = 2
            NameMon = "Snow Demon"
            CFrameQ = CFrame.new(-1149.328, 13.5759039, -14445.6143, -0.156446099, 0, -0.987686574, 0, 1, 0, 0.987686574, 0, -0.156446099)
            CFrameMon = CFrame.new(-916.222656, 17.1481285, -14638.8125, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)

        elseif Lv == 2450 or Lv <= 2474 or _G.SelectMonster == "Isle Outlaw [Lv. 2450]" then
            Ms = "Isle Outlaw"
            NameQuest = "TikiQuest1"
            QuestLv = 1
            NameMon = "Isle Outlaw"
            CFrameQ = CFrame.new(-16548.8164, 55.6059914, -172.8125, 0.213092566, -0, -0.977032006, 0, 1, -0, 0.977032006, 0, 0.213092566)
            CFrameMon = CFrame.new(-16122.4062, 10.6328173, -257.351685, -0.630029082, 0, 0.776571631, 0, 1, 0, -0.776571631, 0, -0.630029082)
        elseif Lv == 2475 or Lv <= 2499 or _G.SelectMonster == "Island Boy [2475]" then
            Ms = "Island Boy"
            NameQuest = "TikiQuest1"
            QuestLv = 2
            NameMon = "Island Boy"
            CFrameQ = CFrame.new(-16548.8164, 55.6059914, -172.8125, 0.213092566, -0, -0.977032006, 0, 1, -0, 0.977032006, 0, 0.213092566)
            CFrameMon = CFrame.new(-16736.2266, 20.533947, -131.718811, 0.546393692, 0, 0.837528467, 0, 1, 0, -0.837528467, 0, 0.546393692)
        elseif Lv == 2500 or Lv <= 2524 or _G.SelectMonster == "Sun-kissed Warrior [Lv. 2500]" then
            Ms = "Sun-kissed Warrior"
            NameQuest = "TikiQuest2"
            QuestLv = 1
            NameMon = "Sun-"
            CFrameQ = CFrame.new(-16541.0215, 54.770813, 1051.46118, 0.0410757065, -0, -0.999156058, 0, 1, -0, 0.999156058, 0, 0.0410757065)
            CFrameMon = CFrame.new(-16413.5078, 54.6350479, 1054.43555, -0.999391913, 0, -0.034868788, 0, 1, 0, 0.034868788, 0, -0.999391913)
        elseif Lv == 2525 or Lv <= 2549 or _G.SelectMonster == "Isle Champion [Lv. 2525]" then
            Ms = "Isle Champion"
            NameQuest = "TikiQuest2"
            QuestLv = 2
            NameMon = "Isle Champion"
            CFrameQ = CFrame.new(-16541.0215, 54.770813, 1051.46118, 0.0410757065, -0, -0.999156058, 0, 1, -0, 0.999156058, 0, 0.0410757065)
            CFrameMon = CFrame.new(-16787.3203, 20.6350517, 992.131836, -0.775471091, 0, 0.631383121, 0, 1, 0, -0.631383121, 0, -0.775471091)
        elseif Lv == 2550 or Lv <= 2574 or _G.SelectMonster == "Serpent Hunter [Lv. 2550]" then
            Ms = "Serpent Hunter"
            NameQuest = "TikiQuest3"
            QuestLv = 1
            NameMon = "Serpent Hunter"
            CFrameQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-16654.7754, 105.286232, 1579.67444, 0.999096751, 4.45934489e-08, 0.0424928814, -4.38822667e-08, 1, -1.76692847e-08, -0.0424928814, 1.57886415e-08, 0.999096751)
        elseif Lv >= 2575 or _G.SelectMonster == "Skull Slayer [Lv. 2575]" then
            Ms = "Skull Slayer"
            NameQuest = "TikiQuest3"
            QuestLv = 2
            NameMon = "Skull Slayer"
            CFrameQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-16654.7754, 105.286232, 1579.67444, 0.999096751, 4.45934489e-08, 0.0424928814, -4.38822667e-08, 1, -1.76692847e-08, -0.0424928814, 1.57886415e-08, 0.999096751)
        end
    end
end

--// Select Monster
if First_Sea then
    tableMon = {"Bandit [Lv. 5]","Monkey [Lv. 14]","Gorilla [Lv. 20]","Pirate [Lv. 35]","Brute [Lv. 45]","Desert Bandit [Lv. 60]","Desert Officer [Lv. 70]","Snow Bandit [Lv. 90]","Snowman [Lv. 100]","Chief Petty Officer [Lv. 120]","Sky Bandit [Lv. 150]","Dark Master [Lv. 175]","Prisoner [Lv. 190]", "Dangerous Prisoner [Lv. 210]","Toga Warrior [Lv. 250]","Gladiator [Lv. 275]","Military Soldier [Lv. 300]","Military Spy [Lv. 325]","Fishman Warrior [Lv. 375]","Fishman Commando [Lv. 400]","God's Guard [Lv. 450]","Shanda [Lv. 475]","Royal Squad [Lv. 525]","Royal Soldier [Lv. 550]","Galley Pirate [Lv. 625]","Galley Captain [Lv. 650]"}
elseif Second_Sea then
    tableMon = {"Raider [Lv. 700]","Mercenary [Lv. 725]","Swan Pirate [Lv. 775]","Factory Staff [Lv. 800]","Marine Lieutenant [Lv. 875]","Marine Captain [Lv. 900]","Zombie [Lv. 950]","Vampire [Lv. 975]","Snow Trooper [Lv. 1000]","Winter Warrior [Lv. 1050]","Lab Subordinate [Lv. 1100]","Horned Warrior [Lv. 1125]","Magma Ninja [Lv. 1175]","Lava Pirate [Lv. 1200]","Ship Deckhand [Lv. 1250]","Ship Engineer [Lv. 1275]","Ship Steward [Lv. 1300]","Ship Officer [Lv. 1325]","Arctic Warrior [Lv. 1350]","Snow Lurker [Lv. 1375]","Sea Soldier [Lv. 1425]","Water Fighter [Lv. 1450]"}
elseif Third_Sea then
    tableMon = {"Pirate Millionaire [Lv. 1500]","Dragon Crew Warrior [Lv. 1575]","Dragon Crew Archer [Lv. 1600]","Hydra Enforcer [Lv. 1625]","Venomous Assailant [Lv. 1650]","Marine Commodore [Lv. 1700]","Marine Rear Admiral [Lv. 1725]","Fishman Raider [Lv. 1775]","Fishman Captain [Lv. 1800]","Forest Pirate [Lv. 1825]","Mythological Pirate [Lv. 1850]","Jungle Pirate [Lv. 1900]","Musketeer Pirate [Lv. 1925]","Reborn Skeleton [Lv. 1975]","Living Zombie [Lv. 2000]","Demonic Soul [Lv. 2025]","Posessed Mummy [Lv. 2050]", "Peanut Scout [Lv. 2075]", "Peanut President [Lv. 2100]", "Ice Cream Chef [Lv. 2125]", "Ice Cream Commander [Lv. 2150]", "Cookie Crafter [Lv. 2200]", "Cake Guard [Lv. 2225]", "Baking Staff [Lv. 2250]", "Head Baker [Lv. 2275]", "Cocoa Warrior [Lv. 2300]", "Chocolate Bar Battler [Lv. 2325]", "Sweet Thief [Lv. 2350]", "Candy Rebel [Lv. 2375]", "Candy Pirate [Lv. 2400]", "Snow Demon [Lv. 2425]",
        "Isle Outlaw [Lv. 2450]", "Island Boy [2475]", "Sun-kissed Warrior [Lv. 2500]", "Isle Champion [Lv. 2525]", "Serpent Hunter [Lv. 2550]", "Skull Slayer [Lv. 2575]"
    }
end

-- ---- 09a_island_list.lua ----
if First_Sea then
    IslandCheck = {
        "Start Island";
        "Marine Start";
        "Middle Town";
        "Jungle";
        "Pirate Village";
        "Desert";
        "Frozen Village";
        "Marine Ford";
        "Colosseum 1";
        "Sky island 1";
        "Sky island 2";
        "Sky island 3";
        "Sky island 4";
        "Prison";
        "Magma Village";
        "UndeyWater City";
        "Fountain City";
        "House Cyborgs";
        "Shanks Room";
        "Mob Island";
        "Sea Beast";
    }
elseif Second_Sea then
    IslandCheck = {
        "Dock";
        "Kingdom of Rose";
        "Mansion 1";
        "Flamingo Room";
        "Green Zone";
        "Cafe";
        "Factory";
        "Colosseum 2";
        "Grave Island";
        "Snow Mountain";
        "Cold Island";
        "Hot Island";
        "Cursed Ship";
        "Ice Castle";
        "Forgotten Island";
        "Usoapp Island";
        "Minisky Island";
        "Sea Beast";
    }
elseif Third_Sea then
    IslandCheck = {
        "Port Town";
        "Hydra Island";
        "Great Tree";
        "Castle on the Sea";
        "Floating Turtle";
        "Mansion 2";
        "Secret Temple";
        "Friendly Arena";
        "Beautiful Pirate Domain";
        "Teler Park";
        "Peanut Island";
        "Chocolate Island";
        "Ice Cream Island";
        "Haunted Castle";
        "Cake Loaf";
        "Candy Cane";
        "Tiki Outpost";
        "Raid Lab";
        "Mini Sky";
        "Sea Beast";
    }
end

-- ---- 09b_island_chain.lua ----
local function TeleportToSelectedIsland()
    if SelectedIsland == "Start Island" then
        if BypassTeleport then
            BTP(CFrame.new(1071.2832, 16.3085976, 1426.86792))
        else
            Tween(CFrame.new(1071.2832, 16.3085976, 1426.86792))
        end
    elseif SelectedIsland == "Marine Start" then
        if BypassTeleport then
            BTP(CFrame.new(-2573.3374, 6.88881969, 2046.99817))
        else
            Tween(CFrame.new(-2573.3374, 6.88881969, 2046.99817))
        end
    elseif SelectedIsland == "Middle Town" then
        if BypassTeleport then
            BTP(CFrame.new(-655.824158, 7.88708115, 1436.67908))
        else
            Tween(CFrame.new(-655.824158, 7.88708115, 1436.67908))
        end
    elseif SelectedIsland == "Jungle" then
        if BypassTeleport then
            BTP(CFrame.new(-1249.77222, 11.8870859, 341.356476))
        else
            Tween(CFrame.new(-1249.77222, 11.8870859, 341.356476))
        end
    elseif SelectedIsland == "Pirate Village" then
        if BypassTeleport then
            BTP(CFrame.new(-1122.34998, 4.78708982, 3855.91992))
        else
            Tween(CFrame.new(-1122.34998, 4.78708982, 3855.91992))
        end
    elseif SelectedIsland == "Desert" then
        if BypassTeleport then
            BTP(CFrame.new(1094.14587, 6.47350502, 4192.88721))
        else
            Tween(CFrame.new(1094.14587, 6.47350502, 4192.88721))
        end
    elseif SelectedIsland == "Frozen Village" then
        if BypassTeleport then
            BTP(CFrame.new(1198.00928, 27.0074959, -1211.73376))
        else
            Tween(CFrame.new(1198.00928, 27.0074959, -1211.73376))
        end
    elseif SelectedIsland == "Marine Ford" then
        if BypassTeleport then
            BTP(CFrame.new(-4505.375, 20.687294, 4260.55908))
        else
            Tween(CFrame.new(-4505.375, 20.687294, 4260.55908))
        end
    elseif SelectedIsland == "Colosseum 1" then
        if BypassTeleport then
            BTP(CFrame.new(-1428.35474, 7.38933945, -3014.37305))
        else
            Tween(CFrame.new(-1428.35474, 7.38933945, -3014.37305))
        end
    elseif SelectedIsland == "Sky island 1" then
        if BypassTeleport then
            BTP(CFrame.new(-4970.21875, 717.707275, -2622.35449))
        else
            Tween(CFrame.new(-4970.21875, 717.707275, -2622.35449))
        end
    elseif SelectedIsland == "Sky island 2" then
        if BypassTeleport then
            BTP(CFrame.new(-4813.0249, 903.708557, -1912.69055))
        else
            Tween(CFrame.new(-4813.0249, 903.708557, -1912.69055))
        end
    elseif SelectedIsland == "Sky island 3" then
        if BypassTeleport then
            BTP(CFrame.new(-7952.31006, 5545.52832, -320.704956))
        else
            Tween(CFrame.new(-7952.31006, 5545.52832, -320.704956))
        end
    elseif SelectedIsland == "Sky island 4" then
        if BypassTeleport then
            BTP(CFrame.new(-7793.43896, 5607.22168, -2016.58362))
        else
            Tween(CFrame.new(-7793.43896, 5607.22168, -2016.58362))
        end
    elseif SelectedIsland == "Prison" then
        if BypassTeleport then
            BTP(CFrame.new(4854.16455, 5.68742752, 740.194641))
        else
            Tween(CFrame.new(4854.16455, 5.68742752, 740.194641))
        end
    elseif SelectedIsland == "Magma Village" then
        if BypassTeleport then
            BTP(CFrame.new(-5231.75879, 8.61593437, 8467.87695))
        else
            Tween(CFrame.new(-5231.75879, 8.61593437, 8467.87695))
        end
    elseif SelectedIsland == "UndeyWater City" then
        if BypassTeleport then
            BTP(CFrame.new(61163.8516, 11.7796879, 1819.78418))
        else
            Tween(CFrame.new(61163.8516, 11.7796879, 1819.78418))
        end
    elseif SelectedIsland == "Fountain City" then
        if BypassTeleport then
            TP2(CFrame.new(5132.7124, 4.53632832, 4037.8562))
        else
            Tween(CFrame.new(5132.7124, 4.53632832, 4037.8562))
        end
    elseif SelectedIsland == "House Cyborgs" then
        if BypassTeleport then
            BTP(CFrame.new(6262.72559, 71.3003616, 3998.23047))
        else
            Tween(CFrame.new(6262.72559, 71.3003616, 3998.23047))
        end
    elseif SelectedIsland == "Shanks Room" then
        if BypassTeleport then
            BTP(CFrame.new(-1442.16553, 29.8788261, -28.3547478))
        else
            Tween(CFrame.new(-1442.16553, 29.8788261, -28.3547478))
        end
    elseif SelectedIsland == "Mob Island" then
        if BypassTeleport then
            BTP(CFrame.new(-2850.20068, 7.39224768, 5354.99268))
        else
            Tween(CFrame.new(-2850.20068, 7.39224768, 5354.99268))
        end
    elseif SelectedIsland == "Dock" then
        if BypassTeleport then
            BTP(CFrame.new(82.9490662, 18.0710983, 2834.98779))
        else
            Tween(CFrame.new(82.9490662, 18.0710983, 2834.98779))
        end
    elseif SelectedIsland == "Kingdom of Rose" then
        if BypassTeleport then
            BTP(CFrame.new(-394.983521, 118.503128, 1245.8446))
        else
            Tween(CFrame.new(-394.983521, 118.503128, 1245.8446))
        end
    elseif SelectedIsland == "Mansion 1" then
        if BypassTeleport then
            BTP(CFrame.new(-390.096313, 331.886475, 673.464966))
        else
            Tween(CFrame.new(-390.096313, 331.886475, 673.464966))
        end
    elseif SelectedIsland == "Flamingo Room" then
        if BypassTeleport then
            BTP(CFrame.new(2302.19019, 15.1778421, 663.811035))
        else
            Tween(CFrame.new(2302.19019, 15.1778421, 663.811035))
        end
    elseif SelectedIsland == "Green Zone" then
        if BypassTeleport then
            BTP(CFrame.new(-2372.14697, 72.9919434, -3166.51416))
        else
            Tween(CFrame.new(-2372.14697, 72.9919434, -3166.51416))
        end
    elseif SelectedIsland == "Cafe" then
        if BypassTeleport then
            BTP(CFrame.new(-385.250916, 73.0458984, 297.388397))
        else
            Tween(CFrame.new(-385.250916, 73.0458984, 297.388397))
        end
    elseif SelectedIsland == "Factory" then
        if BypassTeleport then
            BTP(CFrame.new(430.42569, 210.019623, -432.504791))
        else
            Tween(CFrame.new(430.42569, 210.019623, -432.504791))
        end
    elseif SelectedIsland == "Colosseum 2" then
        if BypassTeleport then
            BTP(CFrame.new(-1836.58191, 44.5890656, 1360.30652))
        else
            Tween(CFrame.new(-1836.58191, 44.5890656, 1360.30652))
        end
    elseif SelectedIsland == "Grave Island" then
        if BypassTeleport then
            BTP(CFrame.new(-5411.47607, 48.8234024, -721.272522))
        else
            Tween(CFrame.new(-5411.47607, 48.8234024, -721.272522))
        end
    elseif SelectedIsland == "Snow Mountain" then
        if BypassTeleport then
            BTP(CFrame.new(511.825226, 401.765198, -5380.396))
        else
            Tween(CFrame.new(511.825226, 401.765198, -5380.396))
        end
    elseif SelectedIsland == "Cold Island" then
        if BypassTeleport then
            BTP(CFrame.new(-6026.96484, 14.7461271, -5071.96338))
        else
            Tween(CFrame.new(-6026.96484, 14.7461271, -5071.96338))
        end
    elseif SelectedIsland == "Hot Island" then
        if BypassTeleport then
            BTP(CFrame.new(-5478.39209, 15.9775667, -5246.9126))
        else
            Tween(CFrame.new(-5478.39209, 15.9775667, -5246.9126))
        end
    elseif SelectedIsland == "Cursed Ship" then
        if BypassTeleport then
            BTP(CFrame.new(902.059143, 124.752518, 33071.8125))
        else
            Tween(CFrame.new(902.059143, 124.752518, 33071.8125))
        end
    elseif SelectedIsland == "Ice Castle" then
        if BypassTeleport then
            BTP(CFrame.new(5400.40381, 28.21698, -6236.99219))
        else
            Tween(CFrame.new(5400.40381, 28.21698, -6236.99219))
        end
    elseif SelectedIsland == "Forgotten Island" then
        if BypassTeleport then
            BTP(CFrame.new(-3043.31543, 238.881271, -10191.5791))
        else
            Tween(CFrame.new(-3043.31543, 238.881271, -10191.5791))
        end
    elseif SelectedIsland == "Usoapp Island" then
        if BypassTeleport then
            BTP(CFrame.new(4748.78857, 8.35370827, 2849.57959))
        else
            Tween(CFrame.new(4748.78857, 8.35370827, 2849.57959))
        end
    elseif SelectedIsland == "Minisky Island" then
        if BypassTeleport then
            BTP(CFrame.new(-260.358917, 49325.7031, -35259.3008))
        else
            Tween(CFrame.new(-260.358917, 49325.7031, -35259.3008))
        end
    elseif SelectedIsland == "Port Town" then
        if BypassTeleport then
            BTP(CFrame.new(-610.309692, 57.8323097, 6436.33594))
        else
            Tween(CFrame.new(-610.309692, 57.8323097, 6436.33594))
        end
    elseif SelectedIsland == "Hydra Island" then
        if BypassTeleport then
            BTP(CFrame.new(5229.99561, 603.916565, 345.154022))
        else
            Tween(CFrame.new(5229.99561, 603.916565, 345.154022))
        end
    elseif SelectedIsland == "Great Tree" then
        if BypassTeleport then
            BTP(CFrame.new(2174.94873, 28.7312393, -6728.83154))
        else
            Tween(CFrame.new(2174.94873, 28.7312393, -6728.83154))
        end
    elseif SelectedIsland == "Castle on the Sea" then
        if BypassTeleport then
            BTP(CFrame.new(-5477.62842, 313.794739, -2808.4585))
        else
            Tween(CFrame.new(-5477.62842, 313.794739, -2808.4585))
        end
    elseif SelectedIsland == "Floating Turtle" then
        if BypassTeleport then
            BTP(CFrame.new(-10919.2998, 331.788452, -8637.57227))
        else
            Tween(CFrame.new(-10919.2998, 331.788452, -8637.57227))
        end
    elseif SelectedIsland == "Mansion 2" then
        if BypassTeleport then
            BTP(CFrame.new(-12553.8125, 332.403961, -7621.91748))
        else
            Tween(CFrame.new(-12553.8125, 332.403961, -7621.91748))
        end
    elseif SelectedIsland == "Secret Temple" then
        if BypassTeleport then
            BTP(CFrame.new(5217.35693, 6.56511116, 1100.88159))
        else
            Tween(CFrame.new(5217.35693, 6.56511116, 1100.88159))
        end
    elseif SelectedIsland == "Friendly Arena" then
        if BypassTeleport then
            BTP(CFrame.new(5220.28955, 72.8193436, -1450.86304))
        else
            Tween(CFrame.new(5220.28955, 72.8193436, -1450.86304))
        end
    elseif SelectedIsland == "Beautiful Pirate Domain" then
        if BypassTeleport then
            BTP(CFrame.new(5310.8095703125, 21.594484329224, 129.39053344727))
        else
            Tween(CFrame.new(5310.8095703125, 21.594484329224, 129.39053344727))
        end
    elseif SelectedIsland == "Teler Park" then
        if BypassTeleport then
            BTP(CFrame.new(-9512.3623046875, 142.13258361816, 5548.845703125))
        else
            Tween(CFrame.new(-9512.3623046875, 142.13258361816, 5548.845703125))
        end
    elseif SelectedIsland == "Peanut Island" then
        if BypassTeleport then
            BTP(CFrame.new(-2142, 48, -10031))
        else
            Tween(CFrame.new(-2142, 48, -10031))
        end
    elseif SelectedIsland == "Chocolate Island" then
        if BypassTeleport then
            BTP(CFrame.new(156.896484, 30.5935211, -12662.7031, -0.573599219, 0, 0.81913656, 0, 1, 0, -0.81913656, 0, -0.573599219))
        else
            Tween(CFrame.new(156.896484, 30.5935211, -12662.7031, -0.573599219, 0, 0.81913656, 0, 1, 0, -0.81913656, 0, -0.573599219))
        end
    elseif SelectedIsland == "Ice Cream Island" then
        if BypassTeleport then
            BTP(CFrame.new(-949, 59, -10907))
        else
            Tween(CFrame.new(-949, 59, -10907))
        end
    elseif SelectedIsland == "Haunted Castle" then
        if BypassTeleport then
            BTP(CFrame.new(-9530.61035, -132.860657, 5763.13477))
        else
            Tween(CFrame.new(-9530.61035, -132.860657, 5763.13477))
        end
    elseif SelectedIsland == "Cake Loaf" then
        if BypassTeleport then
            BTP(CFrame.new(-2099.33154, 66.9970703, -12128.585, 0.997561574, 0, 0.0697919354, 0, 1, 0, -0.0697919354, 0, 0.997561574))
        else
            Tween(CFrame.new(-2099.33154, 66.9970703, -12128.585, 0.997561574, 0, 0.0697919354, 0, 1, 0, -0.0697919354, 0, 0.997561574))
        end
    elseif SelectedIsland == "Candy Cane" then
        if BypassTeleport then
            BTP(CFrame.new(-1530.97144, 13.728817, -14770.0889, 0.898790359, -0, -0.438378751, 0, 1, -0, 0.438378751, 0, 0.898790359))
        else
            Tween(CFrame.new(-1530.97144, 13.728817, -14770.0889, 0.898790359, -0, -0.438378751, 0, 1, -0, 0.438378751, 0, 0.898790359))
        end
    elseif SelectedIsland == "Tiki Outpost" then
        if BypassTeleport then
            BTP(CFrame.new(-16548.8164, 55.6059914, -172.8125, 0.213092566, -0, -0.977032006, 0, 1, -0, 0.977032006, 0, 0.213092566))
        else
            Tween(CFrame.new(-16548.8164, 55.6059914, -172.8125, 0.213092566, -0, -0.977032006, 0, 1, -0, 0.977032006, 0, 0.213092566))
        end
    elseif SelectedIsland == "Raid Lab" then
        if BypassTeleport then
            BTP(CFrame.new(-5057.146484375, 314.54132080078, -2934.7995605469))
        else
            Tween(CFrame.new(-5057.146484375, 314.54132080078, -2934.7995605469))
        end
    elseif SelectedIsland == "Mini Sky" then
        if BypassTeleport then
            BTP(CFrame.new(-263.66668701172, 49325.49609375, -35260))
        else
            Tween(CFrame.new(-263.66668701172, 49325.49609375, -35260))
        end
    elseif SelectedIsland == "Sea Beast" then
        Tween(game:GetService("Workspace")["_WorldOrigin"].Locations["Sea of Treats"].CFrame)
    end
end

-- ---- 10_esp.lua ----
spawn(function()
    while wait() do
        pcall(function()
            if _G.ESPPlayer then
                for i,v in pairs(game.Players:GetChildren()) do
                    if v.Name ~= game.Players.LocalPlayer.Name then
                        if not v.Character.HumanoidRootPart:FindFirstChild("PlayerESP") then
                            local BillboardGui = Instance.new("BillboardGui")
                            local TextLabel = Instance.new("TextLabel")

                            BillboardGui.Parent = v.Character.HumanoidRootPart
                            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                            BillboardGui.Active = true
                            BillboardGui.Name = "PlayerESP"
                            BillboardGui.AlwaysOnTop = true
                            BillboardGui.LightInfluence = 1.000
                            BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                            TextLabel.Parent = BillboardGui
                            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.BackgroundTransparency = 1.000
                            TextLabel.Size = UDim2.new(0, 200, 0, 50)
                            TextLabel.Font = Enum.Font.GothamBold
						    TextLabel.FontSize = Enum.FontSize.Size14
                            TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.Text.Size = 35
                            TextLabel.TextStrokeTransparency = 0.5
                        end
                        local Dis = math.floor((MyRootPos() - ESPosition(v.Character and v.Character:FindFirstChild("HumanoidRootPart"))).Magnitude)
                        v.Character.HumanoidRootPart:FindFirstChild("PlayerESP").TextLabel.Text = v.DisplayName.."\n\n"..Dis.." M."
                        if v.Team == game.Players.LocalPlayer.Team then
                            v.Character.HumanoidRootPart:FindFirstChild("PlayerESP").TextLabel.TextColor3 = Color3.new(255,0,0)
                        else
                            v.Character.HumanoidRootPart:FindFirstChild("PlayerESP").TextLabel.TextColor3 = Color3.new(0,255,0)
                        end
                    end
                end
            else
                for i,v in pairs(game.Players:GetChildren()) do
                    if v.Name ~= game.Players.LocalPlayer.Name then
                        if v.Character.HumanoidRootPart:FindFirstChild("PlayerESP") then
                            v.Character.HumanoidRootPart.PlayerESP:Destroy()
                        end
                    end
                end
            end
        end)
    end
end)
spawn(function()
    while wait() do
        pcall(function()
            if ChestESP then
                for i,v in pairs(game.Workspace:GetChildren()) do
                    if v.Name == "Chest1" or v.Name == "Chest2" or v.Name == "Chest3" then
                        if not v:FindFirstChild("ChestESP") then
                            local BillboardGui = Instance.new("BillboardGui")
                            local TextLabel = Instance.new("TextLabel")

                            BillboardGui.Parent = v
                            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                            BillboardGui.Active = true
                            BillboardGui.Name = "ChestESP"
                            BillboardGui.AlwaysOnTop = true
                            BillboardGui.LightInfluence = 1.000
                            BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
                            
                            TextLabel.Parent = BillboardGui
                            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.BackgroundTransparency = 1.000
                            TextLabel.Size = UDim2.new(0, 200, 0, 50)
                            TextLabel.Font = Enum.Font.GothamBold
                            TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.FontSize = Enum.FontSize.Size14
                            TextLabel.TextStrokeTransparency = 0.5
                        end
                        local Dis = math.floor((MyRootPos() - ESPosition(v)).Magnitude)
                        v.ChestESP.TextLabel.Text = v.Name.."\n"..Dis.." M."
                        if v.Name == "Chest1" then
                            v:FindFirstChild("ChestESP").TextLabel.TextColor3 = Color3.fromRGB(109, 109, 109)
                        elseif v.Name == "Chest2" then
                            v:FindFirstChild("ChestESP").TextLabel.TextColor3 = Color3.fromRGB(173, 158, 21)
                        elseif v.Name == "Chest3" then
                            v:FindFirstChild("ChestESP").TextLabel.TextColor3 = Color3.fromRGB(85, 255, 255)
                        end
                    end
                end
            else
                for i,v in pairs(game.Workspace:GetChildren()) do
                    if v.Name == "Chest1" or v.Name == "Chest2" or v.Name == "Chest3" then
                        if v:FindFirstChild("ChestESP") then
                            v.ChestESP:Destroy()
                        end
                    end
                end
            end
        end)
    end
end)

spawn(function()
    while wait() do
        if _G.ESPDF then
            pcall(function()
                for i,v in pairs(game.Workspace:GetChildren()) do
                    if v:IsA("Tool") then
                        if v:FindFirstChild("Handle") then
                            repeat task.wait(.1)
                                if not v.Handle:FindFirstChild("DevilFruitESP") then
                                    local BillboardGui = Instance.new("BillboardGui")
                                    local TextLabel = Instance.new("TextLabel")

                                    BillboardGui.Parent = v.Handle
                                    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                    BillboardGui.Active = true
                                    BillboardGui.Name = "DevilFruitESP"
                                    BillboardGui.AlwaysOnTop = true
                                    BillboardGui.LightInfluence = 1.000
                                    BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                                    BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                                    TextLabel.Parent = BillboardGui
                                    TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                    TextLabel.BackgroundTransparency = 1.000
                                    TextLabel.Size = UDim2.new(0, 200, 0, 50)
                                    TextLabel.Font = Enum.Font.GothamBold
                                    TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                                    TextLabel.FontSize = Enum.FontSize.Size14
                                    TextLabel.TextStrokeTransparency = 0.5
                                end
                                local Dis = math.floor((MyRootPos() - ESPosition(v.Handle)).Magnitude)
                                v.Handle.DevilFruitESP.TextLabel.Text = v.Name.."\n"..Dis.." M."
                            until not _G.ESPDF
                        end
                    end
                end
            end)
        else
            for i,v in pairs(game.Workspace:GetChildren()) do
                if string.find(v.Name, "Fruit") then
                    if v:FindFirstChild("Handle") then
                        if v.Handle:FindFirstChild("DevilFruitESP") then
                            v.Handle.DevilFruitESP:Destroy()
                        end
                    end
                end
            end
        end
    end
end)

spawn(function()
    while wait() do
        if FruitESPe then
            pcall(function()
                for a,b in pairs(game.Workspace:GetChildren()) do
                    if b.Name == 'PineappleSpawner' or b.Name == 'BananaSpawner' or b.Name == 'AppleSpawner' then
                        for i,v in pairs(b:GetChildren()) do
                            if v:IsA('Tool') then
                                if v:FindFirstChild("Handle") then
                                    repeat task.wait(.1)
                                        if not v.Handle:FindFirstChild("FruitESP") then
                                            local BillboardGui = Instance.new("BillboardGui")
                                            local TextLabel = Instance.new("TextLabel")

                                            BillboardGui.Parent = v.Handle
                                            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                            BillboardGui.Active = true
                                            BillboardGui.Name = "FruitESP"
                                            BillboardGui.AlwaysOnTop = true
                                            BillboardGui.LightInfluence = 1.000
                                            BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                                            TextLabel.Parent = BillboardGui
                                            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                            TextLabel.BackgroundTransparency = 1.000
                                            TextLabel.Size = UDim2.new(0, 200, 0, 50)
                                            TextLabel.Font = Enum.Font.GothamBold
                                            TextLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
                                            TextLabel.FontSize = Enum.FontSize.Size14
                                            TextLabel.TextStrokeTransparency = 0.5
                                        end
                                        local Dis = math.floor((MyRootPos() - ESPosition(v.Handle)).Magnitude)
                                        v.Handle.FruitESP.TextLabel.Text = v.Name.."\n"..Dis.." M."
                                    until not FruitESPe
                                end
                            end
                        end
                    end
                end
            end)
        else
            for a,b in pairs(game.Workspace:GetChildren()) do
                if b.Name == 'PineappleSpawner' or b.Name == 'BananaSpawner' or b.Name == 'AppleSpawner' then
                    for i,v in pairs(b:GetChildren()) do
                        if v:IsA('Tool') then
                            if v:FindFirstChild("Handle") then
                                if v.Handle:FindFirstChild("FruitESP") then
                                    v.Handle.FruitESP:Destroy()
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

spawn(function()
    while wait() do
        if FlowerESP then
            pcall(function()
                for i,v in pairs(game.Workspace:GetChildren()) do
                    if v.Name == "Flower2" or v.Name == "Flower1" then
                        if not v:FindFirstChild("FindFlower") then
                            local BillboardGui = Instance.new("BillboardGui")
                            local TextLabel = Instance.new("TextLabel")

                            BillboardGui.Parent = v
                            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                            BillboardGui.Active = true
                            BillboardGui.Name = "FindFlower"
                            BillboardGui.AlwaysOnTop = true
                            BillboardGui.LightInfluence = 1.000
                            BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                            TextLabel.Parent = BillboardGui
                            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.BackgroundTransparency = 1.000
                            TextLabel.Size = UDim2.new(0, 200, 0, 50)
                            TextLabel.Font = Enum.Font.GothamBold
                            TextLabel.TextColor3 = Color3.fromRGB(250, 250, 30)
                            TextLabel.FontSize = Enum.FontSize.Size14
                            TextLabel.TextStrokeTransparency = 0.5
                        end
                        local Dis = math.floor((MyRootPos() - ESPosition(v)).Magnitude)
                        v.FindFlower.TextLabel.Text = v.Name.." - ["..Dis.." M]"
                        if v.Name == "Flower1" then
                            v.FindFlower.TextLabel.TextColor3 = Color3.new(255,120,120)
                        elseif v.Name == "Flower2" then
                            v.FindFlower.TextLabel.TextColor3 = Color3.new(120,120,255)
                        end
                    end
                end
            end)
        else
            for i,v in pairs (game:GetService("Workspace"):GetChildren()) do
                if v:FindFirstChild("FindFlower") then
                    v.FindFlower:Destroy()
                end
            end
        end
    end
end)

spawn(function()
    while wait() do
        if IslandESP then
            pcall(function()
                for i,v in pairs(game:GetService("Workspace")["_WorldOrigin"].Locations:GetChildren()) do
                    if not v:FindFirstChild("IslandEsp") then
                        local BillboardGui = Instance.new("BillboardGui")
                        local TextLabel = Instance.new("TextLabel")

                        BillboardGui.Parent = v
                        BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                        BillboardGui.Active = true
                        BillboardGui.Name = "IslandEsp"
                        BillboardGui.AlwaysOnTop = true
                        BillboardGui.LightInfluence = 1.000
                        BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                        BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                        TextLabel.Parent = BillboardGui
                        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        TextLabel.BackgroundTransparency = 1.000
                        TextLabel.Size = UDim2.new(0, 200, 0, 50)
                        TextLabel.Font = Enum.Font.GothamBold
                        TextLabel.TextColor3 = Color3.fromRGB(255, 0, 255)
                        TextLabel.FontSize = Enum.FontSize.Size14
                        TextLabel.TextStrokeTransparency = 0.5
                    end
                    local Dis = math.floor((MyRootPos() - ESPosition(v)).Magnitude / 10)
                    v.IslandEsp.TextLabel.Text = v.Name.."\n".."["..Dis.."]"
                end
            end)
        else
            for i,v in pairs (game:GetService("Workspace")["_WorldOrigin"].Locations:GetChildren()) do
                if v:FindFirstChild("IslandEsp") then
                    v.IslandEsp:Destroy()
                end
            end
        end
    end
end)

spawn(function()
    while wait() do
        if NpcESP then
            pcall(function()
                for i,v in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
                    if v:FindFirstChild('HumanoidRootPart') then
                        if not v:FindFirstChild("NpcEspes") then
                            local BillboardGui = Instance.new("BillboardGui")
                            local TextLabel = Instance.new("TextLabel")

                            BillboardGui.Parent = v
                            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                            BillboardGui.Active = true
                            BillboardGui.Name = "NpcEspes"
                            BillboardGui.AlwaysOnTop = true
                            BillboardGui.LightInfluence = 1.000
                            BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)

                            TextLabel.Parent = BillboardGui
                            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                            TextLabel.BackgroundTransparency = 1.000
                            TextLabel.Size = UDim2.new(0, 200, 0, 50)
                            TextLabel.Font = Enum.Font.GothamBold
                            TextLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
                            TextLabel.FontSize = Enum.FontSize.Size14
                            TextLabel.TextStrokeTransparency = 0.5
                        end
                        local Dis = math.floor((MyRootPos() - ESPosition(v:FindFirstChild("HumanoidRootPart"))).Magnitude)
                        v.NpcEspes.TextLabel.Text = v.Name.." - ["..Dis.." M]"
                    end
                end
            end)
        else
            for i,v in pairs (game:GetService("Workspace").NPCs:GetChildren()) do
                if v:FindFirstChild("NpcEspes") then
                    v.NpcEspes:Destroy()
                end
            end
        end
    end
end)

function UpdateLSDESP() 
    for i,v in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
        pcall(function()
            if LADESP then 
                if v.Name == "Legendary Sword Dealer" then
                    if not v:FindFirstChild('NameEsp') then
                        local bill = Instance.new('BillboardGui',v)
                        bill.Name = 'NameEsp'
                        bill.ExtentsOffset = Vector3.new(0, 1, 0)
                        bill.Size = UDim2.new(1,200,1,30)
                        bill.Adornee = v
                        bill.AlwaysOnTop = true
                        local name = Instance.new('TextLabel',bill)
                        name.Font = "Code"
                        name.FontSize = Enum.FontSize.Size14
                        name.TextWrapped = true
                        name.Size = UDim2.new(1,0,1,0)
                        name.TextYAlignment = 'Top'
                        name.BackgroundTransparency = 1
                        name.TextStrokeTransparency = 0.5
                        name.TextColor3 = Color3.fromRGB(80, 245, 245)
                    else
                        v['NameEsp'].TextLabel.Text = (v.Name ..'   \n'.. round((MyRootPos() - ESPosition(v)).Magnitude/3) ..' M')
                    end
                end
            else
                if v:FindFirstChild('NameEsp') then
                    v:FindFirstChild('NameEsp'):Destroy()
                end
            end
        end)
    end
end
spawn(function()
    while wait() do
        if LADESP then
            pcall(function()
                UpdateLSDESP()
            end)
        end
    end
end)

do
-- ---- 11a_home.lua ----

------------------------------------------------------------
-- 11 ФИЧИ: вкладки интерфейса
------------------------------------------------------------
local TabHome = Window:Tab("Главная")
local TabFarm = Window:Tab("Фарм")
local TabCDK  = Window:Tab("Auto CDK")
local TabMove = Window:Tab("Движение")
local TabEsp  = Window:Tab("ESP")
local TabTp   = Window:Tab("Телепорт")
local TabShop = Window:Tab("Магазин")
Window:Select(TabHome.Name)

------------------------------------------------------------
-- ГЛАВНАЯ
------------------------------------------------------------
local secInfo = TabHome:Section("Статус")
local lblAF = secInfo:Label("Alucard Fragment: ? / 6")
UI.AFLabel = lblAF.Label
secInfo:Label("Пробел: RightShift — свернуть/развернуть окно")
secInfo:Divider()
secInfo:Toggle("Anti AFK", true, function(v) Flags.AntiAFK = v end)
secInfo:Toggle("Buso Haki (авто)", true, function(v) Flags.BusoHaki = v end)
secInfo:Toggle("Ken Haki (авто)", false, function(v) Flags.KenHaki = v end)
secInfo:Toggle("Set Spawn Point (авто)", false, function(v) Flags.AutoSetSpawn = v end)

local secQuick = TabHome:Section("Быстрые действия")
secQuick:Button("Rejoin Server", function()
    TeleportService:Teleport(game.PlaceId, LP)
end)
secQuick:Button("Server Hop", function()
    local placeId = game.PlaceId
    local http = game:GetService("HttpService")
    local ok, body = pcall(function()
        return http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..placeId.."/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if not ok or type(body) ~= "table" then
        AddLog("Server Hop: список серверов недоступен")
        return
    end
    for _, server in pairs(body.data or {}) do
        if server.id and server.playing and tonumber(server.playing) < tonumber(server.maxPlayers) then
            pcall(function()
                TeleportService:TeleportToPlaceInstance(placeId, server.id, LP)
            end)
            AddLog("Server Hop: подключаюсь к "..tostring(server.id))
            return
        end
    end
    AddLog("Server Hop: свободных серверов не найдено")
end)
secQuick:Button("FPS Boost", function()
    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function()
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 0
        end)
    end
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("Part") or obj:IsA("Union") or obj:IsA("MeshPart") then
            pcall(function()
                obj.Material = Enum.Material.Plastic
                obj.Reflectance = 0
            end)
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            pcall(function() obj.Lifetime = NumberRange.new(0) end)
        elseif obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
            pcall(function() obj.Enabled = false end)
        end
    end
    for _, effect in pairs(Lighting:GetChildren()) do
        if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect")
            or effect:IsA("ColorCorrectionEffect") or effect:IsA("BloomEffect")
            or effect:IsA("DepthOfFieldEffect") then
            pcall(function() effect.Enabled = false end)
        end
    end
    AddLog("FPS Boost применён")
end)
secQuick:Button("Свернуть окно", function() Window:Minimize(true) end)
secQuick:Button("Destroy GUI", function() Window:Close() end)

local secLog = TabHome:Section("Журнал")
secLog:Log(170)
secLog:Button("Очистить журнал", function()
    StatusLogs = {}
    if UI.RefreshLogs then UI.RefreshLogs() end
end)

do
-- ---- 11b_cdk.lua ----

------------------------------------------------------------
-- AUTO CDK
------------------------------------------------------------
local secCDK = TabCDK:Section("Движок квестов CDK")
local lblYama = secCDK:Label("Yama mastery: ?")
local lblTush = secCDK:Label("Tushita mastery: ?")
UI.YamaValue = lblYama.Label
UI.TushitaValue = lblTush.Label
secCDK:Label("Мастери Yama и Tushita до цели, затем квесты и алтарь CDK.")
secCDK:Textbox("Цель мастери", MasteryTarget, function(v)
    local n = tonumber(v)
    if n and n > 0 then
        MasteryTarget = n
        AddLog("Auto CDK: цель мастери = "..tostring(n))
    end
end)
secCDK:Toggle("Auto CDK (полный цикл)", false, function(v)
    if v then
        AutoCDK = true
        NoclipEnabled = true
        StopTween = false
        UpdateStatus("Auto CDK включен: мастери -> квесты")
    else
        AutoCDK = false
        NoclipEnabled = false
        StopTween = true
        UI.ClearHazeWatchers()
        AutoYama1, AutoYama2, AutoYama3 = false, false, false
        AutoTushita1, AutoTushita2, AutoTushita3 = false, false, false
        AutoCDKFinal = false
        CurrentStage = -1
        UI.RestoreCollision()
        UpdateStatus("Auto CDK остановлен")
    end
end)

local secCDKAct = TabCDK:Section("Ручные действия")
secCDKAct:Button("Trial Good (StartTrial Good)", function()
    CDKTrialModule.StartGoodTrial()
end)
secCDKAct:Button("Trial Evil (StartTrial Evil)", function()
    CDKTrialModule.StartEvilTrial()
end)
secCDKAct:Button("Открыть дверь CDK (CDKQuest OpenDoor)", function()
    InvokeComm("CDKQuest", "OpenDoor")
    AddLog("CDKQuest: OpenDoor")
end)
secCDKAct:Button("Сбросить стадию квестов", function()
    CurrentStage = -1
    CDKFinalStarted = false
    AddLog("Auto CDK: стадия сброшена")
end)
secCDKAct:Button("Показать фрагменты и мастери", function()
    local af = GetCountMaterials("Alucard Fragment")
    UpdateAFLabel(af)
    UpdateMasteryLabel(GetWeaponMastery(SwordYamaName), GetWeaponMastery(SwordTushitaName))
    AddLog("Фрагменты: "..tostring(af).."; Yama: "..tostring(GetWeaponMastery(SwordYamaName))
        .."; Tushita: "..tostring(GetWeaponMastery(SwordTushitaName)))
end)

local secHaze = TabCDK:Section("HAZE статистика (Yama 2)")
local lblHazeTotal = secHaze:Label("Убито HAZE: 0")
UI.HazeTotal = lblHazeTotal.Label
local lblHazeRows = secHaze:Label("")
lblHazeRows.Label.Size = UDim2.new(1, 0, 0, 110)
lblHazeRows.Label.TextWrapped = true
lblHazeRows.Label.TextYAlignment = Enum.TextYAlignment.Top
lblHazeRows.Label.TextColor3 = Color3.fromRGB(238, 233, 250)
UI.HazeRows = lblHazeRows.Label
secHaze:Button("Сбросить статистику HAZE", function()
    UI.ClearHazeWatchers()
    HazeStats.Total, HazeStats.Rows, HazeStats.Order = 0, {}, {}
    UI.RefreshHazeStats()
end)

end
do
-- ---- 11c_farm_ui.lua ----

------------------------------------------------------------
-- ФАРМ (вкладка)
------------------------------------------------------------
local secFarmCfg = TabFarm:Section("Настройки фарма")
secFarmCfg:Dropdown("Оружие для фарма", "Melee", {"Melee", "Blox Fruit", "Sword", "Gun"}, function(v)
    SelectWeaponFarm = v
end)
secFarmCfg:Textbox("Дистанция фарма", 25, function(v)
    local n = tonumber(v)
    if n then DisFarm = n end
end)
secFarmCfg:Dropdown("Задержка атаки", "Normal", {"Slow", "Normal", "Fast"}, function(v)
    FastAttackSelected = v
end)
secFarmCfg:Toggle("Fast Attack", false, function(v) Flags.FastAttack = v end)
secFarmCfg:Toggle("Bring Mob", true, function(v) Flags.BringMob = v end)
secFarmCfg:Textbox("Bring Mob дистанция", 250, function(v)
    local n = tonumber(v)
    if n then bringfrec = n end
end)
secFarmCfg:Toggle("Bypass Teleport", false, function(v)
    ByPassTP = v
    BypassTeleport = v
end)
secFarmCfg:Button("Reset Character", function()
    local char = LP.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part:Destroy() end
    end
end)

local secLevel = TabFarm:Section("Level Farm")
secLevel:Toggle("Level Farm (с квестом)", false, function(v)
    LevelFarmQuest = v
    if v then
        LevelFarmNoQuest = false
        SelectMonster_Quest_Farm = false
        SelectMonster_NoQuest_Farm = false
        _G.SelectMonster = nil
    end
    CancelTween(LevelFarmQuest)
end)
secLevel:Toggle("Level Farm (без квеста)", false, function(v)
    LevelFarmNoQuest = v
    if v then
        LevelFarmQuest = false
        SelectMonster_Quest_Farm = false
        SelectMonster_NoQuest_Farm = false
        _G.SelectMonster = nil
    end
    CancelTween(LevelFarmNoQuest)
end)
secLevel:Divider()
secLevel:Dropdown("Select Monster", nil, tableMon or {}, function(v)
    _G.SelectMonster = v
end)
secLevel:Toggle("Select Monster (с квестом)", false, function(v)
    SelectMonster_Quest_Farm = v
    if v then
        LevelFarmQuest = false
        LevelFarmNoQuest = false
        SelectMonster_NoQuest_Farm = false
    end
    CancelTween(SelectMonster_Quest_Farm)
end)
secLevel:Toggle("Select Monster (без квеста)", false, function(v)
    SelectMonster_NoQuest_Farm = v
    if v then
        LevelFarmQuest = false
        LevelFarmNoQuest = false
        SelectMonster_Quest_Farm = false
    end
    CancelTween(SelectMonster_NoQuest_Farm)
end)
secLevel:Button("Показать состояние квеста (диагностика)", function()
    CheckLevel()
    local st = GetQuestState()
    if st then
        AddLog("Квест: "..tostring(st.Internal ~= "" and st.Internal or st.UIText)..
            " | Name="..tostring(st.Name).." | задачи: "..table.concat(st.Tasks, ","))
    else
        AddLog("Квест: активного квеста нет (GuideData/UI пусты)")
    end
    local title, visible = GetQuestTitle()
    AddLog("UI квеста: visible="..tostring(visible).." | текст: "..
        tostring((title == "" or title == nil) and "(пусто)" or string.gsub(title, "%s+", " ")))
    AddLog("Цель: "..tostring(NameMon).." | моб="..tostring(Ms)..
        " | квест="..tostring(NameQuest).." Lv "..tostring(QuestLv))
end)

local secFarmOther = TabFarm:Section("Другие фармы")
secFarmOther:Toggle("Nearest Farm", false, function(v)
    Nearest_Farm = v
    CancelTween(Nearest_Farm)
end)
secFarmOther:Toggle("Bones Farm (3-е море)", false, function(v)
    Farm_Bone = v
    CancelTween(Farm_Bone)
end)
secFarmOther:Toggle("Ectoplasm Farm (2-е море)", false, function(v)
    Farm_Ectoplasm = v
    CancelTween(Farm_Ectoplasm)
end)
secFarmOther:Toggle("Buy Random Bone", false, function(v)
    Auto_Trade_Bone = v
    while Auto_Trade_Bone and not UI.Closed do
        InvokeComm("Bones", "Buy", 1, 1)
        task.wait(1)
    end
end)

local secStats = TabFarm:Section("Auto Stats")
secStats:Toggle("Auto Stats (100 Melee -> 100 Defense -> Sword)", false, function(v)
    if not AutoStats then return end
    AutoStats.enabled = v
    AutoStats.fail = {}
    if v then
        AddLog("Auto Stats включён: 100 Melee -> 100 Defense, остаток в Sword")
    else
        AddLog("Auto Stats выключен")
    end
end)
local lblStatsInfo = secStats:Label("Points: ? | Melee ? | Defense ? | Sword ?")
task.spawn(function()
    while task.wait(1) and not UI.Closed do
        pcall(function()
            if GetStatPoints and GetStatLevel and AutoStats then
                lblStatsInfo:Set(string.format("Points: %d | Melee %d | Defense %d | Sword %d | цель: %s (%d)",
                    GetStatPoints(), GetStatLevel("Melee"), GetStatLevel("Defense"), GetStatLevel("Sword"),
                    AutoStats.target, AutoStats.left))
            end
        end)
    end
end)

end
do
-- ---- 11c_farm_logic.lua ----

------------------------------------------------------------
-- ФАРМ: логика (современная атака + tween-перемещение)
------------------------------------------------------------
Farm_Mode = CFrame.new(0, 25, 0)
DisFarm = 25
bringfrec = 250
SelectWeaponFarm = "Melee"
DevilMastery_Farm = false

task.spawn(function()
    while task.wait(0.4) do
        Farm_Mode = CFrame.new(0, tonumber(DisFarm) or 25, 0)
    end
end)

-- выбор оружия по ToolTip (как в хабе)
task.spawn(function()
    while task.wait(0.5) and not UI.Closed do
        pcall(function()
            local backpack = LP:FindFirstChild("Backpack")
            if not backpack then return end
            local wanted = SelectWeaponFarm or "Melee"
            for _, tool in ipairs(backpack:GetChildren()) do
                if tool:IsA("Tool") and tool.ToolTip == wanted then
                    SelectWeapon = tool.Name
                end
            end
        end)
    end
end)

local _lastErr = {}
local function ErrLog(tag, err)
    if tick() - (_lastErr[tag] or 0) > 5 then
        _lastErr[tag] = tick()
        AddLog(tag..": "..tostring(err))
    end
end

-- Запоминаем, где реально видели моба нужного типа (координаты из старых таблиц могут быть неверны)
local _lastSeenPos = {}

local function GetRoot()
    local char = LP.Character
    return char, char and char:FindFirstChild("HumanoidRootPart")
end

local function FindEnemyByName(name)
    if not name then return nil end
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    local _, root = GetRoot()
    local best, bestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob.Name == name then
            local hum = mob:FindFirstChild("Humanoid")
            local hrp = mob:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                local dist = root and (hrp.Position - root.Position).Magnitude or 0
                if dist < bestDist then best, bestDist = mob, dist end
            end
        end
    end
    return best
end

-- Убийство моба: tween-сближение + AttackModule (hitId + комбо)
local function KillMob(mob, active)
    if not mob then return end
    local hum = mob:FindFirstChild("Humanoid")
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if not (hum and hrp and hum.Health > 0) then return end
    while active() and mob.Parent and hum.Health > 0 and not UI.Closed do
        local _, root = GetRoot()
        if not root then break end
        local mobRoot = mob:FindFirstChild("HumanoidRootPart")
        if not mobRoot then break end
        _lastSeenPos[mob.Name] = mobRoot.Position
        AutoHaki()
        EquipToolByName(SelectWeapon or GetFarmWeaponName())
        pcall(function()
            mobRoot.CanCollide = false
            mobRoot.Size = Vector3.new(60, 60, 60)
            mobRoot.Transparency = 1
        end)
        if (mobRoot.Position - root.Position).Magnitude > 30 then
            Tween(mobRoot.CFrame * Farm_Mode)
        else
            -- плавно держимся рядом с мобом (без мгновенных прыжков CFrame)
            Tween(mobRoot.CFrame * FarmOffset)
        end
        AttackModule:AttackEnemyModel(mob)
        RunService.Heartbeat:Wait()
    end
end

-- Ищем землю под точкой (игнорируем звуковые прокси и воду)
local miscIgnore = nil
local function GetGroundCFrame(pos)
    if not pos then return nil end
    if not miscIgnore then
        miscIgnore = {}
        local wo = Workspace:FindFirstChild("_WorldOrigin")
        if wo then table.insert(miscIgnore, wo) end
        local map = Workspace:FindFirstChild("Map")
        local water = map and map:FindFirstChild("WaterBase-Plane")
        if water then table.insert(miscIgnore, water) end
    end
    local ignore = {miscIgnore}
    local char = LP.Character
    if char then table.insert(ignore, char) end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = ignore
    local hit = Workspace:Raycast(pos + Vector3.new(0, 200, 0), Vector3.new(0, -600, 0), rp)
    if hit and hit.Instance then
        return CFrame.new(hit.Position + Vector3.new(0, 3, 0))
    end
    return nil
end

-- Ищем землю рядом с точкой (координаты из старых таблиц могут висеть в воздухе над водой)
local function FindGroundNear(pos, maxRadius)
    if not pos then return nil end
    local direct = GetGroundCFrame(pos)
    if direct then return direct, true end
    local radii = {25, 50, 80, 120, 170, 230, 300}
    for _, r in ipairs(radii) do
        if r > (maxRadius or 300) then break end
        for i = 0, 7 do
            local ang = i * math.pi / 4
            local p = pos + Vector3.new(math.cos(ang) * r, 0, math.sin(ang) * r)
            local g = GetGroundCFrame(p)
            if g then return g, false end
        end
    end
    return nil, false
end

local function TravelTo(cf)
    if not cf then return false end
    local ground, exact = FindGroundNear(cf.Position, 300)
    if not ground then
        ErrLog("TravelTo", "рядом с целью нет земли — не прыгаю в пустоту")
        return false
    end
    if not exact then
        ErrLog("TravelTo", "точка висела в воздухе — иду на ближайшую землю")
    end
    if ByPassTP then BTP(ground) else Tween(ground) end
    return true
end

-- Куда идти, если нужного моба сейчас нет рядом: точка из таблицы -> где видели в прошлый раз -> квестодатель
local function TravelToSpawn()
    local seen = Ms and _lastSeenPos[Ms]
    if seen and GetGroundCFrame(seen) then
        TravelTo(CFrame.new(seen))
        return true
    end
    if CFrameMon and TravelTo(CFrameMon) then return true end
    if CFrameQ then return TravelTo(CFrameQ) end
    return false
end

-- ---- 11c_farm_logic_b.lua ----

--========================================================
-- КВЕСТ: состояние
--   1) новая версия игры: ReplicatedStorage.GuideModule.GuideData.Data.QuestData
--   2) резерв: текст окна квеста в PlayerGui
--========================================================
local GuideDataRef = nil

function GetGuideQuest()
    if not GuideDataRef or not GuideDataRef.Parent then
        local gm = ReplicatedStorage:FindFirstChild("GuideModule")
        GuideDataRef = gm and gm:FindFirstChild("GuideData") or nil
    end
    if not GuideDataRef then return nil end
    local ok, gd = pcall(require, GuideDataRef)
    if not ok or type(gd) ~= "table" or type(gd.Data) ~= "table" then return nil end
    local q = gd.Data.QuestData
    if type(q) ~= "table" then return nil end
    local info = q.Info
    local tasks = {}
    if type(info) == "table" and type(info.Task) == "table" then
        for key in pairs(info.Task) do
            table.insert(tasks, tostring(key))
        end
    end
    return {
        Internal = tostring(q.InternalQuestName or ""),
        Name = (type(info) == "table" and tostring(info.Name or "")) or "",
        Tasks = tasks,
        Progress = q.Progress or {},
    }
end

local function VisibleInTree(obj)
    local p = obj
    while p and p:IsA("GuiObject") do
        if not p.Visible then return false end
        p = p.Parent
    end
    return true
end

function GetQuestTitle()
    local pg = LP:FindFirstChild("PlayerGui")
    local title, visible = "", false
    if not pg then return title, visible end
    local main = pg:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    if not quest and main then
        for _, d in ipairs(main:GetDescendants()) do
            if d.Name == "Quest" and d:IsA("GuiObject") then
                quest = d
                break
            end
        end
    end
    if quest then
        visible = VisibleInTree(quest)
        for _, d in ipairs(quest:GetDescendants()) do
            if d:IsA("TextLabel") and type(d.Text) == "string" and d.Text ~= "" then
                title = title .. " " .. d.Text
            end
        end
    end
    if not string.find(title, "Defeat", 1, true) then
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("TextLabel") and type(d.Text) == "string"
                and string.find(d.Text, "Defeat", 1, true) and VisibleInTree(d) then
                title = title .. " " .. d.Text
                visible = true
            end
        end
    end
    return title, visible
end

function GetQuestState()
    local guide = GetGuideQuest()
    if guide then return guide end
    local title, visible = GetQuestTitle()
    if visible and title ~= "" then
        return {Internal = "", Name = "", Tasks = {}, Progress = {}, UIText = title}
    end
    return nil
end

local function QuestMatches(state)
    if not state then return false end
    if state.Internal ~= "" and NameQuest and state.Internal == NameQuest then
        if #state.Tasks == 0 then return true end
        for _, taskName in ipairs(state.Tasks) do
            if string.find(taskName, NameMon or "", 1, true) then return true end
        end
        return false
    end
    if state.UIText and NameMon then
        return string.find(state.UIText, NameMon, 1, true) ~= nil
    end
    return false
end

-- ---- 11c_farm_logic_c.lua ----

-- Ближайший NPC к точке квестодателя (чтобы StartQuest сработал по дистанции)
local function GetQuestGiverCFrame()
    local npcs = Workspace:FindFirstChild("NPCs")
    if not npcs or not CFrameQ then return CFrameQ end
    local bestPos, bestDist = nil, math.huge
    for _, npc in ipairs(npcs:GetChildren()) do
        local part = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
        if part and part:IsA("BasePart") then
            local dist = (part.Position - CFrameQ.Position).Magnitude
            if dist < bestDist then
                bestPos, bestDist = part.Position, dist
            end
        end
    end
    if bestPos and bestDist < 200 then
        return CFrame.new(bestPos + Vector3.new(0, 3, 0))
    end
    return CFrameQ
end

local _lastQuestTry = 0
local _lastQuestLog = 0
local _assumedQuestUntil = 0

local function EnsureQuest()
    CheckLevel()
    if not (Ms and NameMon and NameQuest and CFrameQ) then return false end
    local state = GetQuestState()
    if QuestMatches(state) then
        _assumedQuestUntil = 0
        return true
    end
    if state and tick() - _lastQuestLog > 10 then
        _lastQuestLog = tick()
        local shown = state.Internal ~= "" and state.Internal or state.UIText
        AddLog("Активный квест: "..tostring(shown).." | нужен: "..tostring(NameQuest)..
            " / "..tostring(NameMon))
    end
    if tick() < _assumedQuestUntil then return true end
    local _, root = GetRoot()
    if not root then return false end
    local giver = GetQuestGiverCFrame()
    local dist = (giver.Position - root.Position).Magnitude
    if dist > 40 then
        TravelTo(giver)
        return false
    end
    if dist > 12 then
        TravelTo(giver)
        return false
    end
    if dist > 3 then
        pcall(function() root.CFrame = giver end)
        task.wait(0.2)
    end
    if tick() - _lastQuestTry < 2 then return false end
    _lastQuestTry = tick()
    InvokeComm("AbandonQuest")
    task.wait(0.25)
    InvokeComm("StartQuest", NameQuest, QuestLv)
    task.wait(0.35)
    local state2 = GetQuestState()
    if QuestMatches(state2) then
        _assumedQuestUntil = 0
        AddLog("Квест взят: "..tostring(NameQuest).." / "..tostring(NameMon)..
            " (Lv "..tostring(QuestLv)..")")
        return true
    end
    if state2 == nil and state == nil then
        _assumedQuestUntil = tick() + 30
        AddLog("Квест запрошен: "..tostring(NameQuest).." / "..tostring(NameMon)..
            " (состояние квеста не читается)")
        return true
    end
    return false
end

-- ---- 11c_farm_logic_d.lua ----

-- Режим "с квестом": берём квест у NPC и бьём нужного моба
local function QuestMode(isActive)
    task.spawn(function()
        while task.wait(0.3) and not UI.Closed do
            if isActive() then
                local ok, err = pcall(function()
                    if not EnsureQuest() then return end
                    local mob = FindEnemyByName(Ms)
                    if mob then
                        KillMob(mob, isActive)
                    else
                        TravelToSpawn()
                    end
                end)
                if not ok then ErrLog("QuestMode", err) end
            end
        end
    end)
end

-- Режим "без квеста": просто ищем и бьём моба
local function HuntMode(isActive)
    task.spawn(function()
        while task.wait(0.3) and not UI.Closed do
            if isActive() then
                local ok, err = pcall(function()
                    CheckLevel()
                    local mob = FindEnemyByName(Ms)
                    if mob then
                        KillMob(mob, isActive)
                    else
                        TravelToSpawn()
                    end
                end)
                if not ok then ErrLog("HuntMode", err) end
            end
        end
    end)
end

QuestMode(function() return LevelFarmQuest == true end)
HuntMode(function() return LevelFarmNoQuest == true end)
QuestMode(function() return SelectMonster_Quest_Farm == true end)
HuntMode(function() return SelectMonster_NoQuest_Farm == true end)

-- Анти-утопление: провалился ниже уровня воды — вернуть на землю
task.spawn(function()
    while task.wait(0.4) and not UI.Closed do
        pcall(function()
            if not CombatActive() then return end
            local _, root = GetRoot()
            if not root or root.Position.Y > -15 then return end
            local safe = CFrameQ and GetGroundCFrame(CFrameQ.Position)
            if not safe then return end
            root.CFrame = safe
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            ErrLog("AntiDrown", "персонаж ниже уровня воды — вернул на землю")
        end)
    end
end)

-- ---- 11c_stats.lua ----

------------------------------------------------------------
-- AUTO STATS
--   100 в Melee -> 100 в Defense -> ... ; когда оба максированы - остаток в Sword
------------------------------------------------------------
AutoStats = {enabled = false, target = "Melee", left = 100, maxed = {}, fail = {}, lastLog = 0}

function GetStatPoints()
    local data = LP:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and tonumber(points.Value) or 0
end

function GetStatLevel(statName)
    local data = LP:FindFirstChild("Data")
    local stats = data and data:FindFirstChild("Stats")
    local stat = stats and stats:FindFirstChild(statName)
    local level = stat and stat:FindFirstChild("Level")
    return level and tonumber(level.Value) or 0
end

local function AutoStatsLog(text)
    if tick() - (AutoStats.lastLog or 0) > 2 then
        AutoStats.lastLog = tick()
        AddLog("Auto Stats: "..text)
    end
end

local function AutoStatsStep()
    if not AutoStats.enabled then return end
    local points = GetStatPoints()
    if points <= 0 then return end

    if AutoStats.maxed.Melee and AutoStats.maxed.Defense then
        AutoStats.target = "Sword"
    elseif AutoStats.maxed[AutoStats.target] then
        AutoStats.target = (AutoStats.target == "Melee") and "Defense" or "Melee"
        AutoStats.left = 100
        if AutoStats.maxed[AutoStats.target] then
            AutoStats.target = "Sword"
        end
    end

    local batch = math.min(AutoStats.left, points)
    if batch < 1 then batch = 1 end

    InvokeComm("AddPoint", AutoStats.target, batch)
    task.wait(0.12)
    local after = GetStatPoints()
    local spent = points - after
    if spent <= 0 then
        AutoStats.fail[AutoStats.target] = (AutoStats.fail[AutoStats.target] or 0) + 1
        if AutoStats.fail[AutoStats.target] >= 2 then
            if AutoStats.target == "Sword" then
                AutoStats.enabled = false
                AddLog("Auto Stats: Sword на максимуме, вкладывать некуда — выключаю")
            else
                AutoStats.maxed[AutoStats.target] = true
                AutoStatsLog(AutoStats.target.." на максимуме")
            end
        end
        return
    end
    AutoStats.fail[AutoStats.target] = 0
    AutoStats.left = AutoStats.left - spent
    if AutoStats.left <= 0 and AutoStats.target ~= "Sword" then
        AutoStats.target = (AutoStats.target == "Melee") and "Defense" or "Melee"
        AutoStats.left = 100
    end
end

task.spawn(function()
    while task.wait(0.4) and not UI.Closed do
        if AutoStats.enabled then
            local ok, err = pcall(AutoStatsStep)
            if not ok then ErrLog("AutoStats", err) end
        end
    end
end)

-- ---- 11c_farm_logic2.lua ----

-- NEAREST FARM
task.spawn(function()
    while task.wait(0.35) and not UI.Closed do
        if Nearest_Farm then
            local ok, err = pcall(function()
                local enemies = Workspace:FindFirstChild("Enemies")
                if not enemies then return end
                local _, root = GetRoot()
                if not root then return end
                local best, bestDist = nil, 1000
                for _, mob in ipairs(enemies:GetChildren()) do
                    local hum = mob:FindFirstChild("Humanoid")
                    local hrp = mob:FindFirstChild("HumanoidRootPart")
                    if hum and hrp and hum.Health > 0 then
                        local dist = (hrp.Position - root.Position).Magnitude
                        if dist < bestDist then best, bestDist = mob, dist end
                    end
                end
                if best then KillMob(best, function() return Nearest_Farm == true end) end
            end)
            if not ok then ErrLog("NearestFarm", err) end
        end
    end
end)

-- BONES FARM (3-е море)
task.spawn(function()
    while task.wait(0.35) and not UI.Closed do
        if Farm_Bone then
            local ok, err = pcall(function()
                local boneFrame = CFrame.new(-9508.5673828125, 142.1398468017578, 5737.3603515625)
                local _, root = GetRoot()
                if root and (root.Position - boneFrame.Position).Magnitude > 300 then
                    TravelTo(boneFrame)
                end
                local enemies = Workspace:FindFirstChild("Enemies")
                if not enemies then return end
                for _, mob in ipairs(enemies:GetChildren()) do
                    if mob.Name == "Reborn Skeleton" or mob.Name == "Living Zombie"
                        or mob.Name == "Demonic Soul" or mob.Name == "Posessed Mummy" then
                        KillMob(mob, function() return Farm_Bone == true end)
                    end
                end
            end)
            if not ok then ErrLog("BonesFarm", err) end
        end
    end
end)

-- ECTOPLASM FARM (2-е море)
task.spawn(function()
    while task.wait(0.35) and not UI.Closed do
        if Farm_Ectoplasm then
            local ok, err = pcall(function()
                local ectoPos = Vector3.new(904.4072265625, 181.05767822266, 33341.38671875)
                local _, root = GetRoot()
                if root and (root.Position - ectoPos).Magnitude > 20000 then
                    InvokeComm("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                end
                if root and (root.Position - ectoPos).Magnitude > 300 then
                    TravelTo(CFrame.new(ectoPos))
                end
                local enemies = Workspace:FindFirstChild("Enemies")
                if not enemies then return end
                for _, mob in ipairs(enemies:GetChildren()) do
                    if mob.Name == "Ship Steward" or mob.Name == "Ship Engineer"
                        or mob.Name == "Ship Deckhand" or mob.Name == "Ship Officer" then
                        KillMob(mob, function() return Farm_Ectoplasm == true end)
                    end
                end
            end)
            if not ok then ErrLog("EctoFarm", err) end
        end
    end
end)

-- ---- 11c_farm_logic3.lua ----

-- BRING MOB: стаскивает мобов к игроку в радиусе
spawn(function()
    while task.wait(0.2) and not UI.Closed do
        if Flags.BringMob and CombatActive() then
            pcall(function()
                local _, root = GetRoot()
                if not root then return end
                local enemies = Workspace:FindFirstChild("Enemies")
                if not enemies then return end
                local radius = tonumber(bringfrec) or 250
                for _, mob in ipairs(enemies:GetChildren()) do
                    local hum = mob:FindFirstChild("Humanoid")
                    local hrp = mob:FindFirstChild("HumanoidRootPart")
                    if hum and hrp and hum.Health > 0 then
                        if (hrp.Position - root.Position).Magnitude <= radius then
                            hrp.CFrame = root.CFrame * FarmOffset
                            hrp.CanCollide = false
                            hrp.Size = Vector3.new(60, 60, 60)
                            hrp.Transparency = 1
                            pcall(function()
                                hum:ChangeState(11)
                                hum:ChangeState(14)
                            end)
                        end
                    end
                end
                if sethiddenproperty then
                    pcall(sethiddenproperty, LP, "SimulationRadius", math.huge)
                end
            end)
        end
    end
end)

-- FAST ATTACK: современная атака через RegisterAttack + RegisterHit (hitId)
spawn(function()
    while task.wait() and not UI.Closed do
        if Flags.FastAttack then
            pcall(function()
                local char, root = GetRoot()
                if not (char and root) then return end
                if not (Net.Attack and Net.Hit) then RefreshNet() end
                EquipToolByName(SelectWeapon or GetFarmWeaponName())
                local tool = char:FindFirstChildOfClass("Tool")
                local enemies = Workspace:FindFirstChild("Enemies")
                if enemies then
                    for _, mob in ipairs(enemies:GetChildren()) do
                        local hum = mob:FindFirstChild("Humanoid")
                        local hrp = mob:FindFirstChild("HumanoidRootPart")
                        if hum and hrp and hum.Health > 0
                            and (hrp.Position - root.Position).Magnitude <= 60 then
                            if tool and tool.ToolTip == "Gun" and Net.Gun then
                                pcall(function() Net.Gun:FireServer(hrp.Position, {[1] = hrp}) end)
                            else
                                AttackModule:AttackEnemyModel(mob)
                            end
                        end
                    end
                end
                local chars = Workspace:FindFirstChild("Characters")
                if chars then
                    for _, other in ipairs(chars:GetChildren()) do
                        if other.Name ~= LP.Name then
                            local hrp = other:FindFirstChild("HumanoidRootPart")
                            local hum = other:FindFirstChild("Humanoid")
                            if hrp and hum and hum.Health > 0
                                and (hrp.Position - root.Position).Magnitude <= 60 then
                                AttackModule:AttackEnemyModel(other)
                            end
                        end
                    end
                end
            end)
        end
    end
end)

end
do
-- ---- 11d_move.lua ----

------------------------------------------------------------
-- ДВИЖЕНИЕ И ПРОЧЕЕ
------------------------------------------------------------
local secMove = TabMove:Section("Скорость и прыжок")
WalkSpeedValue = 26
JumpValue = 50
secMove:Textbox("Speed Hack (WalkSpeed)", 26, function(v)
    local n = tonumber(v)
    if n then WalkSpeedValue = n end
end)
secMove:Textbox("Jump Hack (JumpPower)", 50, function(v)
    local n = tonumber(v)
    if n then JumpValue = n end
end)
secMove:Toggle("Infinite Jump", false, function(v)
    Flags.InfiniteJump = v
end)
secMove:Toggle("No Clip", false, function(v) Flags.NoClip = v end)

spawn(function()
    while task.wait(0.4) and not UI.Closed do
        pcall(function()
            local char = LP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            if WalkSpeedValue then hum.WalkSpeed = tonumber(WalkSpeedValue) or 16 end
            if JumpValue then hum.JumpPower = tonumber(JumpValue) or 50 end
        end)
    end
end)

UserInputService.JumpRequest:Connect(function()
    if not Flags.InfiniteJump then return end
    pcall(function()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end)

local secWorld = TabMove:Section("Мир и эффекты")
secWorld:Toggle("Walk on Water", false, function(v)
    Flags.WalkOnWater = v
end)
secWorld:Toggle("Remove Fog", false, function(v)
    Flags.RemoveFog = v
    if not v then pcall(function() Lighting.FogEnd = 2500 end) end
end)
secWorld:Toggle("White Screen (3D off)", false, function(v)
    Flags.WhiteScreen = v
    pcall(function() RunService:Set3dRenderingEnabled(not v) end)
end)
secWorld:Toggle("Always Day", false, function(v) Flags.AlwaysDay = v end)
secWorld:Toggle("Hide Notification", false, function(v) Flags.HideNotification = v end)
secWorld:Toggle("Disable Audio Effect", false, function(v) Flags.DisableAudio = v end)
secWorld:Toggle("Enable PVP", false, function(v)
    Flags.EnablePvp = v
    if v then InvokeComm("EnablePvp") end
end)
secWorld:Button("Remove Lava", function()
    for _, root in ipairs({Workspace, ReplicatedStorage}) do
        for _, obj in ipairs(root:GetDescendants()) do
            if obj.Name == "Lava" then pcall(function() obj:Destroy() end) end
        end
    end
    AddLog("Лава удалена")
end)
secWorld:Button("Destroy Effect Animation", function()
    pcall(function()
        ReplicatedStorage.Assets.Models:Destroy()
        ReplicatedStorage.Assets.GUI:Destroy()
        ReplicatedStorage.Assets.SlashHit:Destroy()
    end)
    pcall(function()
        for _, v in ipairs(ReplicatedStorage.Effect.Container.Death:GetChildren()) do v:Destroy() end
        for _, v in ipairs(ReplicatedStorage.Effect.Container.Respawn:GetChildren()) do v:Destroy() end
    end)
    AddLog("Эффекты анимации удалены")
end)

spawn(function()
    while task.wait(0.3) and not UI.Closed do
        pcall(function()
            if Flags.WalkOnWater then
                local plane = Workspace.Map and Workspace.Map:FindFirstChild("WaterBase-Plane")
                if plane then plane.Size = Vector3.new(1000, 112, 1000) end
            elseif Workspace.Map and Workspace.Map:FindFirstChild("WaterBase-Plane") then
                Workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
            end
            if Flags.HideNotification then
                local gui = LP:FindFirstChild("PlayerGui")
                local notif = gui and gui:FindFirstChild("Notifications")
                if notif then
                    for _, v in ipairs(notif:GetChildren()) do v:Destroy() end
                end
            end
            if Flags.DisableAudio then
                local origin = Workspace:FindFirstChild("_WorldOrigin")
                if origin then
                    for _, v in ipairs(origin:GetChildren()) do
                        if v.Name == "Sounds" then
                            for _, s in ipairs(v:GetChildren()) do
                                if s:IsA("Part") then s:Destroy() end
                            end
                        elseif v.Name == "CurvedRing" or v.Name == "SlashHit"
                            or v.Name == "SwordSlash" or v.Name == "SlashTail" then
                            v:Destroy()
                        end
                    end
                end
            end
            if Flags.InfEnergy then
                local char = LP.Character
                local energy = char and char:FindFirstChild("Energy")
                if energy then energy.Value = energy.MaxValue end
            end
        end)
    end
end)

end
do
-- ---- 11d_move2.lua ----

local secAbility = TabMove:Section("Способности")
secAbility:Toggle("Dodge No CD", false, function(v) Flags.DodgeNoCD = v end)
secAbility:Toggle("Infinite Energy", false, function(v) Flags.InfEnergy = v end)
secAbility:Toggle("Infinite Geppo", false, function(v) Flags.InfGeppo = v end)
secAbility:Toggle("Infinite Soru", false, function(v) Flags.InfSoru = v end)

local function NoCooldown()
    local char = LP.Character
    local dodge = char and char:FindFirstChild("Dodge")
    if not dodge then return end
    for _, v in next, getgc() do
        if type(v) == "function" then
            local env = getfenv(v)
            if env and env.script == dodge then
                for i2, v2 in next, getupvalues(v) do
                    if tostring(v2) == "0.4" then setupvalue(v, i2, 0) end
                end
            end
        end
    end
end

spawn(function()
    while task.wait(0.5) and not UI.Closed do
        if Flags.DodgeNoCD then pcall(NoCooldown) end
    end
end)

spawn(function()
    while task.wait(1) and not UI.Closed do
        if Flags.InfGeppo then
            pcall(function()
                local char = LP.Character
                local geppo = char and char:FindFirstChild("Geppo")
                if not geppo then return end
                for _, v in next, getgc() do
                    if type(v) == "function" then
                        local env = getfenv(v)
                        if env and env.script == geppo then
                            for i2, v2 in next, getupvalues(v) do
                                if tostring(v2) == "0" then setupvalue(v, i2, 0) end
                            end
                        end
                    end
                end
            end)
        end
        if Flags.InfSoru then
            pcall(function()
                local char = LP.Character
                local soru = char and char:FindFirstChild("Soru")
                if not soru then return end
                for _, v in next, getgc() do
                    if type(v) == "function" then
                        local env = getfenv(v)
                        if env and env.script == soru then
                            for i2, v2 in pairs(debug.getupvalues(v)) do
                                if type(v2) == "table" and v2.LastUse then
                                    setupvalue(v, i2, {LastAfter = 0, LastUse = 0})
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

local secCheat = TabMove:Section("Коды и прочее")
local CodeList = {
    "EXP_5B", "CONTROL", "UPDATE11", "XMASEXP", "1BILLION", "ShutDownFix2", "UPD14",
    "STRAWHATMAINE", "TantaiGaming", "Colosseum", "Axiore", "Sub2Daigrock", "Sky Island 3",
    "Sub2OfficialNoobie", "SUB2NOOBMASTER123", "THEGREATACE", "Fountain City", "BIGNEWS",
    "FUDD10", "SUB2GAMERROBOT_EXP1", "UPD15", "2BILLION", "UPD16", "3BVISITS", "fudd10_v2",
    "Starcodeheo", "Magicbus", "JCWK", "Bluxxy", "Sub2Fer999", "Enyu_is_Pro", "SECRET_ADMIN",
    "KITT_RESET", "DRAGONABUSE", "Sub2CaptainMaui", "DEVSCOOKING", "kittgaming",
    "Sub2UncleKizaru", "Fudd10", "Bignews", "TheGreatAce", "StrawHatMaine", "Sub2NoobMaster123",
}
secCheat:Button("Redeem все коды", function()
    for _, code in ipairs(CodeList) do
        InvokeComm("Redeem", code)
        task.wait(0.15)
    end
    AddLog("Коды отправлены ("..#CodeList..")")
end)
secCheat:Button("Join Pirates", function() InvokeComm("SetTeam", "Pirates") end)
secCheat:Button("Join Marines", function() InvokeComm("SetTeam", "Marines") end)
secCheat:Button("Title Name", function()
    InvokeComm("getTitles")
    pcall(function() LP.PlayerGui.Main.Titles.Visible = true end)
end)
secCheat:Button("Color Haki", function()
    pcall(function() LP.PlayerGui.Main.Colors.Visible = true end)
end)

end
do
-- ---- 11e_esp.lua ----

------------------------------------------------------------
-- ESP (биндим переключатели к модулям хаба)
------------------------------------------------------------
local secEsp = TabEsp:Section("ESP объектов")
secEsp:Toggle("Chest ESP", false, function(v) ChestESP = v end)
secEsp:Toggle("Devil Fruit ESP", false, function(v) _G.ESPDF = v end)
secEsp:Toggle("Fruit ESP (спавнеры)", false, function(v) FruitESPe = v end)
secEsp:Toggle("Flower ESP", false, function(v) FlowerESP = v end)
secEsp:Toggle("Island ESP", false, function(v) IslandESP = v end)
secEsp:Toggle("NPC ESP", false, function(v) NpcESP = v end)
secEsp:Toggle("Legend Sword Dealer ESP", false, function(v) LADESP = v end)
secEsp:Toggle("Player ESP", false, function(v) _G.ESPPlayer = v end)
secEsp:Button("Выключить весь ESP", function()
    ChestESP, FruitESPe, FlowerESP, IslandESP, NpcESP, LADESP = false, false, false, false, false, false
    _G.ESPDF, _G.ESPPlayer = false, false
    AddLog("ESP выключен (объекты очистятся в течение секунды)")
end)
secEsp:Label("ESP-модули из хаба: метки и дистанция обновляются автоматически.")

end
do
-- ---- 11f_teleport.lua ----

------------------------------------------------------------
-- ТЕЛЕПОРТ
------------------------------------------------------------
local secSea = TabTp:Section("Смена моря")
secSea:Button("Travel to First Sea", function() InvokeComm("TravelMain") end)
secSea:Button("Travel to Second Sea", function() InvokeComm("TravelDressrosa") end)
secSea:Button("Travel to Third Sea", function() InvokeComm("TravelZou") end)

local secIsland = TabTp:Section("Острова")
local islandOptions = IslandCheck or {"Start Island"}
SelectedIsland = islandOptions[1]
secIsland:Dropdown("Select Island", SelectedIsland, islandOptions, function(v)
    SelectedIsland = v
end)
secIsland:Toggle("Bypass Teleport", false, function(v)
    BypassTeleport = v
    ByPassTP = v
end)
secIsland:Button("Teleport to Island", function()
    if not SelectedIsland then return end
    AddLog("Телепорт: "..tostring(SelectedIsland))
    TeleportToSelectedIsland()
end)

local secNpc = TabTp:Section("NPC")
local npcOptions = {}
local function CollectNpcs()
    local list = {}
    local npcs = Workspace:FindFirstChild("NPCs")
    if npcs then
        for _, npc in ipairs(npcs:GetChildren()) do
            table.insert(list, npc.Name)
        end
    end
    return list
end
npcOptions = CollectNpcs()
SelectedNpc = npcOptions[1]
local npcDropdown = secNpc:Dropdown("Select NPC", SelectedNpc, npcOptions, function(v)
    SelectedNpc = v
end)
secNpc:Button("Refresh NPC", function()
    npcOptions = CollectNpcs()
    npcDropdown:Refresh(npcOptions)
    AddLog("Список NPC обновлён: "..#npcOptions)
end)
secNpc:Button("Teleport to NPC", function()
    if not SelectedNpc then return end
    local npcs = Workspace:FindFirstChild("NPCs")
    if not npcs then return end
    for _, npc in ipairs(npcs:GetChildren()) do
        if npc.Name == SelectedNpc then
            local root = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
            if root then
                if BypassTeleport then BTP(root.CFrame) else Tween(root.CFrame) end
                AddLog("Телепорт к NPC: "..SelectedNpc)
            end
            return
        end
    end
    AddLog("NPC не найден: "..tostring(SelectedNpc))
end)

local secPoints = TabTp:Section("Точки CDK / квестов")
local function Goto(label, cf)
    AddLog("Переход: "..label)
    if BypassTeleport then BTP(cf) else Tween(cf) end
end
secPoints:Button("Haunted Castle", function() Goto("Haunted Castle", CFrame.new(-9515.129, 142.233, 6200.441)) end)
secPoints:Button("Soul Reaper spawn", function() Goto("Soul Reaper", CFrame.new(-9570.033203125, 315.9346923828125, 6726.89306640625)) end)
secPoints:Button("CDK Altar", function() Goto("CDK Altar", CFrame.new(-12361.7060546875, 603.3547973632812, -6550.5341796875)) end)
secPoints:Button("Castle on the Sea", function() Goto("Castle on the Sea", CFrame.new(-5494.08154, 313.794739, -2874.36621)) end)
secPoints:Button("Cake Queen Island", function() Goto("Cake Queen", CFrame.new(-709.3132934570312, 381.6005859375, -11011.396484375)) end)
secPoints:Textbox("Скорость Tween (stud/сек, безопасно 120-200)", 160, function(v)
    local n = tonumber(v)
    if n and n > 0 then MoveSpeed = n end
end)

end
do
-- ---- 11g_shop.lua ----

------------------------------------------------------------
-- МАГАЗИН
------------------------------------------------------------
local secShopBone = TabShop:Section("Кости / Экто / Фрагменты")
secShopBone:Button("Suprise Bone [50 Bone]", function() InvokeComm("Bones", "Buy", 1, 1) end)
secShopBone:Button("Stat Refund [50 Bone]", function() InvokeComm("Bones", "Buy", 1, 2) end)
secShopBone:Button("Race Reroll [50 Bone]", function() InvokeComm("Bones", "Buy", 1, 3) end)
secShopBone:Button("Race Ghoul [100 Ectoplasm]", function()
    InvokeComm("Ectoplasm", "BuyCheck", 4)
    InvokeComm("Ectoplasm", "Change", 4)
end)
secShopBone:Button("Cyborg", function() InvokeComm("CyborgTrainer", "Buy") end)
secShopBone:Button("Random Race [3000 Fragments]", function() InvokeComm("BlackbeardReward", "Reroll", "2") end)
secShopBone:Button("Reset Stats [2500 Fragments]", function() InvokeComm("BlackbeardReward", "Refund", "2") end)

local secShopAbil = TabShop:Section("Способности")
secShopAbil:Button("Skyjump [10k Beli]", function() InvokeComm("BuyHaki", "Geppo") end)
secShopAbil:Button("Buso Haki [25k Beli]", function() InvokeComm("BuyHaki", "Buso") end)
secShopAbil:Button("Soru [100k Beli]", function() InvokeComm("BuyHaki", "Soru") end)
secShopAbil:Button("Observation Haki [750k Beli]", function() InvokeComm("KenTalk", "Buy") end)

local secShopFight = TabShop:Section("Боевые стили")
secShopFight:Button("Black Leg [150k Beli]", function() InvokeComm("BuyBlackLeg") end)
secShopFight:Button("Electro [550k Beli]", function() InvokeComm("BuyElectro") end)
secShopFight:Button("Fishman Karate [750k Beli]", function() InvokeComm("BuyFishmanKarate") end)
secShopFight:Button("Dragon Claw [1500 Fragments]", function()
    InvokeComm("BlackbeardReward", "DragonClaw", "1")
    InvokeComm("BlackbeardReward", "DragonClaw", "2")
end)
secShopFight:Button("Superhuman [3M Beli]", function() InvokeComm("BuySuperhuman") end)
secShopFight:Button("Death Step", function() InvokeComm("BuyDeathStep") end)
secShopFight:Button("Sharkman Karate", function()
    InvokeComm("BuySharkmanKarate", true)
    InvokeComm("BuySharkmanKarate")
end)
secShopFight:Button("Electric Claw", function() InvokeComm("BuyElectricClaw") end)
secShopFight:Button("Dragon Talon", function() InvokeComm("BuyDragonTalon") end)
secShopFight:Button("God Human", function() InvokeComm("BuyGodhuman") end)

local secShopSword = TabShop:Section("Мечи")
for _, sword in ipairs({"Cutlass", "Katana", "Dual Katana", "Iron Mace", "Triple Katana",
    "Pipe", "Dual-Headed Blade", "Soul Cane", "Bisento"}) do
    secShopSword:Button(sword, function() InvokeComm("BuyItem", sword) end)
end
secShopSword:Button("Pole v2 (ThunderGodTalk)", function() InvokeComm("ThunderGodTalk") end)

local secShopFruit = TabShop:Section("Дьявольские фрукты")
local fruitOptions = {}
local fruitPrices = {}
local function RefreshFruitList()
    fruitOptions = {}
    fruitPrices = {}
    local ok, fruits = pcall(function() return InvokeComm("GetFruits") end)
    if ok and type(fruits) == "table" then
        for _, fruit in pairs(fruits) do
            if type(fruit) == "table" and fruit.OnSale and fruit.Name then
                table.insert(fruitOptions, fruit.Name)
                fruitPrices[fruit.Name] = fruit.Price
            end
        end
    end
    return fruitOptions
end
RefreshFruitList()
Select_Devil_Fruit = fruitOptions[1]
local fruitDropdown = secShopFruit:Dropdown("Фрукт на продаже", Select_Devil_Fruit, fruitOptions, function(v)
    Select_Devil_Fruit = v
end)
secShopFruit:Button("Обновить список фруктов", function()
    RefreshFruitList()
    fruitDropdown:Refresh(fruitOptions)
    AddLog("Фруктов на продаже: "..#fruitOptions)
end)
secShopFruit:Button("Купить выбранный фрукт", function()
    InvokeComm("GetFruits")
    InvokeComm("PurchaseRawFruit", Select_Devil_Fruit)
    AddLog("Покупка фрукта: "..tostring(Select_Devil_Fruit))
end)
secShopFruit:Toggle("Buy Random Fruit (Cousin)", false, function(v)
    AutoBuyFruitZioles = v
    while AutoBuyFruitZioles and not UI.Closed do
        InvokeComm("Cousin", "Buy")
        task.wait(0.4)
    end
end)
secShopFruit:Toggle("Teleport to Fruit", false, function(v)
    _G.TeleportFruit = v
    while _G.TeleportFruit and not UI.Closed do
        pcall(function()
            for _, obj in ipairs(Workspace:GetChildren()) do
                if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                    Tween(obj.Handle.CFrame)
                end
            end
        end)
        task.wait(0.4)
    end
end)
secShopFruit:Toggle("Bring Fruit (Instant)", false, function(v)
    _G.BringFruitBF = v
    while _G.BringFruitBF and not UI.Closed do
        pcall(function()
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                for _, obj in ipairs(Workspace:GetChildren()) do
                    if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                        obj.Handle.CFrame = root.CFrame
                    end
                end
            end
        end)
        task.wait(0.15)
    end
end)

end
end
-- ---- 12_cdk_engine.lua ----
---------------------
-- CDKTrialModule (StartTrial Evil / Good с Option1)
---------------------
local function ClickDialogueOption1(tag)
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return end
    local main = pg:FindFirstChild("Main")
    if not main then return end
    local dialogue = main:FindFirstChild("Dialogue")
    if not dialogue then return end
    local opt1 = dialogue:FindFirstChild("Option1")
    if opt1 and opt1:IsA("TextButton") then
        AddLog((tag or "").." Нажимаю Dialogue.Option1 два раза.")
        if typeof(firesignal) == "function" then
            pcall(firesignal, opt1.MouseButton1Click)
            pcall(firesignal, opt1.MouseButton1Click)
        else
            -- fallback: имитация клика через VirtualInput по центру кнопки
            local absPos = opt1.AbsolutePosition
            local absSize = opt1.AbsoluteSize
            local cx = absPos.X + absSize.X/2
            local cy = absPos.Y + absSize.Y/2
            VirtualInput:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
            VirtualInput:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
            VirtualInput:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
            VirtualInput:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
        end
    else
        AddLog((tag or "").." Dialogue.Option1 не найден.")
    end
end

CDKTrialModule = CDKTrialModule or {}

function CDKTrialModule.StartGoodTrial()
    AddLog("[Trial Good] Progress...")
    local okP, resP = pcall(function()
        return remote:InvokeServer("CDKQuest", "Progress", "Good")
    end)
    AddLog("[Trial Good] Progress => "..tostring(resP))

    task.wait(0.2)

    AddLog("[Trial Good] StartTrial...")
    local okS, resS = pcall(function()
        return remote:InvokeServer("CDKQuest", "StartTrial", "Good")
    end)
    AddLog("[Trial Good] StartTrial => "..tostring(resS))

    task.wait(0.1)
    ClickDialogueOption1("[Trial Good]")
end

function CDKTrialModule.StartEvilTrial()
    AddLog("[Trial Evil] Progress...")
    local okP, resP = pcall(function()
        return remote:InvokeServer("CDKQuest", "Progress", "Evil")
    end)
    AddLog("[Trial Evil] Progress => "..tostring(resP))

    task.wait(0.2)

    AddLog("[Trial Evil] StartTrial...")
    local okS, resS = pcall(function()
        return remote:InvokeServer("CDKQuest", "StartTrial", "Evil")
    end)
    AddLog("[Trial Evil] StartTrial => "..tostring(resS))

    task.wait(0.1)
    ClickDialogueOption1("[Trial Evil]")
end

---------------------
-- HAUNTED / SKELETON HELPERS (общие)
---------------------
local function FindDeathKingModel()
    local candidate
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name == "Death King" then
            if obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Head") then
                candidate = obj
                break
            end
        end
    end
    return candidate
end

local function GetHauntedCenterCFrame()
    local dk = FindDeathKingModel()
    if dk then
        local hrp = dk:FindFirstChild("HumanoidRootPart") or dk:FindFirstChild("Head")
        if hrp then
            return hrp.CFrame
        end
    end
    return HauntedFallback
end

local function IsSkeletonMob(mob)
    local n = tostring(mob.Name)
    if string.find(n, "Reborn Skeleton") then return true end
    if string.find(n, "Skeleton") then return true end
    if string.find(n, "Living Skeleton") then return true end
    return false
end

local function GetNearestSkeleton(maxDistance)
    maxDistance = maxDistance or 9999
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local center = GetHauntedCenterCFrame()
    local best, nearest = maxDistance, nil

    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            if IsSkeletonMob(v) then
                local distFromCenter = (v.HumanoidRootPart.Position - center.Position).Magnitude
                if distFromCenter < 800 then
                    local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                    if d < best then
                        best    = d
                        nearest = v
                    end
                end
            end
        end
    end
    return nearest
end

local function EnsureOnHauntedIsland()
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not (char and hrp) then return false end

    local center = GetHauntedCenterCFrame()
    local dist   = (hrp.Position - center.Position).Magnitude
    if dist > 600 then
        UpdateStatus("Лечу к Haunted Castle.")
        SimpleTeleport(center * CFrame.new(0,4,3), "Haunted Castle")
        task.wait(1)
        return false
    end
    return true
end

---------------------
-- МАСТЕРИ-ФАРМ (Reborn Skeleton)
---------------------
local function FightMobForWeapon(target, weaponName, label)
    if not target then return end
    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum  = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end
        if not EnsureSwordAvailable(weaponName) then return end
        local fightCharacter = char
        local finishing = false

        UpdateStatus(label or ("Фарм мастери: "..weaponName.." по "..target.Name))
        if not SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), label or "мастери моб") then return end

        local deadline      = tick() + 60
        local lastPosAdjust = 0
        local lastAttack    = 0

        while AutoCDK and NeedMastery and not StopTween and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp  = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum  = target:FindFirstChild("Humanoid")
            if not (char and hrp and tHRP and hum) then break end
            local playerHum = char:FindFirstChildOfClass("Humanoid")
            if char ~= fightCharacter or not playerHum or playerHum.Health <= 0 then break end

            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 2000 then
                if not SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий моб мастери") then break end
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    hrp.CanCollide = false
                    lastPosAdjust = tick()
                end
            end

            AutoHaki()
            -- После достижения порога больше не возвращаемся к стилю даже при регенерации.
            if hum.MaxHealth > 0 and hum.Health <= hum.MaxHealth * MasteryFinishHealth then finishing = true end
            local attackWeapon = finishing and weaponName or GetFarmWeaponName()
            local swordReady = EnsureSwordAvailable(weaponName)
            if swordReady then EquipToolByName(attackWeapon) end

            -- Не бьём случайным инструментом, если нужный меч/стиль ещё не экипировался.
            if swordReady and IsToolEquipped(attackWeapon) and tick() - lastAttack > 0.15 then
                AttackModule:AttackEnemyModel(target, attackWeapon)
                lastAttack = tick()
            end

            RunService.Heartbeat:Wait()
        end
    end)

    if not ok then
        AddLog("Ошибка FightMobForWeapon: "..tostring(err))
    end
end

local function MasteryTick()
    if not AutoCDK or not NeedMastery then return end

    local yamaM  = GetWeaponMastery(SwordYamaName)
    local tushM  = GetWeaponMastery(SwordTushitaName)
    UpdateMasteryLabel(yamaM, tushM)

    if yamaM == nil then LoadSwordForMastery(SwordYamaName); return end
    if tushM == nil then LoadSwordForMastery(SwordTushitaName); return end

    if yamaM >= MasteryTarget and tushM >= MasteryTarget then
        if not DoorOpened then
            UpdateStatus("Мастери достигнуты, открываю дверь CDK.")
            local ok, res = pcall(function()
                return remote:InvokeServer("CDKQuest","OpenDoor")
            end)
            AddLog("OpenDoor => "..tostring(res))
            DoorOpened = true
        end
        NeedMastery = false
        UpdateStatus("Мастери готовы, перехожу к Yama/Tushita квестам.")
        return
    end

    if not EnsureOnHauntedIsland() then return end

    local sword = yamaM < MasteryTarget and SwordYamaName or SwordTushitaName
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not ((char and char:FindFirstChild(sword)) or (backpack and backpack:FindFirstChild(sword))) then
        LoadSwordForMastery(sword)
        return
    end

    local target = GetNearestSkeleton(9999)
    if not target then
        UpdateStatus("Mastery: скелеты не найдены, жду спавна.")
        return
    end

    if yamaM < MasteryTarget then
        FightMobForWeapon(target, SwordYamaName, "Mastery: Yama")
    elseif tushM < MasteryTarget then
        FightMobForWeapon(target, SwordTushitaName, "Mastery: Tushita")
    end
end

---------------------
-- YAMA QUEST 1
---------------------
local function YamaQuest1Tick()
    if not AutoYama1 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 1 then
        AutoYama1 = false
        UpdateStatus("Yama1: фрагмент получен, перехожу к Yama2.")
        return
    end

    EquipToolByName("Yama")

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    local hum  = char and char:FindFirstChildOfClass("Humanoid")
    if not (char and hrp and hum) then return end

    if hum.Health <= 0 then return end

    local dist = (hrp.Position - CastleOnSeaCFrame.Position).Magnitude
    if dist > 150 then
        UpdateStatus("Yama1: лечу к Elite Hunter (Castle on the Sea), жду смерти.")
        SimpleTeleport(CastleOnSeaCFrame, "Elite Hunter (Castle on the Sea)")
    else
        UpdateStatus("Yama1: стою у Elite Hunter, жду смерти.")
    end
end

---------------------
-- YAMA QUEST 2 (HazeESP)
---------------------
local function GetNearestHazeEnemy(maxDistance)
    maxDistance = maxDistance or 9999
    local enemies = Workspace:FindFirstChild("Enemies")
    local char    = LocalPlayer.Character
    local hrp     = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not hrp then return nil end

    local best, nearest = maxDistance, nil
    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            if v:FindFirstChild("HazeESP", true) then
                local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                if d < best then
                    best    = d
                    nearest = v
                end
            end
        end
    end
    return nearest
end

local function Yama2PatrolStep()
    if not AutoYama2 or not AutoCDK then return end
    if IsTeleporting then return end
    if tick() < Yama2PatrolHold then return end
    if tick() - Yama2LastPatrolHop < 1 then return end

    local idx = Yama2PatrolIndex
    Yama2PatrolIndex = Yama2PatrolIndex + 1
    if Yama2PatrolIndex > #Yama2PatrolPoints then
        Yama2PatrolIndex = 1
    end

    Yama2LastPatrolHop = tick()
    local pointId = Yama2PatrolPointIds[idx]
    local targetCF = Yama2PatrolPoints[idx] * FarmOffset
    local profile = type(pointId) == "number" and pointId <= 5 and Yama2PatrolFlight or nil
    AddLog("Yama2: патруль к точке "..pointId)
    SimpleTeleport(targetCF, "Yama2 патруль "..pointId, function()
        return not AutoYama2 or GetNearestHazeEnemy(1200) ~= nil
    end, profile)
    Yama2PatrolHold = tick() + 1
end

local function YamaQuest2Tick()
    if not AutoYama2 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 2 then
        UI.ClearHazeWatchers()
        AutoYama2 = false
        UpdateStatus("Yama2: второй фрагмент получен, перехожу к Tushita1.")
        return
    end

    if Yama2IsFighting then return end

    local target = GetNearestHazeEnemy(math.huge)
    if not target then
        UpdateStatus("Yama2: Haze-мобы не найдены, патрулирую.")
        Yama2PatrolStep()
        return
    end

    Yama2IsFighting = true

    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum  = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end

        local watch = UI.WatchHaze(target, hum, tHRP.Position)
        local fightCharacter = char
        UpdateStatus("Yama2: фарм "..target.Name)
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "Yama2 моб", function()
            return not AutoYama2 or not target.Parent or hum.Health <= 0
                or not target:FindFirstChild("HazeESP", true)
        end)

        local deadline      = tick() + 40
        local lastPosAdjust = 0
        local lastAttack    = 0

        while AutoYama2 and AutoCDK and not StopTween and target.Parent
            and target:FindFirstChild("HazeESP", true)
            and hum and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp  = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum  = target:FindFirstChild("Humanoid")
            if not (char and hrp and tHRP and hum) then break end

            local playerHum = char:FindFirstChildOfClass("Humanoid")
            if char ~= fightCharacter or not playerHum or playerHum.Health <= 0 then break end
            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 60 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий Haze-моб", function()
                    return not AutoYama2 or not target.Parent or hum.Health <= 0
                        or not target:FindFirstChild("HazeESP", true)
                end)
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    hrp.CanCollide = false
                    lastPosAdjust = tick()
                end
            end

            AutoHaki()
            EquipToolByName(GetFarmWeaponName())

            if tick() - lastAttack > 0.15 then
                if dist <= 60 then watch.Armed = true end
                AttackModule:AttackEnemyModel(target, GetFarmWeaponName())
                watch.ConfirmDeath()
                lastAttack = tick()
            end

            RunService.Heartbeat:Wait()
        end
        watch.ConfirmDeath()
    end)

    if not ok then
        AddLog("Ошибка YamaQuest2Tick: "..tostring(err))
    end

    Yama2IsFighting = false
end

---------------------
-- YAMA QUEST 3  (ПОЛНЫЙ, как AutoBones, но под AutoYama3/AutoCDK)
---------------------
local function HasItemInInventory(itemName)
    local p = LocalPlayer
    if not p then return false end

    local backpack = p:FindFirstChild("Backpack")
    if backpack and backpack:FindFirstChild(itemName) then
        return true
    end

    local char = p.Character
    if char and char:FindFirstChild(itemName) then
        return true
    end

    local invData = GetInventory()
    for _, item in ipairs(invData) do
        local name = item.Name or item.name or tostring(item)
        if name == itemName then
            return true
        end
    end
    return false
end

local function UpdateHallowStatus()
    HasHallow = HasItemInInventory("Hallow Essence")
end

local function RefreshBonesCount()
    local c = GetCountMaterials("Bones")
    BonesCount = c or 0
end

local function RefreshRollWindow()
    local now = os.time()
    if now - RollWindowStart > RollWindowDuration then
        RollWindowStart = now
        RollsUsed = 0
        AddLog("Yama3: окно роллов обновлено, RollsUsed = 0.")
    end
end

local function DoDeathKingRolls()
    UpdateHallowStatus()
    if HasHallow then
        AddLog("Yama3: Hallow Essence уже есть, роллы не нужны.")
        return
    end

    RefreshBonesCount()
    if BonesCount < MinBonesToRoll then
        AddLog("Yama3: костей меньше "..MinBonesToRoll..", ролл откладывается.")
        return
    end

    RefreshRollWindow()
    if RollsUsed >= MaxRollsPerWindow then
        AddLog("Yama3: лимит роллов ("..MaxRollsPerWindow..") достигнут.")
        return
    end

    if tick() - lastRollAttempt < 5 then
        return
    end
    lastRollAttempt = tick()

    UpdateStatus("Yama3: роллы у Death King.")
    local center = GetHauntedCenterCFrame()
    SimpleTeleport(center * CFrame.new(0,4,3), "Death King")
    task.wait(1.2)

    local rollsToDo = MaxRollsPerWindow - RollsUsed
    for i = 1, rollsToDo do
        RefreshBonesCount()
        if BonesCount < 50 then
            AddLog("Yama3: костей <50, остановка роллов.")
            break
        end

        RefreshRollWindow()
        if RollsUsed >= MaxRollsPerWindow then
            AddLog("Yama3: достигнут лимит роллов.")
            break
        end

        local ok, res = pcall(function()
            return remote:InvokeServer("Bones", "Buy", 1, 1)
        end)
        RollsUsed = RollsUsed + 1
        AddLog("Yama3: ролл #"..RollsUsed.." => "..tostring(res))

        UpdateHallowStatus()
        if HasHallow then
            AddLog("Yama3: Hallow Essence получена, останавливаю роллы.")
            break
        end

        task.wait(1.5)
    end
end

local function FarmBonesOnceYama3()
    if IsFightingBones then return end
    IsFightingBones = true

    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hrp then return end

        local target = GetNearestSkeleton(9999)
        if not target then
            UpdateStatus("Yama3: скелеты не найдены.")
            return
        end

        UpdateStatus("Yama3: фарм костей по "..target.Name)
        AddLog("Yama3: нашёл скелета "..target.Name)

        local tHRP = target:FindFirstChild("HumanoidRootPart")
        if tHRP then
            SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "Yama3 скелет")
        end

        local fightDeadline = tick() + 40
        local lastPosAdjust = 0
        local lastAttack    = 0
        local engaged       = false

        while AutoYama3
            and AutoCDK
            and target.Parent
            and target:FindFirstChild("Humanoid")
            and target.Humanoid.Health > 0
            and tick() < fightDeadline do

            engaged = true

            char = LocalPlayer.Character
            hrp  = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            if not (char and hrp and tHRP) then break end

            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 2000 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий скелет")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    hrp.CanCollide = false
                    lastPosAdjust = tick()
                end
            end

            pcall(function()
                tHRP.CanCollide = false
                target.Humanoid.WalkSpeed = 0
                target.Humanoid.JumpPower = 0
                if not tHRP:FindFirstChild("BodyVelocity") then
                    local bv = Instance.new("BodyVelocity", tHRP)
                    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    bv.Velocity = Vector3.new(0,0,0)
                end
            end)

            AutoHaki()
            EquipToolByName(GetFarmWeaponName())

            if tick() - lastAttack > 0.15 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end

            RunService.Heartbeat:Wait()
        end

        if engaged then
            local hum = target:FindFirstChild("Humanoid")
            local dead = hum and hum.Health <= 0
            if dead or not target.Parent then
                AddLog("Yama3: скелет убит, кости начислены.")
                RefreshBonesCount()
            else
                AddLog("Yama3: бой со скелетом прерван.")
            end
        end
    end)

    if not ok then
        AddLog("Ошибка Yama3 FarmBonesOnce: "..tostring(err))
    end

    IsFightingBones = false
end

---------------------
-- HELL DIMENSION (Yama3): E = 3 сек, ожидание волны = 5 сек
---------------------
local function HoldEFor(seconds, active, waveReady)
    AddLog("Зажимаю E на "..tostring(seconds).." сек.")
    local ok, completed = pcall(function()
        VirtualInput:SendKeyEvent(true, "E", false, game)
        local deadline = tick() + seconds
        while tick() < deadline do
            if active and not active() then return false end
            if waveReady and waveReady() then return true end
            task.wait(math.min(waveReady and 0.05 or 0.1, deadline - tick()))
        end
        return not active or active()
    end)
    pcall(function() VirtualInput:SendKeyEvent(false, "E", false, game) end)
    return ok and completed
end

-- Hell сканируется во время E и подъёма; при появлении волны сразу переходим к бою.
local function LightDimensionTorch(dim, torch, questActive, isMob, completedAF, offset, waitTimeout)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local function active()
        local map = Workspace:FindFirstChild("Map")
        return AutoCDK and questActive() and not StopTween and GuiAlive
            and LocalPlayer.Character == char and root and root.Parent
            and hum and hum.Health > 0 and map and dim.Parent == map and torch.Parent == dim
    end
    if not active() then return false end
    local isHell = dim.Name == "HellDimension"
    local profile = isHell and HellDimensionFlight or nil
    local function waveReady()
        local enemies = Workspace:FindFirstChild("Enemies")
        if enemies then
            for _, mob in ipairs(enemies:GetChildren()) do
                local mobHum = mob:FindFirstChild("Humanoid")
                local mobRoot = mob:FindFirstChild("HumanoidRootPart")
                if mobHum and mobHum.Health > 0 and mobRoot and isMob(mob)
                    and (mobRoot.Position - torch.Position).Magnitude <= 500 then return true end
            end
        end
        return false
    end
    if not SimpleTeleport(torch.CFrame * (offset or CFrame.new()), "Dimension: факел", function()
        return not active()
    end, profile) then return false end
    if not HoldEFor(3, active, isHell and waveReady or nil) then return false end
    if isHell and waveReady() then return active() end
    local height = isHell and 100 or 30
    local hover = ClampFlightCFrame((isHell and torch.CFrame or root.CFrame) + Vector3.new(0,height,0))
    if not SimpleTeleport(hover, "Dimension: подъём на "..height, function()
        return not active() or (isHell and waveReady())
    end, profile) then
        if isHell and active() and waveReady() then return true end
        return false
    end
    local nextScan = 0
    local waitStarted = tick()
    UpdateStatus(dim.Name..": жду мобов на высоте +"..height..".")
    while active() do
        if tick() >= nextScan then
            nextScan = tick() + 1
            local af = GetCountMaterials("Alucard Fragment")
            if af and af >= completedAF then return false end
        end
        root.CFrame = hover
        root.AssemblyLinearVelocity = Vector3.new(0,0,0)
        root.AssemblyAngularVelocity = Vector3.new(0,0,0)
        if waveReady() then return true end
        if waitTimeout and tick() - waitStarted >= waitTimeout then return false, "timeout" end
        RunService.Heartbeat:Wait()
    end
    return false
end

local function IsHellMob(v)
    local n = tostring(v.Name)
    if string.find(n, "Cursed Skeleton") then return true end
    if string.find(n, "Hell's Messenger") then return true end
    return false
end

local function FarmHellMobsOnce()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return end

    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
            if v.Humanoid.Health > 0 and IsHellMob(v) then
                local hum  = v.Humanoid
                local tHRP = v.HumanoidRootPart
                local deadline = tick() + 45
                AddLog("HellDimension: атакую моба "..tostring(v.Name))

                while AutoYama3
                    and AutoCDK
                    and hum.Health > 0
                    and v.Parent
                    and tick() < deadline do

                    local char = LocalPlayer.Character
                    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                    if not (char and hrp and tHRP) then break end

                    local dist = (tHRP.Position - hrp.Position).Magnitude
                    if dist > 2000 then
                        SimpleTeleport(AttackModule:GetCombatCFrame(v, tHRP), "Hell mob (далеко)")
                    else
                        hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(v, tHRP))
                        hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                        hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                        hrp.CanCollide = false
                    end

                    pcall(function()
                        tHRP.CanCollide = false
                        hum.WalkSpeed   = 0
                        hum.JumpPower   = 0
                    end)

                    AutoHaki()
                    EquipToolByName(GetFarmWeaponName())
                    AttackModule:AttackEnemyModel(v)

                    RunService.Heartbeat:Wait()
                end
            end
        end
    end
end

local function HandleHellDimensionYama3()
    local map = Workspace:FindFirstChild("Map")
    local hd = map and map:FindFirstChild("HellDimension")
    if not hd then return end
    local character = LocalPlayer.Character
    local function active()
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        local af = GetCountMaterials("Alucard Fragment")
        return AutoCDK and AutoYama3 and GuiAlive and not StopTween
            and LocalPlayer.Character == character and hum and hum.Health > 0
            and hd.Parent == map and (not af or af < 6)
    end
    local function tryExit()
        local exit = hd:FindFirstChild("Exit")
        if not active() then return false end
        if not exit then AddLog("Yama3 Hell: Exit не найден."); return true end
        UpdateStatus("Yama3 Hell: пробую завершить через Exit.")
        return SimpleTeleport(exit.CFrame, "Hell Exit", function() return not active() end, HellDimensionFlight)
    end
    UpdateStatus("Yama3: HellDimension активен.")
    local retrying = false
    for pass = 1, 2 do
        for index = 1, 3 do
            if not active() then return end
            local torch = hd:FindFirstChild("Torch"..index)
            if torch then
                AddLog("Yama3 Hell: Torch"..index.." -> E на 3 сек; жду волну до 5 сек.")
                local appeared, reason = LightDimensionTorch(hd, torch,
                    function() return AutoYama3 end, IsHellMob, 6, nil, 5)
                if not appeared and reason ~= "timeout" then return end
                if appeared then FarmHellMobsOnce() end
                if reason == "timeout" and not retrying then
                    retrying = true
                    AddLog("Yama3 Hell: 5 сек без мобов. Повторяю все факелы с проверкой Exit после каждого.")
                    break
                end
                if retrying and not tryExit() then return end
            end
        end
        if not retrying then
            if active() then FarmHellMobsOnce(); tryExit() end
            return
        end
    end
end

---------------------
-- SOUL REAPER -> HellDimension (Yama3): ждать 10 сек
---------------------
local function FindSoulReaper()
    local enemies = Workspace:FindFirstChild("Enemies")
    if enemies then
        for _, v in ipairs(enemies:GetChildren()) do
            if tostring(v.Name) == "Soul Reaper" then
                local hum = v:FindFirstChild("Humanoid")
                local hrp = v:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and hrp then
                    return v, hum, hrp
                end
            end
        end
    end
    return nil
end

local function HandleSoulReaperPhaseYama3()
    local map = Workspace:FindFirstChild("Map")
    local hd  = map and map:FindFirstChild("HellDimension")
    if hd then
        return
    end

    local soul, sh, sHRP = FindSoulReaper()
    if not soul then
        AddLog("Yama3: Soul Reaper не найден, лечу к спавну.")
        SimpleTeleport(SoulReaperSpawnCF, "Soul Reaper spawn", function() return not AutoYama3 end, SoulReaperFlight)
        return
    end

    UpdateStatus("Yama3: Soul Reaper найден, подлетаю и жду урона.")
    AddLog("Yama3: подлетаю к Soul Reaper, не атакую, жду HP <= 500, затем ещё 10 сек стою.")

    local prevNoclip = NoclipEnabled

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    sHRP       = soul:FindFirstChild("HumanoidRootPart")
    sh         = soul:FindFirstChild("Humanoid")

    local function approachSoul()
        if not (hrp and sHRP) then return false end
        return SimpleTeleport(sHRP.CFrame * CFrame.new(0,0,-6), "Soul Reaper: подлёт 90 stud/сек", function()
            local currentMap = Workspace:FindFirstChild("Map")
            return not AutoYama3 or not soul.Parent or not sh or sh.Health <= 0
                or (currentMap and currentMap:FindFirstChild("HellDimension") ~= nil)
        end, SoulReaperFlight)
    end
    if not approachSoul() then return end
    NoclipEnabled = false -- Принимаем урон только после окончания полёта.

    local waitDeadline = tick() + 120

    while AutoYama3
        and AutoCDK
        and soul.Parent
        and sh
        and sh.Health > 0
        and tick() < waitDeadline do

        char = LocalPlayer.Character
        hrp  = char and char:FindFirstChild("HumanoidRootPart")
        sHRP = soul:FindFirstChild("HumanoidRootPart")
        sh   = soul:FindFirstChild("Humanoid")

        if not (char and hrp and sHRP and sh) then
            break
        end

        local mapNow = Workspace:FindFirstChild("Map")
        local hDimNow = mapNow and mapNow:FindFirstChild("HellDimension")
        if hDimNow then
            AddLog("Yama3: HellDimension уже появился, жду авто-переноса.")
            NoclipEnabled = prevNoclip
            return
        end

        local dist = (hrp.Position - sHRP.Position).Magnitude
        if dist > 120 then
            AddLog("Yama3: меня откинуло от Soul Reaper, подлетаю обратно.")
            NoclipEnabled = prevNoclip
            if not approachSoul() then NoclipEnabled = prevNoclip; return end
            NoclipEnabled = false
        end

        local phum = char:FindFirstChild("Humanoid")
        if phum and phum.Health <= 500 then
            AddLog("Yama3: HP <= 500, стою 10 секунд и жду HellDimension.")
            UpdateStatus("Yama3: жду 10 секунд перед HellDimension.")

            local t0 = tick()
            local hellDetected = false

            while AutoYama3 and AutoCDK and tick() - t0 < 10 do
                local m  = Workspace:FindFirstChild("Map")
                local hD = m and m:FindFirstChild("HellDimension")
                if hD and not hellDetected then
                    hellDetected = true
                    AddLog("Yama3: HellDimension появился, но тп будет после полного таймера 10 сек.")
                end
                task.wait(0.1)
            end

            local m2  = Workspace:FindFirstChild("Map")
            local hDim2 = m2 and m2:FindFirstChild("HellDimension")
            if hDim2 then
                local torch1 = hDim2:FindFirstChild("Torch1")
                local exit   = hDim2:FindFirstChild("Exit")
                local fallbackCf
                if torch1 and torch1.CFrame then
                    fallbackCf = torch1.CFrame
                elseif exit and exit.CFrame then
                    fallbackCf = exit.CFrame
                elseif hDim2:IsA("Model") and hDim2.PrimaryPart then
                    fallbackCf = hDim2.PrimaryPart.CFrame
                end

                if fallbackCf then
                    AddLog("Yama3: 10 секунд прошли, HellDimension есть — телепорт внутрь.")
                    SimpleTeleport(fallbackCf, "HellDimension", function()
                        return not AutoYama3 or hDim2.Parent ~= m2
                    end, HellDimensionFlight)
                else
                    AddLog("Yama3: HellDimension есть, но нет Torch1/Exit для тп.")
                end
            else
                AddLog("Yama3: 10 секунд прошло, HellDimension не появился.")
            end

            NoclipEnabled = prevNoclip
            return
        end

        RunService.Heartbeat:Wait()
    end

    NoclipEnabled = prevNoclip
end

local function HandleSummonerIfHasHallow()
    if not HasHallow then return end
    local map = Workspace:FindFirstChild("Map")
    if not map then return end
    local hc = map:FindFirstChild("Haunted Castle")
    if not hc then return end
    local summonerModel = hc:FindFirstChild("Summoner")
    if not summonerModel then return end
    local detection = summonerModel:FindFirstChild("Detection")
    if not detection then return end

    UpdateStatus("Yama3: есть Hallow Essence, лечу к Summoner.")
    SimpleTeleport(detection.CFrame, "Summoner Detection")
    task.wait(1.0)
end

local function YamaQuest3Tick()
    if not AutoYama3 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 6 then
        AutoYama3 = false
        UpdateStatus("Yama3: шестой фрагмент получен, перехожу к финалу CDK.")
        return
    end

    local map = Workspace:FindFirstChild("Map")
    local hellDim = map and map:FindFirstChild("HellDimension")
    if hellDim then
        HandleHellDimensionYama3()
        return
    end

    if not EnsureOnHauntedIsland() then return end
    RefreshBonesCount()
    UpdateHallowStatus()
    RefreshRollWindow()

    local alucardCount = GetCountMaterials("Alucard Fragment") or 0
    if alucardCount >= 6 then
        UpdateStatus("Yama3: 6 фрагментов уже есть, просто фармлю кости.")
        FarmBonesOnceYama3()
        return
    end

    if HasHallow then
        HandleSummonerIfHasHallow()
        HandleSoulReaperPhaseYama3()
        return
    end

    local soul = FindSoulReaper()
    if soul then
        HandleSoulReaperPhaseYama3()
        return
    end

    if BonesCount >= MinBonesToRoll and RollsUsed < MaxRollsPerWindow then
        DoDeathKingRolls()
        return
    end

    UpdateStatus("Yama3: фарм скелетов для костей.")
    FarmBonesOnceYama3()
end

---------------------
-- TUSHITA QUEST 1 (BoatQuest через Boat Dealer)
---------------------
local Tushita1Index = 1

local function FindNearestBoatDealer(maxDist)
    maxDist = maxDist or 200
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local best, nearest = maxDist, nil
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name == "Boat Dealer" then
            local head = obj:FindFirstChild("HumanoidRootPart")
                or obj:FindFirstChild("Head")
                or obj:FindFirstChildWhichIsA("BasePart")
            if head then
                local d = (head.Position - hrp.Position).Magnitude
                if d < best then
                    best    = d
                    nearest = obj
                end
            end
        end
    end
    return nearest
end

local function TushitaQuest1Tick()
    if not AutoTushita1 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 3 then
        AutoTushita1 = false
        UpdateStatus("Tushita1: фрагмент получен, перехожу к Tushita2.")
        return
    end

    local idx = Tushita1Index
    Tushita1Index = Tushita1Index + 1
    if Tushita1Index > #TushitaQ1Points then
        Tushita1Index = 1
    end

    UpdateStatus("Tushita1: точка "..idx)
    SimpleTeleport(TushitaQ1Points[idx], "Tushita Q1 точка "..idx)

    local npc = FindNearestBoatDealer(150)
    if not npc then
        AddLog("Tushita1: Boat Dealer не найден у точки "..idx)
        return
    end

    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hrp  = char:WaitForChild("HumanoidRootPart")
    local head = npc:FindFirstChild("HumanoidRootPart")
        or npc:FindFirstChild("Head")
        or npc:FindFirstChildWhichIsA("BasePart")

    if head then
        hrp.CFrame = ClampFlightCFrame(head.CFrame * CFrame.new(0,0,-3))
    end

    local ok1, res1 = pcall(function()
        return remote:InvokeServer("GetUnlockables","BoatDealer")
    end)
    AddLog("Tushita1: GetUnlockables/BoatDealer => "..tostring(res1))

    task.wait(0.3)

    local ok2, res2 = pcall(function()
        return remote:InvokeServer("CDKQuest","BoatQuest", npc)
    end)
    AddLog("Tushita1: BoatQuest => "..tostring(res2))
end

---------------------
-- TUSHITA QUEST 2
---------------------
local Tushita2IsFighting = false

local function IsInTushita2Zone()
    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, 99999 end
    local dist = (hrp.Position - TushitaQ2Center.Position).Magnitude
    return dist <= TushitaQ2InZoneRadius, dist
end

local function GetNearestMobInTushita2Zone()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end

    local char = LocalPlayer.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local best, nearest = TushitaQ2MaxMobDistance, nil
    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            local tHRP = v.HumanoidRootPart
            local distToPlayer = (tHRP.Position - hrp.Position).Magnitude
            local distToCenter = (tHRP.Position - TushitaQ2Center.Position).Magnitude
            if distToPlayer <= TushitaQ2MaxMobDistance and distToCenter <= TushitaQ2InZoneRadius + 200 then
                if distToPlayer < best then
                    best    = distToPlayer
                    nearest = v
                end
            end
        end
    end
    return nearest
end

local function TushitaQuest2Tick()
    if not AutoTushita2 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 4 then
        AutoTushita2 = false
        UpdateStatus("Tushita2: фрагмент получен, перехожу к Tushita3.")
        return
    end

    if Tushita2IsFighting then return end

    local inZone, dist = IsInTushita2Zone()
    if not inZone then
        UpdateStatus(string.format("Tushita2: лечу в зону (%.0f stud)", dist or 9999))
        SimpleTeleport(TushitaQ2Center * CFrame.new(0,5,0), "центр Tushita Q2")
        return
    end

    local target = GetNearestMobInTushita2Zone()
    if not target then
        UpdateStatus("Tushita2: враги не найдены, жду...")
        return
    end

    Tushita2IsFighting = true

    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum  = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end

        UpdateStatus("Tushita2: фарм "..target.Name)
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "моб Tushita Q2")

        local deadline      = tick() + 45
        local lastPosAdjust = 0
        local lastAttack    = 0

        while AutoTushita2 and AutoCDK and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp  = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum  = target:FindFirstChild("Humanoid")
            if not (char and hrp and tHRP and hum) then break end

            local distToMob = (tHRP.Position - hrp.Position).Magnitude
            if distToMob > 2000 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий моб Tushita Q2")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    hrp.CanCollide = false
                    lastPosAdjust = tick()
                end
            end

            AutoHaki()
            EquipToolByName(GetFarmWeaponName())

            if tick() - lastAttack > 0.15 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end

            RunService.Heartbeat:Wait()
        end
    end)

    if not ok then
        AddLog("Ошибка TushitaQuest2Tick: "..tostring(err))
    end

    Tushita2IsFighting = false
end

---------------------
-- TUSHITA QUEST 3 (Cake Queen + HeavenlyDimension)
---------------------
local function HeavenlyDimensionFolder()
    local map = Workspace:FindFirstChild("Map")
    if not map then return nil end
    return map:FindFirstChild("HeavenlyDimension")
end

local function FindCakeQueen()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    for _, v in ipairs(enemies:GetChildren()) do
        if v.Name == "Cake Queen"
            and v:FindFirstChild("Humanoid")
            and v:FindFirstChild("HumanoidRootPart")
            and v.Humanoid.Health > 0 then
            return v
        end
    end
    return nil
end

local function FightMobSimple(target, label, offsetCF)
    offsetCF = offsetCF or FarmOffset
    if not target then return end

    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = target:FindFirstChild("Humanoid")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and hum and tHRP) then return end

        UpdateStatus(label or ("Бой: "..target.Name))
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP, offsetCF), label or "цель")

        local deadline      = tick() + 90
        local lastPosAdjust = 0
        local lastAttack    = 0

        while AutoTushita3 and AutoCDK and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp  = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum  = target:FindFirstChild("Humanoid")
            if not (char and hrp and hum and tHRP) then break end

            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 2000 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP, offsetCF), "далёкий моб")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP, offsetCF))
                    hrp.AssemblyLinearVelocity  = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    hrp.CanCollide = false
                    lastPosAdjust = tick()
                end
            end

            AutoHaki()
            EquipToolByName(GetFarmWeaponName())
            if tick() - lastAttack > 0.15 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end

            RunService.Heartbeat:Wait()
        end
    end)

    if not ok then
        AddLog("Ошибка FightMobSimple: "..tostring(err))
    end
end

local function TushitaQuest3Tick()
    if not AutoTushita3 or not AutoCDK then return end

    local af = GetCountMaterials("Alucard Fragment")
    if af == nil then return end
    if af >= 5 then
        AutoTushita3 = false
        UpdateStatus("Tushita3: фрагмент получен, перехожу к Yama3.")
        return
    end

    local dim = HeavenlyDimensionFolder()
    if not dim then
        T3_HeavenlyInstance = nil
        T3_HeavenlyStage, T3_HeavenlyWaitSince = 0, nil
        local boss = FindCakeQueen()
        if boss then
            -- после убийства Cake Queen просто ждём 5 сек, игра сама переносит в HeavenlyDimension
            FightMobSimple(boss, "Tushita3: Cake Queen", CakeQueenOffset)
            AddLog("Tushita3: жду 5 сек авто-переноса в HeavenlyDimension.")
            task.wait(5)
        else
            UpdateStatus("Tushita3: Cake Queen не найдена, лечу на остров.")
            SimpleTeleport(CakeQueenIsland, "остров Cake Queen")
        end
        return
    end

    if T3_HeavenlyInstance ~= dim then
        T3_HeavenlyInstance = dim
        T3_HeavenlyStage, T3_HeavenlyWaitSince = 0, nil
    end
    local exit = dim:FindFirstChild("Exit")

    if T3_HeavenlyStage < 3 then
        local index = T3_HeavenlyStage + 1
        local torch = dim:FindFirstChild("Torch"..index)
        if not torch then return end
        UpdateStatus("Tushita3: Torch"..index..".")
        if not LightDimensionTorch(dim, torch, function() return AutoTushita3 end,
            function() return true end, 6, CFrame.new(0,5,0)) then return end
        local enemies = Workspace:FindFirstChild("Enemies")
        if enemies then
            for _, mob in ipairs(enemies:GetChildren()) do
                local mobRoot = mob:FindFirstChild("HumanoidRootPart")
                if mobRoot and (mobRoot.Position - torch.Position).Magnitude <= 500 then
                    FightMobSimple(mob, "Tushita3: бой у факела")
                end
            end
        end
        if AutoCDK and AutoTushita3 and not StopTween then T3_HeavenlyStage = index end
        return
    end

    if T3_HeavenlyStage == 3 then
        local enemies = Workspace:FindFirstChild("Enemies")
        if enemies then
            for _, v in ipairs(enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                    FightMobSimple(v, "Tushita3: бой в HeavenlyDimension")
                end
            end
        end
        if exit then
            UpdateStatus("Tushita3: лечу к Exit.")
            if SimpleTeleport(exit.CFrame * CFrame.new(0,5,0), "Exit") then
                T3_HeavenlyStage = 4
                T3_HeavenlyWaitSince = tick()
            end
        end
        return
    end

    if T3_HeavenlyStage >= 4 then
        T3_HeavenlyWaitSince = T3_HeavenlyWaitSince or tick()
        if tick() - T3_HeavenlyWaitSince >= 60 then
            T3_HeavenlyStage, T3_HeavenlyWaitSince = 0, nil
            AddLog("HeavenlyDimension: минута ожидания истекла. Повторяю все факелы и бои.")
            UpdateStatus("Tushita3: повторный проход факелов.")
            return
        end
        UpdateStatus("Tushita3: жду завершения HeavenlyDimension.")
    end
end

---------------------
-- ПОМОЩЬ: стадия по AF
---------------------
local function GetStageFromAF(count)
    if count <= 0 then
        return 0
    elseif count == 1 then
        return 1
    elseif count == 2 then
        return 3
    elseif count == 3 then
        return 4
    elseif count == 4 then
        return 5
    elseif count == 5 then
        return 2
    else
        return 6
    end
end

local function DisableAllQuests()
    UI.ClearHazeWatchers()
    AutoYama1,AutoYama2,AutoYama3 = false,false,false
    AutoTushita1,AutoTushita2,AutoTushita3 = false,false,false
    AutoCDKFinal = false
end

---------------------
-- ФИНАЛ CDK: АЛТАРЬ / БОСС / ПОДТВЕРЖДЕНИЕ ПОЛУЧЕНИЯ
---------------------
local CDKFinalState = {NextAltar = -math.huge, NextSwordLoad = -math.huge, RewardUntil = 0, PrepDone = false}

local function CDKFinalActive()
    return AutoCDK and AutoCDKFinal and GuiAlive and not StopTween and not UI.Closed
end

local function CDKFinalCharacter()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if char and root and hum and hum.Health > 0 then return char, root, hum end
end

local function FindCDKFinalTarget(bossOnly)
    local _, root = CDKFinalCharacter()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end
    local boss, bossDist, mob, mobDist = nil, math.huge, nil, math.huge
    for _, candidate in ipairs(enemies:GetChildren()) do
        if candidate:IsA("Model") then
            local hum = candidate:FindFirstChildOfClass("Humanoid")
            local targetRoot = candidate:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and targetRoot then
                local distance = (targetRoot.Position - root.Position).Magnitude
                if candidate.Name:find("Cursed Skeleton Boss", 1, true) then
                    if distance < bossDist then boss, bossDist = candidate, distance end
                elseif not bossOnly and candidate.Name:find("Cursed Skeleton", 1, true)
                    and (targetRoot.Position - CDKAfterPos.Position).Magnitude <= 600 then
                    if distance < mobDist then mob, mobDist = candidate, distance end
                end
            end
        end
    end
    return boss or (not bossOnly and mob or nil)
end

local function EquipCDKFinalSword()
    for _, name in ipairs({SwordYamaName, SwordTushitaName}) do
        if IsToolEquipped(name) then return true end
    end
    for _, name in ipairs({SwordYamaName, SwordTushitaName}) do
        if HasLocalTool(name) then
            EquipToolByName(name)
            return IsToolEquipped(name)
        end
    end
    if tick() >= CDKFinalState.NextSwordLoad then
        CDKFinalState.NextSwordLoad = tick() + 3
        local ok, err = pcall(function() remote:InvokeServer("LoadItem", SwordYamaName) end)
        if not ok then AddLog("Финал CDK: не удалось загрузить Yama: "..tostring(err)) end
    end
    UpdateStatus("Финал CDK: загружаю Yama для боя.")
    return false
end

local function FinishCDK()
    AutoCDK = false
    StopTween = true
    NoclipEnabled = false
    DisableAllQuests()
    UI.RestoreCollision()
    if UI.RenderRunning then UI.RenderRunning() end
    UpdateStatus("Cursed Dual Katana получен!")
    AddLog("CDK! Поздравляю")
end

local function FightCDKFinalTarget(target)
    local char, root = CDKFinalCharacter()
    local hum = target and target:FindFirstChildOfClass("Humanoid")
    local targetRoot = target and target:FindFirstChild("HumanoidRootPart")
    if not CDKFinalActive() or not (char and hum and targetRoot) or hum.Health <= 0 then return end
    if not EquipCDKFinalSword() then return end
    local isBoss = target.Name:find("Cursed Skeleton Boss", 1, true) ~= nil
    local function interrupted()
        return not CDKFinalActive() or LocalPlayer.Character ~= char or not target.Parent
            or hum.Health <= 0 or (not isBoss and FindCDKFinalTarget(true) ~= nil)
    end
    UpdateStatus("Финал CDK: "..target.Name)
    if (targetRoot.Position - root.Position).Magnitude > 50 then
        if not SimpleTeleport(AttackModule:GetCombatCFrame(target, targetRoot), "финал CDK: "..target.Name, interrupted) then return end
    end
    local deadline, lastAttack = tick() + (isBoss and 180 or 60), -math.huge
    while not interrupted() and tick() < deadline do
        local current, currentRoot = CDKFinalCharacter()
        hum = target:FindFirstChildOfClass("Humanoid")
        targetRoot = target:FindFirstChild("HumanoidRootPart")
        if current ~= char or not currentRoot or not hum or not targetRoot then break end
        if (targetRoot.Position - currentRoot.Position).Magnitude > 50 then
            if not SimpleTeleport(AttackModule:GetCombatCFrame(target, targetRoot), "финал CDK: сближение", interrupted) then break end
        else
            currentRoot.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, targetRoot))
            currentRoot.AssemblyLinearVelocity = Vector3.new(0,0,0)
            currentRoot.AssemblyAngularVelocity = Vector3.new(0,0,0)
        end
        if interrupted() then break end
        AutoHaki()
        if CDKFinalActive() and EquipCDKFinalSword() and tick() - lastAttack >= 0.15 then
            AttackModule:AttackEnemyModel(target)
            lastAttack = tick()
        end
        RunService.Heartbeat:Wait()
    end
    -- A vanished model may have despawned. Only a known death starts the reward wait.
    if isBoss and hum and hum.Health <= 0 and CDKFinalActive() then
        CDKFinalState.RewardUntil = tick() + 20
        AddLog("Cursed Skeleton Boss побеждён. Проверяю получение Cursed Dual Katana.")
    end
end

local function CDKFinalWait(seconds, char)
    local deadline = tick() + seconds
    while tick() < deadline do
        if not CDKFinalActive() or LocalPlayer.Character ~= char
            or not CDKFinalCharacter() or FindCDKFinalTarget(true) then return false end
        task.wait(0.05)
    end
    return CDKFinalActive() and LocalPlayer.Character == char and CDKFinalCharacter() ~= nil
        and FindCDKFinalTarget(true) == nil
end

local function HoldCDKAltarE(char, seconds)
    if not CDKFinalActive() or LocalPlayer.Character ~= char or not CDKFinalCharacter()
        or FindCDKFinalTarget(true) then return false end
    local pressed, err = pcall(function() VirtualInput:SendKeyEvent(true, "E", false, game) end)
    if not pressed then AddLog("Алтарь CDK: ошибка E: "..tostring(err)); return false end
    local ok, held = pcall(CDKFinalWait, seconds or 2, char)
    -- Always release E, including cancellation, death, errors and a newly spawned boss.
    pcall(function() VirtualInput:SendKeyEvent(false, "E", false, game) end)
    if not ok then error(held) end
    return held
end

local function CDKFinalTick()
    if not CDKFinalActive() then return end
    local owned = HasOwnedWeapon(SwordCDKName)
    if not CDKFinalActive() then return end
    if owned == true then FinishCDK(); return end
    local char, root = CDKFinalCharacter()
    if not char then return end
    -- A living boss always takes priority over altar interactions and other skeletons.
    local target = FindCDKFinalTarget(false)
    if target then FightCDKFinalTarget(target); return end
    if tick() < CDKFinalState.RewardUntil then
        UpdateStatus("Босс побеждён. Жду выдачи Cursed Dual Katana.")
        return
    end
    if owned == nil then
        UpdateStatus("Финал CDK: жду подтверждения данных инвентаря.")
        return
    end
    local fragments = GetCountMaterials("Alucard Fragment")
    if not CDKFinalStarted and (fragments == nil or fragments < 6) then return end
    if tick() < CDKFinalState.NextAltar then
        UpdateStatus("Финал CDK: жду появления босса у алтаря.")
        return
    end
    if not CDKFinalState.PrepDone then
        UpdateStatus("Финал CDK: подготовительный пьедестал, E на 5 секунд.")
        if (root.Position - CDKPrepPos.Position).Magnitude > 8 then
            if not SimpleTeleport(CDKPrepPos, "подготовительный пьедестал CDK", function()
                return not CDKFinalActive() or LocalPlayer.Character ~= char or FindCDKFinalTarget(true) ~= nil
            end) then return end
        end
        local current, prepRoot = CDKFinalCharacter()
        if current ~= char or not prepRoot or (prepRoot.Position - CDKPrepPos.Position).Magnitude > 12 then return end
        if not HoldCDKAltarE(char, 5) then return end
        CDKFinalState.PrepDone = true
        AddLog("Подготовительный пьедестал CDK активирован. Перехожу к следующему.")
    end
    if (root.Position - CDKAltarPos.Position).Magnitude > 8 then
        UpdateStatus("Финал CDK: лечу к алтарю.")
        if not SimpleTeleport(CDKAltarPos, "алтарь CDK", function()
            return not CDKFinalActive() or LocalPlayer.Character ~= char or FindCDKFinalTarget(true) ~= nil
        end) then return end
    end
    if not CDKFinalActive() or LocalPlayer.Character ~= char or FindCDKFinalTarget(true) then return end
    local _, arrivedRoot = CDKFinalCharacter()
    if not arrivedRoot or (arrivedRoot.Position - CDKAltarPos.Position).Magnitude > 12 then return end
    CDKFinalState.NextAltar = tick() + 12
    UpdateStatus("Финал CDK: взаимодействую с алтарём.")
    for _, side in ipairs({"Good", "Evil"}) do
        if not CDKFinalActive() or FindCDKFinalTarget(true) then return end
        local ok, err = pcall(function() remote:InvokeServer("CDKQuest", "Progress", side) end)
        if not ok then AddLog("Алтарь CDK: "..tostring(err)); return end
        if not CDKFinalWait(1, char) then return end
    end
    if not HoldCDKAltarE(char) then return end
    if not CDKFinalWait(1, char) then return end
    if SimpleTeleport(CDKAfterPos, "позиция после алтаря CDK", function()
        return not CDKFinalActive() or LocalPlayer.Character ~= char or FindCDKFinalTarget(true) ~= nil
    end) then
        AddLog("Алтарь CDK активирован. Жду Cursed Skeleton Boss и выдачи меча.")
    end
end

---------------------
-- ГЛАВНЫЙ ЦИКЛ AutoCDK (мастери -> квесты)
---------------------
spawn(function()
    while task.wait(1) and GuiAlive do
        local scannedAF = GetCountMaterials("Alucard Fragment")
        UpdateAFLabel(scannedAF)
        if not AutoCDK or not LocalPlayer.Character then
            CurrentStage = -1
        else
            if NeedMastery then
                -- просто обновляем мастери, стадий квестов не трогаем
                local yM = GetWeaponMastery(SwordYamaName)
                local tM = GetWeaponMastery(SwordTushitaName)
                UpdateMasteryLabel(yM, tM)
            else
                local af = scannedAF
                local stage = CDKFinalStarted and 6 or (af ~= nil and GetStageFromAF(af) or nil)
                if stage ~= nil and stage ~= CurrentStage then
                    CurrentStage = stage
                    AddLog("CDK: AF="..tostring(af).." -> стадия "..stage)
                    DisableAllQuests()
                    StopTween = true
                    task.wait(0.2)
                    StopTween = false

                    if stage == 0 then
                        UpdateStatus("Yama Quest 1")
                        AutoYama1 = true
                        AddLog("Перед Yama1: запускаю Trial Evil.")
                        CDKTrialModule.StartEvilTrial()

                    elseif stage == 1 then
                        UpdateStatus("Yama Quest 2")
                        AutoYama2 = true
                        AddLog("Перед Yama2: запускаю Trial Evil.")
                        CDKTrialModule.StartEvilTrial()

                    elseif stage == 2 then
                        UpdateStatus("Yama Quest 3")
                        AutoYama3 = true
                        AddLog("Перед Yama3: запускаю Trial Evil.")
                        CDKTrialModule.StartEvilTrial()

                    elseif stage == 3 then
                        UpdateStatus("Tushita Quest 1 (BoatQuest)")
                        AutoTushita1 = true
                        AddLog("Перед Tushita1: Trial Good.")
                        CDKTrialModule.StartGoodTrial()

                    elseif stage == 4 then
                        UpdateStatus("Tushita Quest 2")
                        AutoTushita2 = true
                        AddLog("Перед Tushita2: Trial Good.")
                        CDKTrialModule.StartGoodTrial()

                    elseif stage == 5 then
                        UpdateStatus("Tushita Quest 3")
                        AutoTushita3 = true
                        T3_HeavenlyStage, T3_HeavenlyWaitSince = 0, nil
                        T3_HeavenlyInstance = nil
                        AddLog("Перед Tushita3: Trial Good.")
                        CDKTrialModule.StartGoodTrial()

                    elseif stage == 6 then
                        CDKFinalStarted = true
                        AutoCDKFinal = true
                        UpdateStatus("Финал CDK: алтарь и Cursed Skeleton Boss.")
                        AddLog("6 фрагментов есть. Продолжаю до получения Cursed Dual Katana.")
                    end
                end
            end
        end
    end
end)

---------------------
-- ТИКИ КВЕСТОВ / МАСТЕРИ
---------------------
local lastTickError = {}
local function RunTick(name, callback)
    local ok, err = pcall(callback)
    if not ok and tick() - (lastTickError[name] or 0) > 3 then
        lastTickError[name] = tick()
        AddLog(name..": "..tostring(err))
    end
end

-- Отдельный цикл работает и во время долгих боёв/ожидания волн: восстанавливает
-- меч в слоте после возрождения, не отнимая из рук текущий стиль боя.
spawn(function()
    while task.wait(1) and GuiAlive do
        if AutoCDK and not NeedMastery then
            local sword = QuestSwordName()
            if sword then RunTick("Загрузка квестового меча", function() EnsureSwordAvailable(sword) end) end
        end
    end
end)

spawn(function()
    while task.wait(0.4) and GuiAlive do
        if AutoCDK and LocalPlayer.Character then
            if NeedMastery then
                RunTick("MasteryTick", MasteryTick)
            else
                local sword = QuestSwordName()
                local swordReady = not sword
                if sword then
                    RunTick("Загрузка квестового меча", function() swordReady = EnsureSwordAvailable(sword) end)
                end
                if swordReady then
                    if AutoYama1    then RunTick("YamaQuest1Tick", YamaQuest1Tick)    end
                    if AutoYama2    then RunTick("YamaQuest2Tick", YamaQuest2Tick)    end
                    if AutoYama3    then RunTick("YamaQuest3Tick", YamaQuest3Tick)    end
                    if AutoTushita1 then RunTick("TushitaQuest1Tick", TushitaQuest1Tick) end
                    if AutoTushita2 then RunTick("TushitaQuest2Tick", TushitaQuest2Tick) end
                    if AutoTushita3 then RunTick("TushitaQuest3Tick", TushitaQuest3Tick) end
                    if AutoCDKFinal then RunTick("CDKFinalTick", CDKFinalTick) end
                end
            end
        end
    end
end)

-- ---- 13_tail.lua ----

------------------------------------------------------------
-- ХВОСТ: респавн персонажа + приветствие
------------------------------------------------------------
LP.CharacterAdded:Connect(function(char)
    IsTeleporting = false
    StopTween = not AutoCDK
    AddLog("Персонаж возрождён, HRP обновлён.")
    pcall(function() char:WaitForChild("HumanoidRootPart", 10) end)
end)

print("[BLACKTRAP] BLACKTRAP x AUTO CDK loaded")
AddLog("Скрипт загружен. RightShift — свернуть/развернуть окно.")
AddLog("Вкладка Auto CDK: включи полный цикл (мастери Yama/Tushita -> квесты -> алтарь).")
AddLog("Фарм: Level Farm / Select Monster / Nearest / Bones / Ecto + Fast Attack.")

