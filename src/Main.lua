-- =========================================
-- KICK LUCKY BLOCK HOC NOC - SCRIPT PRINCIPAL
-- =========================================
-- Versão: 1.0.0 Beta
-- Criado para: HOC NOC KICKLUCKY
-- =========================================

-- Imports de todos os módulos
local Services = require(script.Parent:WaitForChild("src"):WaitForChild("Core"):WaitForChild("Services"))
local Constants = require(script.Parent:WaitForChild("src"):WaitForChild("Core"):WaitForChild("Constants"))
local Network = require(script.Parent:WaitForChild("src"):WaitForChild("Core"):WaitForChild("Network"))

local UIManager = require(script.Parent:WaitForChild("src"):WaitForChild("UI"):WaitForChild("Main"))
local Components = require(script.Parent:WaitForChild("src"):WaitForChild("UI"):WaitForChild("Components"))

local AutoKick = require(script.Parent:WaitForChild("src"):WaitForChild("Features"):WaitForChild("AutoKick"))
local AutoTrain = require(script.Parent:WaitForChild("src"):WaitForChild("Features"):WaitForChild("AutoTrain"))
local AutoCollect = require(script.Parent:WaitForChild("src"):WaitForChild("Features"):WaitForChild("AutoCollect"))
local Movement = require(script.Parent:WaitForChild("src"):WaitForChild("Features"):WaitForChild("Movement"))
local Speed = require(script.Parent:WaitForChild("src"):WaitForChild("Features"):WaitForChild("Speed"))

local Helpers = require(script.Parent:WaitForChild("src"):WaitForChild("Utils"):WaitForChild("Helpers"))
local Validation = require(script.Parent:WaitForChild("src"):WaitForChild("Utils"):WaitForChild("Validation"))

-- ============================================
-- INICIALIZAR INTERFACE
-- ============================================

Helpers:Log("Iniciando " .. Constants.SCRIPT_NAME .. " v" .. Constants.SCRIPT_VERSION .. "...", "INFO")

local UI = UIManager:CreateMainUI()
local targetMutations = {}

-- ============================================
-- TAB: MAIN
-- ============================================

-- Mutações
Components:CreateMultiDropdown(UI.MainTab, "Mutation", Constants.MutationList, function(selected)
	targetMutations = selected
end)

-- Auto Kick Toggle
Components:CreateToggle(UI.MainTab, "Auto Kick (Warp & Run Back) ✨", function(v)
	if v then
		AutoKick:Start(targetMutations)
	else
		AutoKick:Stop()
	end
end)

-- Auto Train Toggle
Components:CreateToggle(UI.MainTab, "Auto Train & x2 ||—||", function(v)
	if v then
		AutoTrain:Start()
	else
		AutoTrain:Stop()
	end
end)

-- Velocidade Customizada
Components:CreateToggle(UI.MainTab, "Enable Custom Speed 🏃", function(v)
	if v then
		Speed:Enable(Speed:GetSpeed())
	else
		Speed:Disable()
	end
end)

-- Ajuste de Velocidade
Components:CreateNumberPicker(UI.MainTab, "Set Speed", 1, 1000, 50, function(val)
	Speed:SetSpeed(val)
end)

-- Botão TP
Components:CreateButton(UI.MainTab, "TP KickReady ⚡", function()
	pcall(function()
		local targetCF = Movement:GetKickReadyPosition()
		if targetCF then
			Movement:ForcedTP(targetCF + Constants.Movement.KICK_READY_OFFSET)
		end
	end)
end)

-- ============================================
-- TAB: COLLECT
-- ============================================

-- Auto Collect Toggle
Components:CreateToggle(UI.CollectTab, "Auto Collect Money (home) 🤑", function(v)
	if v then
		AutoCollect:Start()
	else
		AutoCollect:Stop()
	end
end)

-- Instant Grab
Components:CreateToggle(UI.CollectTab, "Instant Grab (No Delay) ⚡", function(v)
	if v then
		task.spawn(function()
			while v do
				pcall(function()
					for _, obj in pairs(workspace:GetDescendants()) do 
						if obj:IsA("ProximityPrompt") then 
							obj.HoldDuration = 0 
						end 
					end
				end)
				task.wait(1)
			end
		end)
	end
end)

