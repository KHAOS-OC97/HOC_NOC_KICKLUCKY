-- =========================================
-- SISTEMA DE ABAS (TABS)
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local TweenService = game:GetService("TweenService")
local Tabs = {}

local Theme = Constants.Theme

-- Estrutura de dados das abas
local TabsData = {}
local CurrentTab = nil

-- ====== CRIAR SISTEMA DE ABAS ======
function Tabs:SetupTabSystem(main)
	local TabContainer = Instance.new("Frame", main)
	TabContainer.Size = UDim2.new(1, -16, 0, 36)
	TabContainer.Position = UDim2.new(0, 8, 0, 56)
	TabContainer.BackgroundColor3 = Theme.Surface
	Instance.new("UICorner", TabContainer).CornerRadius = Constants.UI.SMALL_CORNER
	
	local TabLayout = Instance.new("UIListLayout", TabContainer)
	TabLayout.FillDirection = Enum.FillDirection.Horizontal
	TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	TabLayout.Padding = UDim.new(0, 2)
	
	local Content = Instance.new("Frame", main)
	Content.Size = UDim2.new(1, -16, 1, -110)
	Content.Position = UDim2.new(0, 8, 0, 98)
	Content.BackgroundColor3 = Theme.Surface
	Content.ClipsDescendants = true
	Instance.new("UICorner", Content).CornerRadius = Constants.UI.SMALL_CORNER
	
	return {
		Container = TabContainer,
		Content = Content,
		Layout = TabLayout
	}
end

-- ====== ADICIONAR ABA ======
function Tabs:AddTab(tabSystem, name)
	local Btn = Instance.new("TextButton", tabSystem.Container)
	Btn.Size = UDim2.new(0, 0, 0, 28) 
	Btn.AutomaticSize = Enum.AutomaticSize.X
	Btn.BackgroundColor3 = Theme.SurfaceLight
	Btn.Text = name
	Btn.TextColor3 = Theme.TextDim
	Btn.TextSize = 9 
	Btn.Font = Enum.Font.GothamBold
	Instance.new("UICorner", Btn).CornerRadius = Constants.UI.SMALL_CORNER
	
	local pad = Instance.new("UIPadding", Btn)
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 6)
	
	local Page = Instance.new("ScrollingFrame", tabSystem.Content)
	Page.Name = name .. "Page"
	Page.Size = UDim2.new(1, 0, 1, 0)
	Page.BackgroundTransparency = 1
	Page.ScrollBarThickness = 2
	Page.ScrollBarImageColor3 = Theme.Accent
	Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Page.Visible = false
	
	local PL = Instance.new("UIListLayout", Page)
	PL.Padding = UDim.new(0, 10)
	PL.HorizontalAlignment = Enum.HorizontalAlignment.Center
	Instance.new("UIPadding", Page).PaddingTop = UDim.new(0, 12)
	Instance.new("UIPadding", Page).PaddingBottom = UDim.new(0, 12)
	
	table.insert(TabsData, {Btn = Btn, Page = Page})
	
	Btn.MouseButton1Click:Connect(function()
		Tabs:SelectTab(TabsData, #TabsData)
	end)
	
	return Page
end

-- ====== SELECIONAR ABA ======
function Tabs:SelectTab(tabsData, index)
	for _, t in pairs(tabsData) do
		t.Page.Visible = false
		TweenService:Create(t.Btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.SurfaceLight, TextColor3 = Theme.TextDim}):Play()
	end
	
	local tab = tabsData[index]
	if tab then
		tab.Page.Visible = true
		TweenService:Create(tab.Btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent, TextColor3 = Color3.new(0,0,0)}):Play()
		CurrentTab = index
	end
end

function Tabs:GetTabsData()
	return TabsData
end

function Tabs:InitializeDefaultTab()
	if #TabsData > 0 then
		Tabs:SelectTab(TabsData, 1)
	end
end

return Tabs
