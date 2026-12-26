--========================================================
--  AutoCDK  v3
--  * безопасный hook __namecall (pcall + снятие при OFF/закрытии)
--  * новый модуль атаки: настоящий hitId из игры, M1-клик фолбэк
--  * батч-атака по мобам в радиусе
--  * без анкоринга и без спама ре-фаера
--========================================================

print("[AutoCDK] v3: loading")

---------------------
-- НАСТРОЙКИ
---------------------
local WeaponName         = "Godhuman"
local SwordYamaName      = "Yama"
local SwordTushitaName   = "Tushita"
local SwordCDKName       = "Cursed Dual Katana"
local MasteryTarget      = 350

local TeleportSpeed      = 150
local MinFlightHeight    = 3
local MasteryFinishHealth = 0.30
local SoulReaperFlight = {Speed = 90, Direct = true, MaxSegmentDistance = math.huge}
local HellDimensionFlight = {Speed = 90, Direct = true, MaxSegmentDistance = 120, PauseBetweenSegments = 0.2}
local Yama2PatrolFlight = {Speed = 90, CruiseHeight = 120, Clearance = 40,
    MaxSegmentDistance = 180, PauseBetweenSegments = 0.1}
local FarmOffset         = CFrame.new(0, 10, -3)

-- АТАКА
local AttackInterval      = 0.15   -- интервал между атаками в бою
local M1FallbackInterval  = 0.12   -- интервал M1-клика, когда нет настоящего hitId
local BatchAttackEnabled  = true
local BatchRadius         = 60
local BatchMaxTargets     = 6
local BatchMinInterval    = 0.5

-- Точки
local CastleOnSeaCFrame  = CFrame.new(-5494.08154, 313.794739, -2874.36621)
local HauntedFallback    = CFrame.new(-9515.129, 142.233, 6200.441)
local SoulReaperSpawnCF  = CFrame.new(-9570.033203125, 315.9346923828125, 6726.89306640625)

local MaxRollsPerWindow  = 10
local RollWindowDuration = 2*60*60 + 5*60
local MinBonesToRoll     = 500

local Yama2PatrolPoints = {
    CFrame.new(-2293.2937, 38.3638916, -10241.7725),
    CFrame.new(5249.16113, 17.3900623, 400.869446),
    CFrame.new(-187.3301544189453, 86.23987579345703, 6013.513671875),
    CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125),
    CFrame.new(-12361.7060546875, 603.3547973632812, -6550.5341796875),
    CFrame.new(-13451.46484375, 543.712890625, -6961.0029296875),
    CFrame.new(-13274.478515625, 332.3781433105469, -7769.58056640625),
    CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125),
    CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375),
    CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625),
    CFrame.new(-1887.8099365234375, 77.6185073852539, -12998.3505859375),
    CFrame.new(-21.55328369140625, 80.57499694824219, -12352.3876953125),
    CFrame.new(582.590576171875, 77.18809509277344, -12463.162109375),
    CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375),
    CFrame.new(-16587.896484375, 154.21299743652344, 1533.40966796875),
    CFrame.new(-16885.203125, 114.12911224365234, 1627.949951171875),
    CFrame.new(-5472.1201171875, 313.3, -2931.77),
    CFrame.new(-4890.1103515625, 320.0, -2980.21),
    CFrame.new(-5180.330078125, 316.7, -3400.88),
    CFrame.new(-9515.129, 142.233, 6200.441),
    CFrame.new(-9450.55, 144.0, 6025.11),
    CFrame.new(-9605.98, 144.5, 6350.27),
    CFrame.new(-9705.44, 146.2, 6150.88),
    CFrame.new(-709.31, 381.6, -11011.39),
    CFrame.new(-580.55, 380.9, -10840.22),
    CFrame.new(-840.77, 382.2, -11180.55),
    CFrame.new(-12240.55, 332.0, -9850.77),
    CFrame.new(-11980.33, 332.0, -9450.88),
    CFrame.new(-11800.77, 332.0, -10120.55),
    CFrame.new(-17100.55, 210.3, 1380.88),
    CFrame.new(-16910.33, 198.0, 1050.22),
    CFrame.new(-10943.77, 333.4, -9128.55),
    CFrame.new(-11320.22, 379.3, -10010.33),
    CFrame.new(-11600.11, 450.2, -10340.44),
    CFrame.new(-11220.88, 390.8, -9600.77),
}
local Yama2PatrolPointIds = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 31, 32, 33, 34, 36, 37, 38, 39, 40}

