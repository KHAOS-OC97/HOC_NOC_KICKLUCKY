-- =========================================
-- SISTEMA DE AUTO TREINO
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local AutoTrain = {}

local trainEnabled = false
local trainTickID = 0

-- ====== INICIAR AUTO TREINO ======
function AutoTrain:Start()
	trainEnabled = true
	trainTickID = trainTickID + 1
	local currentTick = trainTickID
	
	task.spawn(function()
		while trainEnabled and currentTick == trainTickID and task.wait(Constants.Timing.PROXIMITY_CHECK) do
			pcall(function()
				local player = Services:GetLocalPlayer()
				local char = player and player.Character
				local hum = char and char:FindFirstChild("Humanoid")
				local backpack = Services:GetPlayerBackpack()
				local currentTool = char and char:FindFirstChildOfClass("Tool")
				local PlayerGui = Services:GetPlayerGui()
				
				local isHoldingValidWeight = currentTool and Constants.ValidWeights[currentTool.Name]
				
				-- Se não tem um peso válido, pegar do inventário
				if not isHoldingValidWeight then
					if currentTool and hum then hum:UnequipTools() end
					
					local slot1 = PlayerGui and PlayerGui:FindFirstChild("Backpack") 
						and PlayerGui.Backpack:FindFirstChild("Bar") 
						and PlayerGui.Backpack.Bar:FindFirstChild("Slot1")
					
					if slot1 and getconnections then
						local targets = {slot1, slot1:FindFirstChild("ToolImage")}
						for _, t in pairs(targets) do
							if t then
								pcall(function() for _, c in pairs(getconnections(t.MouseButton1Down)) do c:Fire() end end)
								pcall(function() for _, c in pairs(getconnections(t.MouseButton1Click)) do c:Fire() end end)
								pcall(function() for _, c in pairs(getconnections(t.Activated)) do c:Fire() end end)
								pcall(function() for _, c in pairs(getconnections(t.InputBegan)) do c:Fire({UserInputType = Enum.UserInputType.MouseButton1, UserInputState = Enum.UserInputState.Begin}) end end)
							end
						end
					end
					
					task.wait(Constants.Timing.KICK_BUTTON_WAIT)
					
					if char and not char:FindFirstChildOfClass("Tool") and backpack and hum then
						for _, tool in pairs(backpack:GetChildren()) do
							if tool:IsA("Tool") and Constants.ValidWeights[tool.Name] then
								hum:EquipTool(tool)
								break
							end
						end
					end
				else
					-- Ativar peso
					currentTool:Activate()
					if getconnections then
						for _, c in pairs(getconnections(currentTool.Activated)) do c:Fire() end
					end
				end
			end)
			
			-- Clicar em bonus
			pcall(function()
				local PlayerGui = Services:GetPlayerGui()
				local kickUpgrades = PlayerGui and PlayerGui:FindFirstChild("KickUpgrades")
				if kickUpgrades then
					for _, bonus in pairs(kickUpgrades:GetChildren()) do
						if bonus.Name == "Bonus" or bonus.Name == "PopBonus" then
							if bonus.Visible then
								if not bonus:GetAttribute("AutoClicked") then
									bonus:SetAttribute("AutoClicked", true) 
									task.spawn(function()
										task.wait(Constants.Timing.MONSTER_SPAWN_WAIT)
										local imgLabel = bonus:FindFirstChild("ImageLabel")
										local targets = {bonus}
										if imgLabel then table.insert(targets, imgLabel) end
										
										if getconnections then
											for _, target in pairs(targets) do
												pcall(function()
													for _, conn in pairs(getconnections(target.InputBegan)) do 
														conn:Fire({UserInputType = Enum.UserInputType.MouseButton1, UserInputState = Enum.UserInputState.Begin})
													end
												end)
												pcall(function() for _, conn in pairs(getconnections(target.MouseButton1Click)) do conn:Fire() end end)
											end
										end
									end)
								end
							else
								bonus:SetAttribute("AutoClicked", nil)
							end
						end
					end
				end
			end)
		end
	end)
end

-- ====== PARAR AUTO TREINO ======
function AutoTrain:Stop()
	trainEnabled = false
end

-- ====== OBTER STATUS ======
function AutoTrain:IsActive()
	return trainEnabled
end

return AutoTrain
