# CLAUDE.md

RPG mobile 2D em Godot 4 (GDScript). O jogador controla um grupo de jogadores sentados à mesa com um mestre, que narra e controla os monstros. Alvo: Google Play. Conceito e escopo em `docs/GDD.md`.

## Versões fixadas

- Godot **4.7.2-stable** (renderer Mobile).
- GdUnit4 **6.2.3**, versionado em `addons/gdUnit4/`.
- Não atualize nenhuma das duas sem pedido explícito. Ao atualizar, confira a tabela de compatibilidade do GdUnit4 e atualize esta seção no mesmo commit.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `scenes/` | Cenas `.tscn`. |
| `scripts/core/` | Regras de jogo puras (combate, dados, progressão, loot). |
| `scripts/ui/` | Scripts presos a nodes e cenas. Só apresentam e repassam input para o core. |
| `data/` | Conteúdo como Resources `.tres`: `classes/`, `monsters/`, `items/`, `quests/`. |
| `tests/` | Suítes GdUnit4. Espelham a árvore de `scripts/` (ex.: `tests/core/dice_test.gd`). |
| `docs/` | GDD e decisões de design. |

## Regras

1. **Regras de jogo ficam em `scripts/core/`, sem dependência de nodes ou cenas.** Classes do core estendem `RefCounted` ou `Resource`, nunca `Node`. Nada de `get_node`, `$`, `get_tree()`, autoloads, sinais de UI ou `preload` de cenas. A UI chama o core; o core nunca chama a UI.
2. **Toda aleatoriedade usa um `RandomNumberGenerator` injetado.** Recebido pelo construtor ou por parâmetro. Proibido `randi()`, `randf()`, `randomize()`, `Array.shuffle()`, `Array.pick_random()` ou criar RNG dentro da regra. Nos testes, crie o RNG com `seed` fixa.
3. **Conteúdo fica em `/data` como Resources `.tres`, não hardcoded.** Classes, monstros, itens e quests são instâncias de scripts `Resource` (definidos em `scripts/core/`). Nenhum stat, nome ou texto de conteúdo literal em scripts.
4. **Toda regra nova vem com testes GdUnit4. Nenhuma tarefa está pronta com testes falhando.** Rode `./run_tests.sh` antes de declarar uma tarefa concluída e informe o resultado.
5. **Layout retrato, pensado para toque e telas de 6 polegadas.** Pixel art: viewport base 360x640, stretch `canvas_items` + `expand` com `scale_mode` inteiro, filtro de textura Nearest. Desenhe sprites e UI na resolução base, sem escalas fracionárias. Alvos de toque com no mínimo 48 px na base (≈ 48 dp ou mais num celular de 6"). Ações principais no terço inferior da tela. Respeitar safe area (notch e barra de gestos). Sem hover e sem atalhos de teclado como único caminho.

## Originalidade

Não use nomes, personagens, arte, textos ou mecânicas identificáveis de jogos existentes. Todo conteúdo é original. Humor leve.

## Testes

```bash
GODOT_BIN=/caminho/para/Godot_v4.7.2-stable_linux.x86_64 ./run_tests.sh
# só uma pasta:
GODOT_BIN=... ./run_tests.sh res://tests/core
```

- Nome do arquivo: `<nome>_test.gd`; métodos: `test_<comportamento>`.
- Saída `0` = tudo passou. Qualquer outro código = falha.
- Relatórios em `reports/` (ignorado pelo git).