local Yama2ExtraSpawns = {
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1980.43701171875, 34.665008544921875, -12983.8408203125)},
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1828.801025390625, 34.665008544921875, -12699.4384765625)},
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1774.0780029296875, 34.665008544921875, -12850.4521484375)},
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1847.177978515625, 34.665008544921875, -13132.50390625)},
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1759.2860107421875, 34.665008544921875, -12994.83984375)},
    {Name = "Baking Staff [Lv. 2250]", CFrame = CFrame.new(-1720.8509521484375, 34.665008544921875, -13087.125)},
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1531.4110107421875, 35.21900939941406, -12132.439453125)},
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1418.510986328125, 35.21900939941406, -12255.71875)},
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1693.97998046875, 35.21900939941406, -12436.84375)},
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1471.1280517578125, 35.21900939941406, -12436.84375)},
    {Name = "Cake Guard [Lv. 2225]", CFrame = CFrame.new(-1736.5439453125, 35.21900939941406, -12249.060546875)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1332.675048828125, 24.343002319335938, -14327.3603515625)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1428.1529541015625, 36.40699768066406, -14637.896484375)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1378.656982421875, 38.02400207519531, -14802.8837890625)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1440.3260498046875, 32.49299621582031, -14435.9345703125)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1226.7869873046875, 36.300994873046875, -14777.587890625)},
    {Name = "Candy Pirate [Lv. 2400]", CFrame = CFrame.new(-1255.7989501953125, 33.46699523925781, -14507.0966796875)},
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(220.3780059814453, 26.582000732421875, -12913.9658203125)},
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(47.923004150390625, 25.582000732421875, -13029.240234375)},
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(-72.12899780273438, 25.582000732421875, -12940.32421875)},
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(166.82000732421875, 25.582000732421875, -13035.345703125)},
    {Name = "Candy Rebel [Lv. 2375]", CFrame = CFrame.new(52.99800109863281, 26.582000732421875, -12851.67578125)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(833.197998046875, 25.582000732421875, -12671.404296875)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(701.31201171875, 25.582000732421875, -12708.21484375)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(717.5150146484375, 25.582000732421875, -12557.6708984375)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(806.958984375, 25.582000732421875, -12773.078125)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(598.8330078125, 25.582000732421875, -12395.12109375)},
    {Name = "Chocolate Bar Battler [Lv. 2325]", CFrame = CFrame.new(582.8289794921875, 25.582000732421875, -12550.7041015625)},
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(-128.6699981689453, 26.225006103515625, -12249.8134765625)},
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(-125.00700378417969, 26.225006103515625, -12345.80859375)},
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(167.97900390625, 26.225006103515625, -12238.8740234375)},
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(6.332000732421875, 26.225006103515625, -12305.208984375)},
    {Name = "Cocoa Warrior [Lv. 2300]", CFrame = CFrame.new(34.84400939941406, 26.225006103515625, -12169.6630859375)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2423.39892578125, 37.0050048828125, -12265.7666015625)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2464.47705078125, 37.0050048828125, -12049.9326171875)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2499.1689453125, 37.0050048828125, -12165.0185546875)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2212.889892578125, 37.0050048828125, -11969.2568359375)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2246.3740234375, 37.0050048828125, -12126.94140625)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2321.7119140625, 37.0050048828125, -12216.7841796875)},
    {Name = "Cookie Crafter [Lv. 2200]", CFrame = CFrame.new(-2342.873046875, 37.0050048828125, -12009.23828125)},
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10824.5439453125, -2087.294677734375, 9357.2314453125)},
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10733.1787109375, -2087.297119140625, 9411.109375)},
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10646.8447265625, -2087.3017578125, 9304.1689453125)},
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10703.7099609375, -2087.296630859375, 9255.3818359375)},
    {Name = "Coral Pirate [Lv. 2625]", CFrame = CFrame.new(10839.4765625, -2087.299072265625, 9486.078125)},
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6582.80517578125, 521.322998046875, 505.2640075683594)},
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6948.4580078125, 482.8789978027344, 185.0229949951172)},
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6668.76220703125, 481.37701416015625, 329.12200927734375)},
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6762.4970703125, 481.37701416015625, 110.77000427246094)},
    {Name = "Dragon Crew Archer [Lv. 1600]", CFrame = CFrame.new(6818.5888671875, 482.8789978027344, 512.7269897460938)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6615.23193359375, 52.34400939941406, -978.9359741210938)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6709.76416015625, 52.34400939941406, -1139.030029296875)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6998.794921875, 53.73100280761719, -519.4089965820312)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6473.1640625, 52.34400939941406, -1231.7779541015625)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(6919.080078125, 57.73100280761719, -940.8389892578125)},
    {Name = "Dragon Crew Warrior [Lv. 1575]", CFrame = CFrame.new(7217.787109375, 56.57000732421875, -680.75)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10117.947265625, 332.6029968261719, -8174.68603515625)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10523.755859375, 332.6029968261719, -8597.5888671875)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10223.1142578125, 332.6029968261719, -8482.5458984375)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10853.8564453125, 332.6029968261719, -8425.240234375)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10603.64453125, 332.6029968261719, -8309.1259765625)},
    {Name = "Fishman Raider [Lv. 1775]", CFrame = CFrame.new(-10391.73828125, 332.6029968261719, -8212.2763671875)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13345.5419921875, 332.22601318359375, -7630.7578125)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13279.54296875, 332.22601318359375, -7897.7578125)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13600.54296875, 332.22601318359375, -7741.7578125)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13513.54296875, 332.22601318359375, -8008.7578125)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13105.54296875, 332.22601318359375, -7705.7568359375)},
    {Name = "Forest Pirate [Lv. 1825]", CFrame = CFrame.new(-13651.54296875, 332.22601318359375, -7894.7578125)},
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5307.18994140625, 10.304000854492188, 427.5159912109375)},
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5192.47021484375, 10.304000854492188, 438.9729919433594)},
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5253.05712890625, 10.304000854492188, 393.9670104980469)},
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5306.24609375, 10.304000854492188, 490.10400390625)},
    {Name = "Ghost [Lv. 1500]", CFrame = CFrame.new(5206.94580078125, 10.304000854492188, 496.4630126953125)},
    {Name = "Grand Devotee [Lv. 2725]", CFrame = CFrame.new(9608.927734375, -1994.3975830078125, 9956.375)},
    {Name = "Grand Devotee [Lv. 2725]", CFrame = CFrame.new(9719.8828125, -1989.8616943359375, 10134.220703125)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2251.575927734375, 51.00999450683594, -13033.3974609375)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2263.35400390625, 51.00999450683594, -12711.3916015625)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2389.22900390625, 51.00999450683594, -13018.3349609375)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2369.090087890625, 51.00999450683594, -12807.921875)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2100.705078125, 51.00999450683594, -12720.9658203125)},
    {Name = "Head Baker [Lv. 2275]", CFrame = CFrame.new(-2151.3779296875, 51.00999450683594, -13033.3974609375)},
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9854.435546875, -1995.0880126953125, 9963.9375)},
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9886.435546875, -1995.0880126953125, 9629.9375)},
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9778.435546875, -1995.0880126953125, 9876.9375)},
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9778.435546875, -1995.0880126953125, 9720.9375)},
    {Name = "High Disciple [Lv. 2700]", CFrame = CFrame.new(9835.435546875, -1995.0880126953125, 9533.9375)},
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4456.4228515625, 1008.4530029296875, 418.8370056152344)},
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4581.51904296875, 1003.1519775390625, 704.93701171875)},
    {Name = "Hydra Enforcer [Lv. 1625]", CFrame = CFrame.new(4462.65283203125, 1005.1019897460938, 551.0059814453125)},
    {Name = "Hydra Leader [Lv. 1675] [Boss]", CFrame = CFrame.new(5888.77392578125, 1020.1489868164062, -117.81500244140625)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-966.2890014648438, 64.55900573730469, -10973.5576171875)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-931.7449951171875, 64.55900573730469, -11146.73046875)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-797.031005859375, 64.55900573730469, -10790.724609375)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-1109.2869873046875, 64.55900573730469, -10931.265625)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-502.4100036621094, 64.55900573730469, -10873.794921875)},
    {Name = "Ice Cream Chef [Lv. 2125]", CFrame = CFrame.new(-715.4340209960938, 64.55900573730469, -10920.435546875)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-366.81298828125, 64.65299987792969, -11094.4228515625)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-657.5499877929688, 129.74099731445312, -11215.7919921875)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-675.0969848632812, 67.66700744628906, -11371.724609375)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-528.7490234375, 65.47900390625, -11348.9228515625)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-883.6300048828125, 70.14100646972656, -11485.525390625)},
    {Name = "Ice Cream Commander [Lv. 2150]", CFrame = CFrame.new(-770.4149780273438, 125.61100769042969, -11159.8408203125)},
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16991.73046875, 12.766998291015625, -186.18299865722656)},
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16883.048828125, 23.347000122070312, -250.87399291992188)},
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16736.21875, 22.171005249023438, -131.7209930419922)},
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16661.57421875, 57.37200927734375, -252.96299743652344)},
    {Name = "Island Boy [Lv. 2475]", CFrame = CFrame.new(-16905.3046875, 13.093994140625, -73.50700378417969)},
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16735.67578125, 23.34600830078125, 1110.5849609375)},
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16940.798828125, 14.1929931640625, 1070.865966796875)},
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16901.23046875, 12.451004028320312, 969.968994140625)},
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16787.3203125, 25.205001831054688, 992.1320190429688)},
    {Name = "Isle Champion [Lv. 2525]", CFrame = CFrame.new(-16618.74609375, 58.37800598144531, 1099.509033203125)},
    {Name = "Isle Outlaw [Lv. 2450]", CFrame = CFrame.new(-16433.71875, 57.22100830078125, -195.47300720214844)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11612.466796875, 335.8219909667969, -10489.4091796875)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11708.431640625, 331.875, -10700.0517578125)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11918.103515625, 332.51800537109375, -10744.08984375)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12306.3486328125, 331.0719909667969, -10352.8779296875)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-11902.2734375, 331.2919921875, -10432.0673828125)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12321.3115234375, 331.43701171875, -10669.2548828125)},
    {Name = "Jungle Pirate [Lv. 1900]", CFrame = CFrame.new(-12142.458984375, 331.6029968261719, -10419.9111328125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10170.90234375, 141.1750030517578, 6159.626953125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10293.1015625, 152.9530029296875, 5960.93017578125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10184.1015625, 152.9530029296875, 5741.93017578125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-9956.1015625, 140.9530029296875, 5966.93017578125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10061.90234375, 140.1750030517578, 6038.626953125)},
    {Name = "Living Zombie [Lv. 2000]", CFrame = CFrame.new(-10205.1015625, 151.9530029296875, 5861.93017578125)},
    {Name = "Longma [Lv. 2000] [Boss]", CFrame = CFrame.new(-10156.22265625, 337.77801513671875, -9445.865234375)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(3222.4169921875, 75.61000061035156, -7820.55712890625)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2685.39990234375, 75.61000061035156, -8066.0498046875)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2995.3798828125, 75.61000061035156, -8054.45703125)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2497.77490234375, 81.84700012207031, -7356.93896484375)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2367.907958984375, 75.61000061035156, -7794.9560546875)},
    {Name = "Marine Commodore [Lv. 1700]", CFrame = CFrame.new(2577.25390625, 75.61000061035156, -7739.8720703125)},
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3753.5029296875, 123.91200256347656, -7403.22021484375)},
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3465.18408203125, 123.91200256347656, -7181.7841796875)},
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3761.81005859375, 123.91200256347656, -6823.52197265625)},
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3920.06103515625, 146.2259979248047, -7175.2060546875)},
    {Name = "Marine Rear Admiral [Lv. 1725]", CFrame = CFrame.new(3973.738037109375, 123.91200256347656, -6931.93701171875)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13417.6435546875, 391.3940124511719, -9962.2958984375)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13337.8818359375, 472.06201171875, -9698.6611328125)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13198.6435546875, 391.3940124511719, -9602.2958984375)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13556.078125, 391.3940124511719, -9735.9443359375)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13270.8818359375, 472.06201171875, -9860.6611328125)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13075.6435546875, 391.3940124511719, -9890.2958984375)},
    {Name = "Musketeer Pirate [Lv. 1925]", CFrame = CFrame.new(-13514.8681640625, 403.40399169921875, -9866.51953125)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13320.0302734375, 519.10302734375, -6785.01806640625)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13456.0498046875, 469.4330139160156, -7039.9638671875)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13221.0302734375, 519.10302734375, -6902.01806640625)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13732.0478515625, 469.4330139160156, -6826.96484375)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13221.03125, 519.10302734375, -6689.01611328125)},
    {Name = "Mythological Pirate [Lv. 1850]", CFrame = CFrame.new(-13876.0478515625, 469.4330139160156, -7009.96484375)},
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11129.7890625, -2007.7989501953125, 10051.47265625)},
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(10861.970703125, -2006.6168212890625, 10245.21484375)},
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11003.326171875, -2007.0257568359375, 10225.0625)},
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(11111.55078125, -2007.3404541015625, 10201.5078125)},
    {Name = "Ocean Prophet [Lv. 2675]", CFrame = CFrame.new(10924.234375, -1998.9224853515625, 10121.0537109375)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1874.362060546875, 37.22200012207031, -10596.576171875)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2395.1240234375, 87.37600708007812, -10456.306640625)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2247.47607421875, 87.322998046875, -10440.8681640625)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1993.406005859375, 37.22200012207031, -10682.9052734375)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-1996.0699462890625, 37.22200012207031, -10496.9267578125)},
    {Name = "Peanut President [Lv. 2100]", CFrame = CFrame.new(-2311.987060546875, 87.322998046875, -10609.3427734375)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2377.282958984375, 37.951995849609375, -10308.21875)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2250.19091796875, 8.854995727539062, -9948.8388671875)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2294.248046875, 37.23699951171875, -10176.12109375)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2065.347900390625, 34.951995849609375, -10066.810546875)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-2078.091064453125, 12.854995727539062, -9997.103515625)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-1924.0009765625, 37.272003173828125, -10199.6630859375)},
    {Name = "Peanut Scout [Lv. 2075]", CFrame = CFrame.new(-1865.427001953125, 8.854995727539062, -10086.232421875)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-62.602996826171875, 55.48699951171875, 5803.47119140625)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-593.177001953125, 55.48699951171875, 5511.45703125)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-751.5700073242188, 55.48199462890625, 5637.533203125)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-543.8140258789062, 56.69200134277344, 5653.96923828125)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-232.9199981689453, 57.042999267578125, 5757.8330078125)},
    {Name = "Pirate Millionaire [Lv. 1500]", CFrame = CFrame.new(-118.80900573730469, 55.48699951171875, 5649.169921875)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(40.05999755859375, 85.27200317382812, 6114.2978515625)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-188.14300537109375, 84.70899963378906, 6337.041015625)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-185.6929931640625, 84.70899963378906, 6103.626953125)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-54.811004638671875, 83.77000427246094, 5947.8408203125)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-739.5330200195312, 84.63400268554688, 5833.05712890625)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-903.1690063476562, 84.63400268554688, 5891.01123046875)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-666.77099609375, 84.94400024414062, 6008.337890625)},
    {Name = "Pistol Billionaire [Lv. 1525]", CFrame = CFrame.new(-852.8909912109375, 69.99700927734375, 6175.2958984375)},
    {Name = "Posessed Mummy [Lv. 2050]", CFrame = CFrame.new(-9759.3515625, 26.9530029296875, 6051.97412109375)},
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4452.81689453125, 1220.821044921875, 698.9119873046875)},
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4674.9267578125, 1134.8270263671875, 996.3090209960938)},
    {Name = "Venomous Assailant [Lv. 1650]", CFrame = CFrame.new(4443.046875, 1237.0240478515625, 335.8599853515625)},
}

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

local TushitaQ1Points = {
    CFrame.new(-9546.990234375, 21.139892578125, 4686.1142578125),
    CFrame.new(-9533.2392578125, 7.254445552825928, -8372.69921875),
    CFrame.new(-6032.48486, 16.7328072, -2044.63171),
}

local TushitaQ2Center         = CFrame.new(-5539.3115, 313.8005, -2972.3723)
local TushitaQ2InZoneRadius   = 500
local TushitaQ2MaxMobDistance = 2000

local CakeQueenIsland = CFrame.new(-709.3132934570312, 381.6005859375, -11011.396484375)
local CakeQueenOffset = CFrame.new(0, 20, -3)

local CDKPrepPos  = CFrame.new(-12389.3994, 603.632812, -6596.36475)
local CDKAltarPos = CFrame.new(-12361.7060546875, 603.3547973632812, -6550.5341796875)
local CDKAfterPos = CFrame.new(-12253.5419921875, 598.8999633789062, -6546.8388671875)

if not game:IsLoaded() then game.Loaded:Wait() end

---------------------
-- СЕРВИСЫ
---------------------
local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace         = game:GetService("Workspace")
local RunService        = game:GetService("RunService")
local VirtualUser       = game:GetService("VirtualUser")
local VirtualInput      = game:GetService("VirtualInputManager")

local LocalPlayer = Players.LocalPlayer
local remote      = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

if not LocalPlayer.Team or LocalPlayer.Team.Name ~= "Pirates" then
    local ok, err = pcall(function() remote:InvokeServer("SetTeam", "Pirates") end)
    if not ok then warn("[AutoCDK] Не удалось выбрать Pirates: "..tostring(err)) end
end

---------------------
-- СОСТОЯНИЯ
---------------------
local AutoCDK        = true
local CurrentStage   = -1
local NeedMastery    = true
local DoorOpened     = false

local IsTeleporting  = false
local StopTween      = false
local NoclipEnabled  = true
local RespawnGraceUntil = 0

local AutoYama1      = false
local AutoYama2      = false
local AutoYama3      = false
local AutoTushita1   = false
local AutoTushita2   = false
local AutoTushita3   = false
local AutoCDKFinal   = false
local CDKFinalStarted = false

local LastMasteryCheck = 0

local Yama2PatrolIndex   = 1
local Yama2PatrolHold    = 0
local Yama2LastPatrolHop = 0
local Yama2IsFighting    = false
local HazeStats = {Total = 0, Rows = {}, Order = {}, Watching = {}}

local BonesCount      = 0
local RollsUsed       = 0
local HasHallow       = false
local RollWindowStart = os.time()
local IsFightingBones = false
local lastRollAttempt = 0

