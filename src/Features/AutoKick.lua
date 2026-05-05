-- =========================================
-- SISTEMA DE AUTO KICK
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
local Network = require(ROOT:WaitForChild("Core"):WaitForChild("Network"))
local Constants = require(ROOT:WaitForChild("Core"):WaitForChild("Constants"))
local Movement = require(ROOT:WaitForChild("Features"):WaitForChild("Movement"))
local AutoKick = {}

local autoKickActive = false
local kickTickID = 0
local currentKickMode = "Perfect"

-- ====== INICIAR AUTO KICK ======
function AutoKick:Start(targetMutations)
	autoKickActive = true
	kickTickID = kickTickID + 1
	local id = kickTickID
	
	task.spawn(function()
		while autoKickActive and id == kickTickID and task.wait(Constants.Timing.UPGRADE_INTERVAL) do
			pcall(function()
				local player = Services:GetLocalPlayer()
				local char = player.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChild("Humanoid")
				
				if not (hrp and hum and hum.Health > 0) then return end
				
				-- 1. Preparar posição de kick
				local targetCF = Movement:GetKickReadyPosition()
				if not targetCF then return end
				
				if (hrp.Position - targetCF.Position).Magnitude > Constants.Movement.TELEPORT_DISTANCE then
					Movement:ForcedTP(targetCF + Constants.Movement.KICK_READY_OFFSET)
				end
				
				task.wait(Constants.Timing.KICK_CONFIRM_DELAY)
				local startPos = hrp.Position
				
				-- 2. Enviar comando de kick
				local wasTeleported = false
				local PlayerGui = Services:GetPlayerGui()
				local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
				
				for i = 1, 150 do
					task.wait(Constants.Timing.KICK_BUTTON_WAIT)
					if not char or not char.Parent or hum.Health <= 0 then return end
					
					if (hrp.Position - startPos).Magnitude > Constants.Movement.WARP_DISTANCE then 
						wasTeleported = true
						break 
					end
					
					local KickButton = HUD and HUD:FindFirstChild("KickButton")
					
					if KickButton and KickButton.Visible then
						Network:FireKickEvent(Constants.KickValues[currentKickMode] or 1)
						task.wait(Constants.Timing.KICK_CONFIRM_DELAY)
					end
				end
				
				if not wasTeleported then return end 
				
				task.wait(Constants.Timing.KICK_CONFIRM_DELAY)
				
				-- 3. Esperar monstro aparecer
				local hasMonster = false
				local spawnedMonster = nil
				for i = 1, Constants.Timing.MONSTER_MAX_WAIT do 
					task.wait(Constants.Timing.MONSTER_SPAWN_WAIT)
					
					local closestDist = Constants.Movement.MONSTER_SEARCH_RANGE
					
					for _, obj in pairs(workspace.Debris:GetChildren()) do
						if obj:IsA("Model") and obj.PrimaryPart then
							local dist = (obj.PrimaryPart.Position - hrp.Position).Magnitude
							if dist < closestDist then
								closestDist = dist
								hasMonster = true
								spawnedMonster = obj
							end
						end
					end
					if hasMonster then break end
				end
				
				-- 4. Verificar mutação e decidir ação
				if hasMonster and spawnedMonster then
					task.wait(Constants.Timing.KICK_CONFIRM_DELAY)
					
					local isDesired = false
					local hasSelection = false
					
					for mut, isActive in pairs(targetMutations) do
						if isActive then
							hasSelection = true
							
							if mut == "Normal" then
								isDesired = true
								break
							end
							
							for _, child in pairs(spawnedMonster:GetChildren()) do
								if string.find(string.lower(child.Name), string.lower(mut)) then
									isDesired = true
									break
								end
							end
							
							if isDesired then break end
						end
					end
					
					if hasSelection and not isDesired then
						-- Morrer na onda
						local wavePos = Movement:GetWavePosition()
						if wavePos then
							Movement:SmoothFlyTo(wavePos, 0, false)
						elseif targetCF then
							Movement:SmoothFlyTo(targetCF.Position, 0, false)
						end
					else
						-- Voltar para kick ready
						if targetCF then
							Movement:SmoothFlyTo(targetCF.Position, 0, false)
						end
					end
				end
			end)
		end
	end)
end

-- ====== PARAR AUTO KICK ======
function AutoKick:Stop()
	autoKickActive = false
end

-- ====== DEFINIR MODO DE KICK ======
function AutoKick:SetMode(mode)
	if Constants.KickValues[mode] then
		currentKickMode = mode
	end
end

-- ====== OBTER STATUS ======
function AutoKick:IsActive()
	return autoKickActive
end

return AutoKick
