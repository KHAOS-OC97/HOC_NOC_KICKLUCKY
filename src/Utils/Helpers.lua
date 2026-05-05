-- =========================================
-- FUNÇÕES AUXILIARES GERAIS
-- =========================================

local Helpers = {}

-- ====== FORMATAR NOME DE ITEM ======
function Helpers:CleanItemName(name)
	-- Remove sufixos como "x1", "x2" do nome
	return string.match(name, "^(.-)%s+%S+$") or name
end

-- ====== VERIFICAR SE ITEM É VÁLIDO ======
function Helpers:IsValidItem(itemName, validList)
	return validList and validList[itemName] or false
end

-- ====== CONTAR ITENS SELECIONADOS ======
function Helpers:CountSelected(selectionTable)
	local count = 0
	for k, v in pairs(selectionTable) do 
		if v then count = count + 1 end 
	end
	return count
end

-- ====== OBTER ITENS SELECIONADOS ======
function Helpers:GetSelectedItems(selectionTable)
	local selected = {}
	for k, v in pairs(selectionTable) do 
		if v then table.insert(selected, k) end 
	end
	return selected
end

-- ====== ESPERAR POR CONDIÇÃO ======
function Helpers:WaitForCondition(conditionFunc, timeout)
	timeout = timeout or 10
	local startTime = tick()
	
	while tick() - startTime < timeout do
		if conditionFunc() then return true end
		task.wait(0.1)
	end
	
	return false
end

-- ====== GERAR LOG ======
function Helpers:Log(message, level)
	level = level or "INFO"
	local timestamp = os.date("%H:%M:%S")
	print("[" .. timestamp .. "] [" .. level .. "] " .. message)
end

return Helpers
