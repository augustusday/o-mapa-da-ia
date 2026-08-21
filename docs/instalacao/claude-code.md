# Instalação — Claude Code

Funciona no Claude Code CLI, no app desktop (Mac/Windows), no claude.ai/code e nas extensões de IDE (VS Code, JetBrains) — todos leem as mesmas pastas.

## Automática (macOS / Linux)

```bash
git clone https://github.com/augustusday/o-mapa-da-ia.git
cd o-mapa-da-ia
./scripts/install.sh
```

O instalador mostra um **menu de packs** (seo, marketing, documentos, design, video, financas, mercado-financeiro, produtividade). Escolha por número ou nome, ou digite `tudo`.

💡 **Recomendação:** instale só os packs que você vai usar. Cada skill instalada entra no contexto de toda sessão da IA — menos skills = seleção mais precisa e menos consumo de tokens. Dá para adicionar outro pack a qualquer momento rodando o instalador de novo.

Sem menu (direto por flags):

- `./scripts/install.sh --pack seo --pack marketing` — packs escolhidos
- `./scripts/install.sh --all` — tudo de uma vez
- `./scripts/install.sh --listar` / `--listar --pack seo` — ver antes o que será instalado
- `./scripts/install.sh --projeto --pack seo` — instala só no projeto atual (rode de dentro da pasta dele)

## Manual (Windows ou quem preferir)

1. Baixe/clone este repositório.
2. Copie cada pasta de `skills/` para `C:\Users\<voce>\.claude\skills\` (ou `~/.claude/skills/` no Mac/Linux).
3. Copie cada arquivo `.md` de `agents/` (exceto o README) para `.claude\agents\` no mesmo local.
4. Abra uma **nova sessão** do Claude Code.

## Verificando

Numa sessão nova do Claude Code, digite `/` e as skills instaladas aparecem na lista. Ou simplesmente peça algo que uma skill cobre — ela é acionada automaticamente.

## Atualizando

Quando o repositório receber novidades:

```bash
git pull
./scripts/install.sh
```

O instalador substitui as versões antigas pelas novas.
