-- =========================================
-- KICK LUCKY BLOCK HOC NOC
-- SCRIPT DE EXECUÇÃO
-- =========================================
-- Este arquivo executa o script principal
-- Local: Copie para seu executor e execute

local function findSrcFolder(root)
	local function findDescendant(folder)
		local queue = {folder}
		local index = 1
		while queue[index] do
			local node = queue[index]
			if node.Name == "src" and node:FindFirstChild("Main") then
				return node
			end
			for _, child in ipairs(node:GetChildren()) do
				queue[#queue + 1] = child
			end
			index = index + 1
		end
		return nil
	end

	if root.Name == "src" and root:FindFirstChild("Main") then
		return root
	end

	local current = root
	while current do
		local child = current:FindFirstChild("src")
		if child and child:FindFirstChild("Main") then
			return child
		end
		current = current.Parent
	end

	local rootAncestor = root
	while rootAncestor.Parent do
		rootAncestor = rootAncestor.Parent
	end

	return findDescendant(rootAncestor)
end

-- Detectar se está sendo executado corretamente
local success, result = pcall(function()
	-- Executa o módulo principal
	local srcFolder = findSrcFolder(script)
	if not srcFolder then
		error("Diretório 'src' não encontrado. Coloque o script e a pasta 'src' juntos.")
	end
	_G.__HOC_NOC_KICKLUCKY_SRC_ROOT = srcFolder
	return require(srcFolder:WaitForChild("Main"))
end)

if not success then
	warn("❌ ERRO ao inicializar:")
	warn(tostring(result))
	return
end

print("✅ Script carregado com sucesso!")
return result
