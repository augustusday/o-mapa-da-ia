# Sub-agents

Cada arquivo `.md` aqui é um sub-agent no formato do Claude Code: markdown com frontmatter definindo nome, descrição e ferramentas.

```markdown
---
name: nome-do-agent
description: Quando este agent deve ser acionado e o que ele faz.
tools: Read, Grep, Glob        # opcional — omitir libera todas as ferramentas
---

Instruções de sistema do agent aqui...
```

## Onde os agents são instalados

- **Global (todas as sessões):** `~/.claude/agents/`
- **Só em um projeto:** `<projeto>/.claude/agents/`

O `scripts/install.sh` na raiz copia todos automaticamente. Para instalar um agent avulso, copie o arquivo `.md` para um dos caminhos acima.

O índice completo está no [CATALOGO.md](../CATALOGO.md).
