-- =========================================
-- ARQUIVO DE CONFIGURAÇÃO
-- =========================================
-- Edite este arquivo para customizar o comportamento do script

local Config = {}

-- ====== CONFIGURAÇÕES GERAIS ======
Config.DEBUG_MODE = false -- Ativa logs detalhados
Config.AUTO_START = false -- Inicia features automaticamente

-- ====== TEMAS CUSTOMIZADOS ======
Config.CUSTOM_THEME = {
	-- Deixe como nil para usar o tema padrão
	-- Exemplo de tema customizado:
	-- Background = Color3.fromRGB(0, 0, 0),
	-- Accent = Color3.fromRGB(255, 0, 0),
}

-- ====== CUSTOM KICK MODES ======
Config.KICK_MODES = {
	["Perfect"] = true,      -- Ativado por padrão
	["Excellent"] = true,
	["Great"] = true,
	["Mid"] = false,
	["Bad"] = false
}

-- ====== AUTO FEATURES ======
Config.AUTO_FEATURES = {
	AutoKick = false,
	AutoTrain = false,
	AutoCollect = false,
	CustomSpeed = false
}

-- ====== VELOCIDADE DEFAULT ======
Config.DEFAULT_SPEED = 50
Config.MAX_SPEED = 1000
Config.MIN_SPEED = 1

-- ====== TIMEOUTS (em segundos) ======
Config.TIMEOUTS = {
	KICK_TIMEOUT = 15,
	MONSTER_SPAWN = 40,
	COLLECT_INTERVAL = 1.5,
	UPGRADE_INTERVAL = 0.2
}

-- ====== MUTAÇÕES ATIVAS POR DEFAULT ======
Config.DEFAULT_MUTATIONS = {
	["Normal"] = true,
	["Golden"] = false,
	["Diamond"] = false,
	["Plasma"] = false,
	["Molten"] = false,
	["Radioactive"] = false,
	["Shadow"] = false,
	["Electrified"] = false,
	["Rainbow"] = false,
	["Virus"] = false
}

-- ====== NOTIFICAÇÕES ======
Config.SHOW_NOTIFICATIONS = true
Config.NOTIFICATION_DURATION = 3

return Config
