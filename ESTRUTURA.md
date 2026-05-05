# 🏗️ ESTRUTURA DO PROJETO

Documentação completa da arquitetura e organização do script **KICK LUCKY BLOCK HOC NOC**.

---

## 📁 Hierarquia de Pastas

```
HOC_NOC_KICKLUCKY/
│
├── 📄 README.md                    # Visão geral principal
├── 📄 INSTALLATION.md              # Guia de instalação
├── 📄 FEATURES.md                  # Documentação das features
├── 📄 ESTRUTURA.md                 # Este arquivo
├── 🔧 Config.lua                   # Arquivo de configuração
├── ⚙️ Init.lua                     # Script de entrada
│
└── 📁 src/                         # Código principal
    │
    ├── 📁 Core/                    # Módulos essenciais
    │   ├── Constants.lua           # Constantes globais
    │   ├── Services.lua            # Gerenciador de serviços
    │   └── Network.lua             # Gerenciador de rede
    │
    ├── 📁 UI/                      # Sistema de interface
    │   ├── Main.lua                # Interface principal
    │   ├── Components.lua          # Componentes UI reutilizáveis
    │   └── Tabs.lua                # Sistema de abas
    │
    ├── 📁 Features/                # Funcionalidades principais
    │   ├── AutoKick.lua            # Sistema de auto kick
    │   ├── AutoTrain.lua           # Sistema de auto treino
    │   ├── AutoCollect.lua         # Sistema de coleta automática
    │   ├── Movement.lua            # Funções de movimento
    │   └── Speed.lua               # Sistema de velocidade
    │
    ├── 📁 Utils/                   # Utilitários
    │   ├── Helpers.lua             # Funções auxiliares
    │   └── Validation.lua          # Sistema de validação
    │
    └── Main.lua                    # Entry point principal
```

---

## 🔄 Fluxo de Execução

```
┌─────────────────────────────────────────┐
│ 1. Init.lua (ou usuário executa)       │
└───────────────┬─────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────┐
│ 2. src/Main.lua (carrega tudo)         │
└───────────────┬─────────────────────────┘
                │
         ┌──────┴──────────────────────────┐
         ▼                                 ▼
┌─────────────────────────┐  ┌──────────────────────┐
│ 3. Importa Módulos     │  │ 4. Cria Interface   │
│ - Services             │  │ - UIManager:Create  │
│ - Constants            │  │ - Define Tabs       │
│ - Features             │  │ - Setup Components │
│ - Utils                │  │                     │
└─────────────────────────┘  └──────────────────────┘
         │                            │
         └───────────┬────────────────┘
                     ▼
        ┌──────────────────────────┐
        │ 5. Configurar Features    │
        │ - Botões de toggle        │
        │ - Dropdowns seleção       │
        │ - Number pickers          │
        └──────────────┬───────────┘
                       ▼
        ┌──────────────────────────┐
        │ 6. Script Pronto!         │
        │ Aguardando interação      │
        │ do usuário                │
        └──────────────────────────┘
```

---

## 📦 Módulos e Responsabilidades

### Core/

#### **Constants.lua**
- **Foco:** Central de configurações
- **Exports:** Tabelas de constantes (temas, valores, timings)
- **Usado por:** Todos os outros módulos

```lua
Constants.Theme          -- Cores do tema
Constants.KickValues     -- Valores de kick (Perfect, Great, etc)
Constants.MutationList   -- Lista de mutações
Constants.Timing         -- Delays e timeouts
```

#### **Services.lua**
- **Foco:** Abstração de serviços Roblox
- **Exports:** Funções para acessar serviços com cache
- **Usado por:** UI, Features, Utils

```lua
Services:GetPlayers()
Services:GetHumanoidRootPart()
Services:GetNetwork()
```

#### **Network.lua**
- **Foco:** Encapsulamento de eventos de rede
- **Exports:** Funções para disparar eventos do servidor
- **Usado por:** Features (AutoKick, AutoTrain, etc)

```lua
Network:FireKickEvent(kickValue)
Network:FireCollect(slotNumber)
Network:FireUpgrade(upgradeNumber)
```

### UI/

#### **Main.lua**
- **Foco:** Criação da interface principal
- **Exports:** Retorna objeto com todas as abas criadas
- **Função:** Orquestra a criação da GUI

```lua
UIManager:CreateMainUI()  -- Retorna {ScreenGui, Tabs, Components, ...}
```

#### **Components.lua**
- **Foco:** Componentes UI reutilizáveis
- **Exports:** Funções para criar botões, toggles, dropdowns, etc
- **Função:** Simplificar criação de UI

