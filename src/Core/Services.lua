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
	local players = self:GetPlayers()
	local player = players.LocalPlayer
	while not player do
		player = players.LocalPlayer
		task.wait(0.1)
	end
	return player
end

function Services:GetPlayerGui()
	local player = self:GetLocalPlayer()
	if not player then
		return nil
	end

	local PlayerGui = player:FindFirstChild("PlayerGui")
	while not PlayerGui do
		PlayerGui = player:FindFirstChild("PlayerGui")
		task.wait(0.1)
	end

	return PlayerGui
end

function Services:GetPlayerBackpack()
	local player = self:GetLocalPlayer()
	return player and player:FindFirstChild("Backpack")
end

function Services:GetPlayerCharacter()
	local player = self:GetLocalPlayer()
	return player and player.Character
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
	local shared = ReplicatedStorage:FindFirstChild("Shared") or ReplicatedStorage:WaitForChild("Shared")
	local packages = shared and (shared:FindFirstChild("Packages") or shared:WaitForChild("Packages"))
	local network = packages and (packages:FindFirstChild("Network") or packages:WaitForChild("Network"))
	return network
end

return Services
