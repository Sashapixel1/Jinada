--[[
    Banana Cat Hub / Banana Hub (Blox Fruits bounty hunt) - cleaned build
    ------------------------------------------------------------------
    Source: deobfuscated by "Nexus Deobfuscator" (banan.txt), then post-processed:
      * KEY SYSTEM REMOVED  - no more getgenv().Key / HWID check / banana-hub.xyz
        whitelist; the script starts immediately (the old block was replaced by
        a single comment line "-- [KEY SYSTEM REMOVED] ...").
      * RENAMED             - services, state and ~110 top-level functions got
        readable names (startHunting, stopHunting, serverHop, findValidTarget,
        isTargetValid, addToBlacklist, isBlacklisted, getBounty, hudGui, ...).
        UI elements got names from their .Name (nameHubLabel, timeLabel, ...).
      * FIXES               - 'isHunting' is now declared before its first use
        (Heartbeat guard); KillAura config/class/instance no longer clash with
        the noclip functions (killAuraConfig / KillAura / killAura vs
        disableNoclip / cleanupStub1 / cleanupStub2).
    Usage: execute in any Roblox executor (Blox Fruits). No key needed.
    Requires: syn.request or http_request/request (HTTP for webhook + servers).

    ANTI-DEATH PATCHES (banan_clean2):
      * config.mode is forced to 1 (mode 2/3 = "die & respawn" self-kill loop:
        the script did Humanoid.Health = 0 every 0.2s), and that loop is
        disabled with `if false then`.
      * the anti-fall Heartbeat guard is enabled always (was: only when not
        hunting) so noclip / teleports cannot drop you below the map.
      * on CharacterAdded the player who killed you is added to the blacklist
        before re-targeting (was: teleport to the same killer again = die loop).
      * logDebug/logWarn now work: set getgenv().BananaDebug = true before
        running to see "[BANANA] ..." logs in the console.
      * skipFruitWait = true in getgenv().config -> the start gate does not wait
        for T-Rex/Gas/Dragon/Kitsune/Pain/Blade fruit (works with any fruit).
      * API is exported: getgenv().BananaBounty = {start, stop, hop, restart,
        toggleUI, setAttackSpeed, ...}  -> e.g. getgenv().BananaBounty.stop()
]]
-- This file was deobfuscated by Nexus Deobfuscator | https://discord.gg/FxB7RpF4vn
while true do
    wait()

    if not game:IsLoaded() then
        continue
    end

    if not game.Players.LocalPlayer then
        continue
    end

    break
end

repeat
    wait()
until game:FindFirstChild("CoreGui")

repeat
    wait()
    local v1 = game:GetService("Players").LocalPlayer.PlayerGui
until not v1:FindFirstChild("LoadingScreen")

while true do
    wait()

    if not game:IsLoaded() then
        continue
    end

    if not game.Players.LocalPlayer:FindFirstChild("DataLoaded") then
        continue
    end

    break
end

