# Game Design Document (rascunho v0.1)

> Documento vivo. Nomes de região, classes e chefe são provisórios e podem mudar.

## 1. Conceito

RPG 2D por turnos para celular, em layout retrato. O jogador não controla heróis: controla **um grupo de amigos sentados à mesa** jogando uma campanha. Um **mestre** narra a aventura e controla os monstros. A graça está nas duas camadas: a aventura dentro do jogo e a mesa fora dele (lanches, dados rolando, piadas internas, o mestre improvisando quando o grupo sai do roteiro).

- **Gênero:** RPG por turnos com elementos de gerenciamento leve.
- **Plataforma:** Android (Google Play). Sessões curtas, jogável com uma mão.
- **Tom:** humor leve, autoconsciente, sem depender de referências a outros jogos.
- **Público:** quem gosta de RPG casual e de jogos de mesa; partidas de 5 a 15 minutos.

## 2. Loop principal

```
Mesa ──► Escolher quest ──► Viajar ──► Combate ──► Recompensa ──► Evoluir ──► Mesa
```

| Etapa | O que o jogador faz | O que o sistema resolve (scripts/core) |
|---|---|---|
| **Mesa** | Vê o grupo, o mestre e o mapa da região. Troca equipamento. | Estado do grupo, inventário. |
| **Escolher quest** | Escolhe entre as quests disponíveis, vendo recompensa e dificuldade. | Pré-requisitos e desbloqueio de quests. |
| **Viajar** | Avança pelo mapa da região; o mestre narra eventos curtos (escolha de 2 opções). | Eventos de viagem com RNG injetado. |
| **Combate** | Turnos: cada personagem escolhe ação (atacar, habilidade, item, defender). O mestre age pelos monstros. | Iniciativa, dano, acerto, status, IA simples dos monstros. |
| **Recompensa** | Recebe XP, ouro e itens. | Tabelas de loot, distribuição de XP. |
| **Evoluir** | Sobe de nível, escolhe 1 melhoria entre opções. | Curva de XP, ganho de atributos, desbloqueio de habilidades. |

## 3. Sistemas do MVP (recorte vertical)

### 3.1 Conteúdo

- **1 região:** *Vale do Queijo Mofado*, um vale rural onde algo estranho acontece com a produção local.
- **3 classes**, sempre as três no grupo (cada jogador à mesa joga uma):
  - **Escudeiro de Aluguel:** tanque; protege aliados, provoca inimigos.
  - **Aprendiz de Feitiçaria:** dano em área, frágil; algumas magias têm efeito colateral cômico.
  - **Ladra de Bolso Fundo:** dano em alvo único, crítico alto, chance de roubar itens.
- **5 a 8 quests**, incluindo 1 introdutória (tutorial disfarçado) e 1 final.
- **1 chefe final** com pelo menos 2 fases e mecânica própria.
- **Monstros:** 6 a 10 tipos comuns na região.
- **Itens:** consumíveis (cura, buff) e equipamentos (1 slot de arma e 1 de armadura por personagem).

### 3.2 Regras (scripts/core, com testes)

- Dados (`Dice`) com RNG injetado. **Implementado.**
- Atributos e cálculo de dano.
- Iniciativa e ordem de turnos.
- Habilidades com custo e cooldown.
- Efeitos de status (ex.: veneno, atordoado, provocado).
- IA de monstros por regras simples (prioridade de alvo).
- XP, nível e escolha de melhoria.
- Inventário e loot.
- Estado das quests (bloqueada, disponível, concluída).
- Save/load local do progresso.

### 3.3 Interface

- Telas: Mesa (hub), Lista de quests, Mapa da região, Combate, Recompensa, Evolução.
- Retrato, toque, botões grandes no terço inferior.
- Falas do mestre e dos jogadores em balões curtos, com opção de acelerar texto.

### 3.4 Produção para Google Play

- Export Android (AAB), assinatura, ícone, splash.
- Ficha da loja, política de privacidade, classificação indicativa.
- Teste interno na Play Console antes de qualquer lançamento.

## 4. Fora do MVP

- Mais regiões, classes e chefes.
- Personalização visual dos jogadores e da mesa.
- Eventos da mesa com impacto mecânico (ex.: jogador atrasado, pizza chegando).
- Multiplayer, ranking ou qualquer recurso online.
- Monetização (anúncios, compras no app). Modelo ainda não decidido.
- Localização além de português (inglês fica como próximo passo provável).
- Dublagem e trilha extensa.
- Versão iOS.
- Gerador procedural de quests.

## 5. Decisões tomadas

| Tema | Decisão | Impacto |
|---|---|---|
| Grupo | Sempre os 3 personagens, um de cada classe. | Combate balanceado para uma composição fixa. |
| Derrota | O grupo volta à mesa sem perdas; o mestre "reconta" a cena e a quest pode ser repetida. | Sem penalidade de ouro ou XP; regra de derrota simples de testar. |
| Arte | Pixel art, resolução base 360x640 com escala inteira. | Sprites e UI desenhados na base; em celulares de 1080 px de largura, cada pixel vira um bloco de 3x3. |

## 6. Perguntas em aberto

- Monetização futura: premium, gratuito com anúncios ou sem monetização? Até decidir, a progressão fica neutra (sem moeda premium, sem pontos de anúncio).
