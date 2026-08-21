# O Mapa da IA — instruções do projeto

Este repositório é um **infoproduto**: uma coleção curada de skills e sub-agents para Claude Code, Claude Cowork, Codex e plataformas similares. O comprador clona o repo e instala com `scripts/install.sh`. Toda a comunicação (docs, READMEs, mensagens) é em **português do Brasil**.

## Estrutura

- `skills/<nome>/` — uma skill por pasta, sempre com `SKILL.md` (formato Claude Code). Uma linha correspondente no `CATALOGO.md`.
- `agents/<nome>.md` — um sub-agent por arquivo (markdown com frontmatter do Claude Code).
- `docs/instalacao/` — um guia por plataforma.
- `scripts/install.sh` — instalador para o comprador. Manter simples, sem dependências além de bash.
- `_clones/` — **staging, fora do git.** Repositórios de terceiros são clonados aqui para análise antes da curadoria.

## Fluxo para incorporar um repositório de terceiros

1. Clonar em `_clones/<nome-do-repo>` (nunca na raiz — evita git aninhado).
2. Verificar a licença. MIT/Apache-2.0/BSD: pode incluir mantendo o arquivo `LICENSE` e a atribuição. GPL, "no license" ou cláusulas não-comerciais: **não incluir** sem decisão explícita do Augustus.
3. Copiar só o que interessa para `skills/` ou `agents/` (sem `.git`, sem CI, sem arquivos do projeto original que não servem ao comprador).
4. Traduzir/adaptar a documentação voltada ao usuário para pt-BR quando fizer sentido; o conteúdo técnico da skill pode ficar no idioma original.
5. Registrar em `scripts/manifest.tsv` (formato `categoria<TAB>skill|agent<TAB>nome`) e rodar `python3 scripts/gerar-catalogo.py` — o `CATALOGO.md` é gerado, nunca editado à mão. O manifest é a fonte única de verdade: alimenta o catálogo **e** os packs do `install.sh` (categoria → pack via `slug_da_categoria`). Categoria nova exige atualizar `FONTES`/`ORDEM` no gerador e o `case` de slugs no instalador.
6. Registrar a fonte no `TERCEIROS.md` se for um repositório novo.

## Pendências

O backlog do produto vive em `TODO.md` — arquivo **local, fora do git** (ignorado no `.gitignore`; existe só na máquina do Augustus). Consulte antes de sugerir trabalho novo e atualize ao concluir itens; se não existir nesta máquina, ignore esta seção.

## Regras

- Nunca commitar `_clones/`, credenciais ou `settings.local.json`.
- Antes de dar o produto como pronto, todo item do `CATALOGO.md` precisa existir de fato nas pastas (e vice-versa).
- Commits e push só quando o Augustus pedir.