local T3_HeavenlyStage = 0
local T3_HeavenlyWaitSince = nil
local T3_HeavenlyInstance = nil
local AttackModule

local function ClampFlightCFrame(target)
    local lift = MinFlightHeight - target.Position.Y
    if lift > 0 then return target + Vector3.new(0, lift, 0) end
    return target
end

---------------------
-- ME TERMINAL / GUI
---------------------
local UI = {Connections = {}, FollowLogs = true, Closed = false, CollisionState = {}}
local GuiAlive = true
local StatusLogs = {}
local MaxLogs = 1000
local ScreenGui, MainFrame, BtnCDK
local StatusLabel, AFLabel, LogsText, MasteryLabel

function UI.ClearHazeWatchers()
    for target, watch in pairs(HazeStats.Watching) do
        for _, connection in ipairs(watch.Connections) do connection:Disconnect() end
        HazeStats.Watching[target] = nil
    end
end

function UI.RefreshHazeStats()
    if UI.Closed or not UI.HazeTotal then return end
    UI.HazeTotal.Text = "Убито HAZE: "..HazeStats.Total
    local lines = {}
    for _, key in ipairs(HazeStats.Order) do
        local row = HazeStats.Rows[key]
        table.insert(lines, row.Count.." × "..row.Name.."\n   "..row.Location)
    end
    UI.HazeRows.Text = #lines > 0 and table.concat(lines, "\n\n")
        or "Пока нет подтверждённых убийств.\nКарта: "..#Yama2ExtraSpawns.." спавнов; 4 перенесены в основной патруль."
end

local function TrackConnection(connection)
    table.insert(UI.Connections, connection)
    return connection
end

function UI.RestoreCollision()
    for part, canCollide in pairs(UI.CollisionState) do
        if part.Parent then pcall(function() part.CanCollide = canCollide end) end
    end
    UI.CollisionState = {}
end

local function RefreshLogs()
    if not LogsText or UI.Closed or UI.LogFlushPending then return end
    UI.LogFlushPending = true
    task.defer(function()
        UI.LogFlushPending = false
        if UI.Closed or not LogsText.Parent then return end
        local scroll = UI.LogScroll
        local previousY = scroll.CanvasPosition.Y
        local previousHeight = LogsText.AbsoluteSize.Y
        LogsText.Text = table.concat(StatusLogs, "\n")
        if UI.LogCount then UI.LogCount.Text = tostring(#StatusLogs).." / "..MaxLogs end
        task.defer(function()
            if UI.Closed or not scroll.Parent then return end
            UI.AdjustingLogScroll = true
            local maxY = math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)
            local y = UI.FollowLogs and 0 or math.clamp(previousY + math.max(0, LogsText.AbsoluteSize.Y - previousHeight), 0, maxY)
            scroll.CanvasPosition = Vector2.new(0, y)
            UI.AdjustingLogScroll = false
        end)
    end)
end

local LogBaseTick = tick()
local LogBaseTime = os.time()
local function AddLog(msg)
    if not GuiAlive then return end
    local elapsed = tick() - LogBaseTick
    local stamp = os.date("%H:%M:%S", LogBaseTime + math.floor(elapsed))
        .. string.format(".%03d", math.floor((elapsed % 1) * 1000))
    local line = "["..stamp.."] "..tostring(msg)
    table.insert(StatusLogs, 1, line)
    if #StatusLogs > MaxLogs then table.remove(StatusLogs) end
    RefreshLogs()
    print(line)
end

local LogThrottle = {}
local function AddLogThrottled(key, interval, msg)
    local now = tick()
    if now - (LogThrottle[key] or 0) < (interval or 1) then return end
    LogThrottle[key] = now
    AddLog(msg)
end

function UI.WatchHaze(target, hum, position)
    if HazeStats.Watching[target] then return HazeStats.Watching[target] end
    local location, nearest = nil, math.huge
    for i, spawn in ipairs(Yama2ExtraSpawns) do
        local distance = (spawn.CFrame.Position - position).Magnitude
        if distance < nearest then
            nearest = distance
            local p = spawn.CFrame.Position
            location = string.format("D%d / %s · XYZ %.0f / %.0f / %.0f", i, spawn.Name, p.X, p.Y, p.Z)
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
        for _, connection in ipairs(watch.Connections) do connection:Disconnect() end
        HazeStats.Watching[target] = nil
    end))
    watch.ConfirmDeath = confirmDeath
    HazeStats.Watching[target] = watch
    return watch
end

local function UpdateStatus(text)
    if UI.Closed then return end
    if StatusLabel then StatusLabel.Text = tostring(text) end
    if UI.LastStatus ~= text then
        UI.LastStatus = text
        AddLog("Статус: "..tostring(text))
    end
end

local function UpdateAFLabel(count)
    if UI.Closed then return end
    if AFLabel then AFLabel.Text = (count ~= nil and tostring(count) or "?").." / 6" end
    if UI.FragmentFill then UI.FragmentFill.Size = UDim2.fromScale(math.clamp((count or 0) / 6, 0, 1), 1) end
end

local function UpdateMasteryLabel(yamaM, tushM)
    AddLogThrottled("mastery", 20, "Мастери: Yama="..tostring(yamaM)..", Tushita="..tostring(tushM))
    if UI.Closed then return end
    if MasteryLabel then MasteryLabel.Text = "Цель: "..MasteryTarget.." mastery" end
    for _, item in ipairs({{UI.YamaValue, UI.YamaFill, yamaM}, {UI.TushitaValue, UI.TushitaFill, tushM}}) do
        if item[1] then item[1].Text = item[3] ~= nil and tostring(item[3]) or "?" end
        if item[2] then item[2].Size = UDim2.fromScale(math.clamp((item[3] or 0) / MasteryTarget, 0, 1), 1) end
    end
end

