local PlayerUtils = require(script.Parent.Parent.utils.PlayerUtils)
local NetworkUtils = require(script.Parent.Parent.utils.NetworkUtils)
local Movement = require(script.Parent.Movement)
local Lists = require(script.Parent.Parent.config.Lists)

local AutoFeatures = {}
AutoFeatures.state = {
    autoKick = false,
    autoTrain = false,
    autoCollect = false,
    instantInteract = false,
    enableCustomSpeed = false,
    customWalkSpeed = 50,
    currentKickMode = "Perfect",
    targetMutations = {},
    targetUpgrade = "1",
    targetWeight = Lists.weightList[1],
    lockedPlot = nil,
}

local function getSafePlayerData()
    local player = PlayerUtils.getPlayer()
    local char = PlayerUtils.getCharacter()
    return player, char, char and char:FindFirstChild("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
end

local function getHUD()
    local player = PlayerUtils.getPlayer()
    return player and player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("HUD")
end

local function findKickReady()
    local areas = workspace:FindFirstChild("Areas")
    return areas and areas:FindFirstChild("KickReady")
end

local function getClosestMonster(hrp)
    local closestDist = 60
    local spawnedMonster = nil

    for _, obj in pairs(workspace.Debris:GetChildren()) do
        if obj:IsA("Model") and obj.PrimaryPart then
            local dist = (obj.PrimaryPart.Position - hrp.Position).Magnitude
            if dist < closestDist then
                closestDist = dist
                spawnedMonster = obj
            end
        end
    end

    return spawnedMonster
end

local function isDesiredMutation(spawnedMonster, targetMutations)
    local hasSelection = false
    local isDesired = false

    for mut, active in pairs(targetMutations) do
        if active then
            hasSelection = true
            if mut == "Normal" then
                return true
            end

            for _, child in pairs(spawnedMonster:GetChildren()) do
                if string.find(string.lower(child.Name), string.lower(mut)) then
                    return true
                end
            end
        end
    end

    return not hasSelection
end

function AutoFeatures:startAutoKick()
    self.state.autoKick = true
    local tickID = 0

    task.spawn(function()
        tickID += 1
        local current = tickID

        while self.state.autoKick and current == tickID do
            pcall(function()
                local player, char, hum, hrp = getSafePlayerData()
                if not (hrp and hum and hum.Health > 0) then
                    return
                end

                local kickPos = findKickReady()
                if not kickPos then
                    return
                end

                local targetCF = kickPos:IsA("BasePart") and kickPos.CFrame or kickPos:GetPivot()
                if (hrp.Position - targetCF.Position).Magnitude > 5 then
                    Movement.ForcedTP(targetCF + Vector3.new(0, 3, 0))
                end

                task.wait(0.5)
                local startPos = hrp.Position
                local HUD = getHUD()
                local wasTeleported = false

                for i = 1, 150 do
                    task.wait(0.1)
                    if not char or not char.Parent or hum.Health <= 0 then
                        return
                    end

                    if (hrp.Position - startPos).Magnitude > 40 then
                        wasTeleported = true
                        break
                    end

                    local KickButton = HUD and HUD:FindFirstChild("KickButton")
                    if KickButton and KickButton.Visible then
                        local net = NetworkUtils.getNetwork()
                        net.rev_KickEvent:FireServer(Lists.kickValues[self.state.currentKickMode] or 1)
                        task.wait(0.5)
                    end
                end

                if not wasTeleported then
                    return
                end

                task.wait(0.5)
                local spawnedMonster = nil
                for i = 1, 40 do
                    task.wait(0.2)
                    spawnedMonster = getClosestMonster(hrp)
                    if spawnedMonster then
                        break
                    end
                end

                if spawnedMonster then
                    task.wait(0.5)
                    if isDesiredMutation(spawnedMonster, self.state.targetMutations) then
                        Movement.smoothFlyTo(hrp, hum, targetCF.Position, self.state.enableCustomSpeed and self.state.customWalkSpeed or math.max(hum.WalkSpeed, 50))
                    else
                        local waves = workspace:FindFirstChild("Waves")
                        local wavePos
                        if waves then
                            if waves:IsA("BasePart") then
                                wavePos = waves.Position
                            elseif waves:IsA("Model") then
                                wavePos = waves:GetPivot().Position
                            else
                                wavePos = waves:FindFirstChildWhichIsA("BasePart", true) and waves:FindFirstChildWhichIsA("BasePart", true).Position
                            end
                        end

                        if wavePos then
                            Movement.smoothFlyTo(hrp, hum, wavePos, self.state.enableCustomSpeed and self.state.customWalkSpeed or math.max(hum.WalkSpeed, 50))
                        else
                            Movement.smoothFlyTo(hrp, hum, targetCF.Position, self.state.enableCustomSpeed and self.state.customWalkSpeed or math.max(hum.WalkSpeed, 50))
                        end
                    end
                end
            end)

            task.wait(0.4)
        end
    end)
end

function AutoFeatures:stopAutoKick()
    self.state.autoKick = false
end

function AutoFeatures:startAutoTrain()
    self.state.autoTrain = true
    local trainTick = 0

    task.spawn(function()
        trainTick += 1
        local current = trainTick

        while self.state.autoTrain and current == trainTick do
            pcall(function()
                local player, char, hum = getSafePlayerData()
                local backpack = player and player:FindFirstChild("Backpack")
                local currentTool = char and char:FindFirstChildOfClass("Tool")
                local isHoldingValidWeight = currentTool and Lists.validWeights[currentTool.Name]

                if not isHoldingValidWeight then
                    if currentTool and hum then
                        hum:UnequipTools()
                    end

                    local slot1 = player.PlayerGui:FindFirstChild("Backpack")
                        and player.PlayerGui.Backpack:FindFirstChild("Bar")
                        and player.PlayerGui.Backpack.Bar:FindFirstChild("Slot1")

                    if slot1 and getconnections then
                        for _, target in ipairs({slot1, slot1:FindFirstChild("ToolImage")}) do
                            if target then
                                pcall(function()
                                    if target.MouseButton1Down then
                                        for _, conn in ipairs(getconnections(target.MouseButton1Down)) do
                                            conn:Fire()
                                        end
                                    end
                                end)
                            end
                        end
                    end

                    task.wait(0.1)

                    if not char:FindFirstChildOfClass("Tool") and backpack and hum then
                        for _, tool in ipairs(backpack:GetChildren()) do
                            if tool:IsA("Tool") and Lists.validWeights[tool.Name] then
                                hum:EquipTool(tool)
                                break
                            end
                        end
                    end
                else
                    currentTool:Activate()
                    if getconnections and currentTool.Activated then
                        for _, c in ipairs(getconnections(currentTool.Activated)) do
                            c:Fire()
                        end
                    end
                end
            end)

            pcall(function()
                local player = PlayerUtils.getPlayer()
                local kickUpgrades = player.PlayerGui:FindFirstChild("KickUpgrades")
                if kickUpgrades then
                    for _, bonus in ipairs(kickUpgrades:GetChildren()) do
                        if bonus.Name == "Bonus" or bonus.Name == "PopBonus" then
                            if bonus.Visible and not bonus:GetAttribute("AutoClicked") then
                                bonus:SetAttribute("AutoClicked", true)
                                task.spawn(function()
                                    task.wait(0.2)
                                    local imgLabel = bonus:FindFirstChild("ImageLabel")
                                    local targets = {bonus}
                                    if imgLabel then
                                        table.insert(targets, imgLabel)
                                    end

                                    if getconnections then
                                        for _, target in ipairs(targets) do
                                            pcall(function()
                                                if target.InputBegan then
                                                    for _, conn in ipairs(getconnections(target.InputBegan)) do
                                                        conn:Fire({UserInputType = Enum.UserInputType.MouseButton1, UserInputState = Enum.UserInputState.Begin})
                                                        conn:Fire({UserInputType = Enum.UserInputType.Touch, UserInputState = Enum.UserInputState.Begin})
                                                    end
                                                end
                                            end)
                                            pcall(function()
                                                if target.MouseButton1Down then
                                                    for _, conn in ipairs(getconnections(target.MouseButton1Down)) do
                                                        conn:Fire()
                                                    end
                                                end
                                            end)
                                        end
                                    end
                                end)
                            elseif not bonus.Visible then
                                bonus:SetAttribute("AutoClicked", nil)
                            end
                        end
                    end
                end
            end)

            task.wait(0.1)
        end
    end)
end

function AutoFeatures:stopAutoTrain()
    self.state.autoTrain = false
end

function AutoFeatures:startAutoCollect()
    self.state.autoCollect = true

    if not self.state.lockedPlot then
        local player, _, _, hrp = getSafePlayerData()
        if hrp then
            local closestDist = math.huge
            for _, plot in ipairs(workspace:WaitForChild("Plots"):GetChildren()) do
                if plot:IsA("Model") or plot:IsA("Folder") then
                    local dist = (hrp.Position - plot:GetPivot().Position).Magnitude
                    if dist < closestDist then
                        closestDist = dist
                        self.state.lockedPlot = plot
                    end
                end
            end
        end
    end

    task.spawn(function()
        while self.state.autoCollect do
            if self.state.lockedPlot then
                local buttonsFolder = self.state.lockedPlot:FindFirstChild("Buttons")
                if buttonsFolder then
                    for i = 1, 30 do
                        if not self.state.autoCollect then
                            break
                        end

                        local slotPart = buttonsFolder:FindFirstChild("Slot" .. i)
                        if slotPart then
                            local targetCFrame
                            if slotPart:IsA("BasePart") then
                                targetCFrame = slotPart.CFrame
                            elseif slotPart:IsA("Model") and slotPart.PrimaryPart then
                                targetCFrame = slotPart.PrimaryPart.CFrame
                            else
                                targetCFrame = slotPart:FindFirstChildWhichIsA("BasePart") and slotPart:FindFirstChildWhichIsA("BasePart").CFrame
                            end

                            if targetCFrame then
                                pcall(function()
                                    Movement.ForcedTP(targetCFrame + Vector3.new(0, 1.5, 0))
                                    task.wait(0.1)
                                    local net = NetworkUtils.getNetwork()
                                    net.rev_B_Collect:FireServer(i)
                                end)
                            end
                        end
                    end
                end
            end
            task.wait(1.5)
        end
    end)
end

function AutoFeatures:stopAutoCollect()
    self.state.autoCollect = false
end

function AutoFeatures:startInstantInteract()
    self.state.instantInteract = true
    task.spawn(function()
        while self.state.instantInteract do
            pcall(function()
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("ProximityPrompt") then
                        obj.HoldDuration = 0
                    end
                end
            end)
            task.wait(1)
        end
    end)
end

function AutoFeatures:stopInstantInteract()
    self.state.instantInteract = false
end

function AutoFeatures:buyWeight()
    local net = NetworkUtils.getNetwork()
    local cleanName = string.match(self.state.targetWeight, "^(.-)%s+%S+$") or self.state.targetWeight
    net.rev_Shop_Buy:FireServer("WeightShop", cleanName)
end

function AutoFeatures:rebirth()
    local net = NetworkUtils.getNetwork()
    net.rev_RebirthRequest:FireServer()
end

function AutoFeatures:autoUpgrade()
    task.spawn(function()
        while self.state.autoUp do
            pcall(function()
                local net = NetworkUtils.getNetwork()
                net.rev_B_Upgrade:FireServer(tonumber(self.state.targetUpgrade))
            end)
            task.wait(0.2)
        end
    end)
end

function AutoFeatures:sellAll()
    local net = NetworkUtils.getNetwork()
    pcall(function()
        net.ref_B_SellAll:InvokeServer()
    end)
end

return AutoFeatures