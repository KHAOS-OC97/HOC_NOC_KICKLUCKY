# 📚 DOCUMENTAÇÃO DE FEATURES

Guia completo de todas as funcionalidades do KICK LUCKY BLOCK HOC NOC.

## 🎮 MAIN TAB

### 1. Auto Kick (Warp & Run Back) ✨

**O que faz:**
Automatiza completamente o sistema de chute com detecção inteligente de mutações.

**Como funciona:**
1. Se loca em uma mutação desejada e guarda
2. Teletransporta para KickReady
3. Aguarda o botão de kick aparecer
4. Envia o evento de kick
5. Aguarda monstro aparecer
6. Verifica se é a mutação desejada
   - ✅ Se sim: Volta para KickReady
   - ❌ Se não: Morre na onda (teletransporta para Waves)
7. Repete o processo

**Configuração:**
- Use "Mutation" dropdown para selecionar mutações desejadas
- Selecione múltiplas mutações clicando em cada uma
- "Normal" é sempre desejado mesmo que não marcado

**Performance:**
Se você tiver múltiplas mutações selecionadas, o script pode demorar um pouco mais para verificar cada uma.

---

### 2. Auto Train & x2 ||—||

**O que faz:**
Automatiza o treino cardio e clica em bonuses automaticamente.

**Como funciona:**
1. Verifica se está segurando um peso válido
2. Se não, pega o primeiro weight do inventário
3. Ativa o weight constantemente
4. Auto-clica em Bonus e PopBonus quando aparecem

**Pesos Suportados:**
- Wooden Stick
- Copper Plate
- Stone Block
- Bone Barbell
- Donut Barbell
- Ice Barbell
- Iron Plate
- Heaven Plate
- Gold Barbell
- Golden Barbell
- Giant Gold Star Barbell
- Neon Pulse
- Mega Gold Barbell
- Mega Golden Barbell

**Dica:** Deixe um peso no Slot1 do seu backpack para melhor performance.

---

### 3. Enable Custom Speed 🏃

**O que faz:**
Permite definir uma velocidade customizada (1-1000) para seu personagem.

**Como usar:**
1. Ative o toggle
2. Use "Set Speed" para definir a velocidade
3. Sua velocidade será mantida em tempo real

**Range:**
- Mínimo: 1 (muito lento)
- Máximo: 1000 (super rápido)
- Padrão: 50

**Aviso:** Velocidades muito altas podem causar lag ou kick do servidor!

---

### 4. Set Speed

**O que faz:**
Controla o valor de velocidade customizada.

**Como usar:**
- Clique em **-** para diminuir em 1
- Clique em **+** para aumentar em 1
- Ou digite um valor e pressione Enter

**Valores úteis:**
- 50: Padrão (caminhada normal)
- 100: 2x mais rápido
- 200: Muito rápido
- 500: Super rápido
- 1000: Limite máximo

---

### 5. TP KickReady ⚡

**O que faz:**
Teletransporta instantaneamente para a área de KickReady.

**Uso:**
Clique uma vez para teletransportar.

**Quando usar:**
- Quando quer voltar rápido para KickReady
- Se ficou preso em uma área
- Para iniciar novo ciclo manualmente

---

## 💰 COLLECT TAB

### 1. Auto Collect Money (home) 🤑

**O que faz:**
Coleta automaticamente todo o dinheiro deixado na sua casa/plot.

**Como funciona:**
1. Identifica o plot mais próximo
2. Bloqueia para sempre aquele plot
3. Teletransporta para cada slot de coleta
4. Coleta automaticamente

**Performance:**
- Coleta até 30 slots por ciclo
- Intervalo: 1.5 segundos por ciclo

**Para desbloquear outro plot:**
Desative e ative o feature novamente.

---

### 2. Instant Grab (No Delay) ⚡

**O que faz:**
Remove o delay de todas as ProximityPrompts (recompensas, bônus, etc).

**Resultado:**
Todas as interações são instantâneas em vez de exigir hold.

**Nota:** Desative se causar problemas de performance.

---

### 3. Buy Speed x1 👟

**O que faz:**
Compra um upgrade de velocidade x1.

**Custo:** Depende do jogo (normalmente 💵)