local function CreateMainGui()
    local UIS = game:GetService("UserInputService")
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    local sessionEnv = type(getgenv) == "function" and getgenv() or _G
    local previous = sessionEnv.__AutoCDKSession
    if type(previous) == "table" and type(previous.Close) == "function" then pcall(previous.Close) end
    local previousGui = pg:FindFirstChild("AutoCDKGui")
    if previousGui then previousGui:Destroy() end

    local theme = {
        Background = Color3.fromRGB(20,18,28), Sidebar = Color3.fromRGB(33,30,43),
        Surface = Color3.fromRGB(43,39,56), Field = Color3.fromRGB(16,14,24),
        Accent = Color3.fromRGB(191,153,255), Text = Color3.fromRGB(240,235,255),
        Muted = Color3.fromRGB(166,155,191), Border = Color3.fromRGB(91,75,116),
    }
    local function make(class, properties, parent)
        local obj = Instance.new(class)
        for key, value in pairs(properties) do obj[key] = value end
        obj.Parent = parent
        return obj
    end
    local function corner(obj, radius) make("UICorner", {CornerRadius = UDim.new(0, radius)}, obj) end
    local function stroke(obj, color, transparency)
        return make("UIStroke", {Color = color or theme.Border, Thickness = 1, Transparency = transparency or 0}, obj)
    end
    local function label(parent, text, size, position, textSize, color, font)
        return make("TextLabel", {BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = size, Position = position, Text = text, TextSize = textSize or 13,
            TextColor3 = color or theme.Text, Font = font or Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.None}, parent)
    end
    local function button(parent, name, text, size, position)
        local obj = make("TextButton", {Name = name, Size = size, Position = position,
            BackgroundColor3 = theme.Surface, BorderSizePixel = 0, Text = text,
            TextColor3 = theme.Text, Font = Enum.Font.GothamMedium, TextSize = 12,
            AutoButtonColor = false}, parent)
        corner(obj, 8)
        TrackConnection(obj.MouseEnter:Connect(function()
            if not UI.Closed then TweenService:Create(obj, TweenInfo.new(0.12), {BackgroundColor3 = theme.Border}):Play() end
        end))
        TrackConnection(obj.MouseLeave:Connect(function()
            if not UI.Closed then
                if obj == BtnCDK and UI.RenderRunning then UI.RenderRunning()
                else TweenService:Create(obj, TweenInfo.new(0.12), {BackgroundColor3 = theme.Surface}):Play() end
            end
        end))
        return obj
    end

    ScreenGui = make("ScreenGui", {Name = "AutoCDKGui", ResetOnSpawn = false,
        IgnoreGuiInset = true, DisplayOrder = 90, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, pg)
    UI.ScreenGui = ScreenGui
    MainFrame = make("Frame", {Name = "Window", BackgroundColor3 = theme.Background,
        BorderSizePixel = 0, Size = UDim2.fromOffset(610, 550), Position = UDim2.fromOffset(36, 100),
        Active = true, ClipsDescendants = true}, ScreenGui)
    corner(MainFrame, 16)
    stroke(MainFrame, theme.Accent, 0.35)
    local header = make("Frame", {Name = "Header", Size = UDim2.new(1,0,0,76),
        BackgroundColor3 = theme.Sidebar, BorderSizePixel = 0, Active = true}, MainFrame)
    local monogram = label(header, "CDK", UDim2.fromOffset(44,44), UDim2.fromOffset(18,16), 14, theme.Accent, Enum.Font.GothamBold)
    monogram.TextXAlignment = Enum.TextXAlignment.Center
    monogram.BackgroundColor3 = theme.Field
    monogram.BackgroundTransparency = 0
    corner(monogram, 12)
    stroke(monogram, theme.Border, 0.2)
    local title = label(header, "AUTO CDK", UDim2.new(1,-198,0,25), UDim2.fromOffset(76,14), 19, theme.Text, Enum.Font.GothamBold)
    title.TextTruncate = Enum.TextTruncate.AtEnd
    local subtitle = label(header, "ME TERMINAL  /  QUEST AUTOMATION", UDim2.new(1,-192,0,20), UDim2.fromOffset(76,40), 10, theme.Muted)
    subtitle.TextTruncate = Enum.TextTruncate.AtEnd
    make("Frame", {Size = UDim2.new(1,-36,0,1), Position = UDim2.new(0,18,1,-1),
        BackgroundColor3 = theme.Border, BackgroundTransparency = 0.45, BorderSizePixel = 0}, header)
    local minimize = button(header, "Minimize", "−", UDim2.fromOffset(30,30), UDim2.new(1,-88,0,20))
    minimize.TextSize = 23
    local close = button(header, "Close", "×", UDim2.fromOffset(30,30), UDim2.new(1,-48,0,20))
    close.TextSize = 23

    local body = make("ScrollingFrame", {Name = "BodyScroll", Size = UDim2.new(1,-28,1,-116),
        Position = UDim2.fromOffset(16,88), BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.fromOffset(0,0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4,
        ScrollBarImageColor3 = theme.Accent, ClipsDescendants = true,
        VerticalScrollBarInset = Enum.ScrollBarInset.Always}, MainFrame)
    local content = make("Frame", {Name = "Content", Size = UDim2.new(1,-10,0,0),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, body)
    make("UIListLayout", {Padding = UDim.new(0,12), SortOrder = Enum.SortOrder.LayoutOrder}, content)

    local overview = make("Frame", {Name = "Progress", Size = UDim2.new(1,0,0,164),
        BackgroundColor3 = theme.Sidebar, BorderSizePixel = 0, LayoutOrder = 1}, content)
    corner(overview, 12)
    stroke(overview, theme.Border, 0.5)
    label(overview, "ALUCARD FRAGMENTS", UDim2.new(1,-160,0,20), UDim2.fromOffset(16,10), 10, theme.Muted, Enum.Font.GothamMedium)
    AFLabel = label(overview, "? / 6", UDim2.fromOffset(112,25), UDim2.new(1,-128,0,8), 20, theme.Accent, Enum.Font.GothamBold)
    AFLabel.Name = "FragmentValue"
    AFLabel.TextXAlignment = Enum.TextXAlignment.Right
    local fragmentTrack = make("Frame", {Size = UDim2.new(1,-32,0,3), Position = UDim2.fromOffset(16,39),
        BackgroundColor3 = theme.Surface, BorderSizePixel = 0, ClipsDescendants = true}, overview)
    corner(fragmentTrack, 2)
    UI.FragmentFill = make("Frame", {Name = "Fill", Size = UDim2.fromScale(0,1), BackgroundColor3 = theme.Accent, BorderSizePixel = 0}, fragmentTrack)
    StatusLabel = label(overview, "Запуск Auto CDK…", UDim2.new(1,-32,0,32), UDim2.fromOffset(16,48), 12, theme.Text)
    StatusLabel.Name = "Status"
    StatusLabel.TextWrapped = true
    MasteryLabel = label(overview, "Цель: "..MasteryTarget.." mastery", UDim2.new(1,-32,0,18), UDim2.fromOffset(16,84), 10, theme.Muted)
    local function masteryRow(name, x)
        local cell = make("Frame", {Size = UDim2.new(0.5,-24,0,46), Position = UDim2.new(x,16,0,108), BackgroundTransparency = 1}, overview)
        label(cell, name, UDim2.new(1,-55,0,20), UDim2.fromOffset(0,0), 12, theme.Text, Enum.Font.GothamMedium)
        local value = label(cell, "?", UDim2.fromOffset(55,20), UDim2.new(1,-55,0,0), 13, theme.Accent, Enum.Font.Code)
        value.TextXAlignment = Enum.TextXAlignment.Right
        value.Name = name.."Value"
        local track = make("Frame", {Size = UDim2.new(1,0,0,4), Position = UDim2.fromOffset(0,29), BackgroundColor3 = theme.Surface, BorderSizePixel = 0, ClipsDescendants = true}, cell)
        corner(track, 2)
        local fill = make("Frame", {Size = UDim2.fromScale(0,1), BackgroundColor3 = theme.Accent, BorderSizePixel = 0}, track)
        corner(fill, 2)
        return value, fill
    end
    UI.YamaValue, UI.YamaFill = masteryRow("YAMA", 0)
    UI.TushitaValue, UI.TushitaFill = masteryRow("TUSHITA", 0.5)

    BtnCDK = button(content, "ToggleAutoCDK", "ЗАПУСТИТЬ AUTO CDK", UDim2.new(1,0,0,44), UDim2.fromOffset(0,0))
    BtnCDK.LayoutOrder = 2
    BtnCDK.Font = Enum.Font.GothamBold
    BtnCDK.TextSize = 13
    UI.RenderRunning = function()
        if UI.Closed then return end
        BtnCDK.Text = AutoCDK and "ПРИОСТАНОВИТЬ AUTO CDK" or "ЗАПУСТИТЬ AUTO CDK"
        BtnCDK.BackgroundColor3 = AutoCDK and theme.Surface or theme.Accent
        BtnCDK.TextColor3 = AutoCDK and theme.Accent or theme.Field
        if UI.RunningIndicator then UI.RunningIndicator.Text = AutoCDK and "●  РАБОТАЕТ" or "○  ОЖИДАНИЕ" end
    end
    UI.RenderRunning()

    local hazeCard = make("Frame", {Name = "HazeCard", Size = UDim2.new(1,0,0,230),
        LayoutOrder = 4, BackgroundColor3 = theme.Sidebar, BorderSizePixel = 0, ClipsDescendants = true}, content)
    corner(hazeCard, 12)
    stroke(hazeCard, theme.Border, 0.5)
    UI.HazeTotal = label(hazeCard, "Убито HAZE: 0", UDim2.new(1,-106,0,24), UDim2.fromOffset(14,10), 14, theme.Accent, Enum.Font.GothamBold)
    local resetHaze = button(hazeCard, "ResetHazeStats", "Сбросить", UDim2.fromOffset(82,26), UDim2.new(1,-96,0,10))
    local hint = label(hazeCard, "Яма 2 · моб / место / убийства за этот запуск", UDim2.new(1,-28,0,30), UDim2.fromOffset(14,38), 10, theme.Muted)
    hint.TextWrapped = true
    UI.HazeScroll = make("ScrollingFrame", {Name = "HazeScroll", Size = UDim2.new(1,-24,1,-80),
        Position = UDim2.fromOffset(12,72), BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.fromOffset(0,0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4,
        ScrollBarImageColor3 = theme.Accent, ClipsDescendants = true}, hazeCard)
    UI.HazeRows = label(UI.HazeScroll, "", UDim2.new(1,-12,0,0), UDim2.fromOffset(0,0), 12, theme.Text, Enum.Font.Code)
    UI.HazeRows.AutomaticSize = Enum.AutomaticSize.Y
    UI.HazeRows.TextWrapped = true
    UI.HazeRows.TextYAlignment = Enum.TextYAlignment.Top
    UI.HazeRows.RichText = false
    TrackConnection(resetHaze.Activated:Connect(function()
        UI.ClearHazeWatchers()
        HazeStats.Total, HazeStats.Rows, HazeStats.Order = 0, {}, {}
        UI.RefreshHazeStats()
    end))
    UI.RefreshHazeStats()

    local logsCard = make("Frame", {Name = "LogsCard", Size = UDim2.new(1,0,0,200),
        LayoutOrder = 3, BackgroundColor3 = theme.Field, BorderSizePixel = 0, ClipsDescendants = true}, content)
    corner(logsCard, 12)
    stroke(logsCard, theme.Border, 0.5)
    label(logsCard, "ЖУРНАЛ", UDim2.fromOffset(80,22), UDim2.fromOffset(14,9), 10, theme.Muted, Enum.Font.GothamMedium)
    UI.LogCount = label(logsCard, "0 / "..MaxLogs, UDim2.fromOffset(70,20), UDim2.fromOffset(14,31), 10, theme.Muted, Enum.Font.Code)
    local follow = button(logsCard, "FollowLogs", "Авто: вкл", UDim2.fromOffset(80,26), UDim2.new(1,-270,0,13))
    local copy   = button(logsCard, "CopyLogs", "COPY", UDim2.fromOffset(80,26), UDim2.new(1,-182,0,13))
    local clear  = button(logsCard, "ClearLogs", "Очистить", UDim2.fromOffset(80,26), UDim2.new(1,-96,0,13))
    UI.UpdateFollow = function() follow.Text = UI.FollowLogs and "Авто: вкл" or "Авто: выкл" end
    UI.LogScroll = make("ScrollingFrame", {Name = "LogScroll", Size = UDim2.new(1,-20,1,-66),
        Position = UDim2.fromOffset(12,57), BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.fromOffset(0,0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4,
        ScrollBarImageColor3 = theme.Accent, ClipsDescendants = true,
        VerticalScrollBarInset = Enum.ScrollBarInset.Always}, logsCard)
    LogsText = label(UI.LogScroll, "", UDim2.new(1,-12,0,0), UDim2.fromOffset(0,0), 12, theme.Muted, Enum.Font.Code)
    LogsText.Name = "LogText"
    LogsText.AutomaticSize = Enum.AutomaticSize.Y
    LogsText.TextWrapped = true
    LogsText.TextYAlignment = Enum.TextYAlignment.Top
    LogsText.RichText = false
    LogsText.LineHeight = 1.2
    TrackConnection(follow.Activated:Connect(function()
        UI.FollowLogs = not UI.FollowLogs
        UI.UpdateFollow()
        if UI.FollowLogs then UI.LogScroll.CanvasPosition = Vector2.new(0,0) end
    end))
    TrackConnection(copy.Activated:Connect(function()
        local lines = {}
        for i = #StatusLogs, 1, -1 do lines[#lines + 1] = StatusLogs[i] end
        local header2 = "AutoCDK log | "..os.date("%Y-%m-%d %H:%M:%S")
            .." | AF="..tostring(AFLabel and AFLabel.Text or "?")
            .." | stage="..tostring(CurrentStage)
            .." | Yama="..tostring(UI.YamaValue and UI.YamaValue.Text or "?")
            .." | Tushita="..tostring(UI.TushitaValue and UI.TushitaValue.Text or "?")
            .." | hitId="..tostring(UI.CurrentHitId)
            .." | combo="..tostring(UI.CurrentCombo)
            .." | строк="..#lines
        local text = header2.."\n"..table.concat(lines, "\n")
        local okCopy, copyErr = pcall(function()
            if type(setclipboard) == "function" then setclipboard(text)
            elseif type(toclipboard) == "function" then toclipboard(text)
            elseif Clipboard and type(Clipboard.set) == "function" then Clipboard.set(text)
            elseif type(writefile) == "function" then writefile("AutoCDK_log.txt", text)
            else error("нет API буфера обмена") end
        end)
        if okCopy then AddLog("Логи скопированы в буфер ("..#lines.." строк).")
        else AddLog("COPY не удался: "..tostring(copyErr)) end
    end))
    TrackConnection(UI.LogScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        if not UI.AdjustingLogScroll and UI.LogScroll.CanvasPosition.Y > 8 and UI.FollowLogs then
            UI.FollowLogs = false
            UI.UpdateFollow()
        end
    end))

    UI.RunningIndicator = label(MainFrame, "○  ОЖИДАНИЕ", UDim2.fromOffset(135,20), UDim2.new(0,18,1,-24), 10, theme.Accent, Enum.Font.GothamMedium)
    label(MainFrame, "Новые события сверху", UDim2.fromOffset(170,20), UDim2.new(1,-198,1,-24), 10, theme.Muted)
    local resize = make("TextButton", {Name = "ResizeHandle", Size = UDim2.fromOffset(24,24),
        Position = UDim2.new(1,-25,1,-25), Text = "◢", TextSize = 18, TextColor3 = theme.Accent,
        BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 5}, MainFrame)

    local launcher = make("ImageButton", {Name = "Launcher", Size = UDim2.fromOffset(64,64),
        Position = UDim2.fromOffset(24,180), BackgroundColor3 = theme.Sidebar,
        BorderSizePixel = 0, AutoButtonColor = false, Visible = false, ScaleType = Enum.ScaleType.Crop}, ScreenGui)
    corner(launcher, 16)
    stroke(launcher, theme.Accent, 0)
    local badge = label(launcher, "CDK", UDim2.fromOffset(32,16), UDim2.new(1,-35,1,-20), 9, theme.Accent, Enum.Font.GothamBold)
    badge.BackgroundColor3 = theme.Field
    badge.BackgroundTransparency = 0.15
    badge.TextXAlignment = Enum.TextXAlignment.Center
    corner(badge, 5)
    badge.ZIndex = 3
    UI.Launcher = launcher

    local function viewport()
        return Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
    end
    local function fitWindow(width, height, x, y)
        local view = viewport()
        local maxWidth, maxHeight = math.max(1, view.X - 16), math.max(1, view.Y - 16)
        width = math.clamp(width, math.min(360,maxWidth), maxWidth)
        height = math.clamp(height, math.min(300,maxHeight), maxHeight)
        MainFrame.Size = UDim2.fromOffset(width,height)
        MainFrame.Position = UDim2.fromOffset(math.clamp(x,8,math.max(8,view.X-width-8)), math.clamp(y,8,math.max(8,view.Y-height-8)))
        logsCard.Size = UDim2.new(1,0,0,math.max(180,height-362))
    end
    UI.FitWindow = fitWindow
    UI.SetMinimized = function(value)
        if UI.Closed then return end
        MainFrame.Visible = not value
        launcher.Visible = value
        UI.Minimized = value
        if not value then
            fitWindow(MainFrame.Size.X.Offset,MainFrame.Size.Y.Offset,MainFrame.Position.X.Offset,MainFrame.Position.Y.Offset)
        end
    end
    local function stopAutomation()
        UI.ClearHazeWatchers()
        AutoCDK = false
        NoclipEnabled = false
        StopTween = true
        AutoYama1, AutoYama2, AutoYama3 = false, false, false
        AutoTushita1, AutoTushita2, AutoTushita3 = false, false, false
        AutoCDKFinal = false
        CurrentStage = -1
        UI.RestoreCollision()
        if AttackModule and AttackModule.removeCapture then pcall(AttackModule.removeCapture) end
        if AttackModule then AttackModule.lastHitId = nil end
    end
    UI.Close = function(destroyGui)
        if UI.Closed then return end
        stopAutomation()
        UI.Closed = true
        GuiAlive = false
        for _, connection in ipairs(UI.Connections) do connection:Disconnect() end
        UI.Connections = {}
        if sessionEnv.__AutoCDKSession == UI then sessionEnv.__AutoCDKSession = nil end
        if destroyGui ~= false and ScreenGui and ScreenGui.Parent then ScreenGui:Destroy() end
    end
    sessionEnv.__AutoCDKSession = UI
    TrackConnection(close.Activated:Connect(UI.Close))
    TrackConnection(minimize.Activated:Connect(function() UI.SetMinimized(true) end))
    TrackConnection(launcher.Activated:Connect(function()
        if not UI.LauncherMoved then UI.SetMinimized(false) end
    end))
    TrackConnection(BtnCDK.Activated:Connect(function()
        AutoCDK = not AutoCDK
        if AutoCDK then
            NoclipEnabled = true
            StopTween = false
            if AttackModule and AttackModule.installCapture then pcall(AttackModule.installCapture) end
            UpdateStatus("Auto CDK включен. Сначала мастери, потом квесты.")
        else
            stopAutomation()
            UpdateStatus("Остановлен")
        end
        UI.RenderRunning()
    end))

    local gesture
    local function begin(input, target, mode)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        gesture = {Input = input, Target = target, Mode = mode, Start = Vector2.new(input.Position.X,input.Position.Y),
            Position = target.Position, Size = target.Size}
        if target == launcher then UI.LauncherMoved = false end
    end
    TrackConnection(header.InputBegan:Connect(function(input)
        if input.Position.X < header.AbsolutePosition.X + header.AbsoluteSize.X - 104 then begin(input,MainFrame,"drag") end
    end))
    TrackConnection(resize.InputBegan:Connect(function(input) begin(input,MainFrame,"resize") end))
    TrackConnection(launcher.InputBegan:Connect(function(input) begin(input,launcher,"drag") end))
    TrackConnection(UIS.InputChanged:Connect(function(input)
        if not gesture then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= gesture.Input then return end
        local delta = Vector2.new(input.Position.X,input.Position.Y) - gesture.Start
        local start, size = gesture.Position, gesture.Size
        if gesture.Target == launcher then
            if delta.Magnitude > 5 then UI.LauncherMoved = true end
            local view = viewport()
            launcher.Position = UDim2.fromOffset(math.clamp(start.X.Offset+delta.X,8,math.max(8,view.X-72)), math.clamp(start.Y.Offset+delta.Y,8,math.max(8,view.Y-72)))
        elseif gesture.Mode == "resize" then
            local view = viewport()
            fitWindow(math.min(size.X.Offset+delta.X,view.X-start.X.Offset-8), math.min(size.Y.Offset+delta.Y,view.Y-start.Y.Offset-8), start.X.Offset,start.Y.Offset)
        else
            fitWindow(size.X.Offset,size.Y.Offset,start.X.Offset+delta.X,start.Y.Offset+delta.Y)
        end
    end))
    TrackConnection(UIS.InputEnded:Connect(function(input)
        if gesture and input == gesture.Input then gesture = nil end
    end))
    local function fitViewport()
        if UI.Closed then return end
        fitWindow(MainFrame.Size.X.Offset,MainFrame.Size.Y.Offset,MainFrame.Position.X.Offset,MainFrame.Position.Y.Offset)
        local view = viewport()
        launcher.Position = UDim2.fromOffset(math.clamp(launcher.Position.X.Offset,8,math.max(8,view.X-72)),math.clamp(launcher.Position.Y.Offset,8,math.max(8,view.Y-72)))
    end
    if Workspace.CurrentCamera then TrackConnection(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitViewport)) end
    TrackConnection(ScreenGui.Destroying:Connect(function() UI.Close(false) end))
    fitViewport()
    UI.SetMinimized(true)
    RefreshLogs()
    AddLog("ME Terminal готов. Перетаскивай заголовок, меняй размер за правый нижний угол.")
end

print("[AutoCDK] v3: creating interface")
CreateMainGui()
print("[AutoCDK] v3: interface ready")

---------------------
-- ANTI-AFK
---------------------
spawn(function()
    while task.wait(60) and GuiAlive do
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

---------------------
-- NOCLIP
---------------------
spawn(function()
    while task.wait(0.1) and GuiAlive do
        if NoclipEnabled then
            local char = LocalPlayer.Character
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

---------------------
-- МОДУЛЬ АТАКИ (v3)
---------------------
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

AttackModule = { LastAttack = 0, LastError = 0, _combo = 0 }

local M1CloseOffset = CFrame.new(0, 2, -5)

function AttackModule:GetCombatCFrame(enemyModel, targetRoot, offset)
    if tick() < RespawnGraceUntil then
        local ch = LocalPlayer.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if hrp then return hrp.CFrame end
    end
    local useOffset = offset or FarmOffset
    if not self.realHitId then useOffset = M1CloseOffset end
    return ClampFlightCFrame(targetRoot.CFrame * useOffset)
end

do
local M, LP, RS = AttackModule, LocalPlayer, ReplicatedStorage
local VUser, VInput = VirtualUser, VirtualInput

M._core = {
    info = function(...) AddLog("Атака: " .. table.concat({...}, " ")) end,
    warn = function(...) AddLog("Атака: " .. table.concat({...}, " ")) end,
    debug = function(...) AddLogThrottled("attack", 1, "Атака: " .. table.concat({...}, " ")) end,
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
    return (tip and (tostring(tip):find("Fishing") or tostring(tip):find("Rod"))) or tostring(t.Name):find("Rod") ~= nil
end

local function ensureNotRod()
    local ch = LP.Character
    local eq = ch and ch:FindFirstChildOfClass("Tool")
    if eq and isFishingRod(eq) then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum:UnequipTools() end) end
    end
end

-- Безопасный хук: всё внутри pcall + можно снять
function M.installCapture()
    if M._hooked then return end
    if not (hookmetamethod and getnamecallmethod and checkcaller and newcclosure) then
        if M._core then M._core.warn("нет hook API — hitId не перехватываем, бьём M1") end
        return
    end
    local _, RegisterHit = net()
    M._capturing = true
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local args = table.pack(...)
        pcall(function()
            if not GuiAlive or not M._capturing then return end
            if checkcaller() then return end
            if getnamecallmethod() ~= "FireServer" then return end
            if typeof(self) ~= "Instance" or not self:IsA("RemoteEvent") then return end
            if not (self == RegisterHit or tostring(self.Name):find("RegisterHit", 1, true)) then return end
            local captured
            for i = 1, args.n do
                if type(args[i]) == "string" and args[i] ~= "" then captured = args[i]; break end
            end
            if captured and captured ~= M.lastHitId then
                M.lastHitId = captured
                M.realHitId = captured
                M.hitIdSource = "capture"
                UI.CurrentHitId = captured
                if M._core then M._core.info("hitId перехвачен из игры:", tostring(captured)) end
            end
        end)
        return old(self, ...)
    end))
    M._oldNamecall = old
    M._hooked = true
    if M._core then M._core.info("хук __namecall установлен (безопасный)") end
end

function M.removeCapture()
    if not M._hooked then return end
    M._capturing = false
    if hookmetamethod and M._oldNamecall then
        pcall(hookmetamethod, game, "__namecall", M._oldNamecall)
    end
    M._hooked = false
    M._oldNamecall = nil
    if M._core then M._core.info("хук __namecall снят") end
end

local function isRaidChip(t) return tostring(t.Name):find("Microchip") ~= nil end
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
        task.wait(0.1)
        pcall(function() hum:EquipTool(tool) end)
    end
end

function M.aimAt(targetRoot)
    local cam = Workspace.CurrentCamera
    if not (cam and targetRoot) then return end
    local from = cam.CFrame.Position
    local to = targetRoot.Position
    if (to - from).Magnitude > 0.5 then
        pcall(function() cam.CFrame = CFrame.lookAt(from, to) end)
    end
end

function M.m1Click()
    local gui = UI.ScreenGui
    local wasEnabled = gui and gui.Enabled
    if gui then gui.Enabled = false end
    local cam = Workspace.CurrentCamera
    local view = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local cx, cy = view.X / 2, view.Y / 2
    pcall(function()
        VUser:CaptureController()
        VUser:ClickButton1(Vector2.new(cx, cy))
    end)
    pcall(function()
        VInput:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
    end)
    task.wait(0.02)
    pcall(function()
        VInput:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
    end)
    local ch = LP.Character
    local tool = ch and ch:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    if gui then gui.Enabled = wasEnabled end
end

function M.attackOnce(enemy)
    ensureNotRod()
    local RegisterAttack, RegisterHit = net()
    if not (RegisterAttack and RegisterHit and enemy) then return end
    local part = enemy:FindFirstChild("HumanoidRootPart") or enemy.PrimaryPart
        or enemy:FindFirstChildWhichIsA("BasePart")
    if not part then return end

    -- логируем изменение HP цели (видно, идёт ли урон)
    local ehum = enemy:FindFirstChildOfClass("Humanoid")
    if ehum then
        if enemy ~= M._watchTarget then
            M._watchTarget, M._watchHealth, M._lastDamageAt = enemy, ehum.Health, tick()
        elseif ehum.Health ~= M._watchHealth then
            if ehum.Health < M._watchHealth then
                M._lastDamageAt = tick()
                AddLogThrottled("dmg", 1.5, string.format(
                    "Урон: -%d HP (осталось %d) цель=%s",
                    math.floor(M._watchHealth - ehum.Health), math.floor(ehum.Health), tostring(enemy.Name)))
            end
            M._watchHealth = ehum.Health
        elseif M.realHitId and tick() - (M._lastDamageAt or 0) > 6 then
            AddLog("Атака: 6с без урона — сбрасываю перехваченный hitId, возвращаюсь к M1/fallback")
            M.realHitId = nil
            M.lastHitId = nil
            M._lastDamageAt = tick()
        end
    end

    M._combo = (M._combo % 4) + 1
    local id = M.lastHitId
    UI.CurrentHitId = id
    UI.CurrentCombo = M._combo

    if id then
        RegisterAttack:FireServer(0.4, M._combo)
        RegisterHit:FireServer(part, {}, nil, id)
        if BatchAttackEnabled and tick() - (M._lastBatchAt or 0) >= BatchMinInterval then
            M._lastBatchAt = tick()
            local enemies = Workspace:FindFirstChild("Enemies")
            local ch = LP.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if enemies and hrp then
                local count = 0
                for _, ex in ipairs(enemies:GetChildren()) do
                    if count >= BatchMaxTargets then break end
                    if ex ~= enemy then
                        local eh = ex:FindFirstChildOfClass("Humanoid")
                        local er = ex:FindFirstChild("HumanoidRootPart")
                        if eh and er and eh.Health > 0
                            and (er.Position - hrp.Position).Magnitude <= BatchRadius then
                            pcall(function() RegisterHit:FireServer(er, {}, nil, id) end)
                            count = count + 1
                        end
                    end
                end
                if count > 0 then
                    AddLogThrottled("batch", 1.5, "Батч: разослал hitId на "..count.." моб(ов)")
                end
            end
        end
    else
        -- старый рабочий путь: сгенерировать fallback-id и отправить
        local fallback = string.format("%s%04x%04x", tostring(LP.UserId):sub(2, 4),
            math.random(0, 0xFFFF), math.random(0, 0xFFFF))
        pcall(function() RegisterHit:FireServer(fallback) end)
        M.lastHitId = fallback
        M.hitIdSource = "fallback"
        UI.CurrentHitId = fallback
        RegisterAttack:FireServer(0.4, M._combo)
        RegisterHit:FireServer(part, {}, nil, fallback)
    end

    -- M1-фолбэк: пока нет НАСТОЯЩЕГО (пойманного) hitId — кликаем в упор
    if not M.realHitId and tick() - (M._lastM1At or 0) >= M1FallbackInterval then
        M._lastM1At = tick()
        M.aimAt(part)
        M.m1Click()
    end
end

end

function AttackModule:AttackEnemyModel(enemyModel, weaponName)
    if not GuiAlive or not AutoCDK or StopTween or not enemyModel or not enemyModel.Parent then return false end
    if tick() < RespawnGraceUntil then return false end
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
    if (root.Position - hrp.Position).Magnitude > 80 then return false end
    if tostring(tool.Name):find("Rod") or tostring(tool.Name):find("Microchip")
        or tostring(tool.ToolTip):find("Fishing") or tostring(tool.ToolTip):find("Rod") then return false end

    local ok, result = pcall(function()
        if tick() - self.LastAttack < AttackInterval then return false end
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

---------------------
-- ЭКИП / ХАКИ
---------------------
local function AutoHaki()
    local char = LocalPlayer.Character
    if not char then return end
    if not char:FindFirstChild("HasBuso") then
        local ok, res = pcall(function() return remote:InvokeServer("Buso") end)
        AddLogThrottled("buso", 4, "Buso: ok="..tostring(ok)..", ответ="..tostring(res))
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

    local p = LocalPlayer
    if not p then return end
    local char = p.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local nameLower = string.lower(name)
    local toolFound
    local function findToolIn(container)
        if not container then return nil end
        for _, obj in ipairs(container:GetChildren()) do
            if obj:IsA("Tool") and string.lower(obj.Name) == nameLower then return obj end
        end
        for _, obj in ipairs(container:GetDescendants()) do
            if obj:IsA("Tool") and string.lower(obj.Name) == nameLower then return obj end
        end
        return nil
    end

    local backpack = p:FindFirstChild("Backpack")
    if backpack then toolFound = findToolIn(backpack) end
    if not toolFound and char then toolFound = findToolIn(char) end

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

---------------------
-- ПОЛЁТ
---------------------
local function SimpleTeleport(targetCFrame, label, shouldInterrupt, profile)
    if not AutoCDK or StopTween or IsTeleporting then return false end
    if tick() < RespawnGraceUntil then return false end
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
            if interrupted() then return false end
            local distance = (hrp.Position - goal.Position).Magnitude
            local travelTime = math.max(distance / speed, 0.1)
            if not profile then
                AddLog(string.format("Полёт к %s (%.0f stud, t=%.1f)",
                    label or "цели", distance, travelTime))
            end
            tween = TweenService:Create(hrp, TweenInfo.new(travelTime, Enum.EasingStyle.Linear), {CFrame = goal})
            tween:Play()
            while tween.PlaybackState == Enum.PlaybackState.Playing do
                if interrupted() then return false end
                keepAboveWater()
                task.wait(0.05)
            end
            if tween.PlaybackState ~= Enum.PlaybackState.Completed then return false end
            keepAboveWater()
            if pause > 0 and index < #route then
                local untilTime = tick() + pause
                while tick() < untilTime do
                    if interrupted() then return false end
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
    return result
end

TrackConnection(LocalPlayer.CharacterAdded:Connect(function(char)
    IsTeleporting = false
    StopTween     = not AutoCDK
    RespawnGraceUntil = tick() + 3
    AttackModule.lastHitId = nil
    AttackModule.realHitId = nil
    AttackModule._loggedHitId = nil
    AttackModule._watchTarget, AttackModule._watchHealth = nil, nil
    AddLog("Персонаж возрождён, HRP обновлён; пауза 3с.")
    char:WaitForChild("HumanoidRootPart", 10)
end))

---------------------
-- ИНВЕНТАРЬ / МАТЕРИАЛЫ / МАСТЕРИ
---------------------
local function GetInventory()
    local ok, inv = pcall(function() return remote:InvokeServer("getInventory") end)
    if ok and type(inv) == "string" then
        local decoded, data = pcall(function()
            return game:GetService("HttpService"):JSONDecode(inv)
        end)
        if decoded then inv = data end
    end
    if ok and type(inv) == "table" then return inv, true end
    return {}, false, ok and ("тип ответа: "..type(inv)) or tostring(inv)
end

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

local function GetCountMaterials(materialName)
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
    if not MaterialQuantities or tick() - MaterialSuccessTime > 5 then return nil end
    return MaterialQuantities[id] or 0
end

local function HasLocalTool(name)
    for _, container in pairs({LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")}) do
        if container then
            local tool = container:FindFirstChild(name)
            if tool and tool:IsA("Tool") then return true end
        end
    end
    return false
end

local SwordLoadState = {Busy = false, LastAttempt = -math.huge}
local function EnsureSwordAvailable(name)
    if HasLocalTool(name) then return true end
    if SwordLoadState.Busy or tick() - SwordLoadState.LastAttempt < 3 then return false end
    SwordLoadState.Busy = true
    SwordLoadState.LastAttempt = tick()
    local ok, err = pcall(function() remote:InvokeServer("LoadItem", name) end)
    SwordLoadState.Busy = false
    if not ok then AddLog("Не удалось загрузить меч "..name..": "..tostring(err)) end
    return HasLocalTool(name)
end

local function QuestSwordName()
    if AutoYama1 or AutoYama2 or AutoYama3 then return SwordYamaName end
    if AutoTushita1 or AutoTushita2 or AutoTushita3 then return SwordTushitaName end
end

local function HasOwnedWeapon(name)
    if HasLocalTool(name) then return true end
    if GetCountMaterials("Alucard Fragment") == nil then return nil end
    local id = InventoryItemIds[NormalizeMaterialName(name)]
    if not id or not MaterialQuantities or tick() - MaterialSuccessTime > 5 then return nil end
    return (MaterialQuantities[id] or 0) > 0
end

local MasteryCache = {}
local LastMasteryLoad = -math.huge

local function ReadToolMastery(tool)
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

local function GetWeaponMastery(name)
    local best = MasteryCache[name]
    local function remember(value)
        local number = tonumber(value)
        if number and number >= 0 then best = math.max(best or 0, number) end
    end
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

local function LoadSwordForMastery(name)
    if tick() - LastMasteryLoad < 3 then return end
    LastMasteryLoad = tick()
    UpdateStatus("Читаю мастери: "..name)
    local ok, err = pcall(function() remote:InvokeServer("LoadItem", name) end)
    if not ok then AddLog("Не удалось загрузить "..name..": "..tostring(err)) end
end

---------------------
-- CDKTrialModule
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

local CDKTrialModule = {}

function CDKTrialModule.StartGoodTrial()
    AddLog("[Trial Good] Progress...")
    local okP, resP = pcall(function() return remote:InvokeServer("CDKQuest", "Progress", "Good") end)
    AddLog("[Trial Good] Progress => "..tostring(resP))
    task.wait(0.2)
    AddLog("[Trial Good] StartTrial...")
    local okS, resS = pcall(function() return remote:InvokeServer("CDKQuest", "StartTrial", "Good") end)
    AddLog("[Trial Good] StartTrial => "..tostring(resS))
    if resS ~= true then
        AddLog("⚠️ Trial Good НЕ подтверждён (StartTrial => "..tostring(resS)..")")
    end
    task.wait(0.1)
    ClickDialogueOption1("[Trial Good]")
end

function CDKTrialModule.StartEvilTrial()
    AddLog("[Trial Evil] Progress...")
    local okP, resP = pcall(function() return remote:InvokeServer("CDKQuest", "Progress", "Evil") end)
    AddLog("[Trial Evil] Progress => "..tostring(resP))
    task.wait(0.2)
    AddLog("[Trial Evil] StartTrial...")
    local okS, resS = pcall(function() return remote:InvokeServer("CDKQuest", "StartTrial", "Evil") end)
    AddLog("[Trial Evil] StartTrial => "..tostring(resS))
    task.wait(0.1)
    ClickDialogueOption1("[Trial Evil]")
end

---------------------
-- HAUNTED / SKELETON HELPERS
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
        if hrp then return hrp.CFrame end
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
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local center = GetHauntedCenterCFrame()
    local best, nearest = maxDistance, nil
    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            if IsSkeletonMob(v) then
                local distFromCenter = (v.HumanoidRootPart.Position - center.Position).Magnitude
                if distFromCenter < 800 then
                    local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                    if d < best then best = d; nearest = v end
                end
            end
        end
    end
    return nearest
end

local function EnsureOnHauntedIsland()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (char and hrp) then return false end
    local center = GetHauntedCenterCFrame()
    local dist = (hrp.Position - center.Position).Magnitude
    if dist > 600 then
        UpdateStatus("Лечу к Haunted Castle.")
        SimpleTeleport(center * CFrame.new(0,4,3), "Haunted Castle")
        task.wait(1)
        return false
    end
    return true
end

---------------------
-- МАСТЕРИ-ФАРМ
---------------------
local function FightMobForWeapon(target, weaponName, label)
    if not target then return end
    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end
        if not EnsureSwordAvailable(weaponName) then return end
        local fightCharacter = char
        local finishing = false
        UpdateStatus(label or ("Фарм мастери: "..weaponName.." по "..target.Name))
        if not SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), label or "мастери моб") then return end
        local deadline = tick() + 60
        local lastPosAdjust = 0
        local lastAttack = 0
        while AutoCDK and NeedMastery and not StopTween and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum = target:FindFirstChild("Humanoid")
            if not (char and hrp and tHRP and hum) then break end
            local playerHum = char:FindFirstChildOfClass("Humanoid")
            if char ~= fightCharacter or not playerHum or playerHum.Health <= 0 then break end
            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 60 then
                if not SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий моб мастери") then break end
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    lastPosAdjust = tick()
                end
            end
            AutoHaki()
            if hum.MaxHealth > 0 and hum.Health <= hum.MaxHealth * MasteryFinishHealth then finishing = true end
            local attackWeapon = finishing and weaponName or GetFarmWeaponName()
            local swordReady = EnsureSwordAvailable(weaponName)
            if swordReady then EquipToolByName(attackWeapon) end
            if swordReady and IsToolEquipped(attackWeapon) and tick() - lastAttack > 0.1 then
                AttackModule:AttackEnemyModel(target, attackWeapon)
                lastAttack = tick()
            end
            RunService.Heartbeat:Wait()
        end
    end)
    if not ok then AddLog("Ошибка FightMobForWeapon: "..tostring(err)) end
end

local function MasteryTick()
    if not AutoCDK or not NeedMastery then return end
    local yamaM = GetWeaponMastery(SwordYamaName)
    local tushM = GetWeaponMastery(SwordTushitaName)
    UpdateMasteryLabel(yamaM, tushM)
    if yamaM == nil then LoadSwordForMastery(SwordYamaName); return end
    if tushM == nil then LoadSwordForMastery(SwordTushitaName); return end
    if yamaM >= MasteryTarget and tushM >= MasteryTarget then
        if not DoorOpened then
            UpdateStatus("Мастери достигнуты, открываю дверь CDK.")
            local ok, res = pcall(function() return remote:InvokeServer("CDKQuest","OpenDoor") end)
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
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (char and hrp and hum) then return end
    if hum.Health <= 0 then return end
    local dist = (hrp.Position - CastleOnSeaCFrame.Position).Magnitude
    if dist > 150 then
        UpdateStatus("Yama1: лечу к Elite Hunter, жду смерти.")
        SimpleTeleport(CastleOnSeaCFrame, "Elite Hunter (Castle on the Sea)")
    else
        UpdateStatus("Yama1: стою у Elite Hunter, жду смерти.")
    end
end

---------------------
-- YAMA QUEST 2
---------------------
local function GetNearestHazeEnemy(maxDistance)
    maxDistance = maxDistance or 9999
    local enemies = Workspace:FindFirstChild("Enemies")
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not hrp then return nil end
    local best, nearest = maxDistance, nil
    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            if v:FindFirstChild("HazeESP", true) then
                local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                if d < best then best = d; nearest = v end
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
    if Yama2PatrolIndex > #Yama2PatrolPoints then Yama2PatrolIndex = 1 end
    Yama2LastPatrolHop = tick()
    local pointId = Yama2PatrolPointIds[idx]
    local targetCF = Yama2PatrolPoints[idx] * FarmOffset
    local profile = type(pointId) == "number" and pointId <= 5 and Yama2PatrolFlight or nil
    AddLog("Yama2: патруль к точке "..tostring(pointId))
    SimpleTeleport(targetCF, "Yama2 патруль "..tostring(pointId), function()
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
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end
        local watch = UI.WatchHaze(target, hum, tHRP.Position)
        local fightCharacter = char
        UpdateStatus("Yama2: фарм "..target.Name)
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "Yama2 моб", function()
            return not AutoYama2 or not target.Parent or hum.Health <= 0
                or not target:FindFirstChild("HazeESP", true)
        end)
        local deadline = tick() + 40
        local lastPosAdjust = 0
        local lastAttack = 0
        while AutoYama2 and AutoCDK and not StopTween and target.Parent
            and target:FindFirstChild("HazeESP", true)
            and hum and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum = target:FindFirstChild("Humanoid")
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
                    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    lastPosAdjust = tick()
                end
            end
            AutoHaki()
            EquipToolByName(GetFarmWeaponName())
            if tick() - lastAttack > 0.1 then
                if dist <= 60 then watch.Armed = true end
                AttackModule:AttackEnemyModel(target, GetFarmWeaponName())
                watch.ConfirmDeath()
                lastAttack = tick()
            end
            RunService.Heartbeat:Wait()
        end
        watch.ConfirmDeath()
    end)
    if not ok then AddLog("Ошибка YamaQuest2Tick: "..tostring(err)) end
    Yama2IsFighting = false
end

---------------------
-- YAMA QUEST 3
---------------------
local function HasItemInInventory(itemName)
    local p = LocalPlayer
    if not p then return false end
    local backpack = p:FindFirstChild("Backpack")
    if backpack and backpack:FindFirstChild(itemName) then return true end
    local char = p.Character
    if char and char:FindFirstChild(itemName) then return true end
    local invData = GetInventory()
    for _, item in ipairs(invData) do
        local name = item.Name or item.name or tostring(item)
        if name == itemName then return true end
    end
    return false
end

local function UpdateHallowStatus() HasHallow = HasItemInInventory("Hallow Essence") end

local function RefreshBonesCount()
    local c = GetCountMaterials("Bones")
    BonesCount = c or 0
end

local function RefreshRollWindow()
    local now = os.time()
    if now - RollWindowStart > RollWindowDuration then
        RollWindowStart = now
        RollsUsed = 0
        AddLog("Yama3: окно роллов обновлено.")
    end
end

local function DoDeathKingRolls()
    UpdateHallowStatus()
    if HasHallow then
        AddLog("Yama3: Hallow Essence уже есть.")
        return
    end
    RefreshBonesCount()
    if BonesCount < MinBonesToRoll then
        AddLog("Yama3: костей меньше "..MinBonesToRoll..", ролл откладывается.")
        return
    end
    RefreshRollWindow()
    if RollsUsed >= MaxRollsPerWindow then
        AddLog("Yama3: лимит роллов достигнут.")
        return
    end
    if tick() - lastRollAttempt < 5 then return end
    lastRollAttempt = tick()
    UpdateStatus("Yama3: роллы у Death King.")
    local center = GetHauntedCenterCFrame()
    SimpleTeleport(center * CFrame.new(0,4,3), "Death King")
    task.wait(1.2)
    local rollsToDo = MaxRollsPerWindow - RollsUsed
    for i = 1, rollsToDo do
        RefreshBonesCount()
        if BonesCount < 50 then AddLog("Yama3: костей <50, стоп роллов."); break end
        RefreshRollWindow()
        if RollsUsed >= MaxRollsPerWindow then break end
        local ok, res = pcall(function() return remote:InvokeServer("Bones", "Buy", 1, 1) end)
        RollsUsed = RollsUsed + 1
        AddLog("Yama3: ролл #"..RollsUsed.." => "..tostring(res))
        UpdateHallowStatus()
        if HasHallow then AddLog("Yama3: Hallow Essence получена."); break end
        task.wait(1.5)
    end
end

local function FarmBonesOnceYama3()
    if IsFightingBones then return end
    IsFightingBones = true
    local ok, err = pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hrp then return end
        local target = GetNearestSkeleton(9999)
        if not target then UpdateStatus("Yama3: скелеты не найдены."); return end
        UpdateStatus("Yama3: фарм костей по "..target.Name)
        AddLog("Yama3: нашёл скелета "..target.Name)
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        if tHRP then SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "Yama3 скелет") end
        local fightDeadline = tick() + 40
        local lastPosAdjust = 0
        local lastAttack = 0
        local engaged = false
        while AutoYama3 and AutoCDK and target.Parent and target:FindFirstChild("Humanoid")
            and target.Humanoid.Health > 0 and tick() < fightDeadline do
            engaged = true
            char = LocalPlayer.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            if not (char and hrp and tHRP) then break end
            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 60 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий скелет")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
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
            if tick() - lastAttack > 0.1 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end
            RunService.Heartbeat:Wait()
        end
        if engaged then
            local hum = target:FindFirstChild("Humanoid")
            local dead = hum and hum.Health <= 0
            if dead or not target.Parent then
                AddLog("Yama3: скелет убит.")
                RefreshBonesCount()
            else
                AddLog("Yama3: бой со скелетом прерван.")
            end
        end
    end)
    if not ok then AddLog("Ошибка Yama3 FarmBonesOnce: "..tostring(err)) end
    IsFightingBones = false
end

---------------------
-- HELL DIMENSION (Yama3)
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
                local hum = v.Humanoid
                local tHRP = v.HumanoidRootPart
                local deadline = tick() + 45
                AddLog("HellDimension: атакую "..tostring(v.Name))
                while AutoYama3 and AutoCDK and hum.Health > 0 and v.Parent and tick() < deadline do
                    local char = LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not (char and hrp and tHRP) then break end
                    local dist = (tHRP.Position - hrp.Position).Magnitude
                    if dist > 60 then
                        SimpleTeleport(AttackModule:GetCombatCFrame(v, tHRP), "Hell mob (далеко)")
                    else
                        hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(v, tHRP))
                        hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                        hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    end
                    pcall(function()
                        tHRP.CanCollide = false
                        hum.WalkSpeed = 0
                        hum.JumpPower = 0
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
                AddLog("Yama3 Hell: Torch"..index.." -> E 3 сек, жду волну до 5 сек.")
                local appeared, reason = LightDimensionTorch(hd, torch,
                    function() return AutoYama3 end, IsHellMob, 6, nil, 5)
                if not appeared and reason ~= "timeout" then return end
                if appeared then FarmHellMobsOnce() end
                if reason == "timeout" and not retrying then
                    retrying = true
                    AddLog("Yama3 Hell: 5 сек без мобов, повторяю факелы.")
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
    local hd = map and map:FindFirstChild("HellDimension")
    if hd then return end
    local soul, sh, sHRP = FindSoulReaper()
    if not soul then
        AddLog("Yama3: Soul Reaper не найден, лечу к спавну.")
        SimpleTeleport(SoulReaperSpawnCF, "Soul Reaper spawn", function() return not AutoYama3 end, SoulReaperFlight)
        return
    end
    UpdateStatus("Yama3: Soul Reaper найден, жду урона.")
    AddLog("Yama3: подлетаю к Soul Reaper, жду HP <= 500, потом 10 сек стою.")
    local prevNoclip = NoclipEnabled
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    sHRP = soul:FindFirstChild("HumanoidRootPart")
    sh = soul:FindFirstChild("Humanoid")
    local function approachSoul()
        if not (hrp and sHRP) then return false end
        return SimpleTeleport(sHRP.CFrame * CFrame.new(0,0,-6), "Soul Reaper подлёт", function()
            local currentMap = Workspace:FindFirstChild("Map")
            return not AutoYama3 or not soul.Parent or not sh or sh.Health <= 0
                or (currentMap and currentMap:FindFirstChild("HellDimension") ~= nil)
        end, SoulReaperFlight)
    end
    if not approachSoul() then return end
    NoclipEnabled = false
    local waitDeadline = tick() + 120
    while AutoYama3 and AutoCDK and soul.Parent and sh and sh.Health > 0 and tick() < waitDeadline do
        char = LocalPlayer.Character
        hrp = char and char:FindFirstChild("HumanoidRootPart")
        sHRP = soul:FindFirstChild("HumanoidRootPart")
        sh = soul:FindFirstChild("Humanoid")
        if not (char and hrp and sHRP and sh) then break end
        local mapNow = Workspace:FindFirstChild("Map")
        local hDimNow = mapNow and mapNow:FindFirstChild("HellDimension")
        if hDimNow then
            AddLog("Yama3: HellDimension уже появился.")
            NoclipEnabled = prevNoclip
            return
        end
        local dist = (hrp.Position - sHRP.Position).Magnitude
        if dist > 120 then
            AddLog("Yama3: откинуло от Soul Reaper, подлетаю.")
            NoclipEnabled = prevNoclip
            if not approachSoul() then NoclipEnabled = prevNoclip; return end
            NoclipEnabled = false
        end
        local phum = char:FindFirstChild("Humanoid")
        if phum and phum.Health <= 500 then
            AddLog("Yama3: HP <= 500, стою 10 секунд.")
            local t0 = tick()
            while AutoYama3 and AutoCDK and tick() - t0 < 10 do task.wait(0.1) end
            local m2 = Workspace:FindFirstChild("Map")
            local hDim2 = m2 and m2:FindFirstChild("HellDimension")
            if hDim2 then
                local torch1 = hDim2:FindFirstChild("Torch1")
                local exit = hDim2:FindFirstChild("Exit")
                local cf
                if torch1 and torch1.CFrame then cf = torch1.CFrame
                elseif exit and exit.CFrame then cf = exit.CFrame
                elseif hDim2:IsA("Model") and hDim2.PrimaryPart then cf = hDim2.PrimaryPart.CFrame end
                if cf then
                    AddLog("Yama3: 10 сек прошли, тп внутрь HellDimension.")
                    SimpleTeleport(cf, "HellDimension", function()
                        return not AutoYama3 or hDim2.Parent ~= m2
                    end, HellDimensionFlight)
                end
            else
                AddLog("Yama3: 10 сек прошло, HellDimension не появился.")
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
        UpdateStatus("Yama3: шестой фрагмент получен.")
        return
    end
    local map = Workspace:FindFirstChild("Map")
    local hellDim = map and map:FindFirstChild("HellDimension")
    if hellDim then HandleHellDimensionYama3(); return end
    if not EnsureOnHauntedIsland() then return end
    RefreshBonesCount()
    UpdateHallowStatus()
    RefreshRollWindow()
    local alucardCount = GetCountMaterials("Alucard Fragment") or 0
    if alucardCount >= 6 then
        UpdateStatus("Yama3: 6 фрагментов есть, фармлю кости.")
        FarmBonesOnceYama3()
        return
    end
    if HasHallow then
        HandleSummonerIfHasHallow()
        HandleSoulReaperPhaseYama3()
        return
    end
    local soul = FindSoulReaper()
    if soul then HandleSoulReaperPhaseYama3(); return end
    if BonesCount >= MinBonesToRoll and RollsUsed < MaxRollsPerWindow then
        DoDeathKingRolls()
        return
    end
    UpdateStatus("Yama3: фарм скелетов для костей.")
    FarmBonesOnceYama3()
end

---------------------
-- TUSHITA QUEST 1
---------------------
local Tushita1Index = 1

local function FindNearestBoatDealer(maxDist)
    maxDist = maxDist or 200
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local best, nearest = maxDist, nil
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name == "Boat Dealer" then
            local head = obj:FindFirstChild("HumanoidRootPart")
                or obj:FindFirstChild("Head")
                or obj:FindFirstChildWhichIsA("BasePart")
            if head then
                local d = (head.Position - hrp.Position).Magnitude
                if d < best then best = d; nearest = obj end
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
    if Tushita1Index > #TushitaQ1Points then Tushita1Index = 1 end
    UpdateStatus("Tushita1: точка "..idx)
    SimpleTeleport(TushitaQ1Points[idx], "Tushita Q1 точка "..idx)
    local npc = FindNearestBoatDealer(150)
    if not npc then AddLog("Tushita1: Boat Dealer не найден у точки "..idx); return end
    local char = LocalPlayer.Character
    local hrp = char and char:WaitForChild("HumanoidRootPart", 5)
    local head = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
        or npc:FindFirstChildWhichIsA("BasePart")
    if head and hrp then hrp.CFrame = ClampFlightCFrame(head.CFrame * CFrame.new(0,0,-3)) end
    local ok1, res1 = pcall(function() return remote:InvokeServer("GetUnlockables","BoatDealer") end)
    AddLog("Tushita1: GetUnlockables/BoatDealer => "..tostring(res1))
    task.wait(0.3)
    local ok2, res2 = pcall(function() return remote:InvokeServer("CDKQuest","BoatQuest", npc) end)
    AddLog("Tushita1: BoatQuest => "..tostring(res2))
end

---------------------
-- TUSHITA QUEST 2
---------------------
local Tushita2IsFighting = false

local function IsInTushita2Zone()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, 99999 end
    local dist = (hrp.Position - TushitaQ2Center.Position).Magnitude
    return dist <= TushitaQ2InZoneRadius, dist
end

local function GetNearestMobInTushita2Zone()
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local best, nearest = TushitaQ2MaxMobDistance, nil
    for _, v in ipairs(enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
            local tHRP = v.HumanoidRootPart
            local distToPlayer = (tHRP.Position - hrp.Position).Magnitude
            local distToCenter = (tHRP.Position - TushitaQ2Center.Position).Magnitude
            if distToPlayer <= TushitaQ2MaxMobDistance and distToCenter <= TushitaQ2InZoneRadius + 200 then
                if distToPlayer < best then best = distToPlayer; nearest = v end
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
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        local hum = target:FindFirstChild("Humanoid")
        if not (char and hrp and tHRP and hum) then return end
        UpdateStatus("Tushita2: фарм "..target.Name)
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "моб Tushita Q2")
        local deadline = tick() + 45
        local lastPosAdjust = 0
        local lastAttack = 0
        while AutoTushita2 and AutoCDK and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum = target:FindFirstChild("Humanoid")
            if not (char and hrp and tHRP and hum) then break end
            local distToMob = (tHRP.Position - hrp.Position).Magnitude
            if distToMob > 60 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP), "далёкий моб Tushita Q2")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP))
                    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    lastPosAdjust = tick()
                end
            end
            AutoHaki()
            EquipToolByName(GetFarmWeaponName())
            if tick() - lastAttack > 0.1 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end
            RunService.Heartbeat:Wait()
        end
    end)
    if not ok then AddLog("Ошибка TushitaQuest2Tick: "..tostring(err)) end
    Tushita2IsFighting = false
