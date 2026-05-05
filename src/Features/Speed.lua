-- =========================================
-- SISTEMA DE VELOCIDADE CUSTOMIZADA
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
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
