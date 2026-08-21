# Skills

Cada pasta aqui é uma skill independente, no formato do Claude Code:

```
skills/
└── nome-da-skill/
    ├── SKILL.md        # obrigatório — instruções da skill (com frontmatter name/description)
    ├── LICENSE         # se for adaptada de projeto open-source
    └── ...             # arquivos de apoio (referências, templates, scripts)
```

## Onde as skills são instaladas

- **Claude Code / Cowork (global):** `~/.claude/skills/<nome-da-skill>/`
- **Claude Code (só em um projeto):** `<projeto>/.claude/skills/<nome-da-skill>/`

O `scripts/install.sh` na raiz faz isso automaticamente. Para instalar uma skill avulsa na mão, basta copiar a pasta inteira para um dos caminhos acima.

O índice completo, com a descrição de cada skill, está no [CATALOGO.md](../CATALOGO.md).
