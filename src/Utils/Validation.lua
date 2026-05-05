-- =========================================
-- SISTEMA DE VALIDAÇÃO
-- =========================================

local Validation = {}

-- ====== VALIDAR PLAYER ======
function Validation:IsPlayerAlive()
	local Services = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Services"))
	local hrp = Services:GetHumanoidRootPart()
	local hum = Services:GetHumanoid()
	
	return hrp and hum and hum.Health > 0 or false
end

-- ====== VALIDAR SE PLAYER EXISTE ======
function Validation:IsPlayerValid()
	local Services = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Services"))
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
