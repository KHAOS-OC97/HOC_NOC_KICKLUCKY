-- =========================================
-- SISTEMA DE VELOCIDADE CUSTOMIZADA
-- =========================================

local Services = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Services"))
local Speed = {}

local speedEnabled = false
local customSpeed = 50

-- ====== ATIVAR VELOCIDADE CUSTOMIZADA ======
function Speed:Enable(speedValue)
	speedEnabled = true
	customSpeed = speedValue or 50
	
	task.spawn(function()
		while speedEnabled do
			pcall(function()
				local hum = Services:GetHumanoid()
				if hum then
					hum.WalkSpeed = customSpeed
				end
			end)
			task.wait(0.1)
		end
	end)
end

-- ====== DESATIVAR VELOCIDADE CUSTOMIZADA ======
function Speed:Disable()
	speedEnabled = false
end

-- ====== MUDAR VELOCIDADE ======
function Speed:SetSpeed(newSpeed)
	customSpeed = newSpeed
end

-- ====== OBTER VELOCIDADE ATUAL ======
function Speed:GetSpeed()
	return customSpeed
end

-- ====== OBTER STATUS ======
function Speed:IsEnabled()
	return speedEnabled
end

return Speed
