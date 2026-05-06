local moduleRoot = script
while moduleRoot and not (moduleRoot:FindFirstChild("utils") and moduleRoot:FindFirstChild("config") and moduleRoot:FindFirstChild("systems") and moduleRoot:FindFirstChild("ui")) do
    moduleRoot = moduleRoot.Parent
end
moduleRoot = moduleRoot or script.Parent

local PlayerUtils = require(moduleRoot.utils.PlayerUtils)
local Lists = require(moduleRoot.config.Lists)
local Theme = require(moduleRoot.config.Theme)
local GUIManager = require(moduleRoot.ui.GUIManager)
local AutoFeatures = require(moduleRoot.systems.AutoFeatures)
local Movement = require(moduleRoot.systems.Movement)

local ui = GUIManager:BuildUI()
local pages = ui.Pages
local elements = ui.GUIElements
local auto = AutoFeatures

elements.CreateMultiDropdown(pages.Main, "Mutation", Lists.mutationList, Theme, function(selected)
    auto.state.targetMutations = selected
end)

elements.CreateToggle(pages.Main, "Auto Kick (Warp & Run Back) ✨", Theme, function(enabled)
    if enabled then
        auto:startAutoKick()
    else
        auto:stopAutoKick()
    end
end)

elements.CreateToggle(pages.Main, "Auto Train & x2 ||—||", Theme, function(enabled)
    auto.state.autoTrain = enabled
    if enabled then
        auto:startAutoTrain()
    end
end)

elements.CreateToggle(pages.Main, "Enable Custom Speed 🏃", Theme, function(enabled)
    auto.state.enableCustomSpeed = enabled
    if enabled then
        task.spawn(function()
            while auto.state.enableCustomSpeed do
                pcall(function()
                    local hum = PlayerUtils.getHumanoid()
                    if hum then
                        hum.WalkSpeed = auto.state.customWalkSpeed
                    end
                end)
                task.wait(0.1)
            end
        end)
    end
end)

elements.CreateNumberPicker(pages.Main, "Set Speed", Theme, 1, 1000, 50, function(value)
    auto.state.customWalkSpeed = value
end)

elements.CreateButton(pages.Main, "TP KickReady ⚡", Theme, function()
    local kickReady = workspace:FindFirstChild("Areas") and workspace.Areas:FindFirstChild("KickReady")
    if kickReady then
        local targetCF = kickReady:IsA("BasePart") and kickReady.CFrame or kickReady:GetPivot()
        pcall(function()
            Movement.ForcedTP(targetCF + Vector3.new(0, 5, 0))
        end)
    end
end)

-- Collect Tab
local collectToggle = elements.CreateToggle(pages.Collect, "Auto Collect Money (home) 🤑", Theme, function(enabled)
    auto.state.autoCollect = enabled
    if enabled then
        auto:startAutoCollect()
    end
end)

elements.CreateToggle(pages.Collect, "Instant Grab (No Delay) ⚡", Theme, function(enabled)
    auto.state.instantInteract = enabled
    if enabled then
        auto:startInstantInteract()
    end
end)

elements.CreateButton(pages.Collect, "Buy Speed x1 👟", Theme, function()
    auto:buyWeight()
end)

elements.CreateButton(pages.Collect, "Rebirth ♻️", Theme, function()
    auto:rebirth()
end)

-- Upgrade Tab
local targetUpgrade = "1"
elements.CreateDropdown(pages.UpG, "Select UpG", Lists.upList, Theme, function(value)
    targetUpgrade = value
    auto.state.targetUpgrade = value
end)

elements.CreateToggle(pages.UpG, "Auto Upgrade Selected ⚡", Theme, function(enabled)
    auto.state.autoUp = enabled
    if enabled then
        auto:autoUpgrade()
    end
end)

-- Buy Tab
local targetWeight = Lists.weightList[1]
elements.CreateDropdown(pages.Buy, "Select Weight", Lists.weightList, Theme, function(value)
    targetWeight = value
    auto.state.targetWeight = value
end)

elements.CreateButton(pages.Buy, "Buy Weight 🛒", Theme, function()
    auto:buyWeight()
end)

elements.CreateToggle(pages.Buy, "Auto Buy Selected 🛒", Theme, function(enabled)
    auto.state.autoBuy = enabled
    if enabled then
        task.spawn(function()
            while auto.state.autoBuy do
                auto:buyWeight()
                task.wait(0.5)
            end
        end)
    end
end)

elements.CreateButton(pages.Buy, "Sell All 💲 (Danger!)", Theme, function()
    auto:sellAll()
end)

-- Info Tab
local function addInfoLine(parent, text, color)
    local label = Instance.new("TextLabel")
    label.Parent = parent
    label.Size = UDim2.new(1, 0, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
end

addInfoLine(pages.Info, "🍀 Kick a Lucky Block", Theme.Success)
addInfoLine(pages.Info, "🌿 by FARTEZ", Theme.Success)
addInfoLine(pages.Info, "▶️ YouTube FARTEZ HUB", Theme.Success)
addInfoLine(pages.Info, "🟢 It works", Theme.Success)

return {
    UI = ui,
    AutoFeatures = auto,
}