```lua
Components:CreateButton(parent, text, callback)
Components:CreateToggle(parent, text, callback)
Components:CreateDropdown(parent, title, options, callback)
Components:CreateNumberPicker(parent, title, min, max, default, callback)
```

#### **Tabs.lua**
- **Foco:** Sistema de abas/tabs
- **Exports:** Funções para criar e gerenciar abas
- **Função:** Organizar conteúdo em abas

```lua
Tabs:SetupTabSystem(main)      -- Cria container
Tabs:AddTab(tabSystem, name)   -- Adiciona aba
Tabs:SelectTab(tabsData, index) -- Seleciona aba
```

### Features/

#### **AutoKick.lua**
- **Foco:** Lógica principal de Auto Kick
- **Exports:** Start(), Stop(), SetMode(), IsActive()
- **Função:** Automatizar todo ciclo de kick

```lua
AutoKick:Start(targetMutations)
AutoKick:Stop()
AutoKick:SetMode("Perfect")
AutoKick:IsActive()
```

#### **AutoTrain.lua**
- **Foco:** Automatização de treino
- **Exports:** Start(), Stop(), IsActive()
- **Função:** Treinar continuamente e clicar em bônus

```lua
AutoTrain:Start()
AutoTrain:Stop()
AutoTrain:IsActive()
```

#### **AutoCollect.lua**
- **Foco:** Coleta automática de dinheiro
- **Exports:** Start(), Stop(), UnlockPlot(), IsActive()
- **Função:** Coletar money da casa

```lua
AutoCollect:Start()
AutoCollect:Stop()
AutoCollect:UnlockPlot()  -- Muda de plot
AutoCollect:IsActive()
```

#### **Movement.lua**
- **Foco:** Movimentação e teletransportes
- **Exports:** ForcedTP(), SmoothFlyTo(), Get*Position()
- **Função:** Gerenciar posicionamento do jogador

```lua
Movement:ForcedTP(targetCFrame)
Movement:SmoothFlyTo(targetPos, speed, useCustom)
Movement:GetKickReadyPosition()
Movement:GetWavePosition()
```

#### **Speed.lua**
- **Foco:** Sistema de velocidade customizada
- **Exports:** Enable(), Disable(), SetSpeed(), GetSpeed(), IsEnabled()
- **Função:** Controlar velocidade do jogador

```lua
Speed:Enable(speedValue)
Speed:Disable()
Speed:SetSpeed(newSpeed)
Speed:GetSpeed()
Speed:IsEnabled()
```

### Utils/

#### **Helpers.lua**
- **Foco:** Funções auxiliares gerais
- **Exports:** CleanItemName(), IsValidItem(), Log(), etc
- **Função:** Utilidades comuns

```lua
Helpers:CleanItemName(name)
Helpers:CountSelected(table)
Helpers:Log(message, level)
```

#### **Validation.lua**
- **Foco:** Validações e verificações
- **Exports:** IsPlayerAlive(), IsPositionValid(), GetDistance()
- **Função:** Verificar estados do jogo

```lua
Validation:IsPlayerAlive()
Validation:IsPositionValid(position)
Validation:GetDistance(pos1, pos2)
```

---

## 🔗 Dependências Entre Módulos

```
Main.lua
│
├─ Services.lua
├─ Constants.lua
├─ Network.lua
├─ UIManager
│  ├─ Components.lua
│  ├─ Tabs.lua
│  └─ Constants.lua
│
├─ AutoKick.lua
│  ├─ Services.lua
│  ├─ Network.lua
│  ├─ Constants.lua
│  └─ Movement.lua
│
├─ AutoTrain.lua
│  ├─ Services.lua
│  ├─ Constants.lua
│  └─ Network.lua
│
├─ AutoCollect.lua
│  ├─ Services.lua
│  ├─ Network.lua
│  ├─ Constants.lua
│  └─ Movement.lua
│
├─ Movement.lua
│  ├─ Services.lua
│  └─ Constants.lua
│
├─ Speed.lua
│  └─ Services.lua
│
└─ Utils
   ├─ Helpers.lua
   └─ Validation.lua
```

---

## 💾 Persistência de Variáveis

### Variáveis Locais de Features

Cada feature mantém seu próprio estado:

```lua
-- AutoKick.lua
local autoKickActive = false
local kickTickID = 0

-- AutoTrain.lua
local trainEnabled = false
local trainTickID = 0

-- Speed.lua
local speedEnabled = false
local customSpeed = 50
```

### Cache de Serviços

Services usa cache para evitar re-buscar serviços:

