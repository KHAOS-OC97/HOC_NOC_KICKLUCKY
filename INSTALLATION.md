# 🚀 GUIA DE INSTALAÇÃO

Passo a passo para instalar e usar o **KICK LUCKY BLOCK HOC NOC**.

## 📋 Pré-requisitos

✅ Executor Roblox que suporte:
- Scripts Lua
- Módulos (require/LoadString)
- Serviços e APIs do Roblox

**Executores Recomendados:**
- Synapse X
- Script-Ware
- Krnl
- Fluxus
- Comet

> ⚠️ Scripts antigos ou executores limitados podem não funcionan

---

## 📥 Instalação Passo a Passo

### Passo 1: Baixar os Arquivos

1. Copie TODOS os arquivos da pasta `src/`
2. Mantenha a **estrutura de pastas exatamente como está**
3. Não remova nenhuma pasta ou arquivo

Estrutura esperada:
```
src/
  ├── Core/
  ├── UI/
  ├── Features/
  ├── Utils/
  └── Main.lua
```

---

### Passo 2: Adaptar para seu Executor

Cada executor tem uma forma diferente de carregar módulos. Escolha uma das opções:

#### Opção A: Synapse X (Recomendado)

```lua
-- 1. Salve todos os arquivos manualmente
-- 2. Execute este script:

loadstring(game:HttpGetAsync('https://seu-link-para-Main.lua'))()
```

#### Opção B: Script-Ware com LoadString

```lua
-- Crie um arquivo local com os módulos
-- Use loadstring para cada módulo

local Core = loadstring(game:HttpGetAsync('url-para-Constants.lua'))()
local UI = loadstring(game:HttpGetAsync('url-para-Main.lua'))()
```

#### Opção C: Executor Local (Krnl/Fluxus)

```lua
-- Se usar pasta local, ajuste os paths:
local src = "[caminho-para-src]"

-- Execute Main.lua diretamente
dofile(src .. "/Main.lua")
```

#### Opção D: Roblox Studio (Testes)

```lua
-- 1. Crie objetos Folder com os scripts
-- 2. Use require() normalmente (mais fácil para testar)

local Main = require(script.Parent.src.Main)
```

---

### Passo 3: Executar o Script

1. **Entre no jogo** (Kick a Lucky Block)
2. **Abra o console** do seu executor
3. **Cole o script adaptado** (Passo 2)
4. **Pressione Enter/Execute**

Você deve ver na tela:
```
✅ KICK LUCKY BLOCK HOC NOC v1.0.0
✅ Script iniciado com sucesso!
✅ Abra a interface clicando no botão
```

---

### Passo 4: Usar a Interface

1. **Procure o botão verde** no canto superior esquerdo
2. **Clique nele** para abrir/fechar a interface
3. Navegue pelas **5 abas** (Main, Collect, UpG, Buy, Info)
4. **Ative os features** que quer usar

---

## ⚙️ Configurações Iniciais

### Config.lua (Opcional)

Se quer customizar comportamentos:

1. Abra [Config.lua](Config.lua)
2. Edite as variáveis que quer customizar
3. Salve
4. Reexecute o script

Opções disponíveis:
```lua
Config.DEBUG_MODE = false          -- Log detalhado
Config.DEFAULT_SPEED = 50          -- Velocidade padrão
Config.SHOW_NOTIFICATIONS = true   -- Mostra notificações
```

### Constants.lua (Avançado)

Para ajustes mais profundos:

1. Abra [src/Core/Constants.lua](src/Core/Constants.lua)
2. Modifique cores, valores, timeouts
3. Reexecute o script

---

## 🎮 Primeiros Passos

### 1️⃣ Teste o Auto Kick (Básico)

```
1. Vá para KickReady
2. Abra a interface
3. Selecione mutação "Normal" em "Mutation"
4. Ative "Auto Kick"
5. Observe o script fazer o primeiro kick sozinho
```

### 2️⃣ Ative o Auto Train

```
1. Tenha um weight no Slot1
2. Ative "Auto Train & x2"
3. O script vai treinar automaticamente
```

### 3️⃣ Teste o Auto Collect

```
1. Coloque dinheiro em sua casa
2. Ative "Auto Collect Money"
3. O script vai coletar tudo
```

### 4️⃣ Configure Velocidade

```
1. Ative "Enable Custom Speed"
2. Defina "Set Speed" para qualquer valor (50-500)
3. Veja seu personagem se mover na velocidade definida
```

---

## 📱 Exemplos de Uso Prático

### Exemplo 1: Levantar Farm Inicial

