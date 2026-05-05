local GUIElements = {}

local function createCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = radius
    corner.Parent = parent
    return corner
end

function GUIElements.CreateButton(parent, text, theme, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.Size = UDim2.new(0, 260, 0, 32)
    btn.BackgroundColor3 = theme.SurfaceLight
    btn.Text = text
    btn.TextColor3 = theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.AutoButtonColor = false
    createCorner(btn, UDim.new(0, 6))
    btn.MouseButton1Click:Connect(callback)
    return btn
end

function GUIElements.CreateToggle(parent, text, theme, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(0, 260, 0, 32)
    frame.BackgroundColor3 = theme.SurfaceLight
    createCorner(frame, UDim.new(0, 6))

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = theme.Text
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextSize = 11

    local tBtn = Instance.new("TextButton")
    tBtn.Parent = frame
    tBtn.Size = UDim2.new(0, 20, 0, 20)
    tBtn.Position = UDim2.new(1, -30, 0.5, -10)
    tBtn.BackgroundColor3 = theme.Surface
    tBtn.Text = ""
    tBtn.AutoButtonColor = false
    createCorner(tBtn, UDim.new(0, 4))
    Instance.new("UIStroke", tBtn).Color = theme.Accent

    local state = false
    tBtn.MouseButton1Click:Connect(function()
        state = not state
        tBtn.BackgroundColor3 = state and theme.Accent or theme.Surface
        callback(state)
    end)

    return frame
end

function GUIElements.CreateDropdown(parent, title, options, theme, callback)
    local container = Instance.new("Frame")
    container.Parent = parent
    container.Size = UDim2.new(0, 260, 0, 32)
    container.BackgroundColor3 = theme.SurfaceLight
    container.ClipsDescendants = true
    createCorner(container, UDim.new(0, 6))

    local selected = options[1]
    local mainBtn = Instance.new("TextButton")
    mainBtn.Parent = container
    mainBtn.Size = UDim2.new(1, 0, 0, 32)
    mainBtn.BackgroundTransparency = 1
    mainBtn.Text = "  " .. title .. ": " .. selected .. "  ▼"
    mainBtn.TextColor3 = theme.Accent
    mainBtn.Font = Enum.Font.GothamBold
    mainBtn.TextSize = 11
    mainBtn.TextXAlignment = Enum.TextXAlignment.Left
    mainBtn.AutoButtonColor = false

    local scroll = Instance.new("ScrollingFrame")
    scroll.Parent = container
    scroll.Size = UDim2.new(1, 0, 1, -32)
    scroll.Position = UDim2.new(0, 0, 0, 32)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 2
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y

    Instance.new("UIListLayout", scroll).SortOrder = Enum.SortOrder.LayoutOrder

    local isOpen = false
    local maxDropHeight = math.min(#options * 30, 150)

    mainBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        local newSize = isOpen and UDim2.new(0, 260, 0, 32 + maxDropHeight) or UDim2.new(0, 260, 0, 32)
        mainBtn.Parent:TweenSize(newSize, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)

    for _, option in ipairs(options) do
        local optBtn = Instance.new("TextButton")
        optBtn.Parent = scroll
        optBtn.Size = UDim2.new(1, -10, 0, 30)
        optBtn.Position = UDim2.new(0, 5, 0, 0)
        optBtn.BackgroundColor3 = theme.Surface
        optBtn.Text = "    " .. option
        optBtn.TextColor3 = theme.TextDim
        optBtn.Font = Enum.Font.GothamBold
        optBtn.TextSize = 11
        optBtn.TextXAlignment = Enum.TextXAlignment.Left
        optBtn.AutoButtonColor = false

        optBtn.MouseButton1Click:Connect(function()
            selected = option
            callback(option)
            mainBtn.Text = "  " .. title .. ": " .. selected .. "  ▼"
            isOpen = false
            mainBtn.Parent:TweenSize(UDim2.new(0, 260, 0, 32), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        end)
    end

    callback(selected)
    return container
end

function GUIElements.CreateMultiDropdown(parent, title, options, theme, callback)
    local container = Instance.new("Frame")
    container.Parent = parent
    container.Size = UDim2.new(0, 260, 0, 32)
    container.BackgroundColor3 = theme.SurfaceLight
    container.ClipsDescendants = true
    createCorner(container, UDim.new(0, 6))

    local selected = {}
    for _, opt in ipairs(options) do
        selected[opt] = false
    end

    local mainBtn = Instance.new("TextButton")
    mainBtn.Parent = container
    mainBtn.Size = UDim2.new(1, 0, 0, 32)
    mainBtn.BackgroundTransparency = 1
    mainBtn.Text = "  " .. title .. ": Any  ▼"
    mainBtn.TextColor3 = theme.Accent
    mainBtn.Font = Enum.Font.GothamBold
    mainBtn.TextSize = 11
    mainBtn.TextXAlignment = Enum.TextXAlignment.Left
    mainBtn.AutoButtonColor = false

    local scroll = Instance.new("ScrollingFrame")
    scroll.Parent = container
    scroll.Size = UDim2.new(1, 0, 1, -32)
    scroll.Position = UDim2.new(0, 0, 0, 32)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 2
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y

    Instance.new("UIListLayout", scroll).SortOrder = Enum.SortOrder.LayoutOrder

    local isOpen = false
    local maxDropHeight = math.min(#options * 30, 150)

    local function updateText()
        local count = 0
        for _, active in pairs(selected) do
            if active then
                count += 1
            end
        end

        local suffix = isOpen and "▲" or "▼"
        if count == 0 then
            mainBtn.Text = "  " .. title .. ": Any  " .. suffix
        else
            mainBtn.Text = "  " .. title .. ": " .. count .. " Selected  " .. suffix
        end
        callback(selected)
    end

    mainBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        local newSize = isOpen and UDim2.new(0, 260, 0, 32 + maxDropHeight) or UDim2.new(0, 260, 0, 32)
        mainBtn.Parent:TweenSize(newSize, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        updateText()
    end)

    for _, option in ipairs(options) do
        local optBtn = Instance.new("TextButton")
        optBtn.Parent = scroll
        optBtn.Size = UDim2.new(1, -10, 0, 30)
        optBtn.Position = UDim2.new(0, 5, 0, 0)
        optBtn.BackgroundColor3 = theme.Surface
        optBtn.Text = "    " .. option
        optBtn.TextColor3 = theme.TextDim
        optBtn.Font = Enum.Font.GothamBold
        optBtn.TextSize = 11
        optBtn.TextXAlignment = Enum.TextXAlignment.Left
        optBtn.AutoButtonColor = false

        optBtn.MouseButton1Click:Connect(function()
            selected[option] = not selected[option]
            optBtn.TextColor3 = selected[option] and theme.Success or theme.TextDim
            updateText()
        end)
    end

    callback(selected)
    return container
end

function GUIElements.CreateNumberPicker(parent, title, theme, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(0, 260, 0, 32)
    frame.BackgroundColor3 = theme.SurfaceLight
    createCorner(frame, UDim.new(0, 6))

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0, 110, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = theme.Text
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextSize = 11

    local controls = Instance.new("Frame")
    controls.Parent = frame
    controls.Size = UDim2.new(0, 130, 1, 0)
    controls.Position = UDim2.new(1, -140, 0, 0)
    controls.BackgroundTransparency = 1

    local minusBtn = Instance.new("TextButton")
    minusBtn.Parent = controls
    minusBtn.Size = UDim2.new(0, 28, 0, 24)
    minusBtn.Position = UDim2.new(0, 0, 0.5, -12)
    minusBtn.BackgroundColor3 = theme.Surface
    minusBtn.Text = "-"
    minusBtn.TextColor3 = theme.Text
    minusBtn.Font = Enum.Font.GothamBold
    minusBtn.AutoButtonColor = false
    createCorner(minusBtn, UDim.new(0, 4))

    local textInput = Instance.new("TextBox")
    textInput.Parent = controls
    textInput.Size = UDim2.new(0, 60, 0, 24)
    textInput.Position = UDim2.new(0, 34, 0.5, -12)
    textInput.BackgroundColor3 = theme.Surface
    textInput.Text = tostring(default)
    textInput.TextColor3 = theme.Accent
    textInput.Font = Enum.Font.GothamBold
    textInput.TextSize = 11
    textInput.ClearTextOnFocus = false
    createCorner(textInput, UDim.new(0, 4))

    local plusBtn = Instance.new("TextButton")
    plusBtn.Parent = controls
    plusBtn.Size = UDim2.new(0, 28, 0, 24)
    plusBtn.Position = UDim2.new(0, 100, 0.5, -12)
    plusBtn.BackgroundColor3 = theme.Surface
    plusBtn.Text = "+"
    plusBtn.TextColor3 = theme.Text
    plusBtn.Font = Enum.Font.GothamBold
    plusBtn.AutoButtonColor = false
    createCorner(plusBtn, UDim.new(0, 4))

    local value = default
    local function update(newValue)
        newValue = tonumber(newValue) or value
        newValue = math.clamp(newValue, min, max)
        value = newValue
        textInput.Text = tostring(value)
        callback(value)
    end

    minusBtn.MouseButton1Click:Connect(function()
        update(value - 1)
    end)

    plusBtn.MouseButton1Click:Connect(function()
        update(value + 1)
    end)

    textInput.FocusLost:Connect(function()
        update(textInput.Text)
    end)

    update(value)
    return frame
end

return GUIElements