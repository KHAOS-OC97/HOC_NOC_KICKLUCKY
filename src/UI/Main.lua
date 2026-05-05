-- =========================================
-- GERENCIADOR DE UI PRINCIPAL
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local Components = require(ROOT:WaitForChild("UI"):WaitForChild("Components"))
local TabsSystem = require(ROOT:WaitForChild("UI"):WaitForChild("Tabs"))
local UIManager = {}

local Theme = Constants.Theme

-- ====== CRIAR UI PRINCIPAL ======
function UIManager:CreateMainUI()
	local player = Services:GetLocalPlayer()
	local PlayerGui = Services:GetPlayerGui()
	if not player or not PlayerGui then
		warn("[UIManager] Local player ou PlayerGui não está disponível no momento. Tentando novamente...")
		local elapsed = 0
		while elapsed < 10 and (not player or not PlayerGui) do
			task.wait(0.5)
			elapsed = elapsed + 0.5
			player = Services:GetLocalPlayer()
			PlayerGui = Services:GetPlayerGui()
		end
	end

	if not player or not PlayerGui then
		warn("[UIManager] Não foi possível criar a interface. Verifique se o script está rodando no cliente.")
		return nil
	end

	-- Limpar UI antiga
	local SafeParent = PlayerGui
	for _, v in pairs(SafeParent:GetChildren()) do
		if v.Name == Constants.UI_NAME then
			v:Destroy()
		end
	end
	
	-- Criar ScreenGui
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = Constants.UI_NAME
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = SafeParent
	
	-- Criar botão toggle
	local toggleBtn = Instance.new("ImageButton", ScreenGui)
	toggleBtn.Size = Constants.UI.TOGGLE_BTN
	toggleBtn.Position = UDim2.new(0, 15, 0, 150)
	toggleBtn.BackgroundColor3 = Theme.Surface
	toggleBtn.Image = "rbxthumb://type=Asset&id=117149073945265&w=150&h=150"
	toggleBtn.Draggable = true
	Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0.5, 0)
	local btnStroke = Instance.new("UIStroke", toggleBtn)
	btnStroke.Thickness = 2
	btnStroke.Color = Theme.Accent
	
	-- Criar janela principal
	local Main = Instance.new("Frame", ScreenGui)
	Main.Size = Constants.UI.MAIN_WINDOW
	Main.Position = UDim2.new(0.5, -155, 0.5, -210)
	Main.BackgroundColor3 = Theme.Background
	Main.BorderSizePixel = 0
	Main.Active = true
	Main.Draggable = true
	Instance.new("UICorner", Main).CornerRadius = Constants.UI.CORNER_RADIUS
	
	-- Criar TopBar
	local TopBar = Instance.new("Frame", Main)
	TopBar.Size = UDim2.new(1, 0, 0, 50)
	TopBar.BackgroundColor3 = Theme.Surface
	TopBar.BorderSizePixel = 0
	
	local Logo = Instance.new("ImageLabel", TopBar)
	Logo.Size = UDim2.new(0, 36, 0, 36)
	Logo.Position = UDim2.new(0, 10, 0.5, -18)
	Logo.BackgroundTransparency = 1
	Logo.Image = "rbxthumb://type=Asset&id=117149073945265&w=150&h=150"
	Instance.new("UICorner", Logo).CornerRadius = UDim.new(0.2, 0)
	
	local Title1 = Instance.new("TextLabel", TopBar) 
	Title1.Size = UDim2.new(0, 160, 0, 22) 
	Title1.Position = UDim2.new(0, 52, 0, 5) 
	Title1.BackgroundTransparency = 1 
	Title1.Text = "                                        Mobile   2.0  Beta" 
	Title1.TextColor3 = Theme.Text 
	Title1.TextSize = 10
	Title1.Font = Enum.Font.GothamBold 
	Title1.TextXAlignment = Enum.TextXAlignment.Left
	
	local Title2 = Instance.new("TextLabel", TopBar) 
	Title2.Size = UDim2.new(0, 160, 0, 22) 
	Title2.Position = UDim2.new(0, 52, 0, 5) 
	Title2.BackgroundTransparency = 1 
	Title2.Text = Constants.SCRIPT_NAME
	Title2.TextColor3 = Theme.Text 
	Title2.TextSize = 17 
	Title2.Font = Enum.Font.GothamBold 
	Title2.TextXAlignment = Enum.TextXAlignment.Left  
	
	local Subtitle = Instance.new("TextLabel", TopBar) 
	Subtitle.Size = UDim2.new(0, 160, 0, 16) 
	Subtitle.Position = UDim2.new(0, 52, 0, 26) 
	Subtitle.BackgroundTransparency = 1 
	Subtitle.Text = "Kick a Lucky Block" 
	Subtitle.TextColor3 = Theme.Accent 
	Subtitle.TextSize = 10 
	Subtitle.Font = Enum.Font.GothamSemibold 
	Subtitle.TextXAlignment = Enum.TextXAlignment.Left 
	
	-- Configurar sistema de abas
	local tabSystem = TabsSystem:SetupTabSystem(Main)
	
	-- Criar abas
	local MainTab = TabsSystem:AddTab(tabSystem, "Main")
	local CollectTab = TabsSystem:AddTab(tabSystem, "Collect")
	local UpGTab = TabsSystem:AddTab(tabSystem, "UpG") 
	local BuyTab = TabsSystem:AddTab(tabSystem, "Buy") 
	local DetailsTab = TabsSystem:AddTab(tabSystem, "Info")
	
	-- Conectar toggle
	toggleBtn.MouseButton1Click:Connect(function()
		Main.Visible = not Main.Visible
	end)
	
	TabsSystem:InitializeDefaultTab()
	
	return {
		ScreenGui = ScreenGui,
		Main = Main,
		TabSystem = tabSystem,
		MainTab = MainTab,
		CollectTab = CollectTab,
		UpGTab = UpGTab,
		BuyTab = BuyTab,
		DetailsTab = DetailsTab,
		ToggleBtn = toggleBtn,
		Components = Components,
		TabsData = TabsSystem:GetTabsData()
	}
end

return UIManager