---

### 4. Rebirth ♻️

**O que faz:**
Executa um renascimento completo.

**Efeito:** Reset de stats, ganho de moeda rebirth, novo ciclo.

---

## ⚙️ UPG TAB

### 1. Select UpG

**O que faz:**
Dropdown para selecionar qual upgrade comprar automaticamente.

**Opções:** 1-30

**Como usar:**
1. Selecione o número do upgrade
2. Click "Auto Upgrade Selected"
3. Script irá comprar repetidamente

---

### 2. Auto Upgrade Selected ⚡

**O que faz:**
Compra automaticamente o upgrade selecionado.

**Intervalo:** 0.2 segundos

**Dica:** Use com cuidado, pode gastar muita moeda!

---

## 🛒 BUY TAB

### 1. Select Weight

**O que faz:**
Dropdown para escolher qual peso comprar.

**Pesos Disponíveis:**
- Wooden Stick
- Bone Barbell
- Stone Block
- Copper Plate
- Iron Plate
- Ice Barbell
- Donut Barbell
- Golden Barbell
- Heaven Plate
- Mega Golden Barbell
- Neon Pulse
- Giant Gold Star Barbell

---

### 2. Buy Weight 🛒

**O que faz:**
Compra uma unidade do peso selecionado.

**Uso:** Click uma vez para comprar.

---

### 3. Auto Buy Selected 🛒

**O que faz:**
Compra automaticamente o peso selecionado repetidamente.

**Intervalo:** 0.5 segundos

**⚠️ Aviso:** Pode gastar muita moeda! Use com cuidado.

---

### 4. Sell All 💲 (Danger!)

**O que faz:**
Vende TODOS os itens no seu inventário.

**⚠️ PERIGO MÁXIMO:**
- Vende tudo incluindo pesos raros
- NÃO há confirmação
- NÃO há volta atrás

**Quando usar:**
- Para limpar inventário rapidinho
- Quando tem absoluta certeza

---

## 📊 INFO TAB

Mostra informações gerais sobre o script:
- Nome do script
- Versão
- Status
- Guia de uso rápido

---

## 🔑 COMBINAÇÕES DE FEATURES

### Build: Farming Novato
```
✅ Auto Kick (Normal only)
✅ Auto Train
✅ Auto Collect Money
✅ Custom Speed (100)
```

### Build: Novato com Pesos
```
✅ Auto Kick (Normal + Golden)
✅ Auto Train
✅ Auto Buy Selected (Wooden Stick)
✅ Custom Speed (150)
```

### Build: Gamer Intermediário
```
✅ Auto Kick (Normal + 2-3 mutações)
✅ Auto Train
✅ Auto Collect Money
✅ Auto Upgrade (Upgrade 1)
✅ Custom Speed (200)
```

### Build: Speed Run
```
✅ Auto Kick (Tudo selecionado)
✅ Auto Train
✅ Instant Grab
✅ Custom Speed (500+)
```

---

## ⚡ DICAS PARA MELHOR PERFORMANCE

1. **Auto Kick:**
   - Selecione apenas mutações que quer
   - Menos seleções = mais rápido

2. **Auto Train:**
   - Coloque um peso no Slot1
   - Use pesos comuns para menos lag

3. **Auto Collect:**
   - Close o script de coleta após usar
   - Não ative junto com Auto Kick

4. **Velocidade:**
   - Comece com 100 e vá aumentando
   - Acima de 500 pode causar problemas

5. **Geral:**
   - Use toggle para ligar/desligar features
   - Economize CPU desativando o que não usan

---

## 🐛 PROBLEMAS COMUNS

| Problema | Solução |
|----------|---------|
| Auto Kick não funciona | Verifique se está em KickReady, se o botão aparece |
| Frame rate cai | Reduza velocidade, desative Instant Grab |
| Coleta não funciona | Ative Auto Collect sozinho, sem Auto Kick |
| Tags/Kicks | Seu executor pode não estar seguro, use com cuidado |
| UI não aparece | Tente desativar/ativar o toggle, reinicie script |

---

**Última Atualização:** Maio 2026  
**Versão:** 1.0.0 Beta  
**Status:** ✅ Completo