```
Objetivo: Conseguir dinheiro inicial rapidamente

Configuração:
✅ Main Tab:
  - Auto Kick (Normal only)
  - Custom Speed: 100

✅ Collect Tab:
  - Auto Collect Money
  - Instant Grab

Deixe rodando por 10-15 minutos
```

### Exemplo 2: Evolução Rápida

```
Objetivo: Crescer rápido com pesos bons

Configuração:
✅ Main Tab:
  - Auto Kick (Normal + Golden)
  - Custom Speed: 150

✅ Buy Tab:
  - Auto Buy Selected (Golden Barbell)

✅ Collect Tab:
  - Auto Train

Deixe rodando 30+ minutos
```

### Exemplo 3: Push Late Game

```
Objetivo: Checar upgrades rápido

Configuração:
✅ Main Tab:
  - Auto Kick (Tudo)
  - Custom Speed: 300

✅ UpG Tab:
  - Auto Upgrade Selected (seu upgrade favorito)

✅ Collect Tab:
  - Auto Train
  - Instant Grab

Deixe rodando conforme necessário
```

---

## ⚠️ AVISOS IMPORTANTES

### ⛔ Não Faça Isto

- ❌ Não use Sell All por acidente (vende TUDO!)
- ❌ Não deixe rodando sozinho por 24 horas (pode ser detectado)
- ❌ Não use velocidades acima de 800 (lag/problemas)
- ❌ Não ative todos os features ao mesmo tempo
- ❌ Não modifique network events sem saber o que faz

### ✅ Melhores Práticas

- ✅ Use features um de cada vez
- ✅ Monitore o script enquanto roda
- ✅ Desative features quando não usar
- ✅ Teste em sessões curtas primeiro
- ✅ Guarde seu jeu principal seguro

---

## 🐛 Troubleshooting

### Erro: "Módulo não encontrado"

**Solução:**
- Verifique se TODOS os arquivos estão copiados
- Verifique se a estrutura de pastas está correta
- Reinicie o script

### Erro: "Script timed out"

**Solução:**
- Seu executor pode estar lento
- Tente fechar outros programas
- Reinicie o Roblox

### Interface não aparece

**Solução:**
- Procure o botão VERDE no canto superior esquerdo
- Clique nele para ativar/desativar
- Tente desativar/ativar novamente

### Features não funcionam

**Solução:**
- Verifique se PlayerGui e Player existem
- Tente em uma área diferente do mapa
- Reinicie o script

### Muitos erros console

**Solução:**
- Ative Debug Mode em Config.lua
- Procure por pistas nos logs
- Verifique se está em um jogo compatible

---

## 🔒 Segurança

### Como tornar o script mais seguro?

1. **Use um executor confiável** (Synapse X, Script-Ware)
2. **Não compartilhe links** do script
3. **Não use accounts principais** (crie alt)
4. **Use VPN/Proxy** (opcional)
5. **Não deixe rodando 24/7** (pode sofrer ban)

### Está seguro usar?

⚠️ **Não há absoluta segurança ao usar exploits!**

Risco estimado:
- Baixo: Alguns recursos (coleta, treino)
- Médio: Auto Kick
- Alto: Modificação de eventos de rede

Use por sua conta e risco!

---

## 📞 SUPORTE

### Checklist Antes de Pedir Ajuda

- [ ] Todos os arquivos foram copiados?
- [ ] Estrutura de pastas está correta?
- [ ] Você reiniciou o script?
- [ ] Testou em uma área segura?
- [ ] Leu a documentação?
- [ ] O erro aparece no console?

### Onde Reportar Problemas

1. Verifique [FEATURES.md](FEATURES.md) para soluções
2. Procure no console por mensagens de erro
3. Teste com um código simples primeiro

---

## 📚 Recursos Adicionais

- [README.md](README.md) - Visão geral
- [FEATURES.md](FEATURES.md) - Documentação de features
- [src/Core/Constants.lua](src/Core/Constants.lua) - Constantes
- [Config.lua](Config.lua) - Configurações

---

## ✅ Checklist de Instalação

- [ ] Baixei todos os arquivos
- [ ] Mantive a estrutura de pastas
- [ ] Adaptei para meu executor
- [ ] Executei o script
- [ ] Vi o logo na tela
- [ ] Cliquei no botão verde
- [ ] Testei um feature simples
- [ ] Leiprocesso de documentos

🎉 **Pronto! Você está preparado para usar o script!**

---

**Versão:** 1.0.0 Beta  
**Data:** Maio 2026  
**Status:** ✅ Testado e Funcional
