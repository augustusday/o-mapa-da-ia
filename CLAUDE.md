# O Mapa da IA — instruções do projeto

Este repositório é um **infoproduto**: um setup guiado por IA que entrega skills + contexto de negócio para Claude Code, Claude Cowork e Codex. Toda a comunicação (docs, READMEs, mensagens) é em **português do Brasil**.

## Como o produto funciona (visão de entrega)

O comprador recebe um ZIP (gerado por `scripts/gerar-zip.sh`), descompacta, abre a IA na pasta e diz "instale meu setup". O `AGENTS.md` do ZIP instrui a IA dele a: entrevistar o empresário → preencher os arquivos de contexto (método CFS: Contexto, Ferramentas e Skills) → instalar os packs escolhidos em `.claude/` da própria pasta → substituir o AGENTS.md pelo definitivo (`AGENTS-final.md`) e apagar `_setup/`. A pasta final é a central de IA da empresa do comprador, sem resquícios do instalador.

## Estrutura do repo

- `skills/<nome>/` — uma skill por pasta, sempre com `SKILL.md`. `agents/<nome>.md` — sub-agents.
- `setup/` — arquivos do setup do ZIP: `LEIA-ME.md` (humano), `AGENTS.md` (instruções do instalador-IA), `AGENTS-final.md` (substitui o instalador no fim), `CLAUDE-raiz.md` (vira o `CLAUDE.md` do ZIP: só `@AGENTS.md`), `contexto-modelos/` (6 templates: empresa, ofertas, publico-alvo, tom-de-voz, objetivos, ferramentas).
- `scripts/manifest.tsv` — **fonte única de verdade** (categoria→pack): alimenta o `CATALOGO.md` (via `gerar-catalogo.py`), o `install.sh` e a etapa de skills do setup.
- `scripts/install.sh` — instalador por packs (`--pasta <dir>` instala em `<dir>/.claude`). Sem dependências além de bash.
- `scripts/gerar-zip.sh` — monta o ZIP de entrega em `dist/` (allowlist; layout documentado no cabeçalho).
- `docs/instalacao.md` — referência de instalação manual (não vai no ZIP).
- `_clones/` — staging **fora do git** para repositórios de terceiros em análise.

## Fluxo para incorporar um repositório de terceiros

1. Clonar em `_clones/<nome-do-repo>` (nunca na raiz — evita git aninhado).
2. Verificar a licença. MIT/Apache-2.0/BSD: pode incluir mantendo o arquivo `LICENSE` e a atribuição. GPL, "no license" ou cláusulas não-comerciais: **não incluir** sem decisão explícita do Augustus.
3. Copiar só o que interessa para `skills/` ou `agents/` (sem `.git`, sem CI, sem arquivos do projeto original que não servem ao comprador).
4. Traduzir/adaptar a documentação voltada ao usuário para pt-BR quando fizer sentido; o conteúdo técnico da skill pode ficar no idioma original.
5. Registrar em `scripts/manifest.tsv` (formato `categoria<TAB>skill|agent<TAB>nome`) e rodar `python3 scripts/gerar-catalogo.py` — o `CATALOGO.md` é gerado, nunca editado à mão. Categoria nova exige atualizar `FONTES`/`ORDEM` no gerador e o `case` de slugs no instalador.
6. Registrar a fonte no `TERCEIROS.md` se for um repositório novo.

## Pendências

O backlog do produto vive em `TODO.md` — arquivo **local, fora do git** (ignorado no `.gitignore`; existe só na máquina do Augustus). Consulte antes de sugerir trabalho novo e atualize ao concluir itens; se não existir nesta máquina, ignore esta seção.

## Regras

- Nunca commitar `_clones/`, `dist/`, credenciais ou `settings.local.json`.
- Antes de dar o produto como pronto, todo item do `CATALOGO.md` precisa existir de fato nas pastas (e vice-versa — o gerador valida).
- Commits e push só quando o Augustus pedir.