end

---------------------
-- TUSHITA QUEST 3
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
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = target:FindFirstChild("Humanoid")
        local tHRP = target:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and hum and tHRP) then return end
        UpdateStatus(label or ("Бой: "..target.Name))
        SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP, offsetCF), label or "цель")
        local deadline = tick() + 90
        local lastPosAdjust = 0
        local lastAttack = 0
        while AutoTushita3 and AutoCDK and target.Parent and hum.Health > 0 and tick() < deadline do
            char = LocalPlayer.Character
            hrp = char and char:FindFirstChild("HumanoidRootPart")
            tHRP = target:FindFirstChild("HumanoidRootPart")
            hum = target:FindFirstChild("Humanoid")
            if not (char and hrp and hum and tHRP) then break end
            local dist = (tHRP.Position - hrp.Position).Magnitude
            if dist > 60 then
                SimpleTeleport(AttackModule:GetCombatCFrame(target, tHRP, offsetCF), "далёкий моб")
            else
                if tick() - lastPosAdjust > 0.05 then
                    hrp.CFrame = ClampFlightCFrame(AttackModule:GetCombatCFrame(target, tHRP, offsetCF))
                    hrp.AssemblyLinearVelocity = Vector3.new(0,0,0)
                    hrp.AssemblyAngularVelocity = Vector3.new(0,0,0)
                    lastPosAdjust = tick()
                end
            end
            AutoHaki()
            EquipToolByName(GetFarmWeaponName())
            if tick() - lastAttack > 0.1 then
                AttackModule:AttackEnemyModel(target)
                lastAttack = tick()
            end
            RunService.Heartbeat:Wait()
        end
    end)
    if not ok then AddLog("Ошибка FightMobSimple: "..tostring(err)) end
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
            AddLog("HeavenlyDimension: минута истекла, повторяю факелы.")
            return
        end
        UpdateStatus("Tushita3: жду завершения HeavenlyDimension.")
    end
