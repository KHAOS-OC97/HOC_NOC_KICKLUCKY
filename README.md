# KICK LUCKY BLOCK HOC NOC 🍀

Script automatizado para Roblox - **Kick a Lucky Block** com interface gráfica moderna e modular.

## 📋 Informações

- **Versão:** 1.0.0 Beta
- **Desenvolvedor:** KHAOS HOC NOC
- **Status:** ✅ Funcional
- **Última Atualização:** Maio 2026

## 🎯 Funcionalidades

### Main Tab
- ✨ **Auto Kick** - Automatiza o sistema de chute com mutações customizáveis
- 🏃 **Custom Speed** - Define velocidade customizada (1-1000)
- ⚡ **TP KickReady** - Teletransporta para a área de chute

### Collect Tab
- 🤑 **Auto Collect Money** - Coleta automática do dinheiro da casa
- ⚡ **Instant Grab** - Remove delay de interação
- ♻️ **Rebirth** - Sistema de renascimento
- 👟 **Speed Upgrade** - Compra upgrade de velocidade

### UpG Tab
- ⚡ **Auto Upgrade** - Automatiza a compra de upgrades selecionados

### Buy Tab
- 🛒 **Weight Shop** - Sistema de compra automática de pesos
- 💲 **Sell All** - Vende todos os itens (use com cuidado!)

### Info Tab
- 📝 Informações sobre o script
- 🔧 Guia de uso

## 📁 Estrutura de Pastas

```
src/
├── Core/
│   ├── Constants.lua      # Constantes e configurações
│   ├── Services.lua       # Gerenciador de serviços
│   └── Network.lua        # Gerenciador de eventos de rede
├── UI/
│   ├── Main.lua          # Interface principal
│   ├── Components.lua     # Componentes de UI reutilizáveis
│   └── Tabs.lua          # Sistema de abas
├── Features/
│   ├── AutoKick.lua      # Sistema de auto kick
│   ├── AutoTrain.lua     # Sistema de auto treino
│   ├── AutoCollect.lua   # Sistema de coleta automática
│   ├── Movement.lua      # Sistema de movimento e teleporte
│   └── Speed.lua         # Sistema de velocidade
├── Utils/
│   ├── Helpers.lua       # Funções auxiliares
│   └── Validation.lua    # Sistema de validação
└── Main.lua              # Entry point principal
```

## 🚀 Como Usar

1. **Copie o script** para um local seguro
2. **Adapte para seu executor** (requer suporte a módulos)
3. **Execute o arquivo principal** (`src/Main.lua`)
4. **Use a interface** clicando no botão de toggle (canto superior esquerdo)

## ⚙️ Configurações

Abra `src/Core/Constants.lua` para customizar:
- Cores do tema
- Valores de kick
- Timeouts e delays
- Tamanhos de UI

## 🔧 Módulos Principais

### Services (`Core/Services.lua`)
Gerencia acesso aos serviços do Roblox com cache.

```lua
local Services = require(script.Parent.Services)
local player = Services:GetLocalPlayer()
local hum = Services:GetHumanoid()
```

### Network (`Core/Network.lua`)
Encapsula todos os eventos de rede do servidor.

```lua
Network:FireKickEvent(kickValue)
Network:FireCollect(slotNumber)
Network:FireUpgrade(upgradeNumber)
```

### AutoKick (`Features/AutoKick.lua`)
Sistema principal de auto kick com detecção de mutações.

```lua
AutoKick:Start(targetMutations)
AutoKick:Stop()
AutoKick:SetMode("Perfect")
```

### Movement (`Features/Movement.lua`)
Sistema de movimento, teleporte e voo suave.

```lua
Movement:ForcedTP(targetCFrame)
Movement:SmoothFlyTo(targetPos, speed, useCustom)
```

## 📊 Lógica do Auto Kick

1. **Preparação** - Teleporta para KickReady
2. **Envio do Kick** - Aguarda botão aparecer e envia
3. **Espera do Monstro** - Aguarda monstro aparecer
4. **Verificação de Mutação** - Verifica se é desejado
5. **Ação Final** - Volta ou morre (baseado na mutação)

## ⚠️ Avisos Importantes

- **Sell All** é perigoso - vende TODOS os itens!
- Use com cuidado em bosses
- Sempre teste em ambiente seguro primeiro
- Possíveis kicks/bans se detectado - USE COM RESPONSABILIDADE

## 🐛 Troubleshooting

**Auto Kick não funciona:**
- Verifique se está em KickReady
- Observe se o botão de kick aparece

**Spam de erros:**
- Verifique se todos os módulos estão carregados
- Teste em uma área segura

**UI não aparece:**
- Verifique se PlayerGui existe
- Tente ativar/desativar o toggle

## 📝 Notas de Desenvolvimento

- Código totalmente modularizado para fácil manutenção
- Sistema de cache para serviços
- Tratamento de erros com pcall
- Tween animations para UI suave

## 🎨 Tema (Cores)

```
Background:    #050508
Surface:       #0F0F14
SurfaceLight:  #191923
Accent:        #04CB29 (Verde)
Text:          #FFFFFF
TextDim:       #969696
```

## 📞 Suporte

Para problemas ou sugestões, verifique o código e tente debugar usando prints.

---

**Desenvolvido por:** KHAOS HOC NOC  
**Última Atualização:** Maio 2026  
**Status:** ✅ Funcional e Testado