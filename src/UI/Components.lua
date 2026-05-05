-- =========================================
-- COMPONENTES DE UI REUTILIZÁVEIS
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local TweenService = game:GetService("TweenService")
local Components = {}

local Theme = Constants.Theme

-- ====== CRIAR BOTÃO ======
function Components:CreateButton(parent, text, callback)
	local btn = Instance.new("TextButton", parent)
	btn.Size = Constants.UI.REGULAR_BUTTON
	btn.BackgroundColor3 = Theme.SurfaceLight
	btn.Text = text
	btn.TextColor3 = Theme.Text
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	Instance.new("UICorner", btn).CornerRadius = Constants.UI.SMALL_CORNER
	
	btn.MouseButton1Click:Connect(callback)
	return btn
end

-- ====== CRIAR TOGGLE ======
function Components:CreateToggle(parent, text, callback)
	local frame = Instance.new("Frame", parent)
	frame.Size = Constants.UI.REGULAR_BUTTON
	frame.BackgroundColor3 = Theme.SurfaceLight
	Instance.new("UICorner", frame).CornerRadius = Constants.UI.SMALL_CORNER
	
	local label = Instance.new("TextLabel", frame)
	label.Size = UDim2.new(1, -50, 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Theme.Text
	label.Font = Enum.Font.GothamBold
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextSize = 11
	
	local tBtn = Instance.new("TextButton", frame)
	tBtn.Size = UDim2.new(0, 20, 0, 20)
	tBtn.Position = UDim2.new(1, -30, 0.5, -10)
	tBtn.BackgroundColor3 = Theme.Surface
	tBtn.Text = ""
	Instance.new("UICorner", tBtn).CornerRadius = Constants.UI.TINY_CORNER
	Instance.new("UIStroke", tBtn).Color = Theme.Accent
	
	local state = false
	tBtn.MouseButton1Click:Connect(function()
		state = not state
		tBtn.BackgroundColor3 = state and Theme.Accent or Theme.Surface
		callback(state)
	end)
	
	return frame, tBtn
end

-- ====== CRIAR DROPDOWN ======
function Components:CreateDropdown(parent, title, options, callback)
	local container = Instance.new("Frame", parent)
	container.Size = UDim2.new(0, 260, 0, 32)
	container.BackgroundColor3 = Theme.SurfaceLight
	container.ClipsDescendants = true 
	Instance.new("UICorner", container).CornerRadius = Constants.UI.SMALL_CORNER
	
	local selected = options[1]
	
	local mainBtn = Instance.new("TextButton", container)
	mainBtn.Size = UDim2.new(1, 0, 0, 32)
	mainBtn.BackgroundTransparency = 1
	mainBtn.Text = "  " .. title .. ": " .. selected .. "  ▼"
	mainBtn.TextColor3 = Theme.Accent
	mainBtn.Font = Enum.Font.GothamBold
	mainBtn.TextSize = 11
	mainBtn.TextXAlignment = Enum.TextXAlignment.Left
	
	local scroll = Instance.new("ScrollingFrame", container)
	scroll.Size = UDim2.new(1, 0, 1, -32)
	scroll.Position = UDim2.new(0, 0, 0, 32)
	scroll.BackgroundTransparency = 1
	scroll.ScrollBarThickness = 2
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	
	local layout = Instance.new("UIListLayout", scroll)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	
	local isOpen = false
	local maxDropHeight = math.min(#options * 30, 150)
	
	mainBtn.MouseButton1Click:Connect(function()
		isOpen = not isOpen
		if isOpen then
			TweenService:Create(container, TweenInfo.new(0.2), {Size = UDim2.new(0, 260, 0, 32 + maxDropHeight)}):Play()
		else
			TweenService:Create(container, TweenInfo.new(0.2), {Size = UDim2.new(0, 260, 0, 32)}):Play()
		end
	end)
	
	for i, option in ipairs(options) do
		local optBtn = Instance.new("TextButton", scroll)
		optBtn.Size = UDim2.new(1, -10, 0, 30)
		optBtn.BackgroundColor3 = Theme.Surface
		optBtn.Text = "    " .. option
		optBtn.TextColor3 = Theme.TextDim
		optBtn.Font = Enum.Font.GothamBold
		optBtn.TextSize = 11
		optBtn.TextXAlignment = Enum.TextXAlignment.Left
		
		optBtn.MouseButton1Click:Connect(function()
			selected = option
			isOpen = false
			TweenService:Create(container, TweenInfo.new(0.2), {Size = UDim2.new(0, 260, 0, 32)}):Play()
			mainBtn.Text = "  " .. title .. ": " .. selected .. "  ▼"
			callback(option)
		end)
	end
	callback(selected)
	return container
end

-- ====== CRIAR MULTI DROPDOWN ======
function Components:CreateMultiDropdown(parent, title, options, callback)
	local container = Instance.new("Frame", parent)
	container.Size = UDim2.new(0, 260, 0, 32)
	container.BackgroundColor3 = Theme.SurfaceLight
	container.ClipsDescendants = true 
	Instance.new("UICorner", container).CornerRadius = Constants.UI.SMALL_CORNER
	
	local selected = {}
	for _, opt in ipairs(options) do selected[opt] = false end
	
	local mainBtn = Instance.new("TextButton", container)
	mainBtn.Size = UDim2.new(1, 0, 0, 32)
	mainBtn.BackgroundTransparency = 1
	mainBtn.Text = "  " .. title .. ": Any  ▼"
	mainBtn.TextColor3 = Theme.Accent
	mainBtn.Font = Enum.Font.GothamBold
	mainBtn.TextSize = 11
	mainBtn.TextXAlignment = Enum.TextXAlignment.Left
	
	local scroll = Instance.new("ScrollingFrame", container)
	scroll.Size = UDim2.new(1, 0, 1, -32)
	scroll.Position = UDim2.new(0, 0, 0, 32)
	scroll.BackgroundTransparency = 1
	scroll.ScrollBarThickness = 2
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	
	local layout = Instance.new("UIListLayout", scroll)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	
	local isOpen = false
	local maxDropHeight = math.min(#options * 30, 150)
	
	local function updateText()
		local count = 0
		for k, v in pairs(selected) do if v then count = count + 1 end end
		if count == 0 then
			mainBtn.Text = "  " .. title .. ": Any  " .. (isOpen and "▲" or "▼")
		else
			mainBtn.Text = "  " .. title .. ": " .. count .. " Selected  " .. (isOpen and "▲" or "▼")
		end
		callback(selected)
	end
	
	mainBtn.MouseButton1Click:Connect(function()
		isOpen = not isOpen
		if isOpen then
			TweenService:Create(container, TweenInfo.new(0.2), {Size = UDim2.new(0, 260, 0, 32 + maxDropHeight)}):Play()
		else
			TweenService:Create(container, TweenInfo.new(0.2), {Size = UDim2.new(0, 260, 0, 32)}):Play()
		end
		updateText()
	end)
	
	for i, option in ipairs(options) do
		local optBtn = Instance.new("TextButton", scroll)
		optBtn.Size = UDim2.new(1, -10, 0, 30)
		optBtn.BackgroundColor3 = Theme.Surface
		optBtn.Text = "    " .. option
		optBtn.TextColor3 = Theme.TextDim
		optBtn.Font = Enum.Font.GothamBold
		optBtn.TextSize = 11
		optBtn.TextXAlignment = Enum.TextXAlignment.Left
		
		optBtn.MouseButton1Click:Connect(function()
			selected[option] = not selected[option]
			optBtn.TextColor3 = selected[option] and Theme.Success or Theme.TextDim
			updateText()
		end)
	end
	return container
end

-- ====== CRIAR NUMBER PICKER ======
function Components:CreateNumberPicker(parent, title, min, max, default, callback)
	local frame = Instance.new("Frame", parent)
	frame.Size = Constants.UI.REGULAR_BUTTON
	frame.BackgroundColor3 = Theme.SurfaceLight
	Instance.new("UICorner", frame).CornerRadius = Constants.UI.SMALL_CORNER
	
	local label = Instance.new("TextLabel", frame)
	label.Size = UDim2.new(0, 110, 1, 0)
	label.Position = UDim2.new(0, 10, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = title
	label.TextColor3 = Theme.Text
	label.Font = Enum.Font.GothamBold
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextSize = 11
	
	local controls = Instance.new("Frame", frame)
	controls.Size = UDim2.new(0, 130, 1, 0)
	controls.Position = UDim2.new(1, -140, 0, 0)
	controls.BackgroundTransparency = 1
	
	local minusBtn = Instance.new("TextButton", controls)
	minusBtn.Size = UDim2.new(0, 28, 0, 24)
	minusBtn.Position = UDim2.new(0, 0, 0.5, -12)
	minusBtn.BackgroundColor3 = Theme.Surface
	minusBtn.Text = "-"
	minusBtn.TextColor3 = Theme.Text
	minusBtn.Font = Enum.Font.GothamBold
	Instance.new("UICorner", minusBtn).CornerRadius = Constants.UI.TINY_CORNER
	
	local textInput = Instance.new("TextBox", controls)
	textInput.Size = UDim2.new(0, 60, 0, 24)
	textInput.Position = UDim2.new(0, 34, 0.5, -12)
	textInput.BackgroundColor3 = Theme.Surface
	textInput.Text = tostring(default)
	textInput.TextColor3 = Theme.Accent
	textInput.Font = Enum.Font.GothamBold
	textInput.TextSize = 11
	Instance.new("UICorner", textInput).CornerRadius = Constants.UI.TINY_CORNER
	
	local plusBtn = Instance.new("TextButton", controls)
	plusBtn.Size = UDim2.new(0, 28, 0, 24)
	plusBtn.Position = UDim2.new(0, 100, 0.5, -12)
	plusBtn.BackgroundColor3 = Theme.Surface
	plusBtn.Text = "+"
	plusBtn.TextColor3 = Theme.Text
	plusBtn.Font = Enum.Font.GothamBold
	Instance.new("UICorner", plusBtn).CornerRadius = Constants.UI.TINY_CORNER
	
	local val = default
	local function update(newVal)
		newVal = tonumber(newVal) or val
		newVal = math.clamp(newVal, min, max)
		val = newVal
		textInput.Text = tostring(val)
		callback(val)
	end
	
	minusBtn.MouseButton1Click:Connect(function() update(val - 1) end)
	plusBtn.MouseButton1Click:Connect(function() update(val + 1) end)
	textInput.FocusLost:Connect(function() update(textInput.Text) end)
	
	update(val)
	return frame
end

-- ====== CRIAR LABEL ======
function Components:CreateLabel(parent, text, color)
	local l = Instance.new("TextLabel", parent)
	l.Size = UDim2.new(1, 0, 0, 25)
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextColor3 = color
	l.Font = Enum.Font.GothamBold
	l.TextSize = 12
	return l
end

return Components
