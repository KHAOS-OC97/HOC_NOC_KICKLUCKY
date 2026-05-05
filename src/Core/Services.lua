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
	return players.LocalPlayer or players.PlayerAdded:Wait()
end

function Services:GetPlayerGui()
	local player = self:GetLocalPlayer()
	if not player then
		return nil
	end
	return player:WaitForChild("PlayerGui")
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
	return ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Packages"):WaitForChild("Network")
end

return Services
