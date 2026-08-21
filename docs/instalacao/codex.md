# Instalação — Codex (OpenAI)

O Codex não usa o mesmo formato de skills do Claude Code, mas o conteúdo é aproveitável de duas formas:

## Opção 1 — AGENTS.md do projeto

O Codex lê instruções do arquivo `AGENTS.md` na raiz do projeto (e de `~/.codex/AGENTS.md` globalmente). Copie o conteúdo do `SKILL.md` da skill desejada para dentro do seu `AGENTS.md`, em uma seção própria.

## Opção 2 — Prompts personalizados

Salve o conteúdo de uma skill como prompt reutilizável em `~/.codex/prompts/` e invoque pelo nome dentro do Codex.

<!-- TODO(Augustus): validar os caminhos e o suporte a skills na versão atual do Codex CLI
     antes do lançamento — esse ecossistema muda rápido. -->

## Dica

As skills deste produto são escritas em markdown puro, sem dependência de recursos exclusivos do Claude — o "cérebro" da skill (instruções, checklists, referências) funciona em qualquer ferramenta que aceite instruções em texto.
