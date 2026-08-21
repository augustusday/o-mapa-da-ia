# Instalação — Claude Cowork

O Claude Cowork usa o mesmo formato de skills do Claude Code, então o conteúdo deste produto é compatível.

## Passo a passo

1. Baixe/clone este repositório.
2. As skills ficam em `skills/` — cada pasta é uma skill completa com seu `SKILL.md`.

<!-- TODO(Augustus): validar o fluxo exato de adicionar skills no Cowork
     (upload pela interface vs. pasta ~/.claude/skills compartilhada com o Claude Code)
     e gravar um passo a passo com screenshots antes do lançamento. -->

3. Se você também usa o Claude Code na mesma máquina, rodar `./scripts/install.sh` já deixa as skills em `~/.claude/skills/`, que o Cowork compartilha.

## Verificando

Peça ao Cowork algo que uma skill cobre — ela deve ser acionada automaticamente.