end

---------------------
-- СТАДИИ
---------------------
local function GetStageFromAF(count)
    if count <= 0 then return 0
    elseif count == 1 then return 1
    elseif count == 2 then return 3
    elseif count == 3 then return 4
    elseif count == 4 then return 5
    elseif count == 5 then return 2
    else return 6 end
end

local function DisableAllQuests()
    UI.ClearHazeWatchers()
    AutoYama1,AutoYama2,AutoYama3 = false,false,false
    AutoTushita1,AutoTushita2,AutoTushita3 = false,false,false
    AutoCDKFinal = false
end

---------------------
-- ФИНАЛ CDK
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
    if AttackModule and AttackModule.removeCapture then pcall(AttackModule.removeCapture) end
        if AttackModule then AttackModule.lastHitId = nil end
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
        if CDKFinalActive() and EquipCDKFinalSword() and tick() - lastAttack >= 0.1 then
            AttackModule:AttackEnemyModel(target)
            lastAttack = tick()
        end
        RunService.Heartbeat:Wait()
    end
    if isBoss and hum and hum.Health <= 0 and CDKFinalActive() then
        CDKFinalState.RewardUntil = tick() + 20
        AddLog("Cursed Skeleton Boss побеждён. Проверяю получение CDK.")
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
    local target = FindCDKFinalTarget(false)
    if target then FightCDKFinalTarget(target); return end
    if tick() < CDKFinalState.RewardUntil then
        UpdateStatus("Босс побеждён. Жду выдачи Cursed Dual Katana.")
        return
    end
    if owned == nil then
        UpdateStatus("Финал CDK: жду данных инвентаря.")
        return
    end
    local fragments = GetCountMaterials("Alucard Fragment")
    if not CDKFinalStarted and (fragments == nil or fragments < 6) then return end
    if tick() < CDKFinalState.NextAltar then
        UpdateStatus("Финал CDK: жду появления босса у алтаря.")
        return
    end
    if not CDKFinalState.PrepDone then
        UpdateStatus("Финал CDK: подготовительный пьедестал, E 5 сек.")
        if (root.Position - CDKPrepPos.Position).Magnitude > 8 then
            if not SimpleTeleport(CDKPrepPos, "пьедестал CDK", function()
                return not CDKFinalActive() or LocalPlayer.Character ~= char or FindCDKFinalTarget(true) ~= nil
            end) then return end
        end
        local current, prepRoot = CDKFinalCharacter()
        if current ~= char or not prepRoot or (prepRoot.Position - CDKPrepPos.Position).Magnitude > 12 then return end
        if not HoldCDKAltarE(char, 5) then return end
        CDKFinalState.PrepDone = true
        AddLog("Подготовительный пьедестал активирован.")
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
        AddLog("Алтарь CDK активирован. Жду босса и выдачи меча.")
    end
