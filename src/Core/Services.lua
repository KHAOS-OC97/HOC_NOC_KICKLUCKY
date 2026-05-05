-- =========================================
-- GERENCIADOR DE SERVIÇOS
-- =========================================

local Services = {}

-- ====== CACHE DE SERVIÇOS ======
local _cache = {}

-- Função para obter serviço com cache
local function getService(serviceName)
	if not _cache[serviceName] then
		_cache[serviceName] = game:GetService(serviceName)
	end
	return _cache[serviceName]
end

-- ====== FUNÇÕES DE ACESSO AOS SERVIÇOS ======
function Services:GetPlayers()
	return getService("Players")
end

function Services:GetTweenService()
	return getService("TweenService")
end

function Services:GetRunService()
	return getService("RunService")
end

function Services:GetReplicatedStorage()
	return getService("ReplicatedStorage")
end

function Services:GetLocalPlayer()
	return self:GetPlayers().LocalPlayer
end

function Services:GetPlayerGui()
	return self:GetLocalPlayer():WaitForChild("PlayerGui")
end

function Services:GetPlayerBackpack()
	return self:GetLocalPlayer():FindFirstChild("Backpack")
end

function Services:GetPlayerCharacter()
	return self:GetLocalPlayer().Character
end

function Services:GetHumanoidRootPart()
	local char = self:GetPlayerCharacter()
	return char and char:FindFirstChild("HumanoidRootPart") or nil
end

function Services:GetHumanoid()
	local char = self:GetPlayerCharacter()
	return char and char:FindFirstChild("Humanoid") or nil
end

function Services:GetNetwork()
	local ReplicatedStorage = self:GetReplicatedStorage()
	return ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Packages"):WaitForChild("Network")
end

return Services
