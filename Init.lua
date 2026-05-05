-- =========================================
-- KICK LUCKY BLOCK HOC NOC
-- SCRIPT DE EXECUÇÃO
-- =========================================
-- Este arquivo executa o script principal
-- Local: Copie para seu executor e execute

-- Detectar se está sendo executado corretamente
local success, result = pcall(function()
	-- Executa o módulo principal
	local srcFolder = script:FindFirstChild("src") or (script.Parent and script.Parent:FindFirstChild("src"))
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
