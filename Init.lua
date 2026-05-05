-- =========================================
-- KICK LUCKY BLOCK HOC NOC
-- SCRIPT DE EXECUÇÃO
-- =========================================
-- Este arquivo executa o script principal
-- Local: Copie para seu executor e execute

-- Detectar se está sendo executado corretamente
local success, result = pcall(function()
	-- Executa o módulo principal
	return require(script:WaitForChild("src"):WaitForChild("Main"))
end)

if not success then
	warn("❌ ERRO ao inicializar:")
	warn(tostring(result))
	return
end

print("✅ Script carregado com sucesso!")
return result
