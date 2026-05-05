-- =========================================
-- SISTEMA DE VALIDAÇÃO
-- =========================================

local ROOT = (script and script:FindFirstAncestor("src")) or _G.__HOC_NOC_KICKLUCKY_SRC_ROOT
if not ROOT then
	error("Diretório 'src' não encontrado. O script deve estar dentro da pasta src.")
end

local Validation = {}

-- ====== VALIDAR PLAYER ======
function Validation:IsPlayerAlive()
	local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
	local hrp = Services:GetHumanoidRootPart()
	local hum = Services:GetHumanoid()
	
	return hrp and hum and hum.Health > 0 or false
end

-- ====== VALIDAR SE PLAYER EXISTE ======
function Validation:IsPlayerValid()
	local Services = require(ROOT:WaitForChild("Core"):WaitForChild("Services"))
	local player = Services:GetLocalPlayer()
	return player and player.Parent or false
end

-- ====== VALIDAR POSIÇÃO ======
function Validation:IsPositionValid(position)
	if not position or not position.X then return false end
	return true
end

-- ====== VALIDAR DISTÂNCIA ======
function Validation:GetDistance(pos1, pos2)
	if not Validation:IsPositionValid(pos1) or not Validation:IsPositionValid(pos2) then
		return math.huge
	end
	return (pos1 - pos2).Magnitude
end

return Validation