game:GetService("HttpService")
spawn(function()
    if not game.ReplicatedStorage:FindFirstChild("ReservedServer") then
        local v8 = bit32 or bit or {bxor = function(v2, v3)
            local v4 = 0
            local v5 = 1

            while not (not (0 < v2) and not (0 < v3)) do
                local v6 = v2 % 2
                local v7 = v3 % 2

                if v6 ~= v7 then
                    v4 = v4 + v5
                end

                v2 = (v2 - v6) / 2
                v3 = (v3 - v7) / 2
                v5 = v5 * 2
            end

            return v4
        end}

        local function v9(v10, v11)
            local v12
            local v13

            if pcall(function()
                v12 = v10
                v13 = v11
            end) and v12 ~= nil and v13 ~= nil and type(v12) == type(v13) then
                local v14 = {v13, v12, v13, v12}

                if v14[1] == v14[1] and v14[1] == v14[2] and v14[2] == v14[1] then
                    if type(v12) ~= "number" then
                        if type(v12) == "string" then
                            type(v13)
                        end

                        return v12 == v13
                    elseif type(v13) ~= "number" then
                        if not (type(v12) == "string") then
                            return v12 == v13
                        end
                    else
                        return v12 == v13
                    end

                    type(v13)
                    return v12 == v13
                end

                return false
            end

            return false
        end

        local function v15()
            local v16 = os.time and os.time() or 12345

            if tostring(print):find("function") ~= nil and (tostring(type):find("function") ~= nil and (v16 * v16 + v16) % 2 == 0 and v9(v16, v16)) then
                return 
            end

            while true do

            end
        end

        local v26, v27 = (function()
            v15()
            local v17 = {}
            local v18 = {}
            local v19 = {}
            local v20 = {}
            v20[17] = 23
            v20[23] = 41
            v20[41] = 999
            local v21

            repeat
                for v22 = 0, 255, 1 do
                    local v23 = ("%c").format("%c", v22)
                    v17[v22] = v23
                    v18[v23] = v22
                end

                v21 = v20[17]
                local v24 = false

                while v21 ~= 17 do
                    if v21 ~= 23 then
                        v24 = true
                        break
                    end

                    for v25 = 0, 255, 1 do
                        v19[v25] = v17[v25]
                    end

                    v21 = v20[23]
                end
            until v24

            if not (v21 ~= 41 or not v9(v21, 41)) then
                return v19, v18
            end

            while true do

            end
        end)()
        local v41 = (function()
            local v28 = {97, 154, 67, 241, 39, 188, 88, 13, 231, 51}
            local v29 = {{154, 113, 36, 239, 56, 76}, {125, 161, 85, 146, 183, 68, 24}, {47, 195, 137, 17, 212, 103}, {168, 62, 209, 91}, {68, 226, 113, 156, 10, 216, 97, 244}, {30, 123, 192, 53, 146, 175, 77, 40}, {243, 96, 26, 135, 206, 57, 84}, {136, 45, 182, 65, 250, 115, 25, 204, 5}}

            local function v30(v31, v32)
                local v33 = ""
                local v34 = v32 or 83

                for v35 = 1, # v31, 1 do
                    local v36 = v31[v35]
                    local v37 = v28[(v35 - 1) % # v28 + 1]
                    local v38 = v8.bxor((v8.bxor(v36, v37) - v34 + 256) % 256, v35 * 23 % 256)
                    v34 = (v34 + v35 + v37 + 17) % 256
                    v33 = v33 .. v26[v38]
                end

                return v33
            end

            local v39 = {}

            for v40 = 1, # v29, 1 do
                v39[v40] = v30(v29[v40], v40 * 41 % 256)
            end

            return v39
        end)()

        local function v42(v43, v44)
            v15()
            local v45 = 0
            local v46 = {}
            v46[5] = 7
            v46[7] = 11
            v46[11] = 999
            local v47, v48, v49 = v43:gmatch(".")
            local v50 = 0

            for v51, v52 in v47, v48, v49 do
                v45 = v45 + 1

                if v45 == v44 then
                    v50 = 1
                    break
                end
            end

            local v53

            if not (v50 == 1) then
                v53 = v46[11]
            else
                v53 = v46[5]

                if v53 ~= 7 then
                    v53 = v46[11]
                end
            end

            local v54
            local v55

            while true do
                if not (v53 ~= 5) then
                    v54 = 1
                    break
                end

                if v53 ~= 7 then
                    if v53 ~= 11 then
                        continue
                    end

                    return 0
                end

                v47 = ""
                v55 = 0

                for v56, v57 in v43:gmatch(".") do
                    v55 = v55 + 1

                    if v55 == v44 then
                        v47 = v56
                        break
                    end
                end

                if not v9(v27[v47] or 0, v27[v47] or 0) then
                    continue
                end

                v54 = 2
                break
            end

            local v58 = false
            local v59
            local v60
            local v61

            repeat
                if v54 == 1 then
                    v47, v60, v61 = v43:gmatch(".")
                    v59 = 0

                    for v62, v63 in v47, v60, v61 do
                        v45 = v45 + 1

                        if v45 == v44 then
                            v59 = 1
                            break
                        end
                    end

                    if not (v59 == 1) then
                        v58 = true
                        break
                    end

                    v53 = v46[5]
                    v58 = true
                end
            until true

            if v58 then
                if v53 ~= 7 then
                    v53 = v46[11]
                end

                while true do
                    if not (v53 ~= 5) then
                        v54 = 1
                        break
                    end

                    if v53 ~= 7 then
                        if v53 ~= 11 then
                            continue
                        end

                        return 0
                    end

                    v47 = ""
                    v55 = 0

                    for v64, v65 in v43:gmatch(".") do
                        v55 = v55 + 1

                        if v55 == v44 then
                            v47 = v64
                            break
                        end
                    end

                    if not v9(v27[v47] or 0, v27[v47] or 0) then
                        continue
                    end

                    v54 = 2
                    break
                end

                if v54 == 1 then
                    v47, v60, v61 = v43:gmatch(".")
                    v59 = 0

                    for v66, v67 in v47, v60, v61 do
                        v45 = v45 + 1

                        if v45 == v44 then
                            v59 = 1
                            break
                        end
                    end

                    if v59 == 1 then
                        v53 = v46[5]
                    end
                end
            end

            return v27[v47] or 0
        end

        local function v68(v69)
            if v9(v69, v69) then
                return v26[v69 % 256]
            end

            while true do

            end
        end

        local function v70(v71)
            local v72 = ""
            local v73 = {}
            v73[3] = 8
            v73[8] = 999

            repeat
                for v74 = 1, # v71, 1 do
                    v72 = v72 .. v71[v74]
                end

                local v75 = v73[3]
                local v76 = false

                while v75 ~= 3 do
                    if not (v75 ~= 8 or not v9(v72, v72)) then
                        v76 = true
                        break
                    end
                end
            until v76

            return v72
        end

        local function v77(v78)
            v15()
            local v79 = 0

            for v80, v81 in v78:gmatch(".") do
                v79 = v79 + 1
            end

            local v82

            if v9(v79, v79) then
                v82 = v79
            else
                v82 = 0
            end

            return v82
        end

        local function v83(...)
            local v84 = {...}
            local v85 = ""

            for v86 = 1, # v84, 1 do
                v85 = v85 .. v84[v86]
            end

            local v87

            if v9(v85, v85) then
                v87 = v85
            else
                v87 = ""
            end

            return v87
        end

        local function v88(v89, v90)
            v15()
            local v91 = {}
            local v92 = v77(v89)
            local v93 = 0

            for v94 = 1, v90, 1 do
                local v95 = v42(v89, (v94 - 1) % v92 + 1)
                v93 = (v93 + v95 + v94 + v94 * 11 % 256) % 256
                v91[v94] = (v95 + v93 + v94 * 17 + v95 * 3 % 256) % 256
            end

            local v96

            if v9(# v91, v90) then
                v96 = v91
            else
                v96 = {}
            end

            return v96
        end

        local function v97(v98, v99)
            v15()
            local v100 = {}
            local v101 = v83(v98, v99, v98:reverse(), v68(v77(v98) % 256), v68(v77(v99) % 256))

            for v102 = 1, v77(v101), 1 do
                v100[v102] = v68((v8.bxor(v42(v101, v102), v102 * 29 % 256) + v102 * 7 % 256) % 256)
            end

            return v70(v100)
        end

        local function v103(v104, v105, v106)
            v15()
            return v88(v97(v104, v105), v106)
        end

        local function v107()
            return math.random(0, 255)
        end

        local function v108()
            v15()
            local v109 = {}

            for v110 = 1, 16, 1 do
                v109[v110] = v68(v107())
            end

            return v70(v109)
        end

        local function v111(v112, v113, v114, v115)
            v15()
            local v116 = v77(v113)
            local v117 = v103(v83(v112, v68(48 + v115)), v114, v116)
            local v118 = {}
            local v119 = (v77(v112) + v77(v114) + v115 * 37 + 91) % 256

            for v120 = 1, v116, 1 do
                local v121 = v42(v113, v120)
                local v122 = v42(v114, (v120 + v115 - 2) % 16 + 1)
                local v123 = v117[v120]
                v119 = (v119 + v123 + v122 + v120 + v115) % 256
                v118[v120] = v68((v8.bxor((v8.bxor(v121, v123) + v119 + v122) % 256, (v120 * 31 + v122 + v115 * 9) % 256) + v123 * 5 % 256) % 256)
            end

            return v70(v118)
        end

        local function v124(v125, v126, v127, v128)
            v15()
            local v129 = v126

            for v130 = 1, v128 or 3, 1 do
                v129 = v111(v125, v129, v127, v130)

                if not v9(v129, v129) then
                    while true do

                    end
                end
            end

            return v129
        end

        local v156 = (function()
            return {encode = function(v131)
                v15()
                local v132 = {}
                local v133 = v77(v131)
                local v134 = 1

                while v134 <= v133 do
                    local v135 = v42(v131, v134) * 65536 + (v134 + 1 <= v133 and v42(v131, v134 + 1) or 0) * 256 + (v134 + 2 <= v133 and v42(v131, v134 + 2) or 0)
                    local v136 = (v135 // 262144) % 64 + 1
                    local v137 = (v135 // 4096) % 64 + 1
                    local v138 = (v135 // 64) % 64 + 1
                    local v139 = v135 % 64 + 1
                    v132[# v132 + 1] = v42("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v136)
                    v132[# v132 + 1] = v42("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v137)
                    v132[# v132 + 1] = v134 + 1 <= v133 and v42("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v138) or 61
                    local v140 = # v132 + 1
                    local v141 = v134 + 2 <= v133 and v42("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v139)

                    if v141 then
                        v132[v140] = v141
                        v134 = v134 + 3
                        continue
                    end

                    v132[v140] = 61
                    v134 = v134 + 3
                end

                local v142 = {}

                for v143 = 1, # v132, 1 do
                    v142[v143] = v68(v132[v143])
                end

                if v9(v70(v142), v70(v142)) then
                    return v70(v142)
                end

                return ""
            end, decode = function(v144)
                v15()
                local v145 = {}
                local v146 = v77(v144)

                if 1 <= v146 then
                    local v147 = v144

                    while true do
                        local v148 = v42(v147, 1)
                        local v149 = v42(v144, 2)
                        local v150 = v42(v144, 3)
                        local v151 = v42(v144, 4)

                        local function v152(v153)
                            if v153 ~= 61 then
                                for v154 = 1, 64, 1 do
                                    if v42("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v154) == v153 then
                                        return v154 - 1
                                    end
                                end
                            end

                            return 0
                        end

                        local v155 = v152(v148) * 262144 + v152(v149) * 4096 + v152(v150) * 64 + v152(v151)
                        v145[# v145 + 1] = v68((v155 // 65536) % 256)

                        if v150 ~= 61 then
                            v145[# v145 + 1] = v68((v155 // 256) % 256)
                        end

                        if v151 ~= 61 then
                            v145[# v145 + 1] = v68(v155 % 256)
                        end

                        if 5 <= v146 then
                            v147 = v144
                            continue
                        end

                        break
                    end
                end

                if v9(v70(v145), v70(v145)) then
                    return v70(v145)
                end

                return ""
            end}
        end)()
        ;(function()
            math.randomseed((os.time and os.time() or 12345) + math.floor((os.clock and os.clock() or 0) * 100000) + math.random(1, 999999))
            math.random()
            math.random()
            math.random()
        end)()

        local function v157(v158)
            v15()
            local v159 = v83(v41[5], v41[6], v41[7], v41[8])

            if v9(v159, v159) then
                local v160 = v108()
                local v161 = v156.encode((v83(v160, (v124(v159, v158, v160, 3)))))

                if v9(v161, v161) then
                    return v83("BananaCat-", v161)
                end

                return ""
            end

            while true do

            end
        end

        function DistanceKM()
            local v162 = require(game.ReplicatedStorage:WaitForChild("GuideModule"))
            return (math.floor((v162:GetDistance(v162:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1]) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude / 10))
        end

        local function v163(v164)
            local v165 = ""
            local v166 = ""

            for v167 = 1, # v164, 3 do
                local v168 = (v164:byte(v167) or 0) * 65536 + (v164:byte(v167 + 1) or 0) * 256 + (v164:byte(v167 + 2) or 0)
                v165 = (v165 .. ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/").sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v8.rshift(v168, 18) + 1, v8.rshift(v168, 18) + 1)) .. ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/").sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v8.band(v8.rshift(v168, 12), 63) + 1, v8.band(v8.rshift(v168, 12), 63) + 1)

                if not (v167 + 1 <= # v164) then
                    v166 = v166 .. "="
                else
                    v165 = v165 .. ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/").sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v8.band(v8.rshift(v168, 6), 63) + 1, v8.band(v8.rshift(v168, 6), 63) + 1)
                end

                if not (v167 + 2 <= # v164) then
                    v166 = v166 .. "="
                else
                    v165 = v165 .. ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/").sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v8.band(v168, 63) + 1, v8.band(v168, 63) + 1)
                end
            end

            return v165 .. v166
        end

        local function v169(v170, v171, v172)
            local v173 = game:GetService("HttpService")
            local v174 = {channel = v170, bodywbh = v163((v173:JSONEncode(v171))), key = "vando", proxy = v172 or {enabled = false}}
            local v177, v178 = pcall(function()
                local v175 = {Url = "https://raw.banana-hub.xyz/api/webhook/send", Method = "POST"}
                local v176 = {}
                v176["Content-Type"] = "application/json"
                v175.Headers = v176
                v175.Body = v173:JSONEncode(v174)
                return ExploitReq(v175)
            end)
            local v179

            if v177 then
                print("✅ Webhook sent successfully via API")
                v179 = v178
            else
                warn("❌ Failed to send webhook:", v178)
                v179 = nil
            end

            return v179
        end

        getgenv().IgnoreBoss = {}
        local v180 = {"rip_indra True Form", "Dough King", "Darkbeard", "Cursed Captain", "Soul Reaper", "Cake Queen", "Cake Prince", "Tyrant of the Skies"}
        local v181 = {"Winter Sky", "Pure Red", "Snow White"}

        function IsMobAlivez(v182)
            return v182 and v182.Parent and v182:FindFirstChild("Humanoid") and v182.Humanoid.Health > 0 and v182:FindFirstChild("HumanoidRootPart") and v182.HumanoidRootPart.Position.Y > -100
        end

        local function v183(v184)
            local v185 = {Url = ("%s/data").format("%s/data", "https://raw.banana-hub.xyz/api"), Method = "POST"}
            local v186 = {}
            v186["Content-Type"] = "application/json"
            v185.Headers = v186
            v185.Body = game:GetService("HttpService"):JSONEncode(v184)
            return ExploitReq(v185).StatusCode
        end

        function SplitMobName(v187)
            local v188 = v187:gsub(" %pLv. %d+%p", "")

            if string.find(v188, "Boss") then
                v188 = v188:split(" [")[1]
            end

            return v188
        end

        function IsExist(v189)
            for v190, v191 in ipairs(game.workspace.Enemies:GetChildren()) do
                if IsMobAlivez(v191) and v191.Name == v189 then
                    return true
                end
            end

            for v192, v193 in ipairs(game.ReplicatedStorage:GetChildren()) do
                if not (v193.Name ~= v189 or not IsMobAlivez(v193)) then
                    return true
                end
            end
        end

        function GetPirateRaid(v194)
            local v195

            if v194 then
                v195 = game.ReplicatedStorage
            else
                v195 = game.workspace.Enemies
            end

            for v196, v197 in ipairs(v195:GetChildren()) do
                if v197:IsA("Model") and not string.find(v197.Name, "Boss") and not string.find(v197.Name, "Friend") and (not string.find(v197.Name, "Wraith") and v197.Name ~= "rip_indra True Form") and (IsMobAlivez(v197) and (v197.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).magnitude < 1000) then
                    return v197
                end
            end
        end

        local function v198(v199)
            local v200
            local v201, v202 = pcall(function()
                v200 = ExploitReq({Url = ("%s/data/recent?name=%s&limit=%s").format("%s/data/recent?name=%s&limit=%s", "https://raw.banana-hub.xyz/api", v199, 100):gsub(" ", "%%20"), Method = "GET"})
            end)
            local v203

            if v202 then
                v203 = false
            else
                v203 = v200.Body
            end

            return v203
        end

        function DetectJobidInData(v204)
            local v205 = v198(v204, 700)
            local v206 = {}

            for v207, v208 in next, v205, nil do
                if v208 and v208.name == v204 then
                    table.insert(v206, v207)
                end
            end

            if 0 < # v206 then
                for v209, v210 in next, v205, nil do
                    if v210 and v210.name == v204 and v210.jobid == game.JobId then
                        return true
                    end
                end
            end
        end

        spawn(function()
            local v211 = false

            while wait() do
                pcall(function()
                    local v212 = GetPirateRaid() or GetPirateRaid(true)

                    if v212 and not v211 then
                        v183({name = "Raid Castle", jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId})
                        v211 = true
                        wait(300)
                    elseif not v212 and v211 then
                        local v213 = tick()

                        while true do
                            wait()

                            if not GetPirateRaid() and not GetPirateRaid(true) then
                                if not (30 <= tick() - v213) then
                                    continue
                                end

                                break
                            end

                            tick()
                            wait(5)
                            return 
                        end

                        v211 = false
                    end

                    wait(5)
                end)
            end
        end)

        function sendboss(v214)
            if game.Players.NumPlayers < game.Players.MaxPlayers then
                local v215 = {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = "Name Boss:", value = "```" .. v214 .. "```", inline = true}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}
                local v216 = false
                local v217 = false
                local v218

                repeat
                    if not (v214 ~= "rip_indra True Form") then
                        v218 = {name = "Rip Indra", jobid = v157(game.JobId), Players = game.Players.NumPlayers}
                        v217 = true
                        break
                    end

                    if not (v214 ~= "Dough King") then
                        v218 = {name = "Dough King"}
                        v216 = true
                        v218.jobid = v157(game.JobId)
                        v218.Players = game.Players.NumPlayers
                        break
                    end

                    if v214 ~= "Soul Reaper" then
                        if not (v214 ~= "Cursed Captain") then
                            v218 = {name = "Cursed Captain"}
                            v216 = true
                            v218.jobid = v157(game.JobId)
                            v218.Players = game.Players.NumPlayers
                            break
                        end

                        if not (v214 ~= "Darkbeard") then
                            v218 = {name = "Darkbeard"}
                            v216 = true
                            v218.jobid = v157(game.JobId)
                            v218.Players = game.Players.NumPlayers
                            break
                        end

                        if not (v214 ~= "Cake Queen") then
                            v218 = {name = "Cake Queen"}
                            v216 = true
                            v218.jobid = v157(game.JobId)
                            v218.Players = game.Players.NumPlayers
                            break
                        end

                        if v214 == "Cake Prince" then
                            v218 = {name = "Cake Prince"}
                            v216 = true
                            v218.jobid = v157(game.JobId)
                            v218.Players = game.Players.NumPlayers
                        end
                    else
                        v218 = {name = "Soul Reaper", jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId}
                        v183(v218)
                    end
                until true

                if v216 or v217 then
                    v218.placeid = game.PlaceId
                    v183(v218)
                end

                v169(v214 ~= "rip_indra True Form" and v214 ~= "Dough King" and v214 ~= "Darkbeard" and "boss_finder" or "boss_rare_finder", v215, {enabled = true, countryCode = "VN", protoType = "http"})
            end
        end

        function CheckBossFinder()
            if not (LastChecked4 and tick() - LastChecked4 < 10) then
                getgenv().LastChecked4 = tick()

                for v219, v220 in pairs(v180) do
                    if not table.find(IgnoreBoss, v220) then
                        local v221 = IsExist(v220)

                        if v221 then
                            table.insert(getgenv().IgnoreBoss, v220)
                            sendboss(v220)

                            while true do
                                wait(10)
                                getgenv().LastChecked4 = tick()

                                if v221 then
                                    continue
                                end

                                if IsExist(v220) then
                                    continue
                                end

                                break
                            end

                            table.remove(getgenv().IgnoreBoss, table.find(IgnoreBoss, v220))
                        end
                    end
                end
            end
        end

        function WorldHaki()
            local v222

            if game.Workspace:GetAttribute("MAP") ~= "Sea2" then
                if game.Workspace:GetAttribute("MAP") ~= "Sea3" then
                    return 
                end

                v222 = 3
            else
                v222 = 2
            end

            return v222
        end

        function hakiname()
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "1", true) then
                local v223 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "1", true):gsub("%d+", ""):gsub("%s+$", "")

                if table.find(v181, v223) then
                    return v223
                end
            end
        end

        function Sendhaki()
            if game.Players.NumPlayers < game.Players.MaxPlayers then
                local v224 = {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = "Color Name:", value = "```" .. hakiname() .. "```", inline = true}, {name = "World:", value = "```\n" .. WorldHaki() .. "```"}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}
                v183({name = hakiname(), jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId})
                v169("haki_legendary_finder", v224, {enabled = true, countryCode = "VN", protoType = "http"})
            end
        end

        function Sendsword()
            if game.Players.NumPlayers < game.Players.MaxPlayers then
                local v225 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
                local v226 = {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = "Sword Name:", value = "```" .. v225 .. "```", inline = true}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}
                v183({name = v225, jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId})
                v169("sword_legendary_finder", v226, {enabled = true, countryCode = "VN", protoType = "http"})
            end
        end

        function namemoon()
            return (18 <= math.floor(game.Lighting.ClockTime) or math.floor(game.Lighting.ClockTime) < 5) and "Time To End ⛅" or "Time To Night 🌙"
        end

        function CheckClockTime()
            local v227 = game.Lighting.ClockTime
            return (16 <= v227 or v227 < 5) and "Night" or "Day"
        end

        function time()
            local v228

            if namemoon() ~= "Time To Night 🌙" then
                if namemoon() ~= "Time To End ⛅" then
                    return 
                end

                local v229

                if not (0 < math.floor(game.Lighting.ClockTime)) then
                    v229 = math.floor(game.Lighting.ClockTime)
                else
                    v229 = 24 - math.floor(game.Lighting.ClockTime)
                end

                v228 = v229 + 5
            else
                v228 = 17 - math.floor(game.Lighting.ClockTime)
            end

            return v228
        end

        if game.Workspace:GetAttribute("MAP") == "Sea2" then
            spawn(function()
                while wait() do
                    if hakiname() then
                        Sendhaki()
                        wait(300)
                        local v230 = false

                        while true do
                            wait(20)

                            if not wait() then
                                v230 = true
                                break
                            end

                            hakiname()

                            if hakiname() then
                                continue
                            end

                            break
                        end

                        if v230 then
                            break
                        end
                    else
                        hakiname()
                    end

                    wait(20)
                end
            end)
            spawn(function()
                while wait() do
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
                        Sendsword()
                        wait(300)
                        local v231 = false

                        while true do
                            wait(20)

                            if not wait() then
                                v231 = true
                                break
                            end

                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")

                            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
                                continue
                            end

                            break
                        end

                        if v231 then
                            break
                        end
                    else
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
                    end

                    wait(20)
                end
            end)
        end

        if game.Workspace:GetAttribute("MAP") == "Sea3" then
            spawn(function()
                while wait() do
                    if hakiname() then
                        Sendhaki()
                        wait(300)
                        local v232 = false

                        while true do
                            wait(20)

                            if not wait() then
                                v232 = true
                                break
                            end

                            hakiname()

                            if hakiname() then
                                continue
                            end

                            break
                        end

                        if v232 then
                            break
                        end
                    else
                        hakiname()
                    end

                    wait(20)
                end
            end)
            spawn(function()
                while wait() do
                    if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") then
                        if game.Players.NumPlayers < game.Players.MaxPlayers then
                            local v233 = {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = "Status:", value = "```🟢```", inline = true}, {name = "Time in Server:", value = "```\n" .. game.Lighting.TimeOfDay .. "/ " .. CheckClockTime() .. "\n```", inline = true}, {name = "Distance:", value = "```\n" .. tostring(DistanceKM()) .. "m\n```", inline = true}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}
                            v183({name = "Mirage", jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId})
                            v169("mirage_log", v233, {enabled = true, countryCode = "VN", protoType = "http"})
                        end

                        wait(300)
                        local v234 = false

                        while true do
                            if not wait() then
                                v234 = true
                                break
                            end

                            game:GetService("Workspace").Map:FindFirstChild("MysticIsland")

                            if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") then
                                continue
                            end

                            break
                        end

                        if not v234 then
                            continue
                        end

                        break
                    end

                    game:GetService("Workspace").Map:FindFirstChild("MysticIsland")
                end
            end)
            spawn(function()
                while wait() do
                    if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                        if game.Players.NumPlayers < game.Players.MaxPlayers then
                            v169("prehistoric_island", {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = "Status:", value = "```🟢```", inline = true}, {name = "Time in Server:", value = "```\n" .. game.Lighting.TimeOfDay .. "/ " .. CheckClockTime() .. "\n```", inline = true}, {name = "Distance:", value = "```\n" .. tostring(DistanceKM()) .. "m\n```", inline = true}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}, {enabled = true, countryCode = "VN", protoType = "http"})
                        end

                        wait(300)
                        local v235 = false

                        while true do
                            if not wait() then
                                v235 = true
                                break
                            end

                            game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")

                            if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
                                continue
                            end

                            break
                        end

                        if not v235 then
                            continue
                        end

                        break
                    end

                    game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
                end
            end)
            spawn(function()
                while wait() do
                    if game:GetService("Lighting"):GetAttribute("MoonPhase") ~= 5 then
                        game:GetService("Lighting"):GetAttribute("MoonPhase")
                        continue
                    end

                    if game.Players.NumPlayers < game.Players.MaxPlayers then
                        local v236 = {embeds = {{title = "<:bananacon:1261744974534541352>  Banana Hub Notification <:bananacon:1261744974534541352>", color = 16684576, fields = {{name = namemoon(), value = "```" .. time() .. " Minute(s)```", inline = true}, {name = "Time in Server:", value = "```\n" .. game.Lighting.TimeOfDay .. "\n```", inline = true}, {name = "Players:", value = "```\n" .. game.Players.NumPlayers .. "/" .. game.Players.MaxPlayers .. "```"}, {name = "PlaceId:", value = "```\n" .. game.PlaceId .. "```"}, {name = "Jobid:", value = "```\n" .. v157(game.JobId) .. "\n```"}, {name = "Jobid (Mobile):", value = v157(game.JobId)}}, footer = {text = "Banana Hub"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"), thumbnail = {url = "https://cdn.discordapp.com/attachments/1017024488665264218/1262729537578471504/banner_server.jpg?ex=6697a806&is=66965686&hm=e0bd7cbb8460651cc19481bf516ede631dc881b52dcebd9ab54791c37d5dc893&"}}}}
                        v183({name = "FullMoon", jobid = v157(game.JobId), Players = game.Players.NumPlayers, placeid = game.PlaceId})
                        v169(namemoon() ~= "Time To End ⛅" and "moon_log" or "fullmoon_log", v236, {enabled = true, countryCode = "VN", protoType = "http"})
                    end

                    wait(300)
                    local v237 = false

                    while true do
                        if not wait() then
                            v237 = true
                            break
                        end

                        game:GetService("Lighting"):GetAttribute("MoonPhase")

                        if not (game:GetService("Lighting"):GetAttribute("MoonPhase") ~= 5) then
                            continue
                        end

                        break
                    end

                    if not v237 then
                        continue
                    end

                    break
                end
            end)
        end

        spawn(function()
            while wait() do
                pcall(function()
                    CheckBossFinder()
                end)
            end
        end)

        function CheckNameBossData(v238)
            local v239, v240 = game.ReplicatedStorage:GetChildren()

            for v241, v242 in next, v239, v240 do
                if not ((typeof(v238) ~= "table" or not table.find(v238, v242.Name)) and v242.Name ~= v238 or not IsMobAlivez(v242)) then
                    return v242
                end
            end

            local v243, v244 = game.Workspace.Enemies:GetChildren()

            for v245, v246 in next, v243, v244 do
                if not ((typeof(v238) ~= "table" or not table.find(v238, v246.Name)) and v246.Name ~= v238 or not IsMobAlivez(v246)) then
                    return v246
                end
            end
        end
    end
end)
game:GetService("Players")

getgenv().ExploitReq = syn and syn.request or identifyexecutor() == "Fluxus" and request or http_request or http.request or requests
-- [KEY SYSTEM REMOVED] getgenv().Key check + HWID whitelist (banana-hub.xyz/api/v1/...) were here

while true do
    wait()

    if not game:IsLoaded() then
        continue
    end

    if not game.Players.LocalPlayer then
        continue
    end

    break
end

local httpService = game:GetService("HttpService")
local playersService = game:GetService("Players")
getgenv().config = getgenv().config or getgenv().tmconfig or {team = "Pirates", hpTimeout = 15, targetTimeout = 20, lowHealth = 4000, safeHealth = 4500, blackScreen = false, useSkill = false, equipPaleScarf = false, webhookurl = "", webhookEnable = false, webhookSendMinutes = 5, attackSpeed = 0.001, mode = 1, sea = 3, region = "Singapore", trans = false, bltween = true, bpsit = true, autoEatFruit = false, autoEatFruitNames = "", boostfps = false, autoV4 = false}
getgenv().config.speedcf = 1e-09
-- [patch] force normal mode: mode 2/3 = "die & respawn" self-kill loop
getgenv().config.mode = 1
-- [patch] tool that KillAura auto-equips: "Melee" (fighting style), "Blox Fruit", "Sword", "Gun", or "any" = keep equipped
local attackToolTip = tostring((getgenv().config or {}).attackTool or "Melee")
if attackToolTip == "any" then
    attackToolTip = ""
end

local function isDefaultAutoEatFruit(v327)
    if type(v327) ~= "string" or v327 == "" then
        return false
    end

    local v328 = v327:lower()
    local v329

    if not v328:find("t%-rex", 1) and not (v328:find("trex", 1) or v328:find("gas", 1)) and not v328:find("dragon", 1) and not (v328:find("kitsune", 1) or v328:find("pain", 1) or v328:find("blade", 1)) then
        v329 = false
    else
        v329 = true
    end

    return v329
end

local function getAutoEatFruitName()
    local v331 = (getgenv().config or {}).autoEatFruitNames
    local v332

    if type(v331) ~= "string" or not (0 < # v331) then
        if type(v331) ~= "table" or not (v331[1] and not (type(v331[1]) ~= "string")) or not (0 < # v331[1]) then
            v332 = nil
        else
            v332 = v331[1]
        end
    else
        v332 = v331
    end

    return v332
end

local function isAutoEatFruitMatch(v334)
    if type(v334) ~= "string" or v334 == "" then
        return false
    end

    local v335 = getAutoEatFruitName()

    if not v335 then
        return isDefaultAutoEatFruit(v334)
    end

    local v336 = (v335:match("^([^-]+)") or v335):lower()
    local v337 = v334:lower()
    local v338

    if v336 ~= "t-rex" then
        v338 = v337:find(v336, 1, true) ~= nil
    else
        v338 = v337:find("t%-rex", 1) ~= nil or v337:find("trex", 1) ~= nil
    end

    return v338
end

local function logDebug(...)
    if getgenv().BananaDebug then
        print("[BANANA]", ...)
    end
end

local function logWarn(...)
    warn("[BANANA]", ...)
end

local httpPostFn = http_request or request or HttpPost or syn.request

if not _G.ScriptExecuteCounter then
    _G.ScriptExecuteCounter = 0
end

_G.ScriptExecuteCounter = _G.ScriptExecuteCounter + 1
local sessionId = "anon_" .. tostring(_G.ScriptExecuteCounter) .. "_" .. tostring(math.floor(tick() * 1000))

task.delay(10, function()
    pcall(function()
        local v343 = {Url = "https://3thangngu.gay/api/autobounty_execute.php", Method = "POST"}
        local v344 = {}
        v344["Content-Type"] = "application/json"
        v343.Headers = v344
        v343.Body = httpService:JSONEncode({key = "", session_id = sessionId, event = "execute", total_in_session = _G.ScriptExecuteCounter})
        httpPostFn(v343)
    end)
end)

local v345
local v346

while true do
    local v347 = game:IsLoaded()
    v346 = playersService and playersService.LocalPlayer
    local v348 = v347 and v346
    v345 = v346 and (v346:FindFirstChild("PlayerGui") or v346:WaitForChild("PlayerGui", 0.5))
    local v349 = v345 and not v345:FindFirstChild("LoadingScreen")

    if v348 and v349 then
        break
    end

    task.wait(0.1)
end

local v350 = v346
local v351 = v345
local v352 = game:GetService("ReplicatedStorage")
local v353 = (getgenv().config and getgenv().config.team) == "Marines"

if v353 then
    v353 = "Marines"
else
    v353 = "Pirates"
end

coroutine.wrap(function()
    while task.wait(0.1) and not v350.Team do
        pcall(function()
            if not v351:FindFirstChild("LoadingScreen") then
                v352:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("SetTeam", v353)
            end
        end)
        pcall(function()
            local v354 = v351:FindFirstChild("Main (minimal)")

            if v354 then
                local v355 = v354:FindFirstChild("ChooseTeam")

                if v355 then
                    local v356 = v355:FindFirstChild("Container")

                    if v356 and v356:FindFirstChild(v353) then
                        local v357 = v356[v353]

                        if type(firesignal) == "function" then
                            pcall(firesignal, v357)
                        end
                    end
                end
            end
        end)
    end
end)()

local localPlayer = playersService.LocalPlayer

while true do
    local v359 = not v345:FindFirstChild("Main (minimal)")
    local v360 = localPlayer.Character ~= nil

    if v359 and v360 then
        break
    end

    if not v359 then
        while true do
            if not v360 then
                while true do
                    task.wait(0.1)
                    local v361 = not v345:FindFirstChild("Main (minimal)")
                    local v362 = localPlayer.Character ~= nil

                    if not v361 then
                        continue
                    end

                    if not v362 then
                        continue
                    end

                    break
                end

                break
            end

            task.wait(0.1)
            local v363 = not v345:FindFirstChild("Main (minimal)")
            v360 = localPlayer.Character ~= nil

            if not (v363 and v360) then
                continue
            end

            break
        end

        break
    end

    if not v360 then
        while true do
            task.wait(0.1)
            local v364 = not v345:FindFirstChild("Main (minimal)")

            if v364 and localPlayer.Character ~= nil then
                break
            end

            if v364 then
                continue
            end

            while true do
                task.wait(0.1)
                local v365 = not v345:FindFirstChild("Main (minimal)")
                local v366 = localPlayer.Character ~= nil

                if not v365 then
                    continue
                end

                if not v366 then
                    continue
                end

                break
            end

            break
        end

        break
    end

    task.wait(0.1)
end

task.spawn(function()
    pcall(function()
        local v367 = Workspace:WaitForChild("Map", 15)

        if v367 then
            local v368 = v367:FindFirstChild("WaterBase-Plane")

            if v368 and v368:IsA("BasePart") then
                v368.Size = Vector3.new(1000, 112, 1000)
            end
        end
    end)
end)
task.spawn(function()
    local v369 = tick()
    local v370

    while true do
        local v371 = localPlayer.Character
        local v372 = v371 and v371:FindFirstChild("HumanoidRootPart")

        if v372 then
            v370 = v372.Position
            break
        end

        if not (180 <= tick() - v369) then
            task.wait(1)
            continue
        end

        pcall(function()
            game:GetService("TeleportService"):TeleportReconnect()
        end)
        return 
    end

    local v373

    repeat
        local v374 = tick()
        local v375 = false

        while true do
            local v376 = v370
            local v377 = false

            while true do
                if 180 <= tick() - v374 then
                    v377 = true
                    break
                end

                task.wait(1)
                local v378 = localPlayer.Character
                v373 = v378 and v378:FindFirstChild("HumanoidRootPart")

                if not v373 then
                    continue
                end

                break
            end

            if v377 then
                break
            end

            v370 = v373.Position

            if not (v376 and not (1 < (v370 - v376).Magnitude)) then
                v375 = true
                break
            end
        end
    until not v375

    pcall(function()
        game:GetService("TeleportService"):TeleportReconnect()
    end)
end)
task.wait(0.05)

local runService = game:GetService("RunService")
local v380 = game:GetService("Debris")
local replicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TeleportService")

local v382 = game:GetService("LogService")
local v383 = game:GetService("Workspace")
local virtualInputManager = game:GetService("VirtualInputManager")
local userInputService = game:GetService("UserInputService")
local v386 = false

local function applyFpsBoost()
    local v388 = game:GetService("Lighting")
    local v389 = workspace.Terrain
    local v390 = settings():GetService("RenderSettings")
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    settings().Rendering.EditQualityLevel = Enum.QualityLevel.Level01
    workspace.StreamingEnabled = true
    v388.GlobalShadows = false
    v388.FogEnd = 9000000000
    v388.Brightness = 0
    v388.ClockTime = 12
    v388.ExposureCompensation = 0
    v388.EnvironmentDiffuseScale = 0
    v388.EnvironmentSpecularScale = 0
    v390.EagerBulkExecution = false
    v390.QualityLevel = Enum.QualityLevel.Level01
    v390.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01

    if sethiddenproperty then
        pcall(sethiddenproperty, v389, "Decoration", false)
        pcall(sethiddenproperty, v388, "Technology", Enum.Technology.Compatibility)
    end

    pcall(function()
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)
    workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled
    workspace.LevelOfDetail = Enum.ModelLevelOfDetail.Disabled
    v389.WaterWaveSize = 0
    v389.WaterWaveSpeed = 0
    v389.WaterReflectance = 0
    v389.WaterTransparency = 1
    task.defer(function()
        for v391, v392 in ipairs(v388:GetDescendants()) do
            if v392:IsA("Atmosphere") then
                v392.Density = 0
                v392.Glare = 0
                v392.Haze = 0
                v392.Offset = 0
            elseif not v392:IsA("SurfaceAppearance") and not v392:IsA("Halo") and not v392:IsA("LightEffect") and not v392:IsA("PostEffect") then
                if not (not v392:IsA("ColorCorrectionEffect") and not v392:IsA("DepthOfFieldEffect") and not v392:IsA("SunRaysEffect") and (not v392:IsA("BloomEffect") and not v392:IsA("BlurEffect") and not v392:IsA("VignetteEffect"))) then
                    v392.Enabled = false
                end
            else
                v392:Destroy()
            end
        end
    end)
    task.defer(function()
        for v393, v394 in pairs(game:GetDescendants()) do
            if not v394:IsA("Part") and not v394:IsA("UnionOperation") and not v394:IsA("MeshPart") and not v394:IsA("CornerWedgePart") and not v394:IsA("TrussPart") then
                if v394:IsA("Explosion") then
                    v394.BlastPressure = 1
                    v394.BlastRadius = 1
                    continue
                end

                if v394:IsA("BasePart") then
                    v394.Material = "SmoothPlastic"
                    v394.CastShadow = false
                    v394.Reflectance = 0
                    continue
                end

                if v394:IsA("Decal") then
                    v394.Transparency = 1
                    continue
                end

                if v394:IsA("Texture") then
                    v394.Transparency = 1
                    continue
                end

                if not v394:IsA("Highlight") and not v394:IsA("Beam") and not v394:IsA("SurfaceLight") and not v394:IsA("SpotLight") and not v394:IsA("PointLight") and not v394:IsA("ParticleEmitter") and not v394:IsA("Sparkles") and not v394:IsA("Smoke") and not v394:IsA("Trail") and not v394:IsA("Fire") then
                    if not v394:IsA("Accessory") and not v394:IsA("Clothing") and not v394:IsA("ShirtGraphic") then
                        continue
                    end

                    v394:Destroy()
                    continue
                end

                v394.Enabled = false
                continue
            end

            v394.Material = "SmoothPlastic"
            v394.Reflectance = 0
            pcall(function()
                v394.TextureID = 10385902758728956
            end)
        end
    end)
end

if (getgenv().config or {}).boostfps then
    task.spawn(function()
        pcall(applyFpsBoost)
    end)
end

task.spawn(function()
    local v395
    local v396

    while true do
        task.wait(1)
        local v397 = getgenv().config

        if not v397 then
            continue
        end

        if not v397.autoV4 then
            continue
        end

        local v398 = workspace:FindFirstChild("Characters")
        local v399 = v398 and v398:FindFirstChild(localPlayer.Name)

        if not v399 then
            continue
        end

        while true do
            v396 = v399:FindFirstChild("RaceEnergy")
            v395 = v399:FindFirstChild("RaceTransformed")

            if v396 and v395 then
                break
            end

            while true do
                task.wait(1)
                local v400 = getgenv().config

                if not v400 then
                    continue
                end

                if not v400.autoV4 then
                    continue
                end

                local v401 = workspace:FindFirstChild("Characters")
                v399 = v401 and v401:FindFirstChild(localPlayer.Name)

                if v399 then
                    break
                end
            end
        end

        local v402 = v396.Value

        if type(v402) ~= "number" or (v402 < 0.93 or v395.Value ~= false) then
            continue
        end

        if pcall(function()
            local v403 = localPlayer.Backpack:FindFirstChild("Awakening")

            if not (v403 and v403:FindFirstChild("RemoteFunction")) then
                error("no aw bp")
            end

            v403.RemoteFunction:InvokeServer(true)
        end) then
            continue
        end

        pcall(function()
            local v404 = localPlayer.Character
            local v405 = v404 and v404:FindFirstChild("Awakening")

            if v405 and v405:FindFirstChild("RemoteFunction") then
                v405.RemoteFunction:InvokeServer(true)
            end
        end)
    end
end)

local function isSecurityKickMessage(v407)
    if type(v407) ~= "string" then
        return false
    end

    local v408 = v407:lower()
    return (v408:find("security kick, please rejoin", 1, true) or v408:find("server kick message:", 1, true) and v408:find("security kick", 1, true) or v408:find("security kick", 1, true) and v408:find("rejoin", 1, true) or v408:find("error code: 267", 1, true) and v408:find("security kick", 1, true)) and true or false
end

v382.MessageOut:Connect(function(v409)
    if isSecurityKickMessage(v409) and not v386 then
        v386 = true
        task.spawn(function()
            while not pcall(function()
                game:GetService("TeleportService"):TeleportReconnect()
            end) do
                task.wait(0.1)
            end

            v386 = false
        end)
    end
end)

local v410 = localPlayer.Character
local playerGui = localPlayer:WaitForChild("PlayerGui")
local teamName = (getgenv().config and getgenv().config.team) == "Marines"

if teamName then
    teamName = "Marines"
else
    teamName = "Pirates"
end

local isHunting = false -- declared before first use (Heartbeat guard below reads it)
runService.Heartbeat:Connect(function()
    if true then -- [patch] anti-fall guard always on (was: only when not hunting)
        local v413 = workspace:FindFirstChild("Characters")
        local v414 = v413 and v413:FindFirstChild(localPlayer.Name) or localPlayer.Character
        local v415 = v414 and v414:FindFirstChild("HumanoidRootPart")

        if v415 then
            local v416 = v415.Position

            if v416.Y < 3 then
                local v417 = Instance.new("BodyPosition")
                v417.Position = Vector3.new(v416.X, 2, v416.Z)
                v417.MaxForce = Vector3.new(0, 100000, 0)
                v417.P = 10000
                v417.Parent = v415
                v380:AddItem(v417, 0.1)
            end
        end
    end
end)

local v418 = localPlayer:GetAttribute("ExactLocation")
_G.needEatFruitAfterHydra = false

local function isCurrentFruitInAutoEatList()
    local v420, v421 = pcall(function()
        return localPlayer.Data and localPlayer.Data.DevilFruit and localPlayer.Data.DevilFruit.Value
    end)
    return v420 and v421 and type(v421) == "string" and isAutoEatFruitMatch(v421) and true or false
end

if v418 ~= "Hydra Island" and v418 ~= "Submerged Island" and not isCurrentFruitInAutoEatList() then
    local v422 = replicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    local v423 = workspace:WaitForChild("_WorldOrigin", 20):WaitForChild("PlayerSpawns"):WaitForChild(teamName)
    local v424 = Vector3.new(0, 0, 0)
    local v425 = localPlayer:GetAttribute("ExactLocation")

    if v425 ~= "Hydra Island" and v425 ~= "Submerged Island" then
        if not isCurrentFruitInAutoEatList() then
            _G.needEatFruitAfterHydra = true
        end

        while true do
            local v426 = localPlayer.Character

            if v426 and v426:FindFirstChild("HumanoidRootPart") then
                local v427 = v426.HumanoidRootPart.Position
                local v428 = v426:GetAttribute("SpawnPoint")
                local v429 = math.huge
                local v430 = ipairs
                local v431 = v423
                local v432 = v423.GetChildren
                local v433 = false
                local v434 = false
                local v435

                repeat
                    local v436, v437, v438 = v430(v432(v431))
                    local v439 = 0

                    for v440, v441 in v436, v437, v438 do
                        local v442

                        if v439 == 0 then
                            local v443 = v441:FindFirstChild("Part")

                            if not v443 then
                                continue
                            end

                            local v444 = (v424 - v427).Magnitude
                            local v445 = (v443.Position - v427).Magnitude
                            v442 = (v443.Position - v424).Magnitude

                            if not (3000 <= v444) then
                                continue
                            end

                            if v441.Name == v428 or not (v445 <= 10000) or not (v442 < v429) then
                                continue
                            end
                        else
                            local v446 = v441:FindFirstChild("Part")

                            if not v446 then
                                v439 = 1
                                continue
                            end

                            local v447 = (v424 - v427).Magnitude
                            local v448 = (v446.Position - v427).Magnitude
                            v442 = (v446.Position - v424).Magnitude

                            if not (3000 <= v447) then
                                v439 = 1
                                continue
                            end

                            if v441.Name == v428 or not (v448 <= 10000) or not (v442 < v429) then
                                v439 = 1
                                continue
                            end
                        end

                        v429 = v442
                        v435 = v441
                        v439 = 1
                    end

                    if v439 == 0 or not v435 then
                        task.wait(0.35)
                        local v449 = localPlayer:GetAttribute("ExactLocation")

                        if not (v449 ~= "Hydra Island" and v449 ~= "Submerged Island") then
                            break
                        end

                        if isCurrentFruitInAutoEatList() then
                            v434 = true
                            break
                        end

                        _G.needEatFruitAfterHydra = true
                        v433 = true
                        break
                    end

                    local v450 = v426:FindFirstChildOfClass("Humanoid")

                    if v450 then
                        v450:ChangeState(15)
                    end

                    v422:InvokeServer("SetLastSpawnPoint", v435.Name)
                    local v451 = false

                    while true do
                        task.wait(0.35)
                        local v452 = localPlayer:GetAttribute("ExactLocation")

                        if not (v452 ~= "Hydra Island" and v452 ~= "Submerged Island") then
                            break
                        end

                        if not isCurrentFruitInAutoEatList() then
                            _G.needEatFruitAfterHydra = true
                        end

                        v426 = localPlayer.Character

                        if v426 and v426:FindFirstChild("HumanoidRootPart") then
                            v427 = v426.HumanoidRootPart.Position
                            v428 = v426:GetAttribute("SpawnPoint")
                            v429 = math.huge
                            v435 = nil
                            v430 = ipairs
                            v431 = v423
                            v432 = v423.GetChildren
                            v432(v423)
                            v451 = true
                            break
                        end

                        v427 = task.wait
                        v427(0.2)
                    end
                until not v451

                if v433 then
                    continue
                end

                if not v434 then
                    break
                end

                continue
            end

            task.wait(0.2)
            task.wait(0.35)
            local v453 = localPlayer:GetAttribute("ExactLocation")

            if not (v453 ~= "Hydra Island" and v453 ~= "Submerged Island") then
                break
            end

            if isCurrentFruitInAutoEatList() then
                continue
            end

            _G.needEatFruitAfterHydra = true
        end
    end
end

local function getConfig(v455, v456)
    local v457

    repeat
        if v455 ~= "speedcf" then
            if getgenv().config and getgenv().config[v455] ~= nil then
                local v458 = getgenv().config[v455]

                if v455 ~= "mode" or type(v458) ~= "number" then
                    return v458
                end

                if v458 ~= 3 then
                    if v458 ~= 1 and v458 ~= 2 then
                        v458 = 1
                    end
                else
                    v458 = 2
                end

                return v458
            end

            if v455 ~= "mode" or type(v456) ~= "number" then
                v457 = v456
            elseif v456 ~= 3 then
                if not (v456 ~= 1 and v456 ~= 2) then
                    v457 = v456
                    break
                end

                v457 = 1
            else
                v457 = 2
            end
        else
            v457 = 1e-09
        end
    until true

    return v457
end

local function isTargetOutOfReach(v460, v461)
    if type(v460) ~= "number" or type(v461) ~= "number" or v460 <= 0 or v461 <= 0 then
        return false
    end

    local v462 = math.floor(v460 * 0.75)

    if 2800 <= v460 then
        v462 = 2100
    end

    return v461 >= v462
end

getConfig("hpTimeout", 15)
getConfig("belowMode", false)

local v464 = false
local noclipEnabled = false
local lastTargetDistance = 0
local v467 = false
local v468 = {}
local targetProgress = {}
local v470 = {}
local tpCore = {}
local tpTarget

local function tpCoreStep()
    if tpTarget then
        local v474 = localPlayer.Character

        if v474 and v474.Parent then
            local v475 = v474:FindFirstChild("HumanoidRootPart")

            if v475 and v475.Parent then
                local v476 = playersService:FindFirstChild(tpTarget)

                if v476 and v476:IsA("Player") then
                    local v477 = v476.Character

                    if v477 and v477.Parent then
                        local v478 = v477:FindFirstChild("UpperTorso") or v477:FindFirstChild("HumanoidRootPart")

                        if v478 and v478.Parent then
                            pcall(function()
                                if not v470[tpTarget] then
                                    v470[tpTarget] = {positions = {}, timestamps = {}}
                                end

                                local v479 = v470[tpTarget]
                                local v480 = tick()
                                local v481 = v478.Position
                                table.insert(v479.positions, v481)
                                table.insert(v479.timestamps, v480)

                                while 3 < # v479.positions do
                                    table.remove(v479.positions, 1)
                                    table.remove(v479.timestamps, 1)
                                end

                                local v482 = v481

                                if 2 <= # v479.positions then
                                    local v483 = Vector3.new(0, 0, 0)
                                    local v484 = 0

                                    for v485 = 2, # v479.positions, 1 do
                                        local v486 = v479.positions[v485] - v479.positions[v485 - 1]
                                        local v487 = v479.timestamps[v485] - v479.timestamps[v485 - 1]

                                        if 0 < v487 then
                                            v483 = v483 + v486
                                            v484 = v484 + v487
                                        end
                                    end

                                    if 0 < v484 then
                                        v482 = v481 + v483 / v484 * 0.3
                                    end
                                end

                                v475.CFrame = CFrame.new(v482) * CFrame.new(0, 12, 0)
                            end)
                        end
                    end
                end
            end
        end
    end
end

local tpStepConnection

tpCore.SetTarget = function(v489)
    logDebug("TPCore SetTarget " .. tostring(v489))

    if not v489 then
        tpTarget = nil

        if tpStepConnection then
            tpStepConnection:Disconnect()
            tpStepConnection = nil
        end
    else
        if tpTarget ~= v489 then
            v470[v489] = nil
        end

        tpTarget = v489

        if tpStepConnection then
            tpStepConnection:Disconnect()
            tpStepConnection = nil
        end

        tpStepConnection = runService.Stepped:Connect(tpCoreStep)
    end
end

tpCore.Stop = function()
    logDebug("TPCore Stop")
    tpCore.SetTarget(nil)
    v470 = {}
end

task.spawn(function()
    while true do
        task.wait(5)

        if not tpTarget then
            v470 = {}
            continue
        end

        for v490, v491 in pairs(v470) do
            if v490 ~= tpTarget then
                v470[v490] = nil
            end
        end
    end
end)

local v492 = false
local v493 = false
local v494 = false

getConfig("targetTimeout", 60)

if makefolder then
    pcall(function()
        if not isfolder("3tnbounty") then
            makefolder("3tnbounty")
        end
    end)
end

local blacklistFile = "3tnbounty" .. "/BloxFruits_Blacklist_" .. localPlayer.Name .. ".json"

coroutine.wrap(function()
    local v496 = getConfig("team", "Pirates")

    if v496 ~= "Marines" then
        v496 = "Pirates"
    end

    while task.wait(3) do
        pcall(function()
            local v497 = localPlayer.Team

            if v497 and v497.Name ~= v496 then
                replicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", v496)
            end
        end)
    end
end)()

local function loadBlacklist()
    logDebug("loadBlacklist")

    if isfile and isfile(blacklistFile) then
        local v499, v500 = pcall(function()
            return httpService:JSONDecode(readfile(blacklistFile))
        end)

        if v499 and type(v500) == "table" then
            local v501 = os.time()
            local v502 = {}

            for v503, v504 in pairs(v500) do
                if v501 < v504 then
                    v502[v503] = v504
                end
            end

            return v502
        end

        logWarn("loadBlacklist decode failed or not table")
    else
        logDebug("loadBlacklist no file using empty")
    end

    return {}
end

local function saveBlacklist(v506)
    logDebug("saveBlacklist")

    if not writefile then
        logWarn("saveBlacklist no writefile")
    else
        pcall(function()
            writefile(blacklistFile, httpService:JSONEncode(v506))
        end)
    end
end

local blacklist = loadBlacklist()

local function addToBlacklist(v509)
    logDebug("addToBlacklist " .. tostring(v509))
    blacklist[v509] = os.time() + 1800
    saveBlacklist(blacklist)
end

local function isBlacklisted(v511)
    logDebug("isBlacklisted " .. tostring(v511))
    local v512 = blacklist[v511]
    local v513

    if not v512 then
        v513 = false
    elseif os.time() < v512 then
        v513 = true
    else
        blacklist[v511] = nil
        saveBlacklist(blacklist)
        v513 = false
    end

    return v513
end

task.spawn(function()
    while true do
        task.wait(300)
        blacklist = {}
        saveBlacklist(blacklist)
    end
end)

local v514 = {}
local lastPlayerListCheck = 0

local function loadPlayerList()
    logDebug("LoadPlayerList")

    if not (os.clock() - lastPlayerListCheck < 3) then
        lastPlayerListCheck = os.clock()
        v514 = {}

        if isfile and isfile("3tnbounty/player_list.json") then
            local v517, v518 = pcall(function()
                return httpService:JSONDecode(readfile("3tnbounty/player_list.json"))
            end)

            if v517 and type(v518) == "table" then
                for v519, v520 in ipairs(v518) do
                    if not (type(v520) ~= "string" or not (v520 ~= "")) then
                        v514[v520] = true
                    end
                end
            else
                logWarn("LoadPlayerList decode failed")
            end
        end
    end

    return v514
end

;(function()
    logDebug("RegisterSelf")
    local v521 = localPlayer.Name
    local v522 = false
    local v523
    local v524

    repeat
        if v521 and v521 ~= "" then
            if writefile then
                v523 = {}

                if not isfile("3tnbounty/player_list.json") then
                    v522 = true
                    break
                end

                local v525, v526 = pcall(function()
                    return httpService:JSONDecode(readfile("3tnbounty/player_list.json"))
                end)

                if not (v525 and type(v526) == "table") then
                    v522 = true
                    break
                end

                v523 = v526
                v522 = true
                break
            end

            v524 = "RegisterSelf no writefile"
        else
            v524 = "RegisterSelf no player name"
        end
    until true

    if v522 then
        for v527, v528 in ipairs(v523) do
            if v528 == v521 then
                logDebug("RegisterSelf already in list")
                return 
            end
        end

        v523[# v523 + 1] = v521
        pcall(function()
            writefile("3tnbounty/player_list.json", httpService:JSONEncode(v523))
        end)
        logDebug("RegisterSelf written")
        return 
    end

    logWarn(v524)
end)()

local v529 = "3tnbounty" .. "/BloxFruits_TimeTracker_" .. localPlayer.Name .. ".json"

os.time()

local timeData = (function()
    logDebug("loadTimeData")

    if isfile and isfile(v529) then
        local v530, v531 = pcall(function()
            return httpService:JSONDecode(readfile(v529))
        end)

        if v530 and type(v531) == "table" then
            return v531
        end

        logWarn("loadTimeData decode failed")
    end

    return {TotalElapsed = 0, LastSaved = os.time()}
end)()

local function saveTimeData()
    if not writefile then
        logWarn("saveTimeData no writefile")
    else
        pcall(function()
            writefile(v529, httpService:JSONEncode(timeData))
        end)
    end
end

local function formatDuration(v535)
    return string.format("%02d:%02d:%02d", math.floor(v535 / 3600), math.floor(v535 % 3600 / 60), v535 % 60)
end

task.spawn(function()
    while task.wait(1) do
        timeData.TotalElapsed = timeData.TotalElapsed + 1
        saveTimeData()
    end
end)

local v536 = "3tnbounty" .. "/BloxFruits_BountyTracker_" .. localPlayer.Name .. ".json"
local bountyData = (function()
    logDebug("loadBountyData")

    if isfile and isfile(v536) then
        local v537, v538 = pcall(function()
            return httpService:JSONDecode(readfile(v536))
        end)

        if v537 and type(v538) == "table" then
            return v538
        end

        logWarn("loadBountyData decode failed")
    end

    return {InitialBounty = nil}
end)()

local function saveBountyData()
    if not writefile then
        logWarn("saveBountyData no writefile")
    else
        pcall(function()
            writefile(v536, httpService:JSONEncode(bountyData))
        end)
    end
end

local function getBounty()
    local v542, v543 = pcall(function()
        return localPlayer.leaderstats["Bounty/Honor"].Value
    end)

    if not v542 then
        logWarn("getCurrentBounty failed " .. tostring(v543))
    end

    return v542 and v543 or 0
end

local lastBountyValue

task.spawn(function()
    localPlayer:WaitForChild("leaderstats", 10)
    task.wait(1)
    local v545 = getBounty()
    lastBountyValue = v545

    if bountyData.InitialBounty == nil then
        bountyData.InitialBounty = v545
        saveBountyData()
    end
end)

local function formatNumber(v547)
    local v548 = tostring(v547)

    repeat
        local v549, v550 = string.gsub(v548, "^(-?%d+)(%d%d%d)", "%1,%2")
        v548 = v549
        k = v550
    until not (k ~= 0)

    return v548
end

local commFRemote = replicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

task.spawn(function()
    local v552 = getgenv().config
    local v553 = false
    local v554
    local v555

    repeat
        if v552 and getgenv().config.equipPaleScarf then
            v555 = localPlayer:WaitForChild("Backpack", 10)

            if v555 then
                local v556, v557 = pcall(function()
                    return commFRemote:InvokeServer("getInventory")
                end)
                v554 = v556 and v557

                if not v554 then
                    v553 = true
                    break
                end

                if httpService:JSONEncode(v557) then
                    v553 = true
                    break
                end

                v554 = tostring(v557)
                v553 = true
            end
        end
    until true

    if v553 then
        if not v554 then
            v554 = ""
        end

        if v554:find("Pale Scarf") then
            while not v555:FindFirstChild("Pale Scarf") do
                pcall(function()
                    replicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("LoadItem", "316fdac85fb14308a2093c90e748720e")
                end)
                task.wait(1.5)
            end
        end
    end
end)
task.spawn(function()
    local v558 = getConfig("sea", 1)

    if v558 ~= 2 and v558 ~= 3 then
        return 
    end

    local playerGuiWait = localPlayer:WaitForChild("PlayerGui")
    local v560 = {}
    v560[79091703265657] = true
    v560[4442272183] = true
    local v561 = {}
    v561[100117331123089] = true
    v561[7449423635] = true

    local function waitGuiAndInvoke(v563)
        while playerGuiWait:FindFirstChild("Main (minimal)") do
            task.wait(1)
        end

        repeat
            local v565 = pcall(function()
                local v564 = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_", 5)

                if v564 then
                    v564:InvokeServer(v563)
                end
            end)
            local v566 = false

            while true do
                if not v565 then
                    task.wait(1)
                end

                if v565 then
                    break
                end

                if playerGuiWait:FindFirstChild("Main (minimal)") then
                    continue
                end

                v566 = true
                break
            end
        until not v566
    end

    while true do
        local v567 = game.PlaceId

        if not playerGuiWait:FindFirstChild("Main (minimal)") then
            if v558 ~= 2 or v560[v567] then
                if not (v558 ~= 3 or v561[v567]) then
                    waitGuiAndInvoke("TravelZou")
                end
            else
                waitGuiAndInvoke("TravelDressrosa")
            end
        end

        task.wait(2)
    end
end)

local defaultEatFruitList = {"T-Rex-T-Rex", "Gas-Gas", "Dragon-Dragon", "Kitsune-Kitsune", "Pain-Pain", "Blade-Blade"}
local devilFruitValue = localPlayer:WaitForChild("Data", 10):WaitForChild("DevilFruit")

local function getFruitImageUrl(v571)
    local v572 = tostring(v571 or ""):lower()
    local v573

    if v572:find("kitsune") then
        v573 = "https://gametimes.com.br/wp-content/uploads/2023/12/Kitsune-Blox-Fruits.jpg"
    elseif v572:find("pain") then
        v573 = "https://static.deltiasgaming.com/2025/09/Untitled-1-Recovered.jpg"
    elseif v572:find("blade") then
        v573 = "https://i.ytimg.com/vi/4N_nVFeGw9o/maxresdefault.jpg"
    elseif not v572:find("t%-rex") and not v572:find("trex") then
        if v572:find("gas") then
            v573 = "https://freetoplayer.com/wp-content/uploads/2024/12/Blox-Fruits-Gas-Fruit-Showcase.jpg"
        else
            v572:find("dragon")
            v573 = "https://beebom.com/wp-content/uploads/2025/01/Dragon-Fruit-East-and-West-Form-Blox-Fruits.jpg?resize=1200%2C720&quality=75&strip=all"
        end
    else
        v573 = "https://i.ytimg.com/vi/FFaRIB0VNDc/maxresdefault.jpg"
    end

    return v573
end

local function sendBountyWebhook()
    local v575 = getgenv().config or {}
    local v576 = type(v575.webhookurl) == "string" and v575.webhookurl or type(v575.webhookUrl) == "string" and v575.webhookUrl or ""

    if v575.webhookEnable and 10 < # v576 then
        local v586, v587 = pcall(function()
            local v577 = localPlayer.Name or "—"
            local v578 = devilFruitValue.Value or "—"
            local v579 = getBounty()
            local v580 = 0

            if bountyData.InitialBounty then
                v580 = v579 - bountyData.InitialBounty
            end

            local v581 = "—"

            if type(timeData.TotalElapsed) == "number" then
                v581 = formatDuration(timeData.TotalElapsed)
            end

            local v582 = getFruitImageUrl(v578)
            local v583 = {username = "BANANA CAT HUB", avatar_url = "https://cdn.discordapp.com/attachments/1360243547131088976/1492848207368028330/il_fullxfull.5143350608_f0ww.png?ex=69dcd2bc&is=69db813c&hm=6c696b4c17054451278e019ad6c22b87b50c4a6a7acfa4411d2a81a2e8156e25&", embeds = {{type = "rich", author = {name = "BANANA CAT HUB", icon_url = "https://cdn.discordapp.com/attachments/1360243547131088976/1492848207368028330/il_fullxfull.5143350608_f0ww.png?ex=69dcd2bc&is=69db813c&hm=6c696b4c17054451278e019ad6c22b87b50c4a6a7acfa4411d2a81a2e8156e25&"}, title = "Bounty Webhook", color = tonumber("E8A317", 16), image = {url = v582}, fields = {{name = "Player", value = "||" .. v577 .. "||", inline = false}, {name = "Fruit", value = "```\n" .. tostring(v578) .. "\n```", inline = false}, {name = "Current Bounty", value = "```\n" .. formatNumber(v579) .. "\n```", inline = true}, {name = "Total Earn", value = "```\n" .. formatNumber(v580) .. "\n```", inline = true}, {name = "Total Elapse", value = "```\n" .. v581 .. "\n```", inline = true}}, footer = {text = "Made by BananaCat Hub ", icon_url = "https://cdn.discordapp.com/attachments/1360243547131088976/1492848207368028330/il_fullxfull.5143350608_f0ww.png?ex=69dcd2bc&is=69db813c&hm=6c696b4c17054451278e019ad6c22b87b50c4a6a7acfa4411d2a81a2e8156e25&"}, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")}}}
            local v584 = {Url = v576, Method = "POST"}
            local v585 = {}
            v585["Content-Type"] = "application/json"
            v584.Headers = v585
            v584.Body = httpService:JSONEncode(v583)
            httpPostFn(v584)
        end)

        if not v586 then
            logWarn("send3TNWebhook error: " .. tostring(v587))
        end
    end
end

task.spawn(function()
    _G.webhookLastSentTime = _G.webhookLastSentTime or 0

    while true do
        task.wait(30)
        local v588 = getgenv().config or {}
        local v589 = type(v588.webhookurl) == "string" and v588.webhookurl or type(v588.webhookUrl) == "string" and v588.webhookUrl or ""

        if not (v588.webhookEnable and 10 < # v589) then
            continue
        end

        local v590 = (type(v588.webhookSendMinutes) == "number" and math.max(1, v588.webhookSendMinutes) or 5) * 60
        local v591 = tick()

        if not (v590 <= v591 - _G.webhookLastSentTime) then
            continue
        end

        sendBountyWebhook()
        _G.webhookLastSentTime = v591
    end
end)

local function parseFruitList(v593)
    if type(v593) ~= "string" then
        return {}
    end

    local v594 = v593:lower()
    local v595

    if not v594:find("t%-rex") and not v594:find("trex") then
        local v596

        if v594:find("gas") then
            v595 = table.create(1)
            v596 = "gas"
        elseif v594:find("dragon") then
            v595 = table.create(1)
            v596 = "dragon"
        elseif v594:find("kitsune") then
            v595 = table.create(1)
            v596 = "kitsune"
        elseif v594:find("pain") then
            v595 = table.create(1)
            v596 = "pain"
        else
            if not v594:find("blade") then
                local v597 = v593:match("^([^-]+)")
                return v597 and {v597:lower()} or {v594}
            end

            v595 = table.create(1)
            v596 = "blade"
        end

        v595[1] = v596
    else
        v595 = {"t-rex", "trex"}
    end

    return v595
end

local function collectFruitNames(v599)
    local v600 = {}
    local v601 = {}

    local function v602(v603)
        if not (type(v603) ~= "string" or not (v603 ~= "") or v601[v603]) then
            v601[v603] = true
            table.insert(v600, v603)
        end
    end

    v602(v599 .. " Fruit")
    v602(v599)
    local v604 = v599:match("^([^-]+%-[^-]+)")

    if v604 then
        v602(v604 .. " Fruit")
        v602(v604)
    end

    local v605 = v599:match("^([^-]+)")

    if v605 then
        v602(v605 .. " Fruit")
        v602(v605)
    end

    return v600
end

local function findFruitItem(v607, v608)
    if not v607 then
        return nil
    end

    for v609, v610 in ipairs(collectFruitNames(v608)) do
        local v611 = v607:FindFirstChild(v610)

        if v611 and v611:IsA("Tool") then
            return v611
        end
    end

    local v612 = parseFruitList(v608)

    for v613, v614 in ipairs(v607:GetChildren()) do
        if v614:IsA("Tool") then
            local v615 = tostring(v614.Name):lower()

            for v616, v617 in ipairs(v612) do
                if v615:find(v617, 1, true) then
                    return v614
                end
            end
        end
    end

    return nil
end

local function loadFruit(v619)
    logDebug("LoadFruit " .. tostring(v619))
    return pcall(function()
        commFRemote:InvokeServer("LoadFruit", v619)
    end)
end

local function equipFruitTool(v621)
    logDebug("EquipFruitTool " .. tostring(v621))
    local v622 = localPlayer.Character
    local v623 = v622 and v622:FindFirstChildOfClass("Humanoid")

    if not v623 then
        logWarn("EquipFruitTool no humanoid")
        return nil
    end

    local v624 = findFruitItem(localPlayer.Backpack, v621)
    local v625

    if v624 then
        v623:EquipTool(v624)
        v625 = v624
    else
        logWarn("EquipFruitTool no tool in backpack for " .. tostring(v621))
        v625 = nil
    end

    return v625
end

local function eatFruit(v627)
    logDebug("EatFruit " .. tostring(v627))
    loadFruit(v627)
    local v628 = localPlayer:FindFirstChild("Backpack")

    for v629 = 1, 30, 1 do
        local v630 = localPlayer.Character
        local v631 = findFruitItem(v628, v627)
        local v632 = v630 and findFruitItem(v630, v627)

        if not (not v631 and not v632) then
            break
        end

        task.wait(0.2)
    end

    local v633 = localPlayer.Character

    if not v633 then
        logWarn("EatFruit no character")
        return false
    end

    local v634 = findFruitItem(v633, v627)

    if v634 and v634:FindFirstChild("EatRemote") then
        pcall(function()
            v634.EatRemote:InvokeServer()
        end)
        return true
    end

    local v635 = equipFruitTool(v627)
    local v636

    if not v635 then
        v636 = "EatFruit equip failed"
    else
        task.wait(0.5)
        local v637 = findFruitItem(localPlayer.Character or v633, v627) or v635

        if v637 and v637:FindFirstChild("EatRemote") then
            pcall(function()
                v637.EatRemote:InvokeServer()
            end)
            return true
        end

        v636 = "EatFruit eat remote not found"
    end

    logWarn(v636)
    return false
end

local function fruitNameEquals(v639, v640)
    local v641

    if type(v639) ~= "string" or type(v640) ~= "string" then
        v641 = false
    else
        if v640 ~= "T-Rex-T-Rex" then
            local v642 = v640:match("^([^-]+%-[^-]+)")
            local v643

            if not v642 then
                v643 = false
            else
                v643 = string.find(v639, v642, 1, true) ~= nil
            end

            return v643
        end

        v641 = v639:find("T%-Rex", 1) ~= nil or v639:find("T-Rex", 1, true) ~= nil
    end

    return v641
end

local function getAutoEatFruitTarget()
    local v645 = getgenv().config or {}

    if not v645.autoEatFruit then
        return nil
    end

    local v646 = v645.autoEatFruitNames
    local v647
    local v648

    if type(v646) ~= "string" or not (0 < # v646) then
        if type(v646) ~= "table" or not (v646[1] and not (type(v646[1]) ~= "string")) or not (0 < # v646[1]) then
            return defaultEatFruitList
        end

        v648 = table.create(1)
        v647 = v646[1]
    else
        v648 = table.create(1)
        v647 = v646
    end

    v648[1] = v647
    return v648
end

local v649 = devilFruitValue and devilFruitValue.Value or ""
local v650 = localPlayer:GetAttribute("ExactLocation")
local v651 = localPlayer:GetAttribute("CurrentLocation")
local v652 = v650 == "Hydra Island" or v650 == "Submerged Island" or (v651 == "Hydra Island" or v651 == "Submerged Island")
local v653 = false
local v654

repeat
    if v652 and getgenv().config and getgenv().config.autoEatFruit and not isAutoEatFruitMatch(v649) then
        local v655, v656 = pcall(function()
            return commFRemote:InvokeServer("getInventory")
        end)
        v654 = v655 and v656

        if not v654 then
            v653 = true
            break
        end

        if httpService:JSONEncode(v656) then
            v653 = true
            break
        end

        v654 = tostring(v656)
        v653 = true
    end
until true

local v657
local playerSpawns
local v659
local v660
local v661
local v662
local v663
local v664
local v665
local v666
local v667
local v668
local playerCountRank
local regionMatches
local pickServersFromList
local hopToNewServer
local isHopping
local escapeUpward
local cleanupEscape
local stopHuntEscape
local serverHop
local checkAndHopIfTooManyFromList
local startKeySpam
local autoUpgradeDevilFruit
local getMyDevilFruit
local isKitsuneOrControl
local hasBloxFruitEquipped
local islandNames
local isPlayerInCombat
local isTargetInBlacklistedLocation
local v687
local v688
local v689
local v690
local v691
local killAuraConfig, KillAura, killAura
local disableNoclip, cleanupStub1, cleanupStub2
local enableNoclip
local getLevel
local getPlayerHealth
local getMyHealth
local setCharacterY
local getPlayerHRP
local getTargetAimPosition
local getPlayerPosition
local isTargetValid
local getDistanceToPlayer
local v705
local clearTargetState
local clearMobCache
local getKenDodgesLeft
local checkTargetTimeout
local findValidTarget
local findPlayerByName
local resetAllState
local stopMainLoop
local mainLoopPaused
local startMainLoop
local startHunting
local stopHunting
local hudGui
local hudBlur
local hudVisible
local v721
local v722
local showHud
local hideHud
local currentTarget
local currentTargetName
local noclipConnection
local mainLoopConnection
local v729
local v730

if v653 then
    if not v654 then
        v654 = ""
    end

    local v731 = {}
    local v732 = getAutoEatFruitName()

    if v732 then
        table.insert(v731, v732)
    end

    for v733, v734 in ipairs(defaultEatFruitList) do
        if v734 ~= v732 then
            table.insert(v731, v734)
        end
    end

    for v735, v736 in ipairs(v731) do
        if fruitNameEquals(v654, v736) then
            for v737, v738 in ipairs(v731) do
                if fruitNameEquals(v654, v738) then
                    eatFruit(v738)
                    break
                end
            end

            task.wait(0.3)
            task.spawn(function()
                logDebug("runAutoEatFruitLoop")
                local v739 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
                local v740 = v739:WaitForChild("Humanoid")
                localPlayer.CharacterAdded:Connect(function(v741)
                    v739 = v741
                    v740 = v741:WaitForChild("Humanoid")
                end)

                while task.wait(2) do
                    local v742 = getAutoEatFruitTarget()

                    if not v742 then
                        task.wait(3)
                        continue
                    end

                    local v743
                    local v744

                    if isAutoEatFruitMatch(devilFruitValue.Value or "") then
                        v744 = task.wait
                        v743 = 5
                    else
                        v739 = localPlayer.Character
                        v740 = v739 and v739:FindFirstChildOfClass("Humanoid")

                        if v739 and v740 then
                            for v745, v746 in ipairs(v742) do
                                local v747 = findFruitItem(v739, v746)
                                local v748 = v746
                                local v749 = findFruitItem(localPlayer.Backpack, v746)

                                if not v747 and not v749 then
                                    v748 = v746
                                    eatFruit(v746)
                                else
                                    if not v747 then
                                        if not v749 then
                                            continue
                                        end

                                        v748 = v746
                                        local v750 = equipFruitTool(v746)

                                        if not v750 then
                                            break
                                        end

                                        task.wait(0.5)
                                        v748 = findFruitItem(localPlayer.Character or v739, v746) or v750

                                        if not v748 then
                                            break
                                        end

                                        if not v748:FindFirstChild("EatRemote") then
                                            break
                                        end

                                        pcall(function()
                                            v748.EatRemote:InvokeServer()
                                        end)
                                        task.wait(3)
                                        break
                                    end

                                    v748 = v747

                                    if not v747:FindFirstChild("EatRemote") then
                                        break
                                    end

                                    function v748()
                                        v747.EatRemote:InvokeServer()
                                    end

                                    pcall(v748)
                                end

                                v748 = 3
                                task.wait(3)
                                break
                            end

                            continue
                        end

                        v744 = task.wait
                        v743 = 1
                    end

                    v744(v743)
                end
            end)
            ;(function()
                logDebug("loadVisitedServers")
                local v751, v752 = pcall(function()
                    if isfile and isfile("3tnbounty/BloxFruits_VisitedServers.json") then
                        return httpService:JSONDecode(readfile("3tnbounty/BloxFruits_VisitedServers.json"))
                    end

                    return {}
                end)

                if v751 and type(v752) == "table" then
                    local v753 = os.date("!*t").hour
                    return v752.hour and v752.hour ~= v753 and {hour = v753, servers = {}} or v752
                end

                logWarn("loadVisitedServers failed using empty")
                return {hour = os.date("!*t").hour, servers = {}}
            end)()
            playerSpawns = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PlayerSpawns") and workspace._WorldOrigin.PlayerSpawns:FindFirstChild(getConfig("team", "Pirates") == "Marines" and "Marines" or "Pirates")

            function v659()
                local v754 = localPlayer:FindFirstChild("PlayerGui")

                if not v754 then
                    return false
                end

                local v755 = v754:FindFirstChild("Main")

                if not v755 then
                    return false
                end

                local v756 = v755:FindFirstChild("BottomHUDList")

                if not v756 then
                    return false
                end

                local v757 = v756:FindFirstChild("InCombat")
                local v758

                if not v757 or not v757.Visible or not v757:IsA("TextLabel") or not (v757.Text and string.find(v757.Text, "risk")) then
                    v758 = false
                else
                    v758 = true
                end

                return v758
            end

            function v660(v759)
                local v760 = localPlayer.Character

                if v760 and v760:FindFirstChild("HumanoidRootPart") then
                    local v761 = v760.HumanoidRootPart.Position
                    local v762 = v760:GetAttribute("SpawnPoint")
                    local v763 = (v759 - v761).Magnitude

                    if v763 < 3000 then
                        return nil
                    end

                    local v764 = math.huge
                    local v765

                    for v766, v767 in ipairs(playerSpawns:GetChildren()) do
                        local v768 = v767:FindFirstChild("Part")

                        if v768 then
                            local v769 = (v768.Position - v761).Magnitude
                            local v770 = (v768.Position - v759).Magnitude

                            if not (v767.Name == v762 or not (v769 <= 10000) or not (v770 < v763) or not (v770 < v764)) then
                                v764 = v770
                                v765 = v767
                            end
                        end
                    end

                    return v765
                end

                logWarn("getBypassSpawn no char or hrp")
                return nil
            end

            v661 = false

            function v662(v771)
                logDebug("tryBypassTeleport")
                local v772

                if v661 then
                    v772 = "tryBypassTeleport cooldown"
                else
                    if not v659() then
                        local v773 = v660(v771)

                        if not v773 then
                            logDebug("tryBypassTeleport no best spawn")
                            return false
                        end

                        v661 = true
                        local v776 = pcall(function()
                            local v774 = localPlayer.Character

                            if v774 then
                                local v775 = v774:FindFirstChildOfClass("Humanoid")

                                if v775 then
                                    v775:ChangeState(Enum.HumanoidStateType.Physics)
                                end
                            end

                            commFRemote:InvokeServer("SetLastSpawnPoint", v773.Name)
                        end)
                        spawn(function()
                            task.wait(2)
                            v661 = false
                        end)

                        if not v776 then
                            logWarn("tryBypassTeleport SetLastSpawnPoint failed")
                        end

                        return v776
                    end

                    v772 = "tryBypassTeleport in combat"
                end

                logDebug(v772)
                return false
            end

            v663 = nil
            v664 = nil
            v665 = nil
            v666 = nil
            v667 = nil

            function v668()
                if v663 and (os.time() - v663 < 30 and v664) then
                    return v664
                end

                local v777 = replicatedStorage:FindFirstChild("__ServerBrowser")

                if not v777 then
                    return nil
                end

                local v778 = {}
                local v779 = {}
                local v780 = 100
                local v781 = 1

                for v782 = v781, 100, 1 do
                    while true do
                        task.spawn(function()
                            local v783, v784 = pcall(function()
                                return v777:InvokeServer(v782)
                            end)

                            if v783 and type(v784) == "table" and next(v784) ~= nil then
                                v779[v782] = v784
                            end

                            v780 = v780 - 1
                        end)
                        v781 = v781 + 1

                        if not (v781 <= 100 or false) then
                            break
                        end

                        v782 = v781
                    end

                    local v785 = os.clock() + 5

                    while not (not (0 < v780) or not (os.clock() < v785)) do
                        v782 = pairs
                        local v786
                        local v787
                        v782, v787, v786 = pairs(v779)
                        local v793 = coroutine.wrap(function(v788, v789, v790)
                            coroutine.yield()

                            for v791, v792 in v788, v789, v790 do
                                coroutine.yield(true, v791, v792)
                            end
                        end)
                        v793(v782, v787, v786)
                        local v794, v795, v796 = v793()

                        if v794 then
                            repeat
                                local v797, v798, v799 = (nil)()
                            until not v797
                        end

                        v782 = task.wait
                        v782(0.02)
                    end

                    local v800
                    local v801
                    v801, v800, v782 = pairs(v779)

                    for v802, v803 in v801, v800, v782 do
                        for v804, v805 in pairs(v803) do
                            if type(v805) == "table" then
                                v778[tostring(v804)] = v805
                            end
                        end
                    end

                    local v806

                    if next(v778) == nil then
                        v806 = nil
                    else
                        v663 = os.time()
                        v664 = v778
                        v806 = v778
                    end

                    return v806
                end

                local v807 = os.clock() + 5

                while os.clock() < v807 do
                    local v808, v809, v810 = pairs(v779)
                    local v816 = coroutine.wrap(function(v811, v812, v813)
                        coroutine.yield()

                        for v814, v815 in v811, v812, v813 do
                            coroutine.yield(true, v814, v815)
                        end
                    end)
                    v816(v808, v809, v810)
                    local v817, v818, v819 = v816()
                    task.wait(0.02)
                end

                for v820, v821 in pairs(v779) do
                    for v822, v823 in pairs(v821) do
                        if type(v823) == "table" then
                            v778[tostring(v822)] = v823
                        end
                    end
                end

                local v824

                if next(v778) == nil then
                    v824 = nil
                else
                    v663 = os.time()
                    v664 = v778
                    v824 = v778
                end

                return v824
            end

            function playerCountRank(v825)
                local v826 = tonumber(v825) or 0
                local v827 = {}
                v827[9] = 1
                v827[10] = 1
                v827[8] = 2
                v827[11] = 3
                v827[7] = 4
                v827[6] = 5
                v827[5] = 6
                v827[4] = 7
                v827[3] = 8
                v827[2] = 9
                v827[1] = 10
                v827[0] = 11
                return v827[v826] or 99
            end

            function regionMatches(v828, v829)
                if v829 and type(v829) == "string" then
                    local v830 = v829:lower():match("^%s*(.-)%s*$")

                    if v830 and v830 ~= "" then
                        local v831 = (type(v828) == "string" and v828 or ""):lower():match("^%s*(.-)%s*$")
                        local v832

                        if v831 and v831 ~= "" then
                            v832 = v831:find(v830, 1, true) ~= nil
                        else
                            v832 = false
                        end

                        return v832
                    end

                    return true
                end

                return true
            end

            function pickServersFromList(v833, v834, v835)
                local v836 = {}
                local v837 = tostring(game.JobId)
                local v838 = type(v835) == "string" and v835 ~= "" and v835:lower():match("^%s*(.-)%s*$")

                if not v838 then
                    v838 = nil
                elseif v838 and v838 == "" then
                    v838 = nil
                end

                for v839, v840 in pairs(v833) do
                    if not (type(v840) ~= "table" or not (tostring(v839) ~= v837)) then
                        local v841 = tonumber(v840.Count) or 0
                        local v842 = type(v840.Region) == "string" and v840.Region or ""

                        if not (v834 and v834 <= v841 or v838 and not regionMatches(v842, v835)) then
                            v836[# v836 + 1] = {JobId = v839, Players = v841, Region = v842, LastUpdate = tonumber(v840.__LastUpdate) or 0}
                        end
                    end
                end

                return v836
            end

            function hopToNewServer()
                logDebug("HopToNewServer")
                local v843 = getConfig("region", "Singapore")
                local v844

                if type(v843) ~= "string" then
                    v844 = nil
                else
                    v844 = v843:match("^%s*(.-)%s*$")

                    if v844 == "" then
                        v844 = nil
                    end
                end

                local v845 = replicatedStorage:FindFirstChild("__ServerBrowser")

                if not v845 then
                    logWarn("HopToNewServer no server browser")
                    return false
                end

                local v846 = 0
                local v847

                while true do
                    v846 = v846 + 1
                    v663 = nil
                    v664 = nil
                    local v848 = v668()

                    if type(v848) == "table" and next(v848) ~= nil then
                        v847 = pickServersFromList(v848, 12, v844)

                        if 0 < # v847 then
                            break
                        end
                    end

                    logWarn(("Hop attempt %d ").format("Hop attempt %d ", v846))
                    task.wait(0.08)
                end

                logDebug(("Hop: %d server (region=%s, attempt %d)").format("Hop: %d server (region=%s, attempt %d)", # v847, tostring(v844 or "any"), v846))
                local v849 = os.time()

                if v665 and v666 and v849 - v666 < 60 then
                    local v850 = {}

                    for v851, v852 in ipairs(v847) do
                        if tostring(v852.JobId) ~= tostring(v665) then
                            v850[# v850 + 1] = v852
                        end
                    end

                    if 0 < # v850 then
                        v847 = v850
                    end
                end

                table.sort(v847, function(v853, v854)
                    local v855 = playerCountRank(v853.Players)
                    local v856 = playerCountRank(v854.Players)
                    local v857 = false
                    local v858 = false
                    local v859
                    local v860
                    local v861

                    repeat
                        if v855 == v856 then
                            local v862 = v667
                            local v863 = false

                            repeat
                                if v862 and not (v853.Players ~= 9 and v853.Players ~= 10) and not (v854.Players ~= 9 and v854.Players ~= 10) then
                                    if v853.Players == v667 then
                                        v860 = 1
                                        v861 = v854.Players == v667

                                        if not v861 then
                                            v861 = 0
                                            v857 = true
                                        end
                                    else
                                        v860 = 0
                                        v861 = v854.Players == v667

                                        if v861 then
                                            v861 = 1
                                            v857 = true
                                            break
                                        end

                                        if v861 then
                                            v863 = true
                                        end
                                    end
                                end
                            until true

                            if v863 and v860 ~= v861 then
                                v857 = true
                                break
                            end

                            if not v857 then
                                v858 = true
                                break
                            end

                            break
                        end

                        v859 = v855 < v856
                    until true

                    if v857 then
                        return v860 < v861
                    end

                    if v858 then
                        v859 = v853.LastUpdate > v854.LastUpdate
                    end

                    return v859
                end)
                local v864 = v847[1]
                local v865 = type(v844) == "string" and v844:match("^%s*(.-)%s*$")

                if not (not v865 or not v865 or not (v865 ~= "")) and not regionMatches(v864.Region, v844) then
                    logWarn(("Hop region check FAIL: pick.Region=%s desired=%s → bỏ qua, sẽ retry").format("Hop region check FAIL: pick.Region=%s desired=%s → bỏ qua, sẽ retry", tostring(v864.Region), tostring(v844)))
                    return false
                end

                logDebug(("Hop → JobId=%s | Region=%s | Players=%d").format("Hop → JobId=%s | Region=%s | Players=%d", tostring(v864.JobId), tostring(v864.Region), v864.Players))
                local v866, v867 = pcall(function()
                    v845:InvokeServer("teleport", v864.JobId)
                end)

                if not v866 then
                    v665 = v864.JobId
                    v666 = os.time()
                    v667 = v864.Players
                    logWarn("HopToNewServer teleport failed: " .. tostring(v867))
                else
                    v667 = nil
                end

                return v866
            end

            isHopping = false

            function escapeUpward()
                logDebug("escapeUpward")
                local v868 = workspace:FindFirstChild("Characters")
                local v869 = v868 and v868:FindFirstChild(localPlayer.Name) or localPlayer.Character or localPlayer.CharacterAdded:Wait()

                if not v869 then
                    return nil, nil
                end

                local v870 = v869:FindFirstChild("HumanoidRootPart") or v869:WaitForChild("HumanoidRootPart", 5)

                if not v870 then
                    return nil, nil
                end

                local escapeAttachmentAttachment = Instance.new("Attachment")
                escapeAttachmentAttachment.Name = "EscapeAttachment"
                escapeAttachmentAttachment.Parent = v870
                local escapeVelocityLinearVelocity = Instance.new("LinearVelocity")
                escapeVelocityLinearVelocity.Name = "EscapeVelocity"
                escapeVelocityLinearVelocity.Attachment0 = escapeAttachmentAttachment
                escapeVelocityLinearVelocity.MaxForce = math.huge
                escapeVelocityLinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
                escapeVelocityLinearVelocity.VectorVelocity = Vector3.new(0, 250, 0)
                escapeVelocityLinearVelocity.Parent = v870
                return escapeAttachmentAttachment, escapeVelocityLinearVelocity
            end

            function cleanupEscape(v873, v874)
                logDebug("cleanupEscape")
                pcall(function()
                    if v874.Parent then
                        v874:Destroy()
                    end

                    if v873.Parent then
                        v873:Destroy()
                    end
                end)
            end

            function stopHuntEscape()
                logDebug("runStopHuntEscape")
                local v875 = localPlayer.Character

                if v875 then
                    local v876 = v875:FindFirstChild("HumanoidRootPart")

                    if v876 then
                        teleportToY(v876.Position.Y + 5000)
                        task.wait(0.25)
                        local v877, v878 = escapeUpward()

                        if v878 and v878.Parent then
                            v878.VectorVelocity = Vector3.new(0, 300, 0)
                        end

                        task.wait(1.5)
                        cleanupEscape(v877, v878)
                    end
                end
            end

            function serverHop()
                logDebug("serverHop")

                if isHopping then
                    logWarn("serverHop already hopping")
                else
                    isHopping = true
                    tpCore.Stop()
                    pcall(function()
                        stopVelocity()
                    end)
                    task.spawn(function()
                        local v886, v887 = pcall(function()
                            local v879, v880 = escapeUpward()

                            if v659() then
                                disableNoclip()

                                while v659() do
                                    local v881 = workspace:FindFirstChild("Characters")
                                    local v882 = v881 and v881:FindFirstChild(localPlayer.Name) or localPlayer.Character
                                    local v883 = v882 and v882:FindFirstChild("HumanoidRootPart")

                                    if v882 and v883 and not (v880 and v880.Parent) then
                                        local v884, v885 = escapeUpward()
                                        v880 = v885
                                    end

                                    task.wait(0.05)
                                end
                            end

                            while not hopToNewServer() do
                                task.wait(0.01)
                            end

                            task.wait(1)
                        end)

                        if not v886 then
                            logWarn("serverHop error: " .. tostring(v887))
                        end

                        isHopping = false
                    end)
                end
            end

            function checkAndHopIfTooManyFromList()
                logDebug("CheckAndHopIfTooManyFromList")
                local v888 = loadPlayerList()

                if v888 and next(v888) ~= nil then
                    local v889 = 0
                    local v890, v891, v892 = pairs(playersService:GetPlayers())
                    local v893 = 0

                    for v894, v895 in v890, v891, v892 do
                        if v888[v895.Name] then
                            v889 = v889 + 1
                        end

                        v893 = 1
                    end

                    if not (v893 == 0 or not (2 <= v889)) then
                        logDebug("CheckAndHopIfTooManyFromList hopping too many from list")
                        serverHop()
                    end
                end
            end

            task.spawn(function()
                while task.wait(1) do
                    pcall(checkAndHopIfTooManyFromList)
                end
            end)

            function startKeySpam()
                logDebug("startKeySpam")
                spawn(function()
                    while isHunting do
                        pcall(function()
                            virtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                            task.wait(0.05)
                            virtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                        end)
                        task.wait(1)
                    end
                end)
                spawn(function()
                    while isHunting do
                        pcall(function()
                            virtualInputManager:SendKeyEvent(true, Enum.KeyCode.T, false, game)
                            task.wait(0.05)
                            virtualInputManager:SendKeyEvent(false, Enum.KeyCode.T, false, game)
                        end)
                        task.wait(1)
                    end
                end)
                spawn(function()
                    while isHunting do
                        pcall(function()
                            commFRemote:InvokeServer("EnablePvp")
                        end)
                        task.wait(1)
                    end
                end)
                spawn(function()
                    while isHunting do
                        pcall(function()
                            local v896 = localPlayer.Character

                            if v896 and not v896:FindFirstChild("HasBuso") then
                                commFRemote:InvokeServer("Buso")
                            end
                        end)
                        task.wait(0.5)
                    end
                end)
                spawn(function()
                    while isHunting do
                        pcall(function()
                            if localPlayer:GetAttribute("KenActive") == false then
                                virtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                                task.wait(0.05)
                                virtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                            end
                        end)
                        task.wait(2)
                    end
                end)
            end

            task.spawn(function()
                Color3.new(1, 1, 1)

                local function v897(v898)
                    return v898 and v898.R >= 0.99 and v898.G >= 0.99 and v898.B >= 0.99
                end

                while task.wait(2) do
                    if not getConfig("useSkill", true) then
                        continue
                    end

                    local v907, v908, v909 = pcall(function()
                        local v899 = localPlayer.PlayerGui
                        local v900 = v899 and v899:FindFirstChild("Main")
                        local v901 = v900 and v900:FindFirstChild("Skills")
                        local v902 = v901 and v901:FindFirstChild("Gas-Gas")
                        local v903 = v902 and v902:FindFirstChild("X")
                        local v904 = v902 and v902:FindFirstChild("F")
                        local v905 = v903 and v903:FindFirstChild("Title")
                        local v906 = v904 and v904:FindFirstChild("Title")
                        return v905 and v905.TextColor3, v906 and v906.TextColor3
                    end)

                    if not (v907 and v908 and v909 and (v897(v908) and v897(v909))) then
                        continue
                    end

                    pcall(function()
                        virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    end)
                    task.wait(0.05)
                    pcall(function()
                        virtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                    end)
                    task.wait(0.05)
                    pcall(function()
                        virtualInputManager:SendKeyEvent(true, Enum.KeyCode.X, false, game)
                    end)
                    task.wait(0.05)
                    pcall(function()
                        virtualInputManager:SendKeyEvent(false, Enum.KeyCode.X, false, game)
                    end)
                end
            end)

            function autoUpgradeDevilFruit()
                logDebug("autoUpgradeDevilFruit")

                local function v910(v911, v912)
                    if v912 and 0 < v912 then
                        pcall(function()
                            commFRemote:InvokeServer("AddPoint", v911, v912)
                        end)
                    end
                end

                local function v913()
                    local v914 = localPlayer.Data
                    local v915
                    local v916

                    if not v914 then
                        v916 = pcall

                        function v915()
                            commFRemote:InvokeServer("BlackbeardReward", "Refund", "2")
                        end
                    elseif v914:FindFirstChild("Fragments") and v914.Fragments.Value < 2500 then
                        for v917, v918 in next, {"KITT_RESET", "Sub2UncleKizaru", "SUB2GAMERROBOTRESET1"}, nil do
                            pcall(function()
                                replicatedStorage.Remotes.Redeem:InvokeServer(v918)
                            end)
                        end

                        v916 = pcall

                        function v915()
                            commFRemote:InvokeServer("redeemRefundPoints", "Refund Points")
                        end
                    else
                        v916 = pcall

                        function v915()
                            commFRemote:InvokeServer("BlackbeardReward", "Refund", "2")
                        end
                    end

                    v916(v915)
                end

                local function v919(v920)
                    local v921 = 0
                    pcall(function()
                        local v922 = localPlayer.Data and localPlayer.Data.Stats and localPlayer.Data.Stats[v920]

                        if v922 and v922.Level then
                            v921 = v922.Level.Value
                        end
                    end)
                    return v921
                end

                local function v923()
                    local v924 = 0
                    pcall(function()
                        v924 = localPlayer.Data.PPoints.Value
                    end)
                    return tonumber(v924) or 0
                end

                local v928 = (function(v925)
                    local v926

                    if v925 and not (v925 < 2) then
                        v926 = (v925 - 1) * 3
                    else
                        v926 = 0
                    end

                    return v926
                end)(((function()
                    local v927 = 0
                    pcall(function()
                        v927 = localPlayer.Data.Level.Value
                    end)
                    return v927
                end)()))
                local v929 = math.floor(v928 / 3)
                local v930 = v928 - v929 * 3
                local v931 = v929
                local v932 = v929
                local v933 = v929

                if 0 < v930 then
                    v931 = v929 + 1
                    v930 = v930 - 1
                end

                if 0 < v930 then
                    v932 = v929 + 1
                    v930 = v930 - 1
                end

                if 0 < v930 then
                    v933 = v929 + 1
                end

                local v934 = 1 + v933
                local v935 = 1 + v931
                local v936 = 1 + v932
                local v937 = v919("Demon Fruit")
                local v938 = v919("Melee")
                local v939 = v919("Defense")

                if not (not (v937 < v934) and not (v938 < v935) and not (v939 < v936)) then
                    v913()
                    task.wait(2)
                end

                local function v940()
                    local v941 = v923()

                    if not (3 <= v941) or v941 % 3 ~= 0 then
                        return false
                    end

                    local v942 = math.floor(v941 / 3)
                    v910("Melee", v942)
                    v910("Defense", v942)
                    v910("Demon Fruit", v942)
                    return true
                end

                ;(function()
                    while true do
                        local v943 = v919("Demon Fruit")
                        local v944 = v919("Melee")
                        local v945 = v919("Defense")

                        if not (not (v934 <= v943) or not (v935 <= v944) or not (v936 <= v945)) then
                            break
                        end

                        if v940() then
                            task.wait(0.08)
                            continue
                        end

                        local v946 = math.max(0, v934 - v943)
                        local v947 = math.max(0, v935 - v944)
                        local v948 = math.max(0, v936 - v945)

                        if 0 < v946 then
                            v910("Demon Fruit", v946)
                        end

                        if 0 < v947 then
                            v910("Melee", v947)
                        end

                        if 0 < v948 then
                            v910("Defense", v948)
                        end

                        task.wait(0.08)
                    end
                end)()

                while true do
                    local v949 = v919("Demon Fruit")
                    local v950 = v919("Melee")
                    local v951 = v919("Defense")
                    local v952 = math.max(0, v934 - v949)
                    local v953 = math.max(0, v935 - v950)
                    local v954 = math.max(0, v936 - v951)

                    if not v940() then
                        if 0 < v952 then
                            v910("Demon Fruit", v952)
                        end

                        if 0 < v953 then
                            v910("Melee", v953)
                        end

                        if 0 < v954 then
                            v910("Defense", v954)
                        end
                    end

                    task.wait(0.08)

                    if not (v934 <= v919("Demon Fruit")) then
                        continue
                    end

                    if not (v935 <= v919("Melee")) then
                        continue
                    end

                    if v936 <= v919("Defense") then
                        break
                    end
                end
            end

            function getMyDevilFruit()
                local v955, v956 = pcall(function()
                    return localPlayer.Data.DevilFruit.Value
                end)

                if not v955 then
                    logWarn("getMyDevilFruit failed " .. tostring(v956))
                end

                return v955 and v956 or ""
            end

            function isKitsuneOrControl()
                local v957 = getMyDevilFruit()
                return string.find(v957, "Kitsune") or string.find(v957, "Control")
            end

            function hasBloxFruitEquipped()
                local v958 = localPlayer.Character

                if not v958 then
                    return false
                end

                local v959 = v958:FindFirstChildOfClass("Tool")
                return v959 and v959.ToolTip == "Blox Fruit"
            end

            islandNames = {"Island 0", "Island 1", "Island 2", "Island 3", "Island 4", "Island 5", "Island 6", "Trial of Flames", "Frozen Dimension"}

            function isPlayerInCombat(v960)
                if not v960.Character then
                    return false
                end

                local v961 = v960.Character:FindFirstChild("HumanoidRootPart")

                if not v961 then
                    return false
                end

                local v962 = v960.Character:GetAttribute("InCombat")

                if v962 ~= "0" and v962 ~= "1" then
                    local v963 = workspace:FindFirstChild("_WorldOrigin")

                    if not v963 then
                        return false
                    end

                    local v964 = v963:FindFirstChild("SafeZones")

                    if not v964 then
                        return false
                    end

                    local function v965(v966)
                        local v967 = v966:FindFirstChild("Mesh")

                        if v967 and v967:IsA("SpecialMesh") then
                            return v966.Size.X * v967.Scale.X / 2
                        end

                        return nil
                    end

                    for v968, v969 in pairs(v964:GetChildren()) do
                        local v970 = v965(v969)

                        if v970 and (v969.Position - v961.Position).Magnitude <= v970 then
                            return true
                        end
                    end

                    return false
                end

                return false
            end

            function isTargetInBlacklistedLocation(v971)
                logDebug("isTargetInBlacklistLocation " .. tostring(v971 and v971.Name))
                local v976, v977 = pcall(function()
                    local v972 = v971:GetAttribute("ExactLocation")
                    local v973 = v971:GetAttribute("CurrentLocation")

                    for v974, v975 in ipairs(islandNames) do
                        if v972 == v975 or v973 == v975 then
                            return true
                        end
                    end

                    return isPlayerInCombat(v971) and true or false
                end)

                if not v976 then
                    logWarn("isTargetInBlacklistLocation pcall failed " .. tostring(v977))
                end

                return v976 and v977 or false
            end

            task.spawn(function()
                pcall(function()
                    local v978 = game:GetService("ReplicatedStorage"):WaitForChild("Notification", 10)

                    if v978 then
                        local v979 = require(v978)

                        if not (type(v979) ~= "table" or type(v979.new) ~= "function") then
                            local v980
                            v980 = hookfunction(v979.new, function(...)
                                local v981 = tostring(select(1, ...) or "")
                                local v982 = v981:lower()
                                local v983 = v982:find("suspicious kill", 1, true)

                                repeat
                                    if not (not v983 and not v982:find("no reward", 1, true)) then
                                        local v984

                                        if currentTarget and (currentTarget.Name and v981:find(currentTarget.Name, 1, true)) then
                                            v984 = currentTarget.Name
                                        else
                                            if not (currentTargetName and v981:find(currentTargetName, 1, true)) then
                                                break
                                            end

                                            v984 = currentTargetName
                                        end

                                        if v984 then
                                            local v985 = v468[v984] or {count = 0, defer = false}
                                            v985.count = (v985.count or 0) + 1

                                            if not (3 <= v985.count) then
                                                v468[v984] = v985

                                                if currentTarget and currentTarget.Name == v984 then
                                                    local v986 = findAllValidTargets(false)
                                                    local v987 = {}

                                                    for v988, v989 in ipairs(v986) do
                                                        if v989 ~= currentTarget then
                                                            table.insert(v987, v989)
                                                        end
                                                    end

                                                    if not (0 < # v987) then
                                                        v985.defer = false
                                                        v468[v984] = v985
                                                    else
                                                        v985.defer = true
                                                        v468[v984] = v985
                                                        local v990 = v987[1]
                                                        currentTarget = v990
                                                        currentTargetName = v990.Name
                                                        tpCore.SetTarget(v990.Name)
                                                        local v991 = v990.Name
                                                    end
                                                end
                                            else
                                                addToBlacklist(v984)
                                                v468[v984] = nil
                                            end
                                        end
                                    end
                                until true

                                return v980(...)
                            end)
                            return 
                        end
                    end
                end)
            end)
            v687 = replicatedStorage:WaitForChild("Modules")
            local v992 = v687:WaitForChild("Net")
            v688 = v992:WaitForChild("RE/RegisterAttack")
            v689 = v992:WaitForChild("RE/RegisterHit")
            v690 = v992:WaitForChild("RE/ShootGunEvent")
            v691 = replicatedStorage:WaitForChild("Remotes"):WaitForChild("Validator2")
            getgenv().KillAuraEnabled = true
            local v993 = getConfig("attackSpeed", 0.01)
            killAuraConfig = {AttackDistance = 65, AttackMobs = true, AttackPlayers = true, AttackCooldown = v993, ComboResetTime = v993, MaxCombo = 2, HitboxLimbs = {"RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand"}, AutoClickEnabled = true}
            KillAura = {}
            KillAura.__index = KillAura

            KillAura.new = function()
                local v994 = {Debounce = 0, ComboDebounce = 0, ShootDebounce = 0, M1Combo = 0, EnemyRootPart = nil, Connections = {}}
                local v995 = {}
                v995["Skull Guitar"] = "TAP"
                v995.Bazooka = "Position"
                v995.Cannon = "Position"
                v995.Dragonstorm = "Overheat"
                v994.SpecialShoots = v995
                local v996 = setmetatable(v994, KillAura)
                pcall(function()
                    v996.CombatFlags = require(v687.Flags).COMBAT_REMOTE_THREAD
                    v996.ShootFunction = getupvalue(require(replicatedStorage.Controllers.CombatController).Attack, 9)
                    local v997 = localPlayer:WaitForChild("PlayerScripts"):FindFirstChildOfClass("LocalScript")

                    if v997 and getsenv then
                        v996.HitFunction = getsenv(v997)._G.SendHitsToServer
                    end
                end)
                return v996
            end

            KillAura.IsEntityAlive = function(v998, v999)
                local v1000 = v999 and v999:FindFirstChild("Humanoid")
                return v1000 and v1000.Health > 0
            end

            KillAura.CheckStun = function(v1001, v1002, v1003, v1004)
                local v1005 = v1002:FindFirstChild("Stun")
                local v1006 = v1002:FindFirstChild("Busy")
                local v1007

                if v1003.Sit and not (v1004 ~= "Sword" and v1004 ~= "Melee" and v1004 ~= "Blox Fruit") or v1005 and 0 < v1005.Value or v1006 and v1006.Value then
                    v1007 = false
                else
                    v1007 = true
                end

                return v1007
            end

            KillAura.GetBladeHits = function(v1008, v1009, v1010)
                local v1011 = v1009:GetPivot().Position
                local v1012 = {}
                local v1013 = v1010 or killAuraConfig.AttackDistance

                local function v1014(v1015)
                    for v1016, v1017 in ipairs(v1015:GetChildren()) do
                        pcall(function()
                            if v1008:IsEntityAlive(v1017) then
                                local v1018 = v1017:FindFirstChild(killAuraConfig.HitboxLimbs[math.random(# killAuraConfig.HitboxLimbs)]) or v1017:FindFirstChild("HumanoidRootPart")

                                if v1018 and (v1011 - v1018.Position).Magnitude <= v1013 then
                                    if not v1008.EnemyRootPart then
                                        v1008.EnemyRootPart = v1018
                                    else
                                        table.insert(v1012, {v1017, v1018})
                                        table.insert(v1012, {})
                                    end
                                end
                            end
                        end)
                    end
                end

                if killAuraConfig.AttackMobs then
                    pcall(v1014, v383.Enemies)
                end

                if killAuraConfig.AttackPlayers then
                    pcall(v1014, v383.Characters)
                end

                return v1012
            end

            KillAura.GetClosestEnemy = function(v1019, v1020, v1021)
                local v1022 = v1019:GetBladeHits(v1020, v1021)
                local v1023 = math.huge
                local v1024

                for v1025, v1026 in ipairs(v1022) do
                    if v1026[2] and v1026[2].Position then
                        local v1027 = (v1020:GetPivot().Position - v1026[2].Position).Magnitude

                        if v1027 < v1023 then
                            v1023 = v1027
                            v1024 = v1026[2]
                        end
                    end
                end

                return v1024
            end

            KillAura.GetCombo = function(v1028)
                local v1029 = getConfig("attackSpeed", 0.01)
                local v1030 = tick() - v1028.ComboDebounce <= v1029 and v1028.M1Combo or 0
                local v1031 = v1030 >= killAuraConfig.MaxCombo

                if v1031 then
                    v1031 = 1
                else
                    v1031 = v1030 + 1
                end

                v1028.ComboDebounce = tick()
                v1028.M1Combo = v1031
                return v1031
            end

            KillAura.GetValidator2 = function(v1032)
                local v1033 = getupvalue(v1032.ShootFunction, 15)
                local v1034 = getupvalue(v1032.ShootFunction, 13)
                local v1035 = getupvalue(v1032.ShootFunction, 16)
                local v1036 = getupvalue(v1032.ShootFunction, 17)
                local v1037 = getupvalue(v1032.ShootFunction, 14)
                local v1038 = getupvalue(v1032.ShootFunction, 12)
                local v1039 = getupvalue(v1032.ShootFunction, 18)
                local v1040 = ((v1037 * v1034 + v1038 * v1033) % v1035 * v1035 + v1038 * v1034) % v1036
                local v1041 = math.floor(v1040 / v1035)
                local v1042 = v1040 - v1041 * v1035
                local v1043 = v1039 + 1
                setupvalue(v1032.ShootFunction, 15, v1033)
                setupvalue(v1032.ShootFunction, 13, v1034)
                setupvalue(v1032.ShootFunction, 16, v1035)
                setupvalue(v1032.ShootFunction, 17, v1036)
                setupvalue(v1032.ShootFunction, 14, v1041)
                setupvalue(v1032.ShootFunction, 12, v1042)
                setupvalue(v1032.ShootFunction, 18, v1043)
                return math.floor(v1040 / v1036 * 16777215), v1043
            end

            KillAura.ShootInTarget = function(v1044, v1045)
                local v1046 = localPlayer.Character

                if v1044:IsEntityAlive(v1046) then
                    local v1047 = v1046:FindFirstChildOfClass("Tool")

                    if v1047 and v1047.ToolTip == "Gun" then
                        local v1048 = v1047:FindFirstChild("Cooldown") and v1047.Cooldown.Value or 0.3

                        if not (tick() - v1044.ShootDebounce < v1048) then
                            local v1049 = v1044.SpecialShoots[v1047.Name]

                            if not v1049 or v1049 ~= "Position" and (v1049 ~= "TAP" or not v1047:FindFirstChild("RemoteEvent")) then
                                virtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                task.wait(0.05)
                                virtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                            else
                                v1047:SetAttribute("LocalTotalShots", (v1047:GetAttribute("LocalTotalShots") or 0) + 1)
                                v691:FireServer(v1044:GetValidator2())

                                if v1049 ~= "TAP" then
                                    v690:FireServer(v1045)
                                else
                                    v1047.RemoteEvent:FireServer("TAP", v1045)
                                end
                            end

                            v1044.ShootDebounce = tick()
                        end
                    end
                end
            end

            KillAura.UseNormalClick = function(v1050, v1051, v1052, v1053)
                v1050.EnemyRootPart = nil
                local v1054 = v1050:GetBladeHits(v1051)

                if v1050.EnemyRootPart then
                    v688:FireServer(v1053)

                    if v1050.CombatFlags and v1050.HitFunction then
                        v1050.HitFunction(v1050.EnemyRootPart, v1054)
                    else
                        v689:FireServer(v1050.EnemyRootPart, v1054)
                    end
                end
            end

            KillAura.UseFruitM1 = function(v1055, v1056, v1057, v1058)
                local v1059 = v1055:GetBladeHits(v1056)

                if v1059[1] then
                    v1057.LeftClickRemote:FireServer((v1059[1][2].Position - v1056:GetPivot().Position).Unit, v1058)
                end
            end

            KillAura.Attack = function(v1060)
                local v1061 = getConfig("attackSpeed", 0.01)
                local v1062 = killAuraConfig.AutoClickEnabled

                repeat
                    if v1062 and not (tick() - v1060.Debounce < v1061) then
                        local v1063 = localPlayer.Character

                        if not (not v1063 or getConfig("mode", 1) ~= 2 and not v1060:IsEntityAlive(v1063)) then
                            local v1064 = v1063:FindFirstChild("Humanoid")

                            if v1064 then
                                local v1065 = v1063:FindFirstChildOfClass("Tool")

                                if v1065 then
                                    local v1066 = v1065.ToolTip

                                    if table.find({"Melee", "Blox Fruit", "Sword", "Gun"}, v1066) then
                                        local v1067 = v1065:FindFirstChild("Cooldown") and v1065.Cooldown.Value or v1061

                                        if not (not (getConfig("mode", 1) == 2 and not v1060:IsEntityAlive(v1063)) and not v1060:CheckStun(v1063, v1064, v1066)) then
                                            local v1068 = v1060:GetCombo()

                                            if killAuraConfig.MaxCombo <= v1068 then
                                                v1067 = v1067 + 0.05
                                            end

                                            local v1069

                                            if not (killAuraConfig.MaxCombo <= v1068) or v1066 == "Gun" then
                                                v1069 = tick() + v1067
                                            else
                                                v1069 = tick() + 0.05
                                            end

                                            v1060.Debounce = v1069

                                            if not (v1066 ~= "Blox Fruit" or not v1065:FindFirstChild("LeftClickRemote")) then
                                                v1060:UseFruitM1(v1063, v1065, v1068)
                                                break
                                            end

                                            if v1066 ~= "Gun" then
                                                v1060:UseNormalClick(v1063, v1064, v1067)
                                            else
                                                local v1070 = v1060:GetClosestEnemy(v1063, 120)

                                                if v1070 then
                                                    v1060:ShootInTarget(v1070.Position)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                until true
            end

            killAura = KillAura.new()
            runService.Stepped:Connect(function()
                if getgenv().KillAuraEnabled then
                    killAura:Attack()
                end
            end)
            pcall(function()
                for v1071, v1072 in pairs(getgc(true)) do
                    local v1073 = v1072

                    if typeof(v1072) == "function" then
                        v1073 = iscclosure(v1072)

                        if v1073 then
                            v1073 = v1072
                            local v1074 = debug.getinfo(v1072).name

                            if not (v1074 ~= "Attack" and v1074 ~= "attack" and v1074 ~= "RegisterHit") then
                                v1073 = v1072
                                hookfunction(v1072, function(...)
                                    killAura:Attack()
                                    return v1073(...)
                                end)
                            end
                        end
                    end
                end
            end)
            spawn(function()
                while true do
                    if getgenv().KillAuraEnabled then
                        local v1075 = localPlayer.Character

                        if v1075 then
                            local v1076 = localPlayer:FindFirstChild("Backpack")

                            if v1076 then
                                local v1077 = v1075:FindFirstChildOfClass("Tool")

                                if attackToolTip ~= "" and not (v1077 and v1077.ToolTip == attackToolTip) then
                                    for v1078, v1079 in pairs(v1076:GetChildren()) do
                                        if v1079:IsA("Tool") and v1079.ToolTip == attackToolTip then
                                            local v1080 = v1075:FindFirstChild("Humanoid")

                                            if v1080 then
                                                v1080:EquipTool(v1079)
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    task.wait(0.5)
                end
            end)

            function enableNoclip()
                logDebug("enableNoclip")

                if not noclipEnabled then
                    noclipEnabled = true
                    noclipConnection = runService.Stepped:Connect(function()
                        local v1081 = localPlayer.Character

                        if v1081 then
                            for v1082, v1083 in pairs(v1081:GetDescendants()) do
                                if v1083:IsA("BasePart") then
                                    v1083.CanCollide = false
                                end
                            end
                        end
                    end)
                end
            end

            function disableNoclip()
                logDebug("disableNoclip")

                if noclipEnabled then
                    noclipEnabled = false

                    if noclipConnection then
                        noclipConnection:Disconnect()
                        noclipConnection = nil
                    end
                end
            end

            function cleanupStub1()

            end

            function cleanupStub2()

            end

            function getLevel(v1084)
                local v1085, v1086 = pcall(function()
                    return v1084.Data.Level.Value
                end)
                return v1085 and v1086 or 0
            end

            function getPlayerHealth(v1087)
                local v1090, v1091 = pcall(function()
                    local v1088 = workspace.Characters:FindFirstChild(v1087.Name)
                    local v1089

                    if v1088 and v1088:FindFirstChild("Humanoid") then
                        v1089 = v1088.Humanoid.Health
                    else
                        v1089 = 0
                    end

                    return v1089
                end)
                return v1090 and v1091 or 0
            end

            function getMyHealth()
                local v1094, v1095 = pcall(function()
                    local v1092 = localPlayer.Character
                    local v1093

                    if v1092 and v1092:FindFirstChild("Humanoid") then
                        v1093 = v1092.Humanoid.Health
                    else
                        v1093 = 0
                    end

                    return v1093
                end)
                return v1094 and v1095 or 0
            end

            function setCharacterY(v1096)
                local v1097 = localPlayer.Character

                if v1097 then
                    local v1098 = v1097:FindFirstChild("HumanoidRootPart")

                    if v1098 then
                        local v1099 = v1098.Position
                        v1098.CFrame = CFrame.new(v1099.X, v1096, v1099.Z)
                    end
                end
            end

            function getPlayerHRP(v1100)
                local v1102, v1103 = pcall(function()
                    local v1101 = workspace.Characters:FindFirstChild(v1100.Name)

                    if v1101 then
                        return v1101:FindFirstChild("HumanoidRootPart")
                    end

                    return nil
                end)
                return v1102 and v1103 or nil
            end

            function getTargetAimPosition(v1104)
                local v1105 = getPlayerHRP(v1104)

                if not v1105 then
                    return nil
                end

                local v1106 = v1105.Position
                local v1107
                local v1108
                local v1109
                local v1110

                if isKitsuneOrControl() then
                    local v1111 = hasBloxFruitEquipped()

                    if v1111 then
                        v1111 = 0
                    else
                        v1111 = 20
                    end

                    if getConfig("belowMode", false) and 60 < v1106.Y then
                        v1111 = - v1111
                    end

                    v1108 = v1106 - v1105.CFrame.LookVector * 5
                    v1109 = Vector3.new
                    v1110 = 0
                    v1107 = v1111
                else
                    local v1112 = workspace.Characters:FindFirstChild(v1104.Name)

                    if not v1112 then
                        return v1106 + Vector3.new(0, 12, 0)
                    end

                    local v1113 = v1112:FindFirstChild("UpperTorso")

                    if not v1113 then
                        return v1106 + Vector3.new(0, 12, 0)
                    end

                    v1108 = v1113.Position
                    v1109 = Vector3.new
                    v1110 = 0
                    v1107 = 12
                end

                return v1108 + v1109(v1110, v1107, 0)
            end

            function getPlayerPosition(v1114)
                local v1118, v1119 = pcall(function()
                    local v1115 = workspace.Characters:FindFirstChild(v1114.Name)

                    if v1115 then
                        local v1116 = v1115:FindFirstChild("UpperTorso")

                        if v1116 then
                            return v1116.Position
                        end

                        local v1117 = v1115:FindFirstChild("HumanoidRootPart")

                        if v1117 then
                            return v1117.Position
                        end
                    end

                    return nil
                end)
                return v1118 and v1119 or nil
            end

            function isTargetValid(v1120)
                local v1121
                local v1122

                if not v1120 then
                    logWarn("isTargetValid nil player")
                    v1122 = false
                    v1121 = "nil"
                elseif not v1120.Parent then
                    logWarn("isTargetValid left " .. tostring(v1120.Name))
                    v1122 = false
                    v1121 = "left"
                else
                    if not isBlacklisted(v1120.Name) then
                        local v1123 = loadPlayerList()

                        if v1123 and v1123[v1120.Name] then
                            logWarn("isTargetValid blocngu " .. v1120.Name)
                            return false, "blocngu"
                        end

                        local v1124
                        local v1125

                        if v1120:GetAttribute("PvpDisabled") ~= true then
                            if not isTargetInBlacklistedLocation(v1120) then
                                local v1126 = workspace.Characters:FindFirstChild(v1120.Name)

                                if not v1126 then
                                    logWarn("isTargetValid no_char " .. v1120.Name)
                                    return false, "no_char"
                                end

                                if not (v1126:FindFirstChild("UpperTorso") or v1126:FindFirstChild("HumanoidRootPart")) then
                                    logWarn("isTargetValid no_torso " .. v1120.Name)
                                    return false, "no_torso"
                                end

                                local v1127 = v1126:FindFirstChild("Humanoid")
                                local v1128
                                local v1129

                                if v1127 and not (v1127.Health <= 0) then
                                    if getgenv().config and (getgenv().config.bpsit and v1127.Sit) then
                                        v1129 = false
                                        v1128 = "sitting"
                                    else
                                        v1129 = true
                                        v1128 = "valid"
                                    end
                                else
                                    addToBlacklist(v1120.Name)
                                    logWarn("isTargetValid dead " .. v1120.Name)
                                    v1129 = false
                                    v1128 = "dead"
                                end

                                return v1129, v1128
                            end

                            addToBlacklist(v1120.Name)
                            logWarn("isTargetValid safe_zone " .. v1120.Name)
                            v1125 = false
                            v1124 = "safe_zone"
                        else
                            v1125 = false
                            v1124 = "pvp_disabled"
                        end

                        return v1125, v1124
                    end

                    v1122 = false
                    v1121 = "blacklist"
                end

                return v1122, v1121
            end

            function getDistanceToPlayer(v1130)
                local v1131 = localPlayer.Character

                if not v1131 then
                    return math.huge
                end

                local v1132 = v1131:FindFirstChild("HumanoidRootPart")

                if not v1132 then
                    return math.huge
                end

                local v1133 = getPlayerPosition(v1130)
                local v1134

                if not v1133 then
                    v1134 = math.huge
                else
                    v1134 = (v1132.Position - v1133).Magnitude
                end

                return v1134
            end

            v705 = nil

            function clearTargetState()
                v729 = nil
                v730 = nil
                v492 = false
                v493 = false
                v705 = nil
            end

            function clearMobCache()
                v657 = nil
            end

            function getKenDodgesLeft(v1135)
                if not v1135 then
                    return nil
                end

                return v1135:GetAttribute("KenDodgesLeft")
            end

            function checkTargetTimeout(v1136, v1137)
                local v1138 = getPlayerHealth(v1136)
                local v1139
                local v1140

                repeat
                    if v1138 <= 0 then
                        addToBlacklist(v1136.Name)
                        v1140 = true
                        v1139 = "dead"
                    else
                        if not (v1137 <= 50) then
                            if not v492 then
                                v1140 = false
                                v1139 = nil
                                break
                            end

                            clearTargetState()
                            v1140 = false
                            v1139 = nil
                            break
                        end

                        if not v657 then
                            v657 = tick()
                        end

                        if v492 then
                            local v1141 = getKenDodgesLeft(v1136)

                            repeat
                                if v1141 and v705 and v1141 < v705 then
                                    v730 = v730 + 5

                                    if not v657 then
                                        v705 = v1141
                                        break
                                    end

                                    v657 = v657 + 3
                                    v705 = v1141
                                    break
                                end

                                if v1141 then
                                    v705 = v1141
                                end
                            until true

                            if v1138 < v729 then
                                v493 = true
                                v729 = v1138
                                v730 = tick()

                                if v657 then
                                    v657 = v657 + 3
                                end
                            elseif v729 < v1138 then
                                v729 = v1138
                            end

                            local v1142 = tick() - v730

                            if getConfig("hpTimeout", 15) <= v1142 then
                                local v1143
                                local v1144

                                if not v493 then
                                    v1144 = true
                                    v1143 = "blacklist"
                                else
                                    v1144 = true
                                    v1143 = "switch"
                                end

                                return v1144, v1143
                            end
                        else
                            v492 = true
                            v729 = v1138
                            v730 = tick()
                            v493 = false
                            v705 = getKenDodgesLeft(v1136)
                        end

                        if not v657 then
                            v1140 = false
                            v1139 = nil
                            break
                        end

                        local v1145 = tick() - v657

                        if not (getConfig("targetTimeout", 60) <= v1145) then
                            v1140 = false
                            v1139 = nil
                            break
                        end

                        v1140 = true
                        v1139 = "target_timeout"
                    end
                until true

                return v1140, v1139
            end

            function findValidTarget(v1146)
                logDebug("findValidTarget")
                local v1147 = getLevel(localPlayer)
                local v1148 = localPlayer.Team

                if not v1148 then
                    logWarn("findValidTarget no team")
                    return nil
                end

                local v1149 = v1148.Name

                if v1149 ~= "Pirates" and v1149 ~= "Marines" then
                    logWarn("findValidTarget bad team " .. tostring(v1149))
                    return nil
                end

                local v1150 = {}

                for v1151, v1152 in pairs(v468) do
                    if v1152 and v1152.defer then
                        local v1153 = playersService:FindFirstChild(v1151)

                        if v1153 and not (v1153 == localPlayer or v1153 == v1146) then
                            local v1154 = v1153.Team

                            if v1149 == "Pirates" or v1149 == "Marines" and v1154 and v1154.Name == "Pirates" then
                                local v1155 = getLevel(v1153)
                                local v1156, v1157 = isTargetValid(v1153)

                                if v1156 and isTargetOutOfReach(v1147, v1155) then
                                    v1152.defer = false
                                    v468[v1151] = v1152
                                    return v1153
                                end
                            end
                        end
                    end
                end

                for v1158, v1159 in pairs(playersService:GetPlayers()) do
                    if not (v1159 == localPlayer or v1159 == v1146) then
                        local v1160 = v1159.Team

                        if v1149 == "Pirates" or v1149 == "Marines" and v1160 and v1160.Name == "Pirates" then
                            local v1161 = getLevel(v1159)

                            if isTargetValid(v1159) and isTargetOutOfReach(v1147, v1161) then
                                table.insert(v1150, {player = v1159, distance = getDistanceToPlayer(v1159)})
                            end
                        end
                    end
                end

                table.sort(v1150, function(v1162, v1163)
                    return v1162.distance < v1163.distance
                end)
                return v1150[1] and v1150[1].player or nil
            end

            function findPlayerByName(v1164)
                for v1165, v1166 in pairs(playersService:GetPlayers()) do
                    if v1166.Name == v1164 then
                        return v1166
                    end
                end

                return nil
            end

            function resetAllState()
                logDebug("resetAllState")
                tpCore.Stop()
                currentTarget = nil
                v464 = false
                v467 = false
                v468 = {}
                targetProgress = {}
                clearTargetState()
                clearMobCache()
                cleanupStub2()
                cleanupStub1()
            end

            function stopMainLoop()
                logDebug("stopMainLoop")

                if mainLoopConnection then
                    mainLoopConnection:Disconnect()
                    mainLoopConnection = nil
                end
            end

            mainLoopPaused = false

            function startMainLoop()
                logDebug("startMainLoop")
                mainLoopPaused = false
                stopMainLoop()
                mainLoopConnection = runService.Heartbeat:Connect(function()
                    local v1167 = isHunting
                    local v1168 = false
                    local v1169 = false
                    local v1170 = false
                    local v1171
                    local v1172
                    local v1173
                    local v1174

                    repeat
                        if not (not v1167 or isHopping) then
                            if not mainLoopPaused then
                                mainLoopPaused = true
                                logDebug("[HUNT] main loop first tick (isHunting=true, hunt active)")
                            end

                            if not (30000000 <= getBounty()) then
                                local v1175 = getConfig("mode", 1)
                                local v1176 = localPlayer.Character

                                if v1176 then
                                    local v1177 = v1176:FindFirstChild("Humanoid")

                                    if v1177 then
                                        if not (v1177.Health <= 0 and v1175 ~= 2) then
                                            if false then -- [patch] self-kill loop (mode 2) disabled
                                                v464 = true
                                                task.spawn(function()
                                                    while isHunting and getConfig("mode", 1) == 2 do
                                                        local v1178 = localPlayer.Character

                                                        if v1178 then
                                                            local v1179 = v1178:FindFirstChild("Humanoid")

                                                            if v1179 and 0 < v1179.Health then
                                                                v1179.Health = 0
                                                            end
                                                        end

                                                        task.wait(0.2)
                                                    end
                                                end)
                                            end

                                            if not currentTarget then
                                                cleanupStub2()
                                                clearTargetState()
                                                clearMobCache()
                                                currentTarget = findValidTarget()
                                                lastTargetDistance = 0

                                                if not currentTarget then
                                                    logWarn("main loop no targets hopping")
                                                    tpCore.Stop()
                                                    break
                                                end

                                                currentTargetName = currentTarget.Name
                                                tpCore.SetTarget(currentTarget.Name)
                                                local v1180 = currentTarget.Name
                                                logDebug("main loop target found " .. currentTarget.Name)
                                            else
                                                local v1181, v1182 = isTargetValid(currentTarget)

                                                if not v1181 then
                                                    logWarn("main loop target invalid " .. tostring(v1182) .. " " .. tostring(currentTarget and currentTarget.Name))
                                                    cleanupStub2()
                                                    clearTargetState()
                                                    clearMobCache()
                                                    lastTargetDistance = 0
                                                    currentTarget = findValidTarget()

                                                    if not currentTarget then
                                                        logWarn("main loop no targets hopping after invalid")
                                                        tpCore.Stop()
                                                        break
                                                    end

                                                    currentTargetName = currentTarget.Name
                                                    tpCore.SetTarget(currentTarget.Name)
                                                    local v1183 = currentTarget.Name
                                                    logDebug("main loop new target " .. currentTarget.Name)
                                                end
                                            end

                                            if not v653 then
                                                local v1184

                                                repeat
                                                    if currentTarget and select(1, isTargetValid(currentTarget)) then
                                                        v1172 = getTargetAimPosition(currentTarget)
                                                        v1173 = getPlayerPosition(currentTarget)

                                                        if v1172 and v1173 then
                                                            if not v661 and not v659() then
                                                                v662(v1173)
                                                            end

                                                            v1174 = v1176:FindFirstChild("HumanoidRootPart")
                                                            v1171 = getConfig("mode", 1) ~= 2

                                                            if v1171 then
                                                                local v1185 = getMyHealth()
                                                                local v1186 = getConfig("lowHealth", 4000)
                                                                local v1187 = getConfig("safeHealth", 6000)

                                                                if v1185 < v1186 and not v494 then
                                                                    v494 = true

                                                                    if v1174 and v1173 then
                                                                        setCharacterY(v1173.Y + 5000)
                                                                    end

                                                                    v1168 = true
                                                                    break
                                                                elseif not (not (v1187 <= v1185) or not v494) then
                                                                    v494 = false

                                                                    if v1174 and v1173 then
                                                                        v1184 = v1173.Y + 12
                                                                    else
                                                                        v1168 = true
                                                                        break
                                                                    end
                                                                else
                                                                    v1168 = true
                                                                    break
                                                                end
                                                            else
                                                                v1168 = true
                                                                break
                                                            end

                                                            setCharacterY(v1184)
                                                            v1168 = true
                                                        end
                                                    else
                                                        tpCore.SetTarget(nil)
                                                    end
                                                until true

                                                break
                                            end

                                            break
                                        end

                                        tpCore.Stop()
                                        cleanupStub2()
                                    end
                                end
                            elseif not v467 then
                                v467 = true
                                tpCore.Stop()
                                currentTarget = nil
                                cleanupStub2()
                                cleanupStub1()
                                task.spawn(function()
                                    local v1188 = workspace:FindFirstChild("Characters")
                                    local v1189
                                    local v1190
                                    local v1191

                                    while isHunting do
                                        local v1192 = v1188
                                        local v1193

                                        if v1188 then
                                            v1193 = v1188
                                            v1192 = v1188:FindFirstChild(localPlayer.Name)
                                        end

                                        if not v1192 then
                                            v1192 = localPlayer.Character
                                        end

                                        if v1192 then
                                            v1193 = v1192.Parent

                                            if v1193 then
                                                local v1194 = false

                                                while true do
                                                    v1193 = v1192:FindFirstChild("HumanoidRootPart")

                                                    if not v1193 then
                                                        task.wait(0.3)

                                                        while true do
                                                            if not isHunting then
                                                                v1194 = true
                                                                break
                                                            end

                                                            v1192 = v1188

                                                            if v1188 then
                                                                v1193 = v1188
                                                                v1192 = v1188:FindFirstChild(localPlayer.Name)
                                                            end

                                                            if not v1192 then
                                                                v1192 = localPlayer.Character
                                                            end

                                                            if v1192 then
                                                                v1193 = v1192.Parent

                                                                if v1193 then
                                                                    break
                                                                end
                                                            end

                                                            v1193 = task.wait
                                                            v1193(0.3)
                                                        end

                                                        if not v1194 then
                                                            continue
                                                        end

                                                        break
                                                    end

                                                    pcall(function()
                                                        setCharacterY(v1193.Position.Y + 5000)
                                                    end)
                                                    v1190, v1191 = escapeUpward()
                                                    v1189 = tick()
                                                    break
                                                end

                                                if v1194 then
                                                    break
                                                end

                                                while isHunting and tick() - v1189 < 5 do
                                                    task.wait(0.3)

                                                    if v1191 and v1191.Parent then
                                                        v1191.VectorVelocity = Vector3.new(0, 300, 0)
                                                        continue
                                                    end

                                                    cleanupEscape(v1190, v1191)
                                                    local v1195, v1196 = escapeUpward()
                                                    v1190 = v1195
                                                    v1191 = v1196
                                                end

                                                cleanupEscape(v1190, v1191)
                                                task.wait(0.5)
                                                continue
                                            end
                                        end

                                        v1193 = task.wait
                                        v1193(0.3)
                                    end
                                end)
                            end
                        end
                    until true

                    local v1197

                    if v1168 then
                        if v1171 and v494 then
                            tpCore.Stop()
                            math.floor(getMyHealth() or 0)
                            local v1198 = Vector3.new(v1172.X, v1173.Y + 5000, v1172.Z)

                            if v1174 then
                                v1174.CFrame = CFrame.new(v1198)
                            end
                        else
                            tpCore.SetTarget(currentTarget.Name)
                            cleanupStub2()

                            if math.floor(lastTargetDistance) <= 50 then
                                local v1199 = currentTarget.Name
                            else
                                local v1200 = currentTarget.Name
                            end
                        end

                        do
                            v1197 = v1174 and (v1174.Position - v1173).Magnitude or math.huge
                            lastTargetDistance = v1197
                            local v1201 = getConfig("bltween", true)

                            repeat
                                if v1201 and currentTarget and currentTarget.Name then
                                    local v1202 = workspace:FindFirstChild("Characters") and workspace.Characters:FindFirstChild(currentTarget.Name)
                                    local v1203 = v1202 and v1202:FindFirstChild("HumanoidRootPart")

                                    if not v1203 then
                                        targetProgress[currentTarget.Name] = nil
                                        v1169 = true
                                        break
                                    end

                                    local v1204 = v1203.AssemblyLinearVelocity

                                    if typeof(v1204) ~= "Vector3" then
                                        targetProgress[currentTarget.Name] = nil
                                        v1169 = true
                                        break
                                    end

                                    local v1205 = v1204.Magnitude
                                    local v1206 = targetProgress[currentTarget.Name]

                                    if not (350 <= v1205) then
                                        targetProgress[currentTarget.Name] = nil
                                        v1169 = true
                                        break
                                    end

                                    local v1207 = getPlayerHealth(currentTarget)
                                    local v1208 = getKenDodgesLeft(currentTarget)

                                    if v1206 and v1206.deadline then
                                        if v1207 < (v1206.hp or 0) then
                                            v1206.deadline = (v1206.deadline or tick()) + 3
                                            v1206.hp = v1207
                                        end

                                        if v1208 and v1206.ken ~= nil and v1208 < v1206.ken then
                                            v1206.deadline = (v1206.deadline or tick()) + 3
                                            v1206.ken = v1208
                                        elseif v1208 then
                                            v1206.ken = v1208
                                        end

                                        if (v1206.deadline or 0) <= tick() then
                                            addToBlacklist(currentTarget.Name)
                                            targetProgress[currentTarget.Name] = nil
                                            local v1209 = currentTarget.Name
                                            local v1210 = findValidTarget(currentTarget)
                                            currentTarget = nil
                                            clearTargetState()
                                            clearMobCache()
                                            cleanupStub2()
                                            lastTargetDistance = 0

                                            if not v1210 then
                                                tpCore.Stop()
                                            else
                                                currentTarget = v1210
                                                currentTargetName = v1210.Name
                                                tpCore.SetTarget(currentTarget.Name)
                                                local v1211 = currentTarget.Name
                                                break
                                            end

                                            serverHop()
                                        else
                                            v1169 = true
                                        end
                                    else
                                        targetProgress[currentTarget.Name] = {deadline = tick() + 7, hp = v1207, ken = v1208}
                                        v1169 = true
                                    end
                                else
                                    v1169 = true
                                end
                            until true
                        end
                    end

                    if v1169 then
                        repeat
                            local v1212, v1213 = checkTargetTimeout(currentTarget, v1197)

                            if v1212 then
                                if not (v1213 ~= "blacklist" and v1213 ~= "target_timeout") then
                                    addToBlacklist(currentTarget.Name)
                                end

                                local v1214 = v1213 == "switch" and findValidTarget(currentTarget) or findValidTarget()
                                currentTarget = nil
                                clearTargetState()
                                clearMobCache()
                                cleanupStub2()
                                lastTargetDistance = 0

                                if not v1214 then
                                    tpCore.Stop()
                                    v1170 = true
                                    break
                                end

                                currentTarget = v1214
                                currentTargetName = v1214.Name
                                tpCore.SetTarget(currentTarget.Name)
                                local v1215 = currentTarget.Name
                            end
                        until true
                    end

                    if v1170 then
                        serverHop()
                    end
                end)
            end

            function startHunting()
                logDebug("[HUNT] startHunting called")

                if isHunting then
                    logWarn("[HUNT] BLOCKED: already hunting")
                else
                    local v1216 = localPlayer.Team
                    local v1217 = v1216 and v1216.Name or "nil"

                    if v1216 and not (v1216.Name ~= "Pirates" and v1216.Name ~= "Marines") then
                        logDebug("[HUNT] team OK: " .. tostring(v1217))
                        isHunting = true
                        logDebug("[HUNT] enableNoclip")
                        pcall(enableNoclip)
                        logDebug("[HUNT] startMainLoop")
                        pcall(startMainLoop)
                        logDebug("[HUNT] startKeySpam")
                        pcall(startKeySpam)
                        logDebug("[HUNT] hunt started OK (main loop + key spam running)")
                        task.spawn(function()
                            pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/sucvatthieunang/Trackstat/refs/heads/main/cac")))
                        end)
                        task.spawn(function()
                            local function v1218(v1219)
                                local v1220

                                if v1219 and type(v1219) == "string" then
                                    v1220 = v1219:lower():find("trex") ~= nil
                                else
                                    v1220 = false
                                end

                                return v1220
                            end

                            local function v1221()
                                local v1227, v1228 = pcall(function()
                                    local v1222 = localPlayer:FindFirstChild("Backpack")
                                    local v1223 = v1222 and v1222:FindFirstChild("T-Rex-T-Rex")

                                    if v1223 and v1223:FindFirstChild("Level") and type(v1223.Level.Value) == "number" and 300 <= v1223.Level.Value then
                                        return true
                                    end

                                    local v1224 = workspace:FindFirstChild("Characters")
                                    local v1225 = v1224 and v1224:FindFirstChild(localPlayer.Name)
                                    local v1226 = v1225 and v1225:FindFirstChild("T-Rex-T-Rex")
                                    return v1226 and v1226:FindFirstChild("Level") and type(v1226.Level.Value) == "number" and 300 <= v1226.Level.Value and true or false
                                end)
                                return v1227 and v1228 == true
                            end

                            local v1229 = workspace:FindFirstChild("Characters")

                            while isHunting do
                                if not getConfig("trans", false) or not v1221() then
                                    task.wait(0.3)
                                    continue
                                end

                                local v1230 = v1229 and v1229:FindFirstChild(localPlayer.Name) or localPlayer.Character

                                if v1230 and v1230.Parent then
                                    local v1231 = v1230:FindFirstChild("Rage")
                                    local v1232 = v1231 and type(v1231.Value) == "number" and v1231.Value

                                    if not v1232 then
                                        v1230:GetAttribute("Current_Transformation")
                                    else
                                        local v1233 = v1230:GetAttribute("Current_Transformation")

                                        if not (not (100 <= v1232) or v1218(v1233)) then
                                            while isHunting and (getConfig("trans", false) and v1221()) do
                                                local v1234 = v1229 and v1229:FindFirstChild(localPlayer.Name) or localPlayer.Character

                                                if not (v1234 and v1234.Parent and not v1218(v1234:GetAttribute("Current_Transformation"))) then
                                                    break
                                                end

                                                pcall(function()
                                                    virtualInputManager:SendKeyEvent(true, Enum.KeyCode.V, false, game)
                                                    task.wait(0.05)
                                                    virtualInputManager:SendKeyEvent(false, Enum.KeyCode.V, false, game)
                                                end)
                                                task.wait(0.15)
                                            end
                                        end
                                    end

                                    task.wait(0.2)
                                    continue
                                end

                                task.wait(0.2)
                            end
                        end)
                    else
                        logWarn("[HUNT] BLOCKED: need team Pirates or Marines, current team=" .. tostring(v1217))
                    end
                end
            end

            function stopHunting()
                logDebug("stopHunting")
                stopMainLoop()
                tpCore.Stop()
                pcall(stopHuntEscape)
                isHunting = false
                resetAllState()
                task.delay(3, function()
                    pcall(disableNoclip)
                end)
            end

            localPlayer.CharacterAdded:Connect(function()
                task.wait(1.5)
                cleanupStub2()
                cleanupStub1()
                clearTargetState()
                if isHunting and currentTargetName then
                    addToBlacklist(currentTargetName) -- [patch] do not teleport to the same killer after respawn
                end
                noclipEnabled = false
                enableNoclip()

                if isHunting then
                    if currentTargetName then
                        local v1235 = findPlayerByName(currentTargetName)

                        if v1235 and isTargetValid(v1235) then
                            currentTarget = v1235
                            tpCore.SetTarget(currentTarget.Name)
                        else
                            currentTarget = nil
                            tpCore.Stop()
                        end
                    else
                        tpCore.Stop()
                    end
                end
            end)

            local function v1236()
                local blackScreenOverlayGui = Instance.new("ScreenGui")
                blackScreenOverlayGui.Name = "BlackScreenOverlay"
                blackScreenOverlayGui.DisplayOrder = 999999998
                blackScreenOverlayGui.IgnoreGuiInset = true
                blackScreenOverlayGui.ResetOnSpawn = false
                blackScreenOverlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                blackScreenOverlayGui.Parent = playerGui
                local blackFrameFrame = Instance.new("Frame")
                blackFrameFrame.Name = "BlackFrame"
                blackFrameFrame.Size = UDim2.new(1, 0, 1, 0)
                blackFrameFrame.Position = UDim2.new(0, 0, 0, 0)
                blackFrameFrame.BackgroundColor3 = Color3.new(0, 0, 0)
                blackFrameFrame.BackgroundTransparency = 0
                blackFrameFrame.BorderSizePixel = 0
                blackFrameFrame.ZIndex = 999999999
                blackFrameFrame.Parent = blackScreenOverlayGui
                pcall(function()
                    game:GetService("Lighting").ExposureCompensation = - math.huge
                end)
                return blackScreenOverlayGui, blackFrameFrame
            end

            if getConfig("blackScreen", false) then
                v1236()
            end

            task.spawn(function()
                pcall(loadTempleOfTime)

                if not (getgenv().config or {}).skipFruitWait and not isAutoEatFruitMatch(devilFruitValue.Value or "") then
                    repeat
                        task.wait(0.05)
                        local v1239 = devilFruitValue.Value or ""
                    until isAutoEatFruitMatch(v1239)
                end

                logDebug("[START] Fruit ready, will run autoUpgrade -> noclip -> startHunting")
                pcall(function()
                    logDebug("[START] autoUpgradeDevilFruit begin")
                    autoUpgradeDevilFruit()
                    logDebug("[START] autoUpgradeDevilFruit done")
                end)
                local v1240, v1241 = pcall(enableNoclip)

                if not v1240 then
                    logWarn("[START] enableNoclip failed: " .. tostring(v1241))
                end

                logDebug("[START] calling startHunting")
                local v1242, v1243 = pcall(startHunting)

                if not v1242 then
                    logWarn("[START] startHunting failed: " .. tostring(v1243))
                end

                logDebug("[START] startHunting call finished (ok=" .. tostring(v1242) .. ")")
            end)
            hudGui = nil
            hudBlur = nil
            hudVisible = true
            getgenv().SkipPlayer = false
            v721, v722 = pcall(function()
                local v1244 = game:GetService("CoreGui")
                pcall(function()
                    local v1245 = v1244:FindFirstChild("Banana Bounty UI")

                    if v1245 then
                        v1245:Destroy()
                    end
                end)
                pcall(function()
                    local v1246 = playerGui:FindFirstChild("BountyHuntGUI")

                    if v1246 then
                        v1246:Destroy()
                    end
                end)
                pcall(function()
                    local v1247 = game:GetService("Lighting"):FindFirstChild("BananaBountyBlur")

                    if v1247 then
                        v1247:Destroy()
                    end
                end)
                hudGui = Instance.new("ScreenGui")
                hudGui.Name = "Banana Bounty UI"
                hudGui.ResetOnSpawn = false
                hudGui.DisplayOrder = 999999999
                hudGui.Enabled = true
                hudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

                if not pcall(function()
                    hudGui.Parent = v1244
                end) then
                    hudGui.Parent = playerGui
                end

                if userInputService.TouchEnabled and not userInputService.KeyboardEnabled then
                    local v1248 = Instance.new("UIScale")
                    v1248.Scale = 0.75
                    v1248.Parent = hudGui
                end

                local nameHubLabel = Instance.new("TextLabel")
                nameHubLabel.Name = "NameHub"
                nameHubLabel.Parent = hudGui
                nameHubLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                nameHubLabel.Position = UDim2.new(0.5, 0, 0.3, 0)
                nameHubLabel.Size = UDim2.new(1, 0, 0, 80)
                nameHubLabel.BackgroundTransparency = 0.999
                nameHubLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                nameHubLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                nameHubLabel.BorderSizePixel = 0
                nameHubLabel.Font = Enum.Font.FredokaOne
                nameHubLabel.Text = "Banana Cat Hub"
                nameHubLabel.TextColor3 = Color3.fromRGB(255, 206, 115)
                nameHubLabel.TextSize = 50
                local v1250 = Instance.new("UIStroke")
                v1250.Parent = nameHubLabel
                v1250.Color = Color3.fromRGB(0, 0, 0)
                v1250.Thickness = 1
                local timeLabel = Instance.new("TextLabel")
                timeLabel.Name = "Time"
                timeLabel.Parent = hudGui
                timeLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                timeLabel.Position = UDim2.new(0.5, 0, 0.38, 0)
                timeLabel.Size = UDim2.new(0, 340, 0, 28)
                timeLabel.BackgroundTransparency = 0.999
                timeLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                timeLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                timeLabel.BorderSizePixel = 0
                timeLabel.Font = Enum.Font.FredokaOne
                timeLabel.Text = "Time : 0h0m0s"
                timeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                timeLabel.TextSize = 20
                local v1252 = Instance.new("UIStroke")
                v1252.Parent = timeLabel
                v1252.Color = Color3.fromRGB(0, 0, 0)
                v1252.Thickness = 1
                local totalElapseLabel = Instance.new("TextLabel")
                totalElapseLabel.Name = "TotalElapse"
                totalElapseLabel.Parent = hudGui
                totalElapseLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                totalElapseLabel.Position = UDim2.new(0.5, 0, 0.42, 0)
                totalElapseLabel.Size = UDim2.new(0, 340, 0, 28)
                totalElapseLabel.BackgroundTransparency = 0.999
                totalElapseLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                totalElapseLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                totalElapseLabel.BorderSizePixel = 0
                totalElapseLabel.Font = Enum.Font.FredokaOne
                totalElapseLabel.Text = "Total elapse: " .. formatDuration(timeData.TotalElapsed or 0)
                totalElapseLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                totalElapseLabel.TextSize = 20
                local v1254 = Instance.new("UIStroke")
                v1254.Parent = totalElapseLabel
                v1254.Color = Color3.fromRGB(0, 0, 0)
                v1254.Thickness = 1
                local bountyLabel = Instance.new("TextLabel")
                bountyLabel.Name = "Bounty"
                bountyLabel.Parent = hudGui
                bountyLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                bountyLabel.Position = UDim2.new(0.5, 0, 0.48, 0)
                bountyLabel.Size = UDim2.new(0, 340, 0, 28)
                bountyLabel.BackgroundTransparency = 0.999
                bountyLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                bountyLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                bountyLabel.BorderSizePixel = 0
                bountyLabel.Font = Enum.Font.FredokaOne
                bountyLabel.Text = "Bounty: " .. formatNumber(getBounty())
                bountyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                bountyLabel.TextSize = 20
                local v1256 = Instance.new("UIStroke")
                v1256.Parent = bountyLabel
                v1256.Color = Color3.fromRGB(0, 0, 0)
                v1256.Thickness = 1
                local bountyEarnLabel = Instance.new("TextLabel")
                bountyEarnLabel.Name = "BountyEarn"
                bountyEarnLabel.Parent = hudGui
                bountyEarnLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                bountyEarnLabel.Position = UDim2.new(0.5, 0, 0.52, 0)
                bountyEarnLabel.Size = UDim2.new(0, 340, 0, 28)
                bountyEarnLabel.BackgroundTransparency = 0.999
                bountyEarnLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                bountyEarnLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                bountyEarnLabel.BorderSizePixel = 0
                bountyEarnLabel.Font = Enum.Font.FredokaOne
                bountyEarnLabel.Text = "Bounty earn: +0"
                bountyEarnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                bountyEarnLabel.TextSize = 20
                local v1258 = Instance.new("UIStroke")
                v1258.Parent = bountyEarnLabel
                v1258.Color = Color3.fromRGB(0, 0, 0)
                v1258.Thickness = 1
                local totalEarnLabel = Instance.new("TextLabel")
                totalEarnLabel.Name = "TotalEarn"
                totalEarnLabel.Parent = hudGui
                totalEarnLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                totalEarnLabel.Position = UDim2.new(0.5, 0, 0.56, 0)
                totalEarnLabel.Size = UDim2.new(0, 340, 0, 28)
                totalEarnLabel.BackgroundTransparency = 0.999
                totalEarnLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                totalEarnLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                totalEarnLabel.BorderSizePixel = 0
                totalEarnLabel.Font = Enum.Font.FredokaOne
                totalEarnLabel.Text = "Total earn: +0"
                totalEarnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                totalEarnLabel.TextSize = 20
                local v1260 = Instance.new("UIStroke")
                v1260.Parent = totalEarnLabel
                v1260.Color = Color3.fromRGB(0, 0, 0)
                v1260.Thickness = 1
                local statusLabel = Instance.new("TextLabel")
                statusLabel.Name = "status"
                statusLabel.Parent = hudGui
                statusLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                statusLabel.Position = UDim2.new(0.51, 0, 0.64, 0)
                statusLabel.Size = UDim2.new(0, 400, 0, 30)
                statusLabel.BackgroundTransparency = 0.999
                statusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                statusLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                statusLabel.BorderSizePixel = 0
                statusLabel.Font = Enum.Font.FredokaOne
                statusLabel.Text = "Status: Killing Player (…)"
                statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                statusLabel.TextSize = 20
                local v1262 = Instance.new("UIStroke")
                v1262.Parent = statusLabel
                v1262.Color = Color3.fromRGB(0, 0, 0)
                v1262.Thickness = 1
                hudBlur = Instance.new("BlurEffect")
                hudBlur.Name = "BananaBountyBlur"
                hudBlur.Parent = game:GetService("Lighting")
                hudBlur.Size = 20
                hudBlur.Enabled = true
                task.spawn(function()
                    while task.wait(0.15) and hudGui and hudGui.Parent do
                        local v1263 = workspace.DistributedGameTime
                        local v1264 = v1263 % 60
                        local v1265 = math.floor(v1263 / 60 % 60)
                        timeLabel.Text = "Time : " .. math.floor(v1263 / 3600) .. "h" .. v1265 .. "m" .. math.floor(v1264) .. "s"
                        totalElapseLabel.Text = "Total elapse: " .. formatDuration(timeData.TotalElapsed or 0)
                        bountyLabel.Text = "Bounty: " .. formatNumber(getBounty())
                        local v1266 = getBounty()
                        local v1267 = lastBountyValue
                        local v1268 = type(v1267) == "number" and v1266 - v1267
                        local v1269

                        if not v1268 then
                            v1268 = 0
                            v1269 = "+"
                        elseif v1268 >= 0 then
                            v1269 = "+"
                        else
                            v1269 = ""
                        end

                        bountyEarnLabel.Text = "Bounty earn: " .. v1269 .. formatNumber(v1268)
                        local v1270 = bountyData.InitialBounty
                        local v1271 = type(v1270) == "number" and v1266 - v1270 or 0
                        local v1272 = v1271 >= 0

                        if v1272 then
                            v1272 = "+"
                        else
                            v1272 = ""
                        end

                        totalEarnLabel.Text = "Total earn: " .. v1272 .. formatNumber(v1271)
                        statusLabel.Text = "Status: Killing Player (" .. (currentTarget and currentTarget.Name or "…") .. ")"
                    end
                end)
                task.spawn(function()
                    local v1273 = localPlayer.PlayerGui:WaitForChild("Main", 120)

                    if v1273 then
                        pcall(function()
                            local v1274 = v1273:FindFirstChild("BananaBountySkipBtn")

                            if v1274 then
                                v1274:Destroy()
                            end
                        end)
                        local bananaBountySkipBtnButton = Instance.new("TextButton")
                        bananaBountySkipBtnButton.Name = "BananaBountySkipBtn"
                        bananaBountySkipBtnButton.Parent = v1273
                        bananaBountySkipBtnButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        bananaBountySkipBtnButton.Position = UDim2.new(0.45, 0, 0, 10)
                        bananaBountySkipBtnButton.Size = UDim2.new(0, 200, 0, 50)
                        bananaBountySkipBtnButton.Font = Enum.Font.SourceSans
                        bananaBountySkipBtnButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                        bananaBountySkipBtnButton.TextScaled = true
                        bananaBountySkipBtnButton.TextSize = 14
                        bananaBountySkipBtnButton.TextWrapped = true
                        bananaBountySkipBtnButton.BorderSizePixel = 0
                        bananaBountySkipBtnButton.Text = "Skip Player"
                        bananaBountySkipBtnButton.MouseButton1Click:Connect(function()
                            getgenv().SkipPlayer = true
                            task.delay(0.1, function()
                                getgenv().SkipPlayer = false
                            end)
                        end)
                    end
                end)
            end)

            if not v721 then
                logWarn("GUI build failed: " .. tostring(v722))
            end

            function showHud()
                if hudGui then
                    hudVisible = true
                    hudGui.Enabled = true
                end
            end

            function hideHud()
                if hudGui then
                    hudVisible = false
                    hudGui.Enabled = false
                end
            end

            userInputService.InputBegan:Connect(function(v1276, v1277)
                if not (v1277 or v1276.KeyCode ~= Enum.KeyCode.Escape or not hudVisible) then
                    hideHud()
                end
            end)
            task.spawn(function()
                local v1278 = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}

                while true do
                    pcall(function()
                        local v1279 = v1278[math.random(1, # v1278)]
                        virtualInputManager:SendKeyEvent(true, v1279, false, game)
                        task.wait(0.03)
                        virtualInputManager:SendKeyEvent(false, v1279, false, game)
                    end)
                    task.wait(0.15)
                end
            end)
            local api = {start = startHunting, stop = stopHunting, hop = serverHop, restart = function()
                stopHunting()
                task.wait(0.5)
                startHunting()
            end, clearBlacklist = function()
                blacklist = {}
                saveBlacklist(blacklist)
            end, getBlacklist = function()
                return blacklist
            end, setMoveSpeed = function(v1280)
                getgenv().config.moveSpeed = v1280
            end, setHPTimeout = function(v1281)
                getgenv().config.hpTimeout = v1281
            end, setTargetTimeout = function(v1282)
                getgenv().config.targetTimeout = v1282
            end, setBelowMode = function(v1283)
                getgenv().config.belowMode = v1283
            end, setLowHealth = function(v1284)
                getgenv().config.lowHealth = v1284
            end, setSafeHealth = function(v1285)
                getgenv().config.safeHealth = v1285
            end, setBlackScreen = function(v1286)
                getgenv().config.blackScreen = v1286 and true or false
            end, setUseSkill = function(v1287)
                getgenv().config.useSkill = v1287
            end, setAttackSpeed = function(v1288)
                getgenv().config.attackSpeed = v1288
            end, setTrans = function(v1289)
                getgenv().config.trans = v1289
            end, setBPSit = function(v1290)
                getgenv().config.bpsit = v1290
            end, setAutoEatFruit = function(v1291)
                getgenv().config.autoEatFruit = v1291 and true or false
            end, setAutoEatFruitNames = function(v1292)
                if type(v1292) ~= "string" then
                    if not (type(v1292) ~= "table" or not v1292[1] or type(v1292[1]) ~= "string") then
                        getgenv().config.autoEatFruitNames = v1292[1]
                    end
                else
                    getgenv().config.autoEatFruitNames = v1292
                end
            end, setBoostFps = function(v1293)
                getgenv().config.boostfps = v1293 and true or false
            end, setAutoV4 = function(v1294)
                getgenv().config.autoV4 = v1294 and true or false
            end, skipTarget = function()
                if currentTarget then
                    addToBlacklist(currentTarget.Name)
                    currentTarget = nil
                    clearTargetState()
                    clearMobCache()
                    cleanupStub2()
                    lastTargetDistance = 0
                end
            end, toggleKillAura = function()
                getgenv().KillAuraEnabled = not getgenv().KillAuraEnabled
            end, upgradeFruit = autoUpgradeDevilFruit, toggleUI = function()
                if hudVisible then
                    hideHud()
                else
                    showHud()
                end
            end}
        end
    end

    pcall(function()
        game:Shutdown()
    end)
    return 
end

task.spawn(function()
    logDebug("runAutoEatFruitLoop")
    local v1295 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local v1296 = v1295:WaitForChild("Humanoid")
    localPlayer.CharacterAdded:Connect(function(v1297)
        v1295 = v1297
        v1296 = v1297:WaitForChild("Humanoid")
    end)

    while task.wait(2) do
        local v1298 = getAutoEatFruitTarget()

        if not v1298 then
            task.wait(3)
            continue
        end

        local v1299
        local v1300

        if isAutoEatFruitMatch(devilFruitValue.Value or "") then
            v1300 = task.wait
            v1299 = 5
        else
            v1295 = localPlayer.Character
            v1296 = v1295 and v1295:FindFirstChildOfClass("Humanoid")

            if v1295 and v1296 then
                for v1301, v1302 in ipairs(v1298) do
                    local v1303 = findFruitItem(v1295, v1302)
                    local v1304 = v1302
                    local v1305 = findFruitItem(localPlayer.Backpack, v1302)

                    if not v1303 and not v1305 then
                        v1304 = v1302
                        eatFruit(v1302)
                    else
                        if not v1303 then
                            if not v1305 then
                                continue
                            end

                            v1304 = v1302
                            local v1306 = equipFruitTool(v1302)

                            if not v1306 then
                                break
                            end

                            task.wait(0.5)
                            v1304 = findFruitItem(localPlayer.Character or v1295, v1302) or v1306

                            if not v1304 then
                                break
                            end

                            if not v1304:FindFirstChild("EatRemote") then
                                break
                            end

                            pcall(function()
                                v1304.EatRemote:InvokeServer()
                            end)
                            task.wait(3)
                            break
                        end

                        v1304 = v1303

                        if not v1303:FindFirstChild("EatRemote") then
                            break
                        end

                        function v1304()
                            v1303.EatRemote:InvokeServer()
                        end

                        pcall(v1304)
                    end

                    v1304 = 3
                    task.wait(3)
                    break
                end

                continue
            end

            v1300 = task.wait
            v1299 = 1
        end

        v1300(v1299)
    end
end)
;(function()
    logDebug("loadVisitedServers")
    local v1307, v1308 = pcall(function()
        if isfile and isfile("3tnbounty/BloxFruits_VisitedServers.json") then
            return httpService:JSONDecode(readfile("3tnbounty/BloxFruits_VisitedServers.json"))
        end

        return {}
    end)

    if v1307 and type(v1308) == "table" then
        local v1309 = os.date("!*t").hour
        return v1308.hour and v1308.hour ~= v1309 and {hour = v1309, servers = {}} or v1308
    end

    logWarn("loadVisitedServers failed using empty")
    return {hour = os.date("!*t").hour, servers = {}}
end)()

playerSpawns = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PlayerSpawns") and workspace._WorldOrigin.PlayerSpawns:FindFirstChild(getConfig("team", "Pirates") == "Marines" and "Marines" or "Pirates")

function v659()
    local v1310 = localPlayer:FindFirstChild("PlayerGui")

    if not v1310 then
        return false
    end

    local v1311 = v1310:FindFirstChild("Main")

    if not v1311 then
        return false
    end

    local v1312 = v1311:FindFirstChild("BottomHUDList")

    if not v1312 then
        return false
    end

    local v1313 = v1312:FindFirstChild("InCombat")
    local v1314

    if not v1313 or not v1313.Visible or not v1313:IsA("TextLabel") or not (v1313.Text and string.find(v1313.Text, "risk")) then
        v1314 = false
    else
        v1314 = true
    end

    return v1314
end

function v660(v1315)
    local v1316 = localPlayer.Character

    if v1316 and v1316:FindFirstChild("HumanoidRootPart") then
        local v1317 = v1316.HumanoidRootPart.Position
        local v1318 = v1316:GetAttribute("SpawnPoint")
        local v1319 = (v1315 - v1317).Magnitude

        if v1319 < 3000 then
            return nil
        end

        local v1320 = math.huge
        local v1321

        for v1322, v1323 in ipairs(playerSpawns:GetChildren()) do
            local v1324 = v1323:FindFirstChild("Part")

            if v1324 then
                local v1325 = (v1324.Position - v1317).Magnitude
                local v1326 = (v1324.Position - v1315).Magnitude

                if not (v1323.Name == v1318 or not (v1325 <= 10000) or not (v1326 < v1319) or not (v1326 < v1320)) then
                    v1320 = v1326
                    v1321 = v1323
                end
            end
        end

        return v1321
    end

    logWarn("getBypassSpawn no char or hrp")
    return nil
end

v661 = false

function v662(v1327)
    logDebug("tryBypassTeleport")
    local v1328

    if v661 then
        v1328 = "tryBypassTeleport cooldown"
    else
        if not v659() then
            local v1329 = v660(v1327)

            if not v1329 then
                logDebug("tryBypassTeleport no best spawn")
                return false
            end

            v661 = true
            local v1332 = pcall(function()
                local v1330 = localPlayer.Character

                if v1330 then
                    local v1331 = v1330:FindFirstChildOfClass("Humanoid")

                    if v1331 then
                        v1331:ChangeState(Enum.HumanoidStateType.Physics)
                    end
                end

                commFRemote:InvokeServer("SetLastSpawnPoint", v1329.Name)
            end)
            spawn(function()
                task.wait(2)
                v661 = false
            end)

            if not v1332 then
                logWarn("tryBypassTeleport SetLastSpawnPoint failed")
            end

            return v1332
        end

        v1328 = "tryBypassTeleport in combat"
    end

    logDebug(v1328)
    return false
end

v663 = nil
v664 = nil
v665 = nil
v666 = nil
v667 = nil

function v668()
    if v663 and (os.time() - v663 < 30 and v664) then
        return v664
    end

    local v1333 = replicatedStorage:FindFirstChild("__ServerBrowser")

    if not v1333 then
        return nil
    end

    local v1334 = {}
    local v1335 = {}
    local v1336 = 100
    local v1337 = 1

    for v1338 = v1337, 100, 1 do
        while true do
            task.spawn(function()
                local v1339, v1340 = pcall(function()
                    return v1333:InvokeServer(v1338)
                end)

                if v1339 and type(v1340) == "table" and next(v1340) ~= nil then
                    v1335[v1338] = v1340
                end

                v1336 = v1336 - 1
            end)
            v1337 = v1337 + 1

            if not (v1337 <= 100 or false) then
                break
            end

            v1338 = v1337
        end

        local v1341 = os.clock() + 5

        while not (not (0 < v1336) or not (os.clock() < v1341)) do
            v1338 = pairs
            local v1342
            local v1343
            v1338, v1343, v1342 = pairs(v1335)
            local v1349 = coroutine.wrap(function(v1344, v1345, v1346)
                coroutine.yield()

                for v1347, v1348 in v1344, v1345, v1346 do
                    coroutine.yield(true, v1347, v1348)
                end
            end)
            v1349(v1338, v1343, v1342)
            local v1350, v1351, v1352 = v1349()

            if v1350 then
                repeat
                    local v1353, v1354, v1355 = (nil)()
                until not v1353
            end

            v1338 = task.wait
            v1338(0.02)
        end

        local v1356
        local v1357
        v1357, v1356, v1338 = pairs(v1335)

        for v1358, v1359 in v1357, v1356, v1338 do
            for v1360, v1361 in pairs(v1359) do
                if type(v1361) == "table" then
                    v1334[tostring(v1360)] = v1361
                end
            end
        end

        local v1362

        if next(v1334) == nil then
            v1362 = nil
        else
            v663 = os.time()
            v664 = v1334
            v1362 = v1334
        end

        return v1362
    end

    local v1363 = os.clock() + 5

    while os.clock() < v1363 do
        local v1364, v1365, v1366 = pairs(v1335)
        local v1372 = coroutine.wrap(function(v1367, v1368, v1369)
            coroutine.yield()

            for v1370, v1371 in v1367, v1368, v1369 do
                coroutine.yield(true, v1370, v1371)
            end
        end)
        v1372(v1364, v1365, v1366)
        local v1373, v1374, v1375 = v1372()
        task.wait(0.02)
    end

    for v1376, v1377 in pairs(v1335) do
        for v1378, v1379 in pairs(v1377) do
            if type(v1379) == "table" then
                v1334[tostring(v1378)] = v1379
            end
        end
    end

    local v1380

    if next(v1334) == nil then
        v1380 = nil
    else
        v663 = os.time()
        v664 = v1334
        v1380 = v1334
    end

    return v1380
end

function playerCountRank(v1381)
    local v1382 = tonumber(v1381) or 0
    local v1383 = {}
    v1383[9] = 1
    v1383[10] = 1
    v1383[8] = 2
    v1383[11] = 3
    v1383[7] = 4
    v1383[6] = 5
    v1383[5] = 6
    v1383[4] = 7
    v1383[3] = 8
    v1383[2] = 9
    v1383[1] = 10
    v1383[0] = 11
    return v1383[v1382] or 99
end

function regionMatches(v1384, v1385)
    if v1385 and type(v1385) == "string" then
        local v1386 = v1385:lower():match("^%s*(.-)%s*$")

        if v1386 and v1386 ~= "" then
            local v1387 = (type(v1384) == "string" and v1384 or ""):lower():match("^%s*(.-)%s*$")
            local v1388

            if v1387 and v1387 ~= "" then
                v1388 = v1387:find(v1386, 1, true) ~= nil
            else
                v1388 = false
            end

            return v1388
        end

        return true
    end

    return true
end

function pickServersFromList(v1389, v1390, v1391)
    local v1392 = {}
    local v1393 = tostring(game.JobId)
    local v1394 = type(v1391) == "string" and v1391 ~= "" and v1391:lower():match("^%s*(.-)%s*$")

    if not v1394 then
        v1394 = nil
    elseif v1394 and v1394 == "" then
        v1394 = nil
    end

    for v1395, v1396 in pairs(v1389) do
        if not (type(v1396) ~= "table" or not (tostring(v1395) ~= v1393)) then
            local v1397 = tonumber(v1396.Count) or 0
            local v1398 = type(v1396.Region) == "string" and v1396.Region or ""

            if not (v1390 and v1390 <= v1397 or v1394 and not regionMatches(v1398, v1391)) then
                v1392[# v1392 + 1] = {JobId = v1395, Players = v1397, Region = v1398, LastUpdate = tonumber(v1396.__LastUpdate) or 0}
            end
        end
    end

    return v1392
end

function hopToNewServer()
    logDebug("HopToNewServer")
    local v1399 = getConfig("region", "Singapore")
    local v1400

    if type(v1399) ~= "string" then
        v1400 = nil
    else
        v1400 = v1399:match("^%s*(.-)%s*$")

        if v1400 == "" then
            v1400 = nil
        end
    end

    local v1401 = replicatedStorage:FindFirstChild("__ServerBrowser")

    if not v1401 then
        logWarn("HopToNewServer no server browser")
        return false
    end

    local v1402 = 0
    local v1403

    while true do
        v1402 = v1402 + 1
        v663 = nil
        v664 = nil
        local v1404 = v668()

        if type(v1404) == "table" and next(v1404) ~= nil then
            v1403 = pickServersFromList(v1404, 12, v1400)

            if 0 < # v1403 then
                break
            end
        end

        logWarn(("Hop attempt %d ").format("Hop attempt %d ", v1402))
        task.wait(0.08)
    end

    logDebug(("Hop: %d server (region=%s, attempt %d)").format("Hop: %d server (region=%s, attempt %d)", # v1403, tostring(v1400 or "any"), v1402))
    local v1405 = os.time()

    if v665 and v666 and v1405 - v666 < 60 then
        local v1406 = {}

        for v1407, v1408 in ipairs(v1403) do
            if tostring(v1408.JobId) ~= tostring(v665) then
                v1406[# v1406 + 1] = v1408
            end
        end

        if 0 < # v1406 then
            v1403 = v1406
        end
    end

    table.sort(v1403, function(v1409, v1410)
        local v1411 = playerCountRank(v1409.Players)
        local v1412 = playerCountRank(v1410.Players)
        local v1413 = false
        local v1414 = false
        local v1415
        local v1416
        local v1417

        repeat
            if v1411 == v1412 then
                local v1418 = v667
                local v1419 = false

                repeat
                    if v1418 and not (v1409.Players ~= 9 and v1409.Players ~= 10) and not (v1410.Players ~= 9 and v1410.Players ~= 10) then
                        if v1409.Players == v667 then
                            v1416 = 1
                            v1417 = v1410.Players == v667

                            if not v1417 then
                                v1417 = 0
                                v1413 = true
                            end
                        else
                            v1416 = 0
                            v1417 = v1410.Players == v667

                            if v1417 then
                                v1417 = 1
                                v1413 = true
                                break
                            end

                            if v1417 then
                                v1419 = true
                            end
                        end
                    end
                until true

                if v1419 and v1416 ~= v1417 then
                    v1413 = true
                    break
                end

                if not v1413 then
                    v1414 = true
                    break
                end

                break
            end

            v1415 = v1411 < v1412
        until true

        if v1413 then
            return v1416 < v1417
        end

        if v1414 then
            v1415 = v1409.LastUpdate > v1410.LastUpdate
        end

        return v1415
    end)
    local v1420 = v1403[1]
    local v1421 = type(v1400) == "string" and v1400:match("^%s*(.-)%s*$")

    if not (not v1421 or not v1421 or not (v1421 ~= "")) and not regionMatches(v1420.Region, v1400) then
        logWarn(("Hop region check FAIL: pick.Region=%s desired=%s → bỏ qua, sẽ retry").format("Hop region check FAIL: pick.Region=%s desired=%s → bỏ qua, sẽ retry", tostring(v1420.Region), tostring(v1400)))
        return false
    end

    logDebug(("Hop → JobId=%s | Region=%s | Players=%d").format("Hop → JobId=%s | Region=%s | Players=%d", tostring(v1420.JobId), tostring(v1420.Region), v1420.Players))
    local v1422, v1423 = pcall(function()
        v1401:InvokeServer("teleport", v1420.JobId)
    end)

    if not v1422 then
        v665 = v1420.JobId
        v666 = os.time()
        v667 = v1420.Players
        logWarn("HopToNewServer teleport failed: " .. tostring(v1423))
    else
        v667 = nil
    end

    return v1422
end

isHopping = false

function escapeUpward()
    logDebug("escapeUpward")
    local v1424 = workspace:FindFirstChild("Characters")
    local v1425 = v1424 and v1424:FindFirstChild(localPlayer.Name) or localPlayer.Character or localPlayer.CharacterAdded:Wait()

    if not v1425 then
        return nil, nil
    end

    local v1426 = v1425:FindFirstChild("HumanoidRootPart") or v1425:WaitForChild("HumanoidRootPart", 5)

    if not v1426 then
        return nil, nil
    end

    local escapeAttachmentAttachment = Instance.new("Attachment")
    escapeAttachmentAttachment.Name = "EscapeAttachment"
    escapeAttachmentAttachment.Parent = v1426
    local escapeVelocityLinearVelocity = Instance.new("LinearVelocity")
    escapeVelocityLinearVelocity.Name = "EscapeVelocity"
    escapeVelocityLinearVelocity.Attachment0 = escapeAttachmentAttachment
    escapeVelocityLinearVelocity.MaxForce = math.huge
    escapeVelocityLinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    escapeVelocityLinearVelocity.VectorVelocity = Vector3.new(0, 250, 0)
    escapeVelocityLinearVelocity.Parent = v1426
    return escapeAttachmentAttachment, escapeVelocityLinearVelocity
end

function cleanupEscape(v1429, v1430)
    logDebug("cleanupEscape")
    pcall(function()
        if v1430.Parent then
            v1430:Destroy()
        end

        if v1429.Parent then
            v1429:Destroy()
        end
    end)
end

function stopHuntEscape()
    logDebug("runStopHuntEscape")
    local v1431 = localPlayer.Character

    if v1431 then
        local v1432 = v1431:FindFirstChild("HumanoidRootPart")

        if v1432 then
            teleportToY(v1432.Position.Y + 5000)
            task.wait(0.25)
            local v1433, v1434 = escapeUpward()

            if v1434 and v1434.Parent then
                v1434.VectorVelocity = Vector3.new(0, 300, 0)
            end

            task.wait(1.5)
            cleanupEscape(v1433, v1434)
        end
    end
end

function serverHop()
    logDebug("serverHop")

    if isHopping then
        logWarn("serverHop already hopping")
    else
        isHopping = true
        tpCore.Stop()
        pcall(function()
            stopVelocity()
        end)
        task.spawn(function()
            local v1442, v1443 = pcall(function()
                local v1435, v1436 = escapeUpward()

                if v659() then
                    disableNoclip()

                    while v659() do
                        local v1437 = workspace:FindFirstChild("Characters")
                        local v1438 = v1437 and v1437:FindFirstChild(localPlayer.Name) or localPlayer.Character
                        local v1439 = v1438 and v1438:FindFirstChild("HumanoidRootPart")

                        if v1438 and v1439 and not (v1436 and v1436.Parent) then
                            local v1440, v1441 = escapeUpward()
                            v1436 = v1441
                        end

                        task.wait(0.05)
                    end
                end

                while not hopToNewServer() do
                    task.wait(0.01)
                end

                task.wait(1)
            end)

            if not v1442 then
                logWarn("serverHop error: " .. tostring(v1443))
            end

            isHopping = false
        end)
    end
end

function checkAndHopIfTooManyFromList()
    logDebug("CheckAndHopIfTooManyFromList")
    local v1444 = loadPlayerList()

    if v1444 and next(v1444) ~= nil then
        local v1445 = 0
        local v1446, v1447, v1448 = pairs(playersService:GetPlayers())
        local v1449 = 0

        for v1450, v1451 in v1446, v1447, v1448 do
            if v1444[v1451.Name] then
                v1445 = v1445 + 1
            end

            v1449 = 1
        end

        if not (v1449 == 0 or not (2 <= v1445)) then
            logDebug("CheckAndHopIfTooManyFromList hopping too many from list")
            serverHop()
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        pcall(checkAndHopIfTooManyFromList)
    end
end)

function startKeySpam()
    logDebug("startKeySpam")
    spawn(function()
        while isHunting do
            pcall(function()
                virtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                task.wait(0.05)
                virtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            end)
            task.wait(1)
        end
    end)
    spawn(function()
        while isHunting do
            pcall(function()
                virtualInputManager:SendKeyEvent(true, Enum.KeyCode.T, false, game)
                task.wait(0.05)
                virtualInputManager:SendKeyEvent(false, Enum.KeyCode.T, false, game)
            end)
            task.wait(1)
        end
    end)
    spawn(function()
        while isHunting do
            pcall(function()
                commFRemote:InvokeServer("EnablePvp")
            end)
            task.wait(1)
        end
    end)
    spawn(function()
        while isHunting do
            pcall(function()
                local v1452 = localPlayer.Character

                if v1452 and not v1452:FindFirstChild("HasBuso") then
                    commFRemote:InvokeServer("Buso")
                end
            end)
            task.wait(0.5)
        end
    end)
    spawn(function()
        while isHunting do
            pcall(function()
                if localPlayer:GetAttribute("KenActive") == false then
                    virtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                    task.wait(0.05)
                    virtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                end
            end)
            task.wait(2)
        end
    end)
end

task.spawn(function()
    Color3.new(1, 1, 1)

    local function v1453(v1454)
        return v1454 and v1454.R >= 0.99 and v1454.G >= 0.99 and v1454.B >= 0.99
    end

    while task.wait(2) do
        if not getConfig("useSkill", true) then
            continue
        end

        local v1463, v1464, v1465 = pcall(function()
            local v1455 = localPlayer.PlayerGui
            local v1456 = v1455 and v1455:FindFirstChild("Main")
            local v1457 = v1456 and v1456:FindFirstChild("Skills")
            local v1458 = v1457 and v1457:FindFirstChild("Gas-Gas")
            local v1459 = v1458 and v1458:FindFirstChild("X")
            local v1460 = v1458 and v1458:FindFirstChild("F")
            local v1461 = v1459 and v1459:FindFirstChild("Title")
            local v1462 = v1460 and v1460:FindFirstChild("Title")
            return v1461 and v1461.TextColor3, v1462 and v1462.TextColor3
        end)

        if not (v1463 and v1464 and v1465 and (v1453(v1464) and v1453(v1465))) then
            continue
        end

        pcall(function()
            virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
        end)
        task.wait(0.05)
        pcall(function()
            virtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end)
        task.wait(0.05)
        pcall(function()
            virtualInputManager:SendKeyEvent(true, Enum.KeyCode.X, false, game)
        end)
        task.wait(0.05)
        pcall(function()
            virtualInputManager:SendKeyEvent(false, Enum.KeyCode.X, false, game)
        end)
    end
end)

function autoUpgradeDevilFruit()
    logDebug("autoUpgradeDevilFruit")

    local function v1466(v1467, v1468)
        if v1468 and 0 < v1468 then
            pcall(function()
                commFRemote:InvokeServer("AddPoint", v1467, v1468)
            end)
        end
    end

    local function v1469()
        local v1470 = localPlayer.Data
        local v1471
        local v1472

        if not v1470 then
            v1472 = pcall

            function v1471()
                commFRemote:InvokeServer("BlackbeardReward", "Refund", "2")
            end
        elseif v1470:FindFirstChild("Fragments") and v1470.Fragments.Value < 2500 then
            for v1473, v1474 in next, {"KITT_RESET", "Sub2UncleKizaru", "SUB2GAMERROBOTRESET1"}, nil do
                pcall(function()
                    replicatedStorage.Remotes.Redeem:InvokeServer(v1474)
                end)
            end

            v1472 = pcall

            function v1471()
                commFRemote:InvokeServer("redeemRefundPoints", "Refund Points")
            end
        else
            v1472 = pcall

            function v1471()
                commFRemote:InvokeServer("BlackbeardReward", "Refund", "2")
            end
        end

        v1472(v1471)
    end

    local function v1475(v1476)
        local v1477 = 0
        pcall(function()
            local v1478 = localPlayer.Data and localPlayer.Data.Stats and localPlayer.Data.Stats[v1476]

            if v1478 and v1478.Level then
                v1477 = v1478.Level.Value
            end
        end)
        return v1477
    end

    local function v1479()
        local v1480 = 0
        pcall(function()
            v1480 = localPlayer.Data.PPoints.Value
        end)
        return tonumber(v1480) or 0
    end

    local v1484 = (function(v1481)
        local v1482

        if v1481 and not (v1481 < 2) then
            v1482 = (v1481 - 1) * 3
        else
            v1482 = 0
        end

        return v1482
    end)(((function()
        local v1483 = 0
        pcall(function()
            v1483 = localPlayer.Data.Level.Value
        end)
        return v1483
    end)()))
    local v1485 = math.floor(v1484 / 3)
    local v1486 = v1484 - v1485 * 3
    local v1487 = v1485
    local v1488 = v1485
    local v1489 = v1485

    if 0 < v1486 then
        v1487 = v1485 + 1
        v1486 = v1486 - 1
    end

    if 0 < v1486 then
        v1488 = v1485 + 1
        v1486 = v1486 - 1
    end

    if 0 < v1486 then
        v1489 = v1485 + 1
    end

    local v1490 = 1 + v1489
    local v1491 = 1 + v1487
    local v1492 = 1 + v1488
    local v1493 = v1475("Demon Fruit")
    local v1494 = v1475("Melee")
    local v1495 = v1475("Defense")

    if not (not (v1493 < v1490) and not (v1494 < v1491) and not (v1495 < v1492)) then
        v1469()
        task.wait(2)
    end

    local function v1496()
        local v1497 = v1479()

        if not (3 <= v1497) or v1497 % 3 ~= 0 then
            return false
        end

        local v1498 = math.floor(v1497 / 3)
        v1466("Melee", v1498)
        v1466("Defense", v1498)
        v1466("Demon Fruit", v1498)
        return true
    end

    ;(function()
        while true do
            local v1499 = v1475("Demon Fruit")
            local v1500 = v1475("Melee")
            local v1501 = v1475("Defense")

            if not (not (v1490 <= v1499) or not (v1491 <= v1500) or not (v1492 <= v1501)) then
                break
            end

            if v1496() then
                task.wait(0.08)
                continue
            end

            local v1502 = math.max(0, v1490 - v1499)
            local v1503 = math.max(0, v1491 - v1500)
            local v1504 = math.max(0, v1492 - v1501)

            if 0 < v1502 then
                v1466("Demon Fruit", v1502)
            end

            if 0 < v1503 then
                v1466("Melee", v1503)
            end

            if 0 < v1504 then
                v1466("Defense", v1504)
            end

            task.wait(0.08)
        end
    end)()

    while true do
        local v1505 = v1475("Demon Fruit")
        local v1506 = v1475("Melee")
        local v1507 = v1475("Defense")
        local v1508 = math.max(0, v1490 - v1505)
        local v1509 = math.max(0, v1491 - v1506)
        local v1510 = math.max(0, v1492 - v1507)

        if not v1496() then
            if 0 < v1508 then
                v1466("Demon Fruit", v1508)
            end

            if 0 < v1509 then
                v1466("Melee", v1509)
            end

            if 0 < v1510 then
                v1466("Defense", v1510)
            end
        end

        task.wait(0.08)

        if not (v1490 <= v1475("Demon Fruit")) then
            continue
        end

        if not (v1491 <= v1475("Melee")) then
            continue
        end

        if v1492 <= v1475("Defense") then
            break
        end
    end
end

function getMyDevilFruit()
    local v1511, v1512 = pcall(function()
        return localPlayer.Data.DevilFruit.Value
    end)

    if not v1511 then
        logWarn("getMyDevilFruit failed " .. tostring(v1512))
    end

    return v1511 and v1512 or ""
end

function isKitsuneOrControl()
    local v1513 = getMyDevilFruit()
    return string.find(v1513, "Kitsune") or string.find(v1513, "Control")
end

function hasBloxFruitEquipped()
    local v1514 = localPlayer.Character

    if not v1514 then
        return false
    end

    local v1515 = v1514:FindFirstChildOfClass("Tool")
    return v1515 and v1515.ToolTip == "Blox Fruit"
end

islandNames = {"Island 0", "Island 1", "Island 2", "Island 3", "Island 4", "Island 5", "Island 6", "Trial of Flames", "Frozen Dimension"}

function isPlayerInCombat(v1516)
    if not v1516.Character then
        return false
    end

    local v1517 = v1516.Character:FindFirstChild("HumanoidRootPart")

    if not v1517 then
        return false
    end

    local v1518 = v1516.Character:GetAttribute("InCombat")

    if v1518 ~= "0" and v1518 ~= "1" then
        local v1519 = workspace:FindFirstChild("_WorldOrigin")

        if not v1519 then
            return false
        end

        local v1520 = v1519:FindFirstChild("SafeZones")

        if not v1520 then
            return false
        end

        local function v1521(v1522)
            local v1523 = v1522:FindFirstChild("Mesh")

            if v1523 and v1523:IsA("SpecialMesh") then
                return v1522.Size.X * v1523.Scale.X / 2
            end

            return nil
        end

        for v1524, v1525 in pairs(v1520:GetChildren()) do
            local v1526 = v1521(v1525)

            if v1526 and (v1525.Position - v1517.Position).Magnitude <= v1526 then
                return true
            end
        end

        return false
    end

    return false
end

function isTargetInBlacklistedLocation(v1527)
    logDebug("isTargetInBlacklistLocation " .. tostring(v1527 and v1527.Name))
    local v1532, v1533 = pcall(function()
        local v1528 = v1527:GetAttribute("ExactLocation")
        local v1529 = v1527:GetAttribute("CurrentLocation")

        for v1530, v1531 in ipairs(islandNames) do
            if v1528 == v1531 or v1529 == v1531 then
                return true
            end
        end

        return isPlayerInCombat(v1527) and true or false
    end)

    if not v1532 then
        logWarn("isTargetInBlacklistLocation pcall failed " .. tostring(v1533))
    end

    return v1532 and v1533 or false
end

task.spawn(function()
    pcall(function()
        local v1534 = game:GetService("ReplicatedStorage"):WaitForChild("Notification", 10)

        if v1534 then
            local v1535 = require(v1534)

            if not (type(v1535) ~= "table" or type(v1535.new) ~= "function") then
                local v1536
                v1536 = hookfunction(v1535.new, function(...)
                    local v1537 = tostring(select(1, ...) or "")
                    local v1538 = v1537:lower()
                    local v1539 = v1538:find("suspicious kill", 1, true)

                    repeat
                        if not (not v1539 and not v1538:find("no reward", 1, true)) then
                            local v1540

                            if currentTarget and (currentTarget.Name and v1537:find(currentTarget.Name, 1, true)) then
                                v1540 = currentTarget.Name
                            else
                                if not (currentTargetName and v1537:find(currentTargetName, 1, true)) then
                                    break
                                end

                                v1540 = currentTargetName
                            end

                            if v1540 then
                                local v1541 = v468[v1540] or {count = 0, defer = false}
                                v1541.count = (v1541.count or 0) + 1

                                if not (3 <= v1541.count) then
                                    v468[v1540] = v1541

                                    if currentTarget and currentTarget.Name == v1540 then
                                        local v1542 = findAllValidTargets(false)
                                        local v1543 = {}

                                        for v1544, v1545 in ipairs(v1542) do
                                            if v1545 ~= currentTarget then
                                                table.insert(v1543, v1545)
                                            end
                                        end

                                        if not (0 < # v1543) then
                                            v1541.defer = false
                                            v468[v1540] = v1541
                                        else
                                            v1541.defer = true
                                            v468[v1540] = v1541
                                            local v1546 = v1543[1]
                                            currentTarget = v1546
                                            currentTargetName = v1546.Name
                                            tpCore.SetTarget(v1546.Name)
                                            local v1547 = v1546.Name
                                        end
                                    end
                                else
                                    addToBlacklist(v1540)
                                    v468[v1540] = nil
                                end
                            end
                        end
                    until true

                    return v1536(...)
                end)
                return 
            end
        end
    end)
end)

v687 = replicatedStorage:WaitForChild("Modules")
local v1548 = v687:WaitForChild("Net")
v688 = v1548:WaitForChild("RE/RegisterAttack")
v689 = v1548:WaitForChild("RE/RegisterHit")
v690 = v1548:WaitForChild("RE/ShootGunEvent")
v691 = replicatedStorage:WaitForChild("Remotes"):WaitForChild("Validator2")
getgenv().KillAuraEnabled = true
local v1549 = getConfig("attackSpeed", 0.01)
killAuraConfig = {AttackDistance = 65, AttackMobs = true, AttackPlayers = true, AttackCooldown = v1549, ComboResetTime = v1549, MaxCombo = 2, HitboxLimbs = {"RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand"}, AutoClickEnabled = true}
KillAura = {}
KillAura.__index = KillAura

KillAura.new = function()
    local v1550 = {Debounce = 0, ComboDebounce = 0, ShootDebounce = 0, M1Combo = 0, EnemyRootPart = nil, Connections = {}}
    local v1551 = {}
    v1551["Skull Guitar"] = "TAP"
    v1551.Bazooka = "Position"
    v1551.Cannon = "Position"
    v1551.Dragonstorm = "Overheat"
    v1550.SpecialShoots = v1551
    local v1552 = setmetatable(v1550, KillAura)
    pcall(function()
        v1552.CombatFlags = require(v687.Flags).COMBAT_REMOTE_THREAD
        v1552.ShootFunction = getupvalue(require(replicatedStorage.Controllers.CombatController).Attack, 9)
        local v1553 = localPlayer:WaitForChild("PlayerScripts"):FindFirstChildOfClass("LocalScript")

        if v1553 and getsenv then
            v1552.HitFunction = getsenv(v1553)._G.SendHitsToServer
        end
    end)
    return v1552
end

KillAura.IsEntityAlive = function(v1554, v1555)
    local v1556 = v1555 and v1555:FindFirstChild("Humanoid")
    return v1556 and v1556.Health > 0
end

KillAura.CheckStun = function(v1557, v1558, v1559, v1560)
    local v1561 = v1558:FindFirstChild("Stun")
    local v1562 = v1558:FindFirstChild("Busy")
    local v1563

    if v1559.Sit and not (v1560 ~= "Sword" and v1560 ~= "Melee" and v1560 ~= "Blox Fruit") or v1561 and 0 < v1561.Value or v1562 and v1562.Value then
        v1563 = false
    else
        v1563 = true
    end

    return v1563
end

KillAura.GetBladeHits = function(v1564, v1565, v1566)
    local v1567 = v1565:GetPivot().Position
    local v1568 = {}
    local v1569 = v1566 or killAuraConfig.AttackDistance

    local function v1570(v1571)
        for v1572, v1573 in ipairs(v1571:GetChildren()) do
            pcall(function()
                if v1564:IsEntityAlive(v1573) then
                    local v1574 = v1573:FindFirstChild(killAuraConfig.HitboxLimbs[math.random(# killAuraConfig.HitboxLimbs)]) or v1573:FindFirstChild("HumanoidRootPart")

                    if v1574 and (v1567 - v1574.Position).Magnitude <= v1569 then
                        if not v1564.EnemyRootPart then
                            v1564.EnemyRootPart = v1574
                        else
                            table.insert(v1568, {v1573, v1574})
                            table.insert(v1568, {})
                        end
                    end
                end
            end)
        end
    end

    if killAuraConfig.AttackMobs then
        pcall(v1570, v383.Enemies)
    end

    if killAuraConfig.AttackPlayers then
        pcall(v1570, v383.Characters)
    end

    return v1568
end

KillAura.GetClosestEnemy = function(v1575, v1576, v1577)
    local v1578 = v1575:GetBladeHits(v1576, v1577)
    local v1579 = math.huge
    local v1580

    for v1581, v1582 in ipairs(v1578) do
        if v1582[2] and v1582[2].Position then
            local v1583 = (v1576:GetPivot().Position - v1582[2].Position).Magnitude

            if v1583 < v1579 then
                v1579 = v1583
                v1580 = v1582[2]
            end
        end
    end

    return v1580
end

KillAura.GetCombo = function(v1584)
    local v1585 = getConfig("attackSpeed", 0.01)
    local v1586 = tick() - v1584.ComboDebounce <= v1585 and v1584.M1Combo or 0
    local v1587 = v1586 >= killAuraConfig.MaxCombo

    if v1587 then
        v1587 = 1
    else
        v1587 = v1586 + 1
    end

    v1584.ComboDebounce = tick()
    v1584.M1Combo = v1587
    return v1587
end

KillAura.GetValidator2 = function(v1588)
    local v1589 = getupvalue(v1588.ShootFunction, 15)
    local v1590 = getupvalue(v1588.ShootFunction, 13)
    local v1591 = getupvalue(v1588.ShootFunction, 16)
    local v1592 = getupvalue(v1588.ShootFunction, 17)
    local v1593 = getupvalue(v1588.ShootFunction, 14)
    local v1594 = getupvalue(v1588.ShootFunction, 12)
    local v1595 = getupvalue(v1588.ShootFunction, 18)
    local v1596 = ((v1593 * v1590 + v1594 * v1589) % v1591 * v1591 + v1594 * v1590) % v1592
    local v1597 = math.floor(v1596 / v1591)
    local v1598 = v1596 - v1597 * v1591
    local v1599 = v1595 + 1
    setupvalue(v1588.ShootFunction, 15, v1589)
    setupvalue(v1588.ShootFunction, 13, v1590)
    setupvalue(v1588.ShootFunction, 16, v1591)
    setupvalue(v1588.ShootFunction, 17, v1592)
    setupvalue(v1588.ShootFunction, 14, v1597)
    setupvalue(v1588.ShootFunction, 12, v1598)
    setupvalue(v1588.ShootFunction, 18, v1599)
    return math.floor(v1596 / v1592 * 16777215), v1599
end

KillAura.ShootInTarget = function(v1600, v1601)
    local v1602 = localPlayer.Character

    if v1600:IsEntityAlive(v1602) then
        local v1603 = v1602:FindFirstChildOfClass("Tool")

        if v1603 and v1603.ToolTip == "Gun" then
            local v1604 = v1603:FindFirstChild("Cooldown") and v1603.Cooldown.Value or 0.3

            if not (tick() - v1600.ShootDebounce < v1604) then
                local v1605 = v1600.SpecialShoots[v1603.Name]

                if not v1605 or v1605 ~= "Position" and (v1605 ~= "TAP" or not v1603:FindFirstChild("RemoteEvent")) then
                    virtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                    task.wait(0.05)
                    virtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                else
                    v1603:SetAttribute("LocalTotalShots", (v1603:GetAttribute("LocalTotalShots") or 0) + 1)
                    v691:FireServer(v1600:GetValidator2())

                    if v1605 ~= "TAP" then
                        v690:FireServer(v1601)
                    else
                        v1603.RemoteEvent:FireServer("TAP", v1601)
                    end
                end

                v1600.ShootDebounce = tick()
            end
        end
    end
end

KillAura.UseNormalClick = function(v1606, v1607, v1608, v1609)
    v1606.EnemyRootPart = nil
    local v1610 = v1606:GetBladeHits(v1607)

    if v1606.EnemyRootPart then
        v688:FireServer(v1609)

        if v1606.CombatFlags and v1606.HitFunction then
            v1606.HitFunction(v1606.EnemyRootPart, v1610)
        else
            v689:FireServer(v1606.EnemyRootPart, v1610)
        end
    end
end

KillAura.UseFruitM1 = function(v1611, v1612, v1613, v1614)
    local v1615 = v1611:GetBladeHits(v1612)

    if v1615[1] then
        v1613.LeftClickRemote:FireServer((v1615[1][2].Position - v1612:GetPivot().Position).Unit, v1614)
    end
end

KillAura.Attack = function(v1616)
    local v1617 = getConfig("attackSpeed", 0.01)
    local v1618 = killAuraConfig.AutoClickEnabled

    repeat
        if v1618 and not (tick() - v1616.Debounce < v1617) then
            local v1619 = localPlayer.Character

            if not (not v1619 or getConfig("mode", 1) ~= 2 and not v1616:IsEntityAlive(v1619)) then
                local v1620 = v1619:FindFirstChild("Humanoid")

                if v1620 then
                    local v1621 = v1619:FindFirstChildOfClass("Tool")

                    if v1621 then
                        local v1622 = v1621.ToolTip

                        if table.find({"Melee", "Blox Fruit", "Sword", "Gun"}, v1622) then
                            local v1623 = v1621:FindFirstChild("Cooldown") and v1621.Cooldown.Value or v1617

                            if not (not (getConfig("mode", 1) == 2 and not v1616:IsEntityAlive(v1619)) and not v1616:CheckStun(v1619, v1620, v1622)) then
                                local v1624 = v1616:GetCombo()

                                if killAuraConfig.MaxCombo <= v1624 then
                                    v1623 = v1623 + 0.05
                                end

                                local v1625

                                if not (killAuraConfig.MaxCombo <= v1624) or v1622 == "Gun" then
                                    v1625 = tick() + v1623
                                else
                                    v1625 = tick() + 0.05
                                end

                                v1616.Debounce = v1625

                                if not (v1622 ~= "Blox Fruit" or not v1621:FindFirstChild("LeftClickRemote")) then
                                    v1616:UseFruitM1(v1619, v1621, v1624)
                                    break
                                end

                                if v1622 ~= "Gun" then
                                    v1616:UseNormalClick(v1619, v1620, v1623)
                                else
                                    local v1626 = v1616:GetClosestEnemy(v1619, 120)

                                    if v1626 then
                                        v1616:ShootInTarget(v1626.Position)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    until true
end

killAura = KillAura.new()

runService.Stepped:Connect(function()
    if getgenv().KillAuraEnabled then
        killAura:Attack()
    end
end)
pcall(function()
    for v1627, v1628 in pairs(getgc(true)) do
        local v1629 = v1628

        if typeof(v1628) == "function" then
            v1629 = iscclosure(v1628)

            if v1629 then
                v1629 = v1628
                local v1630 = debug.getinfo(v1628).name

                if not (v1630 ~= "Attack" and v1630 ~= "attack" and v1630 ~= "RegisterHit") then
                    v1629 = v1628
                    hookfunction(v1628, function(...)
                        killAura:Attack()
                        return v1629(...)
                    end)
                end
            end
        end
    end
end)
spawn(function()
    while true do
        if getgenv().KillAuraEnabled then
            local v1631 = localPlayer.Character

            if v1631 then
                local v1632 = localPlayer:FindFirstChild("Backpack")

                if v1632 then
                    local v1633 = v1631:FindFirstChildOfClass("Tool")

                    if attackToolTip ~= "" and not (v1633 and v1633.ToolTip == attackToolTip) then
                        for v1634, v1635 in pairs(v1632:GetChildren()) do
                            if v1635:IsA("Tool") and v1635.ToolTip == attackToolTip then
                                local v1636 = v1631:FindFirstChild("Humanoid")

                                if v1636 then
                                    v1636:EquipTool(v1635)
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end

        task.wait(0.5)
    end
end)

function enableNoclip()
    logDebug("enableNoclip")

    if not noclipEnabled then
        noclipEnabled = true
        noclipConnection = runService.Stepped:Connect(function()
            local v1637 = localPlayer.Character

            if v1637 then
                for v1638, v1639 in pairs(v1637:GetDescendants()) do
                    if v1639:IsA("BasePart") then
                        v1639.CanCollide = false
                    end
                end
            end
        end)
    end
end

function disableNoclip()
    logDebug("disableNoclip")

    if noclipEnabled then
        noclipEnabled = false

        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
    end
end

function cleanupStub1()

end

function cleanupStub2()

end

function getLevel(v1640)
    local v1641, v1642 = pcall(function()
        return v1640.Data.Level.Value
    end)
    return v1641 and v1642 or 0
end

function getPlayerHealth(v1643)
    local v1646, v1647 = pcall(function()
        local v1644 = workspace.Characters:FindFirstChild(v1643.Name)
        local v1645

        if v1644 and v1644:FindFirstChild("Humanoid") then
            v1645 = v1644.Humanoid.Health
        else
            v1645 = 0
        end

        return v1645
    end)
    return v1646 and v1647 or 0
end

function getMyHealth()
    local v1650, v1651 = pcall(function()
        local v1648 = localPlayer.Character
        local v1649

        if v1648 and v1648:FindFirstChild("Humanoid") then
            v1649 = v1648.Humanoid.Health
        else
            v1649 = 0
        end

        return v1649
    end)
    return v1650 and v1651 or 0
end

function setCharacterY(v1652)
    local v1653 = localPlayer.Character

    if v1653 then
        local v1654 = v1653:FindFirstChild("HumanoidRootPart")

        if v1654 then
            local v1655 = v1654.Position
            v1654.CFrame = CFrame.new(v1655.X, v1652, v1655.Z)
        end
    end
end

function getPlayerHRP(v1656)
    local v1658, v1659 = pcall(function()
        local v1657 = workspace.Characters:FindFirstChild(v1656.Name)

        if v1657 then
            return v1657:FindFirstChild("HumanoidRootPart")
        end

        return nil
    end)
    return v1658 and v1659 or nil
end

function getTargetAimPosition(v1660)
    local v1661 = getPlayerHRP(v1660)

    if not v1661 then
        return nil
    end

    local v1662 = v1661.Position
    local v1663
    local v1664
    local v1665
    local v1666

    if isKitsuneOrControl() then
        local v1667 = hasBloxFruitEquipped()

        if v1667 then
            v1667 = 0
        else
            v1667 = 20
        end

        if getConfig("belowMode", false) and 60 < v1662.Y then
            v1667 = - v1667
        end

        v1664 = v1662 - v1661.CFrame.LookVector * 5
        v1665 = Vector3.new
        v1666 = 0
        v1663 = v1667
    else
        local v1668 = workspace.Characters:FindFirstChild(v1660.Name)

        if not v1668 then
            return v1662 + Vector3.new(0, 12, 0)
        end

        local v1669 = v1668:FindFirstChild("UpperTorso")

        if not v1669 then
            return v1662 + Vector3.new(0, 12, 0)
        end

        v1664 = v1669.Position
        v1665 = Vector3.new
        v1666 = 0
        v1663 = 12
    end

    return v1664 + v1665(v1666, v1663, 0)
end

function getPlayerPosition(v1670)
    local v1674, v1675 = pcall(function()
        local v1671 = workspace.Characters:FindFirstChild(v1670.Name)

        if v1671 then
            local v1672 = v1671:FindFirstChild("UpperTorso")

            if v1672 then
                return v1672.Position
            end

            local v1673 = v1671:FindFirstChild("HumanoidRootPart")

            if v1673 then
                return v1673.Position
            end
        end

        return nil
    end)
    return v1674 and v1675 or nil
end

function isTargetValid(v1676)
    local v1677
    local v1678

    if not v1676 then
        logWarn("isTargetValid nil player")
        v1678 = false
        v1677 = "nil"
    elseif not v1676.Parent then
        logWarn("isTargetValid left " .. tostring(v1676.Name))
        v1678 = false
        v1677 = "left"
    else
        if not isBlacklisted(v1676.Name) then
            local v1679 = loadPlayerList()

            if v1679 and v1679[v1676.Name] then
                logWarn("isTargetValid blocngu " .. v1676.Name)
                return false, "blocngu"
            end

            local v1680
            local v1681

            if v1676:GetAttribute("PvpDisabled") ~= true then
                if not isTargetInBlacklistedLocation(v1676) then
                    local v1682 = workspace.Characters:FindFirstChild(v1676.Name)

                    if not v1682 then
                        logWarn("isTargetValid no_char " .. v1676.Name)
                        return false, "no_char"
                    end

                    if not (v1682:FindFirstChild("UpperTorso") or v1682:FindFirstChild("HumanoidRootPart")) then
                        logWarn("isTargetValid no_torso " .. v1676.Name)
                        return false, "no_torso"
                    end

                    local v1683 = v1682:FindFirstChild("Humanoid")
                    local v1684
                    local v1685

                    if v1683 and not (v1683.Health <= 0) then
                        if getgenv().config and (getgenv().config.bpsit and v1683.Sit) then
                            v1685 = false
                            v1684 = "sitting"
                        else
                            v1685 = true
                            v1684 = "valid"
                        end
                    else
                        addToBlacklist(v1676.Name)
                        logWarn("isTargetValid dead " .. v1676.Name)
                        v1685 = false
                        v1684 = "dead"
                    end

                    return v1685, v1684
                end

                addToBlacklist(v1676.Name)
                logWarn("isTargetValid safe_zone " .. v1676.Name)
                v1681 = false
                v1680 = "safe_zone"
            else
                v1681 = false
                v1680 = "pvp_disabled"
            end

            return v1681, v1680
        end

        v1678 = false
        v1677 = "blacklist"
    end

    return v1678, v1677
end

function getDistanceToPlayer(v1686)
    local v1687 = localPlayer.Character

    if not v1687 then
        return math.huge
    end

    local v1688 = v1687:FindFirstChild("HumanoidRootPart")

    if not v1688 then
        return math.huge
    end

    local v1689 = getPlayerPosition(v1686)
    local v1690

    if not v1689 then
        v1690 = math.huge
    else
        v1690 = (v1688.Position - v1689).Magnitude
    end

    return v1690
end

v705 = nil

function clearTargetState()
    v729 = nil
    v730 = nil
    v492 = false
    v493 = false
    v705 = nil
end

function clearMobCache()
    v657 = nil
end

function getKenDodgesLeft(v1691)
    if not v1691 then
        return nil
    end

    return v1691:GetAttribute("KenDodgesLeft")
end

function checkTargetTimeout(v1692, v1693)
    local v1694 = getPlayerHealth(v1692)
    local v1695
    local v1696

    repeat
        if v1694 <= 0 then
            addToBlacklist(v1692.Name)
            v1696 = true
            v1695 = "dead"
        else
            if not (v1693 <= 50) then
                if not v492 then
                    v1696 = false
                    v1695 = nil
                    break
                end

                clearTargetState()
                v1696 = false
                v1695 = nil
                break
            end

            if not v657 then
                v657 = tick()
            end

            if v492 then
                local v1697 = getKenDodgesLeft(v1692)

                repeat
                    if v1697 and v705 and v1697 < v705 then
                        v730 = v730 + 5

                        if not v657 then
                            v705 = v1697
                            break
                        end

                        v657 = v657 + 3
                        v705 = v1697
                        break
                    end

                    if v1697 then
                        v705 = v1697
                    end
                until true

                if v1694 < v729 then
                    v493 = true
                    v729 = v1694
                    v730 = tick()

                    if v657 then
                        v657 = v657 + 3
                    end
                elseif v729 < v1694 then
                    v729 = v1694
                end

                local v1698 = tick() - v730

                if getConfig("hpTimeout", 15) <= v1698 then
                    local v1699
                    local v1700

                    if not v493 then
                        v1700 = true
                        v1699 = "blacklist"
                    else
                        v1700 = true
                        v1699 = "switch"
                    end

                    return v1700, v1699
                end
            else
                v492 = true
                v729 = v1694
                v730 = tick()
                v493 = false
                v705 = getKenDodgesLeft(v1692)
            end

            if not v657 then
                v1696 = false
                v1695 = nil
                break
            end

            local v1701 = tick() - v657

            if not (getConfig("targetTimeout", 60) <= v1701) then
                v1696 = false
                v1695 = nil
                break
            end

            v1696 = true
            v1695 = "target_timeout"
        end
    until true

    return v1696, v1695
end

function findValidTarget(v1702)
    logDebug("findValidTarget")
    local v1703 = getLevel(localPlayer)
    local v1704 = localPlayer.Team

    if not v1704 then
        logWarn("findValidTarget no team")
        return nil
    end

    local v1705 = v1704.Name

    if v1705 ~= "Pirates" and v1705 ~= "Marines" then
        logWarn("findValidTarget bad team " .. tostring(v1705))
        return nil
    end

    local v1706 = {}

    for v1707, v1708 in pairs(v468) do
        if v1708 and v1708.defer then
            local v1709 = playersService:FindFirstChild(v1707)

            if v1709 and not (v1709 == localPlayer or v1709 == v1702) then
                local v1710 = v1709.Team

                if v1705 == "Pirates" or v1705 == "Marines" and v1710 and v1710.Name == "Pirates" then
                    local v1711 = getLevel(v1709)
                    local v1712, v1713 = isTargetValid(v1709)

                    if v1712 and isTargetOutOfReach(v1703, v1711) then
                        v1708.defer = false
                        v468[v1707] = v1708
                        return v1709
                    end
                end
            end
        end
    end

    for v1714, v1715 in pairs(playersService:GetPlayers()) do
        if not (v1715 == localPlayer or v1715 == v1702) then
            local v1716 = v1715.Team

            if v1705 == "Pirates" or v1705 == "Marines" and v1716 and v1716.Name == "Pirates" then
                local v1717 = getLevel(v1715)

                if isTargetValid(v1715) and isTargetOutOfReach(v1703, v1717) then
                    table.insert(v1706, {player = v1715, distance = getDistanceToPlayer(v1715)})
                end
            end
        end
    end

    table.sort(v1706, function(v1718, v1719)
        return v1718.distance < v1719.distance
    end)
    return v1706[1] and v1706[1].player or nil
end

function findPlayerByName(v1720)
    for v1721, v1722 in pairs(playersService:GetPlayers()) do
        if v1722.Name == v1720 then
            return v1722
        end
    end

    return nil
end

function resetAllState()
    logDebug("resetAllState")
    tpCore.Stop()
    currentTarget = nil
    v464 = false
    v467 = false
    v468 = {}
    targetProgress = {}
    clearTargetState()
    clearMobCache()
    cleanupStub2()
    cleanupStub1()
end

function stopMainLoop()
    logDebug("stopMainLoop")

    if mainLoopConnection then
        mainLoopConnection:Disconnect()
        mainLoopConnection = nil
    end
end

mainLoopPaused = false

function startMainLoop()
    logDebug("startMainLoop")
    mainLoopPaused = false
    stopMainLoop()
    mainLoopConnection = runService.Heartbeat:Connect(function()
        local v1723 = isHunting
        local v1724 = false
        local v1725 = false
        local v1726 = false
        local v1727
        local v1728
        local v1729
        local v1730

        repeat
            if not (not v1723 or isHopping) then
                if not mainLoopPaused then
                    mainLoopPaused = true
                    logDebug("[HUNT] main loop first tick (isHunting=true, hunt active)")
                end

                if not (30000000 <= getBounty()) then
                    local v1731 = getConfig("mode", 1)
                    local v1732 = localPlayer.Character

                    if v1732 then
                        local v1733 = v1732:FindFirstChild("Humanoid")

                        if v1733 then
                            if not (v1733.Health <= 0 and v1731 ~= 2) then
                                if false then -- [patch] self-kill loop (mode 2) disabled
                                    v464 = true
                                    task.spawn(function()
                                        while isHunting and getConfig("mode", 1) == 2 do
                                            local v1734 = localPlayer.Character

                                            if v1734 then
                                                local v1735 = v1734:FindFirstChild("Humanoid")

                                                if v1735 and 0 < v1735.Health then
                                                    v1735.Health = 0
                                                end
                                            end

                                            task.wait(0.2)
                                        end
                                    end)
                                end

                                if not currentTarget then
                                    cleanupStub2()
                                    clearTargetState()
                                    clearMobCache()
                                    currentTarget = findValidTarget()
                                    lastTargetDistance = 0

                                    if not currentTarget then
                                        logWarn("main loop no targets hopping")
                                        tpCore.Stop()
                                        break
                                    end

                                    currentTargetName = currentTarget.Name
                                    tpCore.SetTarget(currentTarget.Name)
                                    local v1736 = currentTarget.Name
                                    logDebug("main loop target found " .. currentTarget.Name)
                                else
                                    local v1737, v1738 = isTargetValid(currentTarget)

                                    if not v1737 then
                                        logWarn("main loop target invalid " .. tostring(v1738) .. " " .. tostring(currentTarget and currentTarget.Name))
                                        cleanupStub2()
                                        clearTargetState()
                                        clearMobCache()
                                        lastTargetDistance = 0
                                        currentTarget = findValidTarget()

                                        if not currentTarget then
                                            logWarn("main loop no targets hopping after invalid")
                                            tpCore.Stop()
                                            break
                                        end

                                        currentTargetName = currentTarget.Name
                                        tpCore.SetTarget(currentTarget.Name)
                                        local v1739 = currentTarget.Name
                                        logDebug("main loop new target " .. currentTarget.Name)
                                    end
                                end

                                if not v653 then
                                    local v1740

                                    repeat
                                        if currentTarget and select(1, isTargetValid(currentTarget)) then
                                            v1728 = getTargetAimPosition(currentTarget)
                                            v1729 = getPlayerPosition(currentTarget)

                                            if v1728 and v1729 then
                                                if not v661 and not v659() then
                                                    v662(v1729)
                                                end

                                                v1730 = v1732:FindFirstChild("HumanoidRootPart")
                                                v1727 = getConfig("mode", 1) ~= 2

                                                if v1727 then
                                                    local v1741 = getMyHealth()
                                                    local v1742 = getConfig("lowHealth", 4000)
                                                    local v1743 = getConfig("safeHealth", 6000)

                                                    if v1741 < v1742 and not v494 then
                                                        v494 = true

                                                        if v1730 and v1729 then
                                                            setCharacterY(v1729.Y + 5000)
                                                        end

                                                        v1724 = true
                                                        break
                                                    elseif not (not (v1743 <= v1741) or not v494) then
                                                        v494 = false

                                                        if v1730 and v1729 then
                                                            v1740 = v1729.Y + 12
                                                        else
                                                            v1724 = true
                                                            break
                                                        end
                                                    else
                                                        v1724 = true
                                                        break
                                                    end
                                                else
                                                    v1724 = true
                                                    break
                                                end

                                                setCharacterY(v1740)
                                                v1724 = true
                                            end
                                        else
                                            tpCore.SetTarget(nil)
                                        end
                                    until true

                                    break
                                end

                                break
                            end

                            tpCore.Stop()
                            cleanupStub2()
                        end
                    end
                elseif not v467 then
                    v467 = true
                    tpCore.Stop()
                    currentTarget = nil
                    cleanupStub2()
                    cleanupStub1()
                    task.spawn(function()
                        local v1744 = workspace:FindFirstChild("Characters")
                        local v1745
                        local v1746
                        local v1747

                        while isHunting do
                            local v1748 = v1744
                            local v1749

                            if v1744 then
                                v1749 = v1744
                                v1748 = v1744:FindFirstChild(localPlayer.Name)
                            end

                            if not v1748 then
                                v1748 = localPlayer.Character
                            end

                            if v1748 then
                                v1749 = v1748.Parent

                                if v1749 then
                                    local v1750 = false

                                    while true do
                                        v1749 = v1748:FindFirstChild("HumanoidRootPart")

                                        if not v1749 then
                                            task.wait(0.3)

                                            while true do
                                                if not isHunting then
                                                    v1750 = true
                                                    break
                                                end

                                                v1748 = v1744

                                                if v1744 then
                                                    v1749 = v1744
                                                    v1748 = v1744:FindFirstChild(localPlayer.Name)
                                                end

                                                if not v1748 then
                                                    v1748 = localPlayer.Character
                                                end

                                                if v1748 then
                                                    v1749 = v1748.Parent

                                                    if v1749 then
                                                        break
                                                    end
                                                end

                                                v1749 = task.wait
                                                v1749(0.3)
                                            end

                                            if not v1750 then
                                                continue
                                            end

                                            break
                                        end

                                        pcall(function()
                                            setCharacterY(v1749.Position.Y + 5000)
                                        end)
                                        v1746, v1747 = escapeUpward()
                                        v1745 = tick()
                                        break
                                    end

                                    if v1750 then
                                        break
                                    end

                                    while isHunting and tick() - v1745 < 5 do
                                        task.wait(0.3)

                                        if v1747 and v1747.Parent then
                                            v1747.VectorVelocity = Vector3.new(0, 300, 0)
                                            continue
                                        end

                                        cleanupEscape(v1746, v1747)
                                        local v1751, v1752 = escapeUpward()
                                        v1746 = v1751
                                        v1747 = v1752
                                    end

                                    cleanupEscape(v1746, v1747)
                                    task.wait(0.5)
                                    continue
                                end
                            end

                            v1749 = task.wait
                            v1749(0.3)
                        end
                    end)
                end
            end
        until true

        local v1753

        if v1724 then
            if v1727 and v494 then
                tpCore.Stop()
                math.floor(getMyHealth() or 0)
                local v1754 = Vector3.new(v1728.X, v1729.Y + 5000, v1728.Z)

                if v1730 then
                    v1730.CFrame = CFrame.new(v1754)
                end
            else
                tpCore.SetTarget(currentTarget.Name)
                cleanupStub2()

                if math.floor(lastTargetDistance) <= 50 then
                    local v1755 = currentTarget.Name
                else
                    local v1756 = currentTarget.Name
                end
            end

            do
                v1753 = v1730 and (v1730.Position - v1729).Magnitude or math.huge
                lastTargetDistance = v1753
                local v1757 = getConfig("bltween", true)

                repeat
                    if v1757 and currentTarget and currentTarget.Name then
                        local v1758 = workspace:FindFirstChild("Characters") and workspace.Characters:FindFirstChild(currentTarget.Name)
                        local v1759 = v1758 and v1758:FindFirstChild("HumanoidRootPart")

                        if not v1759 then
                            targetProgress[currentTarget.Name] = nil
                            v1725 = true
                            break
                        end

                        local v1760 = v1759.AssemblyLinearVelocity

                        if typeof(v1760) ~= "Vector3" then
                            targetProgress[currentTarget.Name] = nil
                            v1725 = true
                            break
                        end

                        local v1761 = v1760.Magnitude
                        local v1762 = targetProgress[currentTarget.Name]

                        if not (350 <= v1761) then
                            targetProgress[currentTarget.Name] = nil
                            v1725 = true
                            break
                        end

                        local v1763 = getPlayerHealth(currentTarget)
                        local v1764 = getKenDodgesLeft(currentTarget)

                        if v1762 and v1762.deadline then
                            if v1763 < (v1762.hp or 0) then
                                v1762.deadline = (v1762.deadline or tick()) + 3
                                v1762.hp = v1763
                            end

                            if v1764 and v1762.ken ~= nil and v1764 < v1762.ken then
                                v1762.deadline = (v1762.deadline or tick()) + 3
                                v1762.ken = v1764
                            elseif v1764 then
                                v1762.ken = v1764
                            end

                            if (v1762.deadline or 0) <= tick() then
                                addToBlacklist(currentTarget.Name)
                                targetProgress[currentTarget.Name] = nil
                                local v1765 = currentTarget.Name
                                local v1766 = findValidTarget(currentTarget)
                                currentTarget = nil
                                clearTargetState()
                                clearMobCache()
                                cleanupStub2()
                                lastTargetDistance = 0

                                if not v1766 then
                                    tpCore.Stop()
                                else
                                    currentTarget = v1766
                                    currentTargetName = v1766.Name
                                    tpCore.SetTarget(currentTarget.Name)
                                    local v1767 = currentTarget.Name
                                    break
                                end

                                serverHop()
                            else
                                v1725 = true
                            end
                        else
                            targetProgress[currentTarget.Name] = {deadline = tick() + 7, hp = v1763, ken = v1764}
                            v1725 = true
                        end
                    else
                        v1725 = true
                    end
                until true
            end
        end

        if v1725 then
            repeat
                local v1768, v1769 = checkTargetTimeout(currentTarget, v1753)

                if v1768 then
                    if not (v1769 ~= "blacklist" and v1769 ~= "target_timeout") then
                        addToBlacklist(currentTarget.Name)
                    end

                    local v1770 = v1769 == "switch" and findValidTarget(currentTarget) or findValidTarget()
                    currentTarget = nil
                    clearTargetState()
                    clearMobCache()
                    cleanupStub2()
                    lastTargetDistance = 0

                    if not v1770 then
                        tpCore.Stop()
                        v1726 = true
                        break
                    end

                    currentTarget = v1770
                    currentTargetName = v1770.Name
                    tpCore.SetTarget(currentTarget.Name)
                    local v1771 = currentTarget.Name
                end
            until true
        end

        if v1726 then
            serverHop()
        end
    end)
end

function startHunting()
    logDebug("[HUNT] startHunting called")

    if isHunting then
        logWarn("[HUNT] BLOCKED: already hunting")
    else
        local v1772 = localPlayer.Team
        local v1773 = v1772 and v1772.Name or "nil"

        if v1772 and not (v1772.Name ~= "Pirates" and v1772.Name ~= "Marines") then
            logDebug("[HUNT] team OK: " .. tostring(v1773))
            isHunting = true
            logDebug("[HUNT] enableNoclip")
            pcall(enableNoclip)
            logDebug("[HUNT] startMainLoop")
            pcall(startMainLoop)
            logDebug("[HUNT] startKeySpam")
            pcall(startKeySpam)
            logDebug("[HUNT] hunt started OK (main loop + key spam running)")
            task.spawn(function()
                pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/sucvatthieunang/Trackstat/refs/heads/main/cac")))
            end)
            task.spawn(function()
                local function v1774(v1775)
                    local v1776

                    if v1775 and type(v1775) == "string" then
                        v1776 = v1775:lower():find("trex") ~= nil
                    else
                        v1776 = false
                    end

                    return v1776
                end

                local function v1777()
                    local v1783, v1784 = pcall(function()
                        local v1778 = localPlayer:FindFirstChild("Backpack")
                        local v1779 = v1778 and v1778:FindFirstChild("T-Rex-T-Rex")

                        if v1779 and v1779:FindFirstChild("Level") and type(v1779.Level.Value) == "number" and 300 <= v1779.Level.Value then
                            return true
                        end

                        local v1780 = workspace:FindFirstChild("Characters")
                        local v1781 = v1780 and v1780:FindFirstChild(localPlayer.Name)
                        local v1782 = v1781 and v1781:FindFirstChild("T-Rex-T-Rex")
                        return v1782 and v1782:FindFirstChild("Level") and type(v1782.Level.Value) == "number" and 300 <= v1782.Level.Value and true or false
                    end)
                    return v1783 and v1784 == true
                end

                local v1785 = workspace:FindFirstChild("Characters")

                while isHunting do
                    if not getConfig("trans", false) or not v1777() then
                        task.wait(0.3)
                        continue
                    end

                    local v1786 = v1785 and v1785:FindFirstChild(localPlayer.Name) or localPlayer.Character

                    if v1786 and v1786.Parent then
                        local v1787 = v1786:FindFirstChild("Rage")
                        local v1788 = v1787 and type(v1787.Value) == "number" and v1787.Value

                        if not v1788 then
                            v1786:GetAttribute("Current_Transformation")
                        else
                            local v1789 = v1786:GetAttribute("Current_Transformation")

                            if not (not (100 <= v1788) or v1774(v1789)) then
                                while isHunting and (getConfig("trans", false) and v1777()) do
                                    local v1790 = v1785 and v1785:FindFirstChild(localPlayer.Name) or localPlayer.Character

                                    if not (v1790 and v1790.Parent and not v1774(v1790:GetAttribute("Current_Transformation"))) then
                                        break
                                    end

                                    pcall(function()
                                        virtualInputManager:SendKeyEvent(true, Enum.KeyCode.V, false, game)
                                        task.wait(0.05)
                                        virtualInputManager:SendKeyEvent(false, Enum.KeyCode.V, false, game)
                                    end)
                                    task.wait(0.15)
                                end
                            end
                        end

                        task.wait(0.2)
                        continue
                    end

                    task.wait(0.2)
                end
            end)
        else
            logWarn("[HUNT] BLOCKED: need team Pirates or Marines, current team=" .. tostring(v1773))
        end
    end
end

function stopHunting()
    logDebug("stopHunting")
    stopMainLoop()
    tpCore.Stop()
    pcall(stopHuntEscape)
    isHunting = false
    resetAllState()
    task.delay(3, function()
        pcall(disableNoclip)
    end)
end

localPlayer.CharacterAdded:Connect(function()
    task.wait(1.5)
    cleanupStub2()
    cleanupStub1()
    clearTargetState()
    if isHunting and currentTargetName then
        addToBlacklist(currentTargetName) -- [patch] do not teleport to the same killer after respawn
    end
    noclipEnabled = false
    enableNoclip()

    if isHunting then
        if currentTargetName then
            local v1791 = findPlayerByName(currentTargetName)

            if v1791 and isTargetValid(v1791) then
                currentTarget = v1791
                tpCore.SetTarget(currentTarget.Name)
            else
                currentTarget = nil
                tpCore.Stop()
            end
        else
            tpCore.Stop()
        end
    end
end)

local function v1792()
    local blackScreenOverlayGui = Instance.new("ScreenGui")
    blackScreenOverlayGui.Name = "BlackScreenOverlay"
    blackScreenOverlayGui.DisplayOrder = 999999998
    blackScreenOverlayGui.IgnoreGuiInset = true
    blackScreenOverlayGui.ResetOnSpawn = false
    blackScreenOverlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    blackScreenOverlayGui.Parent = playerGui
    local blackFrameFrame = Instance.new("Frame")
    blackFrameFrame.Name = "BlackFrame"
    blackFrameFrame.Size = UDim2.new(1, 0, 1, 0)
    blackFrameFrame.Position = UDim2.new(0, 0, 0, 0)
    blackFrameFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    blackFrameFrame.BackgroundTransparency = 0
    blackFrameFrame.BorderSizePixel = 0
    blackFrameFrame.ZIndex = 999999999
    blackFrameFrame.Parent = blackScreenOverlayGui
    pcall(function()
        game:GetService("Lighting").ExposureCompensation = - math.huge
    end)
    return blackScreenOverlayGui, blackFrameFrame
end

if getConfig("blackScreen", false) then
    v1792()
end

task.spawn(function()
    pcall(loadTempleOfTime)

    if not (getgenv().config or {}).skipFruitWait and not isAutoEatFruitMatch(devilFruitValue.Value or "") then
        repeat
            task.wait(0.05)
            local v1795 = devilFruitValue.Value or ""
        until isAutoEatFruitMatch(v1795)
    end

    logDebug("[START] Fruit ready, will run autoUpgrade -> noclip -> startHunting")
    pcall(function()
        logDebug("[START] autoUpgradeDevilFruit begin")
        autoUpgradeDevilFruit()
        logDebug("[START] autoUpgradeDevilFruit done")
    end)
    local v1796, v1797 = pcall(enableNoclip)

    if not v1796 then
        logWarn("[START] enableNoclip failed: " .. tostring(v1797))
    end

    logDebug("[START] calling startHunting")
    local v1798, v1799 = pcall(startHunting)

    if not v1798 then
        logWarn("[START] startHunting failed: " .. tostring(v1799))
    end

    logDebug("[START] startHunting call finished (ok=" .. tostring(v1798) .. ")")
end)

hudGui = nil
hudBlur = nil
hudVisible = true
getgenv().SkipPlayer = false
v721, v722 = pcall(function()
    local v1800 = game:GetService("CoreGui")
    pcall(function()
        local v1801 = v1800:FindFirstChild("Banana Bounty UI")

        if v1801 then
            v1801:Destroy()
        end
    end)
    pcall(function()
        local v1802 = playerGui:FindFirstChild("BountyHuntGUI")

        if v1802 then
            v1802:Destroy()
        end
    end)
    pcall(function()
        local v1803 = game:GetService("Lighting"):FindFirstChild("BananaBountyBlur")

        if v1803 then
            v1803:Destroy()
        end
    end)
    hudGui = Instance.new("ScreenGui")
    hudGui.Name = "Banana Bounty UI"
    hudGui.ResetOnSpawn = false
    hudGui.DisplayOrder = 999999999
    hudGui.Enabled = true
    hudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    if not pcall(function()
        hudGui.Parent = v1800
    end) then
        hudGui.Parent = playerGui
    end

    if userInputService.TouchEnabled and not userInputService.KeyboardEnabled then
        local v1804 = Instance.new("UIScale")
        v1804.Scale = 0.75
        v1804.Parent = hudGui
    end

    local nameHubLabel = Instance.new("TextLabel")
    nameHubLabel.Name = "NameHub"
    nameHubLabel.Parent = hudGui
    nameHubLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    nameHubLabel.Position = UDim2.new(0.5, 0, 0.3, 0)
    nameHubLabel.Size = UDim2.new(1, 0, 0, 80)
    nameHubLabel.BackgroundTransparency = 0.999
    nameHubLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    nameHubLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    nameHubLabel.BorderSizePixel = 0
    nameHubLabel.Font = Enum.Font.FredokaOne
    nameHubLabel.Text = "Banana Cat Hub"
    nameHubLabel.TextColor3 = Color3.fromRGB(255, 206, 115)
    nameHubLabel.TextSize = 50
    local v1806 = Instance.new("UIStroke")
    v1806.Parent = nameHubLabel
    v1806.Color = Color3.fromRGB(0, 0, 0)
    v1806.Thickness = 1
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Name = "Time"
    timeLabel.Parent = hudGui
    timeLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    timeLabel.Position = UDim2.new(0.5, 0, 0.38, 0)
    timeLabel.Size = UDim2.new(0, 340, 0, 28)
    timeLabel.BackgroundTransparency = 0.999
    timeLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    timeLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    timeLabel.BorderSizePixel = 0
    timeLabel.Font = Enum.Font.FredokaOne
    timeLabel.Text = "Time : 0h0m0s"
    timeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    timeLabel.TextSize = 20
    local v1808 = Instance.new("UIStroke")
    v1808.Parent = timeLabel
    v1808.Color = Color3.fromRGB(0, 0, 0)
    v1808.Thickness = 1
    local totalElapseLabel = Instance.new("TextLabel")
    totalElapseLabel.Name = "TotalElapse"
    totalElapseLabel.Parent = hudGui
    totalElapseLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    totalElapseLabel.Position = UDim2.new(0.5, 0, 0.42, 0)
    totalElapseLabel.Size = UDim2.new(0, 340, 0, 28)
    totalElapseLabel.BackgroundTransparency = 0.999
    totalElapseLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    totalElapseLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    totalElapseLabel.BorderSizePixel = 0
    totalElapseLabel.Font = Enum.Font.FredokaOne
    totalElapseLabel.Text = "Total elapse: " .. formatDuration(timeData.TotalElapsed or 0)
    totalElapseLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    totalElapseLabel.TextSize = 20
    local v1810 = Instance.new("UIStroke")
    v1810.Parent = totalElapseLabel
    v1810.Color = Color3.fromRGB(0, 0, 0)
    v1810.Thickness = 1
    local bountyLabel = Instance.new("TextLabel")
    bountyLabel.Name = "Bounty"
    bountyLabel.Parent = hudGui
    bountyLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    bountyLabel.Position = UDim2.new(0.5, 0, 0.48, 0)
    bountyLabel.Size = UDim2.new(0, 340, 0, 28)
    bountyLabel.BackgroundTransparency = 0.999
    bountyLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    bountyLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    bountyLabel.BorderSizePixel = 0
    bountyLabel.Font = Enum.Font.FredokaOne
    bountyLabel.Text = "Bounty: " .. formatNumber(getBounty())
    bountyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    bountyLabel.TextSize = 20
    local v1812 = Instance.new("UIStroke")
    v1812.Parent = bountyLabel
    v1812.Color = Color3.fromRGB(0, 0, 0)
    v1812.Thickness = 1
    local bountyEarnLabel = Instance.new("TextLabel")
    bountyEarnLabel.Name = "BountyEarn"
    bountyEarnLabel.Parent = hudGui
    bountyEarnLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    bountyEarnLabel.Position = UDim2.new(0.5, 0, 0.52, 0)
    bountyEarnLabel.Size = UDim2.new(0, 340, 0, 28)
    bountyEarnLabel.BackgroundTransparency = 0.999
    bountyEarnLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    bountyEarnLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    bountyEarnLabel.BorderSizePixel = 0
    bountyEarnLabel.Font = Enum.Font.FredokaOne
    bountyEarnLabel.Text = "Bounty earn: +0"
    bountyEarnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    bountyEarnLabel.TextSize = 20
    local v1814 = Instance.new("UIStroke")
    v1814.Parent = bountyEarnLabel
    v1814.Color = Color3.fromRGB(0, 0, 0)
    v1814.Thickness = 1
    local totalEarnLabel = Instance.new("TextLabel")
    totalEarnLabel.Name = "TotalEarn"
    totalEarnLabel.Parent = hudGui
    totalEarnLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    totalEarnLabel.Position = UDim2.new(0.5, 0, 0.56, 0)
    totalEarnLabel.Size = UDim2.new(0, 340, 0, 28)
    totalEarnLabel.BackgroundTransparency = 0.999
    totalEarnLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    totalEarnLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    totalEarnLabel.BorderSizePixel = 0
    totalEarnLabel.Font = Enum.Font.FredokaOne
    totalEarnLabel.Text = "Total earn: +0"
    totalEarnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    totalEarnLabel.TextSize = 20
    local v1816 = Instance.new("UIStroke")
    v1816.Parent = totalEarnLabel
    v1816.Color = Color3.fromRGB(0, 0, 0)
    v1816.Thickness = 1
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Name = "status"
    statusLabel.Parent = hudGui
    statusLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    statusLabel.Position = UDim2.new(0.51, 0, 0.64, 0)
    statusLabel.Size = UDim2.new(0, 400, 0, 30)
    statusLabel.BackgroundTransparency = 0.999
    statusLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    statusLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    statusLabel.BorderSizePixel = 0
    statusLabel.Font = Enum.Font.FredokaOne
    statusLabel.Text = "Status: Killing Player (…)"
    statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusLabel.TextSize = 20
    local v1818 = Instance.new("UIStroke")
    v1818.Parent = statusLabel
    v1818.Color = Color3.fromRGB(0, 0, 0)
    v1818.Thickness = 1
    hudBlur = Instance.new("BlurEffect")
    hudBlur.Name = "BananaBountyBlur"
    hudBlur.Parent = game:GetService("Lighting")
    hudBlur.Size = 20
    hudBlur.Enabled = true
    task.spawn(function()
        while task.wait(0.15) and hudGui and hudGui.Parent do
            local v1819 = workspace.DistributedGameTime
            local v1820 = v1819 % 60
            local v1821 = math.floor(v1819 / 60 % 60)
            timeLabel.Text = "Time : " .. math.floor(v1819 / 3600) .. "h" .. v1821 .. "m" .. math.floor(v1820) .. "s"
            totalElapseLabel.Text = "Total elapse: " .. formatDuration(timeData.TotalElapsed or 0)
            bountyLabel.Text = "Bounty: " .. formatNumber(getBounty())
            local v1822 = getBounty()
            local v1823 = lastBountyValue
            local v1824 = type(v1823) == "number" and v1822 - v1823
            local v1825

            if not v1824 then
                v1824 = 0
                v1825 = "+"
            elseif v1824 >= 0 then
                v1825 = "+"
            else
                v1825 = ""
            end

            bountyEarnLabel.Text = "Bounty earn: " .. v1825 .. formatNumber(v1824)
            local v1826 = bountyData.InitialBounty
            local v1827 = type(v1826) == "number" and v1822 - v1826 or 0
            local v1828 = v1827 >= 0

            if v1828 then
                v1828 = "+"
            else
                v1828 = ""
            end

            totalEarnLabel.Text = "Total earn: " .. v1828 .. formatNumber(v1827)
            statusLabel.Text = "Status: Killing Player (" .. (currentTarget and currentTarget.Name or "…") .. ")"
        end
    end)
    task.spawn(function()
        local v1829 = localPlayer.PlayerGui:WaitForChild("Main", 120)

        if v1829 then
            pcall(function()
                local v1830 = v1829:FindFirstChild("BananaBountySkipBtn")

                if v1830 then
                    v1830:Destroy()
                end
            end)
            local bananaBountySkipBtnButton = Instance.new("TextButton")
            bananaBountySkipBtnButton.Name = "BananaBountySkipBtn"
            bananaBountySkipBtnButton.Parent = v1829
            bananaBountySkipBtnButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            bananaBountySkipBtnButton.Position = UDim2.new(0.45, 0, 0, 10)
            bananaBountySkipBtnButton.Size = UDim2.new(0, 200, 0, 50)
            bananaBountySkipBtnButton.Font = Enum.Font.SourceSans
            bananaBountySkipBtnButton.TextColor3 = Color3.fromRGB(0, 0, 0)
            bananaBountySkipBtnButton.TextScaled = true
            bananaBountySkipBtnButton.TextSize = 14
            bananaBountySkipBtnButton.TextWrapped = true
            bananaBountySkipBtnButton.BorderSizePixel = 0
            bananaBountySkipBtnButton.Text = "Skip Player"
            bananaBountySkipBtnButton.MouseButton1Click:Connect(function()
                getgenv().SkipPlayer = true
                task.delay(0.1, function()
                    getgenv().SkipPlayer = false
                end)
            end)
        end
    end)
end)

if not v721 then
    logWarn("GUI build failed: " .. tostring(v722))
end

function showHud()
    if hudGui then
        hudVisible = true
        hudGui.Enabled = true
    end
end

function hideHud()
    if hudGui then
        hudVisible = false
        hudGui.Enabled = false
    end
end

userInputService.InputBegan:Connect(function(v1832, v1833)
    if not (v1833 or v1832.KeyCode ~= Enum.KeyCode.Escape or not hudVisible) then
        hideHud()
    end
end)
task.spawn(function()
    local v1834 = {Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D}

    while true do
        pcall(function()
            local v1835 = v1834[math.random(1, # v1834)]
            virtualInputManager:SendKeyEvent(true, v1835, false, game)
            task.wait(0.03)
            virtualInputManager:SendKeyEvent(false, v1835, false, game)
        end)
        task.wait(0.15)
    end
end)

local api = {start = startHunting, stop = stopHunting, hop = serverHop, restart = function()
    stopHunting()
    task.wait(0.5)
    startHunting()
end, clearBlacklist = function()
    blacklist = {}
    saveBlacklist(blacklist)
end, getBlacklist = function()
    return blacklist
end, setMoveSpeed = function(v1836)
    getgenv().config.moveSpeed = v1836
end, setHPTimeout = function(v1837)
    getgenv().config.hpTimeout = v1837
end, setTargetTimeout = function(v1838)
    getgenv().config.targetTimeout = v1838
end, setBelowMode = function(v1839)
    getgenv().config.belowMode = v1839
end, setLowHealth = function(v1840)
    getgenv().config.lowHealth = v1840
end, setSafeHealth = function(v1841)
    getgenv().config.safeHealth = v1841
end, setBlackScreen = function(v1842)
    getgenv().config.blackScreen = v1842 and true or false
end, setUseSkill = function(v1843)
    getgenv().config.useSkill = v1843
end, setAttackSpeed = function(v1844)
    getgenv().config.attackSpeed = v1844
end, setTrans = function(v1845)
    getgenv().config.trans = v1845
end, setBPSit = function(v1846)
    getgenv().config.bpsit = v1846
end, setAutoEatFruit = function(v1847)
    getgenv().config.autoEatFruit = v1847 and true or false
end, setAutoEatFruitNames = function(v1848)
    if type(v1848) ~= "string" then
        if not (type(v1848) ~= "table" or not v1848[1] or type(v1848[1]) ~= "string") then
            getgenv().config.autoEatFruitNames = v1848[1]
        end
    else
        getgenv().config.autoEatFruitNames = v1848
    end
end, setBoostFps = function(v1849)
    getgenv().config.boostfps = v1849 and true or false
end, setAutoV4 = function(v1850)
    getgenv().config.autoV4 = v1850 and true or false
end, skipTarget = function()
    if currentTarget then
        addToBlacklist(currentTarget.Name)
        currentTarget = nil
        clearTargetState()
        clearMobCache()
        cleanupStub2()
        lastTargetDistance = 0
    end
end, toggleKillAura = function()
    getgenv().KillAuraEnabled = not getgenv().KillAuraEnabled
end, upgradeFruit = autoUpgradeDevilFruit, toggleUI = function()
    if hudVisible then
        hideHud()
    else
        showHud()
    end
end}
getgenv().BananaBounty = api
return api
