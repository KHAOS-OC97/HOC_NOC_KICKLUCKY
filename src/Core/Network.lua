-- =========================================
-- GERENCIADOR DE REDE
-- =========================================

local Services = require(script.Parent:WaitForChild("Services"))
local Network = {}

local _network = nil

-- Função para obter a instância de rede
local function getNetworkInstance()
	if not _network then
		_network = Services:GetNetwork()
	end
	return _network
end

-- ====== FUNÇÕES DE REDE ======

function Network:FireKickEvent(kickValue)
	pcall(function()
		local net = getNetworkInstance()
		net.rev_KickEvent:FireServer(kickValue or 1)
	end)
end

function Network:FireCollect(slotNumber)
	pcall(function()
		local net = getNetworkInstance()
		net.rev_B_Collect:FireServer(slotNumber)
	end)
end

function Network:FireSpeedUpgrade(level)
	pcall(function()
		local net = getNetworkInstance()
		net.rev_SPEED_UPGRADE:FireServer(level or 1)
	end)
end

function Network:FireRebirth()
	pcall(function()
		local net = getNetworkInstance()
		net.rev_RebirthRequest:FireServer()
	end)
end

function Network:FireUpgrade(upgradeNumber)
	pcall(function()
		local net = getNetworkInstance()
		net.rev_B_Upgrade:FireServer(upgradeNumber)
	end)
end

function Network:FireShopBuy(shop, itemName)
	pcall(function()
		local net = getNetworkInstance()
		net.rev_Shop_Buy:FireServer(shop, itemName)
	end)
end

function Network:InvokeSellAll()
	pcall(function()
		local net = getNetworkInstance()
		return net.ref_B_SellAll:InvokeServer()
	end)
end

return Network