-- Botões de Coleta
Components:CreateButton(UI.CollectTab, "Buy Speed x1 👟", function()
	Network:FireSpeedUpgrade(1)
end)

Components:CreateButton(UI.CollectTab, "Rebirth ♻️", function()
	Network:FireRebirth()
end)

-- ============================================
-- TAB: UPGRADES
-- ============================================

local upList = {}
for i = 1, 30 do table.insert(upList, tostring(i)) end
local targetUpgrade = "1"

Components:CreateDropdown(UI.UpGTab, "Select UpG", upList, function(val) 
	targetUpgrade = val 
end)

Components:CreateToggle(UI.UpGTab, "Auto Upgrade Selected ⚡", function(v)
	if v then
		task.spawn(function()
			while v do
				pcall(function()
					Network:FireUpgrade(tonumber(targetUpgrade))
				end)
				task.wait(Constants.Timing.UPGRADE_INTERVAL)
			end
		end)
	end
end)

-- ============================================
-- TAB: COMPRAS
-- ============================================

local targetWeight = Constants.WeightList[1]

Components:CreateDropdown(UI.BuyTab, "Select Weight", Constants.WeightList, function(val) 
	targetWeight = val 
end)

Components:CreateButton(UI.BuyTab, "Buy Weight 🛒", function()
	Network:FireShopBuy("WeightShop", Helpers:CleanItemName(targetWeight))
end)

Components:CreateToggle(UI.BuyTab, "Auto Buy Selected 🛒", function(v)
	if v then
		task.spawn(function()
			while v do
				pcall(function()
					Network:FireShopBuy("WeightShop", Helpers:CleanItemName(targetWeight))
				end)
				task.wait(Constants.Timing.WEIGHT_BUY_INTERVAL)
			end
		end)
	end
end)

Components:CreateButton(UI.BuyTab, "Sell All 💲 (Danger!)", function()
	Network:InvokeSellAll()
end)

-- ============================================
-- TAB: INFO
-- ============================================

Components:CreateLabel(UI.DetailsTab, "🍀 Kick a Lucky Block", Constants.Theme.Success)
Components:CreateLabel(UI.DetailsTab, "🌿 by KHAOS HOC NOC", Constants.Theme.Success)
Components:CreateLabel(UI.DetailsTab, "▶️ Version " .. Constants.SCRIPT_VERSION, Constants.Theme.Success)
Components:CreateLabel(UI.DetailsTab, "🟢 Script Ready", Constants.Theme.Success)
Components:CreateLabel(UI.DetailsTab, "", Constants.Theme.TextDim)
Components:CreateLabel(UI.DetailsTab, "📝 Guia de Uso:", Constants.Theme.Text)
Components:CreateLabel(UI.DetailsTab, "• Main: Auto Kick e Speed", Constants.Theme.TextDim)
Components:CreateLabel(UI.DetailsTab, "• Collect: Money e Coleta", Constants.Theme.TextDim)
Components:CreateLabel(UI.DetailsTab, "• UpG: Upgrades automáticos", Constants.Theme.TextDim)
Components:CreateLabel(UI.DetailsTab, "• Buy: Comprar pesos", Constants.Theme.TextDim)

-- ============================================
-- FINALIZAÇÕES
-- ============================================

Helpers:Log("Script carregado com sucesso!", "SUCCESS")
Helpers:Log("Interface criada em: " .. tick(), "DEBUG")

print("\n" .. string.rep("=", 50))
print("✅ " .. Constants.SCRIPT_NAME .. " v" .. Constants.SCRIPT_VERSION)
print("✅ Script iniciado com sucesso!")
print("✅ Abra a interface clicando no botão")
print(string.rep("=", 50) .. "\n")

-- Retornar objeto para possíveis referências externas
return {
	Constants = Constants,
	Services = Services,
	AutoKick = AutoKick,
	AutoTrain = AutoTrain,
	AutoCollect = AutoCollect,
	Movement = Movement,
	Speed = Speed,
	Network = Network
}
