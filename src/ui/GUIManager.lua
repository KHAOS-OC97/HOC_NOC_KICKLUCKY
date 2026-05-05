local PlayerUtils = require(script.Parent.Parent.utils.PlayerUtils)
local Theme = require(script.Parent.Parent.config.Theme)
local Constants = require(script.Parent.Parent.config.Constants)
local GUIElements = require(script.Parent.GUIElements)

local GUIManager = {}

local function createTopBar(main)
    local topBar = Instance.new("Frame")
    topBar.Parent = main
    topBar.Size = UDim2.new(1, 0, 0, 50)
    topBar.BackgroundColor3 = Theme.Surface
    topBar.BorderSizePixel = 0

    local logo = Instance.new("ImageLabel")
    logo.Parent = topBar
    logo.Size = UDim2.new(0, 36, 0, 36)
    logo.Position = UDim2.new(0, 10, 0.5, -18)
    logo.BackgroundTransparency = 1
    logo.Image = "rbxthumb://type=Asset&id=117149073945265&w=150&h=150"
    Instance.new("UICorner", logo).CornerRadius = UDim.new(0.2, 0)

    local title = Instance.new("TextLabel")
    title.Parent = topBar
    title.Size = UDim2.new(0, 160, 0, 22)
    title.Position = UDim2.new(0, 52, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "FARTEZ HUB"
    title.TextColor3 = Theme.Text
    title.TextSize = 17
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left

    local subtitle = Instance.new("TextLabel")
    subtitle.Parent = topBar
    subtitle.Size = UDim2.new(0, 160, 0, 16)
    subtitle.Position = UDim2.new(0, 52, 0, 26)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "Kick a Lucky Block"
    subtitle.TextColor3 = Theme.Accent
    subtitle.TextSize = 10
    subtitle.Font = Enum.Font.GothamSemibold
    subtitle.TextXAlignment = Enum.TextXAlignment.Left

    return topBar
end

local function createTabContainer(main)
    local tabContainer = Instance.new("Frame")
    tabContainer.Parent = main
    tabContainer.Size = UDim2.new(1, -16, 0, 36)
    tabContainer.Position = UDim2.new(0, 8, 0, 56)
    tabContainer.BackgroundColor3 = Theme.Surface
    Instance.new("UICorner", tabContainer).CornerRadius = UDim.new(0, 8, 0, 0)

    local layout = Instance.new("UIListLayout")
    layout.Parent = tabContainer
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.Padding = UDim.new(0, 2)

    return tabContainer
end

local function createContentFrame(main)
    local content = Instance.new("Frame")
    content.Parent = main
    content.Size = UDim2.new(1, -16, 1, -110)
    content.Position = UDim2.new(0, 8, 0, 98)
    content.BackgroundColor3 = Theme.Surface
    content.ClipsDescendants = true
    Instance.new("UICorner", content).CornerRadius = UDim.new(0, 10, 0, 0)
    return content
end

function GUIManager:BuildUI()
    local safeParent = PlayerUtils.getSafeParent()
    PlayerUtils.cleanupUI(Constants.UI_NAME)

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = Constants.UI_NAME
    screenGui.ResetOnSpawn = false
    screenGui.Parent = safeParent

    local toggleBtn = Instance.new("ImageButton")
    toggleBtn.Parent = screenGui
    toggleBtn.Size = UDim2.new(0, 50, 0, 50)
    toggleBtn.Position = UDim2.new(0, 15, 0, 150)
    toggleBtn.BackgroundColor3 = Theme.Surface
    toggleBtn.Image = "rbxthumb://type=Asset&id=117149073945265&w=150&h=150"
    toggleBtn.Draggable = true
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0.5, 0)
    local btnStroke = Instance.new("UIStroke")
    btnStroke.Parent = toggleBtn
    btnStroke.Thickness = 2
    btnStroke.Color = Theme.Accent

    local main = Instance.new("Frame")
    main.Parent = screenGui
    main.Size = UDim2.new(0, 310, 0, 320)
    main.Position = UDim2.new(0.5, -155, 0.5, -210)
    main.BackgroundColor3 = Theme.Background
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

    createTopBar(main)
    local tabContainer = createTabContainer(main)
    local contentFrame = createContentFrame(main)

    local tabs = {}
    local function createTab(name)
        local btn = Instance.new("TextButton")
        btn.Parent = tabContainer
        btn.Size = UDim2.new(0, 0, 0, 28)
        btn.AutomaticSize = Enum.AutomaticSize.X
        btn.BackgroundColor3 = Theme.SurfaceLight
        btn.Text = name
        btn.TextColor3 = Theme.TextDim
        btn.TextSize = 9
        btn.Font = Enum.Font.GothamBold
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        local padding = Instance.new("UIPadding")
        padding.Parent = btn
        padding.PaddingLeft = UDim.new(0, 6)
        padding.PaddingRight = UDim.new(0, 6)

        local page = Instance.new("ScrollingFrame")
        page.Parent = contentFrame
        page.Name = name .. "Page"
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.ScrollBarThickness = 2
        page.ScrollBarImageColor3 = Theme.Accent
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.Visible = false

        local layout = Instance.new("UIListLayout")
        layout.Parent = page
        layout.Padding = UDim.new(0, 10)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        Instance.new("UIPadding", page).PaddingTop = UDim.new(0, 12)
        Instance.new("UIPadding", page).PaddingBottom = UDim.new(0, 12)

        table.insert(tabs, {Btn = btn, Page = page})

        btn.MouseButton1Click:Connect(function()
            for _, tab in ipairs(tabs) do
                tab.Page.Visible = false
                tab.Btn.BackgroundColor3 = Theme.SurfaceLight
                tab.Btn.TextColor3 = Theme.TextDim
            end
            page.Visible = true
            btn.BackgroundColor3 = Theme.Accent
            btn.TextColor3 = Color3.new(0, 0, 0)
        end)

        return page
    end

    local mainTab = createTab("Main")
    local collectTab = createTab("Collect")
    local upgTab = createTab("UpG")
    local buyTab = createTab("Buy")
    local infoTab = createTab("Info")

    tabs[1].Page.Visible = true
    tabs[1].Btn.BackgroundColor3 = Theme.Accent
    tabs[1].Btn.TextColor3 = Color3.new(0, 0, 0)

    toggleBtn.MouseButton1Click:Connect(function()
        main.Visible = not main.Visible
    end)

    return {
        ScreenGui = screenGui,
        ToggleButton = toggleBtn,
        MainFrame = main,
        Pages = {
            Main = mainTab,
            Collect = collectTab,
            UpG = upgTab,
            Buy = buyTab,
            Info = infoTab,
        },
        GUIElements = GUIElements,
    }
end

return GUIManager