end

---------------------
-- ГЛАВНЫЙ ЦИКЛ
---------------------
spawn(function()
    while task.wait(1) and GuiAlive do
        local scannedAF = GetCountMaterials("Alucard Fragment")
        UpdateAFLabel(scannedAF)
        if scannedAF ~= UI.LastAF then
            UI.LastAF = scannedAF
            AddLog("AF изменился: "..tostring(scannedAF))
        end
        if not AutoCDK or not LocalPlayer.Character then
            CurrentStage = -1
        else
            if NeedMastery then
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
                        AddLog("Перед Yama1: Trial Evil.")
                        CDKTrialModule.StartEvilTrial()
                    elseif stage == 1 then
                        UpdateStatus("Yama Quest 2")
                        AutoYama2 = true
                        AddLog("Перед Yama2: Trial Evil.")
                        CDKTrialModule.StartEvilTrial()
                    elseif stage == 2 then
                        UpdateStatus("Yama Quest 3")
                        AutoYama3 = true
                        AddLog("Перед Yama3: Trial Evil.")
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
                    end
                end
            end
        end
    end
end)

---------------------
-- ТИКИ
---------------------
local lastTickError = {}
local function RunTick(name, callback)
    local ok, err = pcall(callback)
    if not ok and tick() - (lastTickError[name] or 0) > 3 then
        lastTickError[name] = tick()
        AddLog(name..": "..tostring(err))
    end
end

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

if AttackModule and AttackModule.installCapture then pcall(AttackModule.installCapture) end

AddLog("AutoCDK включён автоматически. Ожидаю персонажа; работа в 3-м море.")