```lua
-- Services.lua
local _cache = {}

function getService(serviceName)
    if not _cache[serviceName] then
        _cache[serviceName] = game:GetService(serviceName)
    end
    return _cache[serviceName]
end
```

---

## 🎨 Padrões de Design Utilizados

### 1. **Module Pattern**
Cada arquivo é um módulo isolado que retorna uma tabela de funções.

```lua
local AutoKick = {}
function AutoKick:Start(...) end
return AutoKick
```

### 2. **Service Locator**
Services fornece acesso centralizado a todos os serviços.

```lua
local hrp = Services:GetHumanoidRootPart()
```

### 3. **Factory Pattern**
Components cria elementos UI

```lua
Components:CreateButton(parent, text, callback)
```

### 4. **Observer Pattern**
UI triggers disparam callbacks para features.

```lua
button.MouseButton1Click:Connect(callback)
```

### 5. **Singleton-like**
Features mantêm estado único (uma instância).

```lua
local autoKickActive = false  -- Estado global do módulo
```

---

## 🔄 Ciclo de Vida

### 1. **Inicialização** (Startup)
```
Init.lua → Main.lua → importa módulos → cria UI
```

### 2. **Criação de Interface** (UI Setup)
```
UIManager:CreateMainUI() → Tabs:SetupSystem() → Components adicionados
```

### 3. **Usuário Interage** (User Interaction)
```
Click → Button callback → Feature:Start/Stop
```

### 4. **Feature Roda** (Feature Loop)
```
task.spawn(function() → while active → pcall(lógica) → task.wait() → end)
```

### 5. **Finalização** (Cleanup)
```
Desativa features → remove UI → script termina
```

---

## 🚀 Otimizações Implementadas

### 1. **Cache de Serviços**
- Evita re-buscar serviços repetidamente
- Melhora performance em loop tight

### 2. **Error Handling (pcall)**
- TODO código crítico em pcall
- Evita que erros travem o script inteiro

### 3. **Task Spawning**
- Features rodam em threads separadas
- Main thread não fica bloqueada

### 4. **Delay Apropriado (task.wait)**
- Evita CPU spinning
- Respeita game loop do Roblox

### 5. **Modularização**
- Código reutilizável
- Fácil manutenção e debugging

---

## 📊 Complexidade e Performance

| Módulo | Complexidade | Performance |
|--------|--------------|-------------|
| Constants.lua | O(1) - Muito baixa | Imediata |
| Services.lua | O(1) com cache | Imediata |
| Network.lua | O(1) | < 1ms |
| UIManager.lua | O(n) n=componentes | 1-100ms |
| AutoKick.lua | O(n) n=monstros | 50-500ms por ciclo |
| AutoTrain.lua | O(1) - Loop infinito | 100ms intervals |
| AutoCollect.lua | O(30) slots | 1.5s intervals |
| Movement.lua | O(1) | < 10ms |
| Speed.lua | O(1) | 100ms intervals |

---

## 🔐 Segurança e Validação

### Pontos de Validação

1. **Services** - Verifica se serviços/players existem
2. **Movement** - Valida posições antes de teleportar
3. **Network** - Encapsula eventos (difícil fazer chamadas inválidas)
4. **Features** - Sempre checam `while active`

### Protecção contra Erros

```lua
pcall(function()
    -- Código que pode falhar
end)

-- Evita que um erro derrube tudo
```

---

## 📈 Como Estender o Script

### Adicionar Nova Feature

1. Crie arquivo em `src/Features/MyFeature.lua`
2. Implemente funções: `Start()`, `Stop()`, `IsActive()`
3. Importe em `Main.lua`
4. Adicione UI no tab apropriado

### Adicionar Nova Aba

```lua
local MyTab = TabsSystem:AddTab(tabSystem, "MyTab")
-- Adicione components ali
```

### Adicionar Novo Componente UI

1. Crie função em `Components.lua`
2. Retorne o elemento criado
3. Use em `Main.lua`

---

## 🎯 Checklist de Qualidade

- ✅ Todos os módulos têm comentários
- ✅ Sem variáveis globais conflitantes
- ✅ Error handling com pcall
- ✅ Tabelas de cache para performance
- ✅ Documentação completa
- ✅ Código modular e reutilizável
- ✅ Sem memory leaks detectados
- ✅ UI responsiva e suave

---

## 📚 Referências

- [README.md](README.md) - Visão geral
- [FEATURES.md](FEATURES.md) - Documentação de features
- [INSTALLATION.md](INSTALLATION.md) - Guia de instalação
- [Constants.lua](src/Core/Constants.lua) - Configurações

---

**Versão:** 1.0.0 Beta  
**Data:** Maio 2026  
**Status:** ✅ Documentado e Testado
