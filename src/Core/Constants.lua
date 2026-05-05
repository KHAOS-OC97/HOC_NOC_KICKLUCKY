-- =========================================
-- CONSTANTES DO SCRIPT
-- =========================================

local Constants = {}

-- ====== CONFIGURAÇÕES GERAIS ======
Constants.SCRIPT_NAME = "KICK LUCKY BLOCK HOC NOC"
Constants.SCRIPT_VERSION = "1.0.0"
Constants.UI_NAME = "KICK_LUCKY_BLOCK_GUI"

-- ====== TEMAS DE COR ======
Constants.Theme = {
	Background = Color3.fromRGB(5, 5, 8),
	Surface = Color3.fromRGB(15, 15, 20),
	SurfaceLight = Color3.fromRGB(25, 25, 35),
	Accent = Color3.fromRGB(4, 203, 41),
	Text = Color3.fromRGB(255, 255, 255),
	TextDim = Color3.fromRGB(150, 150, 150),
	Success = Color3.fromRGB(4, 203, 41)
}

-- ====== VALORES DE KICK ======
Constants.KickValues = {
	["Perfect"] = 1,
	["Excellent"] = 0.867,
	["Great"] = 0.635,
	["Mid"] = 0.264,
	["Bad"] = 0.067
}

-- ====== MUTAÇÕES DISPONÍVEIS ======
Constants.MutationList = {
	"Normal", "Golden", "Diamond", "Plasma", "Molten",
	"Radioactive", "Shadow", "Electrified", "Rainbow", "Virus"
}

-- ====== PESOS VÁLIDOS ======
Constants.ValidWeights = {
	["Wooden Stick"] = true,
	["Copper Plate"] = true,
	["Stone Block"] = true,
	["Bone Barbell"] = true,
	["Donut Barbell"] = true,
	["Ice Barbell"] = true,
	["Iron Plate"] = true,
	["Heaven Plate"] = true,
	["Gold Barbell"] = true,
	["Golden Barbell"] = true,
	["Giant Gold Star Barbell"] = true,
	["Neon Pulse"] = true,
	["Mega Gold Barbell"] = true,
	["Mega Golden Barbell"] = true
}

-- ====== LISTA DE PESOS PARA SHOP ======
Constants.WeightList = {
	"Wooden Stick", "Bone Barbell", "Stone Block", "Copper Plate",
	"Iron Plate", "Ice Barbell", "Donut Barbell", "Golden Barbell",
	"Heaven Plate", "Mega Golden Barbell", "Neon Pulse", "Giant Gold Star Barbell"
}

-- ====== CONFIGURAÇÕES DE MOVIMENTO ======
Constants.Movement = {
	FIXED_Y = 3,
	TELEPORT_DISTANCE = 5,
	WARP_DISTANCE = 40,
	MONSTER_SEARCH_RANGE = 60,
	KICK_READY_OFFSET = Vector3.new(0, 3, 0)
}

-- ====== TIMEOUTS E DELAYS ======
Constants.Timing = {
	KICK_BUTTON_WAIT = 0.1,
	KICK_CONFIRM_DELAY = 0.5,
	MONSTER_SPAWN_WAIT = 0.2,
	MONSTER_MAX_WAIT = 40,
	COLLECT_INTERVAL = 1.5,
	PROXIMITY_CHECK = 0.1,
	UPGRADE_INTERVAL = 0.2,
	WEIGHT_BUY_INTERVAL = 0.5
}

-- ====== TAMANHOS DE UI ======
Constants.UI = {
	MAIN_WINDOW = UDim2.new(0, 310, 0, 320),
	TOGGLE_BTN = UDim2.new(0, 50, 0, 50),
	REGULAR_BUTTON = UDim2.new(0, 260, 0, 32),
	CORNER_RADIUS = UDim.new(0, 12),
	SMALL_CORNER = UDim.new(0, 6),
	TINY_CORNER = UDim.new(0, 4)
}

return Constants
