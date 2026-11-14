# O Mapa da IA — instruções do projeto

Este repositório é um **infoproduto**: um setup guiado por IA que entrega uma **agência de marketing feita de IA (anúncios + criativos)** para Claude Code, Claude Cowork e Codex. Toda a comunicação (docs, READMEs, mensagens) é em **português do Brasil**.

**Premissa da v2 (set/2026): "substitua sua agência de marketing".** O produto foi nichado em 4 packs — Tráfego Pago (claude-ads), Marketing de apoio (subset de 6 skills do marketingskills), Vídeo (video-use + hyperframes) e Conexões (guia autoral do MCP da Meta Ads). O restante do conteúdo da v1 (SEO, finanças, mercado financeiro, documentos, design, produtividade e as demais skills de marketing) foi removido do repo; o estado anterior está num snapshot local em `_arquivo-v1/` (fora do git) e nos commits antigos.

## Como o produto funciona (visão de entrega)

O comprador recebe um ZIP (gerado por `scripts/gerar-zip.sh`), descompacta, abre a IA na pasta e diz "instale meu setup". O `AGENTS.md` do ZIP instrui a IA dele a: fazer uma entrevista expressa de ~10 minutos (pesquisa prévia do site → rascunho para corrigir → 3 mensagens de perguntas essenciais → conferência; o aprofundamento é opcional e o resto é perguntado sob demanda) → preencher os 11 arquivos de contexto em `contexto/` (método CFS: Contexto, Ferramentas e Skills) → instalar os 4 packs em `.claude/` da própria pasta → oferecer as ferramentas (editor de vídeo e conexão com o Meta Ads; padrão: deixar para o primeiro uso) → substituir o AGENTS.md pelo definitivo (`AGENTS-final.md`, o manual da agência) e apagar `_setup/`. A pasta final é a central de marketing da empresa do comprador: `CLAUDE.md`, `AGENTS.md`, `contexto/` e `.claude/`, sem resquícios do instalador.

## Estrutura do repo

- `skills/<nome>/` — uma skill por pasta, sempre com `SKILL.md`. `agents/<nome>.md` — sub-agents. Hoje: `ads` + 31 `ads-*` (claude-ads), `copywriting`, `copy-editing`, `social`, `customer-research`, `marketing-psychology`, `cro` (marketingskills), `meta-ads-mcp` (autoral), `video-use`, `hyperframes`.
- `setup/` — arquivos do setup do ZIP: `LEIA-ME.md` (humano), `AGENTS.md` (instruções do instalador-IA, com a entrevista), `AGENTS-final.md` (manual da agência; substitui o instalador no fim), `CLAUDE-raiz.md` (vira o `CLAUDE.md` do ZIP: só `@AGENTS.md`), `contexto-modelos/` (11 templates: empresa, ofertas, economia, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos, midia-paga, objetivos, ferramentas e historico-de-campanhas — este último não é importado pelo AGENTS-final, a IA consulta sob demanda).
- `scripts/manifest.tsv` — **fonte única de verdade** (categoria→pack): alimenta o `CATALOGO.md` (via `gerar-catalogo.py`), o `install.sh` e a etapa de instalação do setup. Categorias: "Tráfego Pago" (`ads`), "Marketing" (`marketing`), "Vídeo" (`video`), "Conexões" (`conexoes`).
- `scripts/install.sh` (macOS/Linux, só bash) e `scripts/install.ps1` (Windows, PowerShell 5.1+; arquivo só ASCII de propósito) — instaladores por packs com o mesmo comportamento (`--pasta`/`-Pasta <dir>` instala em `<dir>/.claude`; preservam `.env`/`.venv` das skills ao reinstalar). **O produto precisa funcionar em Mac e Windows:** ao mexer em um instalador, mexa no outro; ao mexer nos helpers do `video-use`, nunca passe caminho do sistema dentro de string de filtro do ffmpeg (o `C:` e a barra invertida quebram) — use nome relativo com `cwd`.
- `scripts/gerar-zip.sh` — monta o ZIP de entrega em `dist/` (allowlist; layout documentado no cabeçalho).
- `docs/instalacao.md` — referência de instalação manual (não vai no ZIP).
- `_clones/` — staging **fora do git** para repositórios de terceiros em análise (hoje: claude-ads, video-use, hyperframes…).
- `_arquivo-v1/` — snapshot **fora do git** do estado da v1.

## Fluxo para incorporar um repositório de terceiros

1. Clonar em `_clones/<nome-do-repo>` (nunca na raiz — evita git aninhado).
2. Verificar a licença. MIT/Apache-2.0/BSD: pode incluir mantendo o arquivo `LICENSE` e a atribuição. GPL, "no license" ou cláusulas não-comerciais: **não incluir** sem decisão explícita do Augustus. Cuidado com material embutido de outra origem dentro do repo (ex.: o `manim-video` dentro do video-use, de origem/licença não declarada, ficou de fora).
3. Copiar só o que interessa para `skills/` ou `agents/` (sem `.git`, sem CI, sem testes, sem arquivos do projeto original que não servem ao comprador).
4. Traduzir/adaptar a documentação voltada ao usuário para pt-BR quando fizer sentido; o conteúdo técnico da skill pode ficar no idioma original.
5. Registrar em `scripts/manifest.tsv` (formato `categoria<TAB>skill|agent<TAB>nome`) e rodar `python3 scripts/gerar-catalogo.py` — o `CATALOGO.md` é gerado, nunca editado à mão. Categoria nova exige atualizar `FONTES`/`ORDEM` no gerador e o `case` de slugs no instalador.
6. Registrar a fonte e **toda modificação feita** (patches, arquivos omitidos) no `TERCEIROS.md`.
7. Ao atualizar uma fonte já incorporada (ex.: novo release do claude-ads), aplicar o diff do upstream sobre a cópia local em vez de recopiar, para preservar as adaptações documentadas.

## Manutenção da skill `meta-ads-mcp`

É autoral e o MCP da Meta está em beta e muda rápido. Reverifique contra a Central de Ajuda da Meta e a documentação em developers.facebook.com (links no fim do `SKILL.md`) sempre que houver novidade: lista de ferramentas (`references/ferramentas.md`), passos de conexão e regras de segurança. Registre a data de verificação no `SKILL.md`.

## Pendências

O backlog do produto vive em `TODO.md` — arquivo **local, fora do git** (ignorado no `.gitignore`; existe só na máquina do Augustus). Consulte antes de sugerir trabalho novo e atualize ao concluir itens; se não existir nesta máquina, ignore esta seção.

## Regras

- Nunca commitar `_clones/`, `_arquivo-v1/`, `dist/`, credenciais, `.env` ou `settings.local.json`.
- Antes de dar o produto como pronto, todo item do `CATALOGO.md` precisa existir de fato nas pastas (e vice-versa — o gerador valida).
- Commits e push só quando o Augustus pedir.
- O `AGENTS-final.md` cita `_setup/` e `LEIA-ME.md` de propósito (seção "Sobras do instalador": texto de recuperação se a limpeza cair no meio) — não "corrija" isso.
- Mudanças no roteiro da entrevista (`setup/AGENTS.md`) ou nos modelos exigem re-teste com persona (ver `TODO.md`): o teste de 28/09/2026 achou falhas que só aparecem simulando a conversa inteira e uma interrupção no meio.
