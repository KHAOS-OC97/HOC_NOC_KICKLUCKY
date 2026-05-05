-- =========================================
-- SISTEMA DE MOVIMENTO
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local Movement = {}

-- ====== TELETRANSPORTE FORÇADO ======
function Movement:ForcedTP(targetCFrame)
	pcall(function()
		local hrp = Services:GetHumanoidRootPart()
		if hrp then
			hrp.Velocity = Vector3.new(0,0,0)
			hrp.CFrame = targetCFrame
		end
	end)
end

-- ====== VOO SUAVE ATÉ POSIÇÃO ======
function Movement:SmoothFlyTo(targetPos, customSpeed, enableCustom)
	task.spawn(function()
		pcall(function()
			local hrp = Services:GetHumanoidRootPart()
			local hum = Services:GetHumanoid()
			if not (hrp and hum and hum.Health > 0) then return end
			
			local target = Vector3.new(targetPos.X, Constants.Movement.FIXED_Y, targetPos.Z)
			
			if hrp then hrp.Anchored = true end
			
			while hrp and hum and hum.Health > 0 do
				local dt = task.wait()
				local pos = hrp.Position
				local dir = (target - pos)
				local dist = dir.Magnitude
				
				if dist < 2 then 
					hrp.CFrame = CFrame.new(target)
					break 
				end
				
				local flySpeed = enableCustom and customSpeed or math.max(hum.WalkSpeed, 50)
				local moveDist = flySpeed * dt
				if moveDist > dist then moveDist = dist end
				
				hrp.CFrame = CFrame.new(pos + dir.Unit * moveDist)
			end
			
			if hrp and hrp.Parent then 
				hrp.Anchored = false 
			end
		end)
	end)
end

-- ====== OBTER POSIÇÃO DO KICK READY ======
function Movement:GetKickReadyPosition()
	local kickPos = workspace:FindFirstChild("Areas") and workspace.Areas:FindFirstChild("KickReady")
	if kickPos then
		return kickPos:IsA("BasePart") and kickPos.CFrame or kickPos:GetPivot()
	end
	return nil
end

-- ====== OBTER POSIÇÃO DA ONDA (WAVES) ======
function Movement:GetWavePosition()
	local waves = workspace:FindFirstChild("Waves")
	if waves then
		if waves:IsA("BasePart") then 
			return waves.Position
		elseif waves:IsA("Model") then 
			return waves:GetPivot().Position
		else
			local part = waves:FindFirstChildWhichIsA("BasePart", true)
			if part then return part.Position end
		end
	end
	return nil
end

return Movement
