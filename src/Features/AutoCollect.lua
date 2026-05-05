-- =========================================
-- SISTEMA DE AUTO COLETA
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
local Network = require(ROOT:WaitForChild("Core"):WaitForChild("Network"))
local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local Movement = require(ROOT:WaitForChild("Features"):WaitForChild("Movement"))
local AutoCollect = {}

local collectEnabled = false
local lockedPlot = nil

-- ====== INICIAR AUTO COLETA ======
function AutoCollect:Start()
	collectEnabled = true
	
	-- Bloquear plot
	if not lockedPlot then
		local hrp = Services:GetHumanoidRootPart()
		if hrp then
			local closestDist = math.huge
			for _, plot in pairs(workspace:WaitForChild("Plots"):GetChildren()) do
				if plot:IsA("Model") or plot:IsA("Folder") then
					local dist = (hrp.Position - plot:GetPivot().Position).Magnitude
					if dist < closestDist then
						closestDist = dist
						lockedPlot = plot
					end
				end
			end
		end
	end
	
	task.spawn(function()
		while collectEnabled and task.wait(Constants.Timing.COLLECT_INTERVAL) do
			if lockedPlot then
				local buttonsFolder = lockedPlot:FindFirstChild("Buttons")
				if buttonsFolder then
					for i = 1, 30 do
						if not collectEnabled then break end
						local slotPart = buttonsFolder:FindFirstChild("Slot" .. i)
						
						if slotPart then
							local targetCFrame
							if slotPart:IsA("BasePart") then
								targetCFrame = slotPart.CFrame
							elseif slotPart:IsA("Model") and slotPart.PrimaryPart then
								targetCFrame = slotPart.PrimaryPart.CFrame
							elseif slotPart:FindFirstChildWhichIsA("BasePart") then
								targetCFrame = slotPart:FindFirstChildWhichIsA("BasePart").CFrame
							end
							
							if targetCFrame then
								pcall(function()
									Movement:ForcedTP(targetCFrame + Vector3.new(0, 1.5, 0))
									task.wait(Constants.Timing.KICK_BUTTON_WAIT)
									Network:FireCollect(i)
								end)
							end
						end
					end
				end
			end
		end
	end)
end

-- ====== PARAR AUTO COLETA ======
function AutoCollect:Stop()
	collectEnabled = false
end

-- ====== DESBLOQUEAR PLOT ======
function AutoCollect:UnlockPlot()
	lockedPlot = nil
end

-- ====== OBTER STATUS ======
function AutoCollect:IsActive()
	return collectEnabled
end

return AutoCollect
