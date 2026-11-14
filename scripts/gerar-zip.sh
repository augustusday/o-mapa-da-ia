#!/usr/bin/env bash
# Gera o ZIP de entrega ao comprador em dist/ (allowlist — nada interno vaza).
#
# Layout do ZIP (setup guiado por IA):
#   o-mapa-da-ia/
#   ├── LEIA-ME.md            humano: "abra a IA nesta pasta e diga: instale meu setup"
#   ├── CLAUDE.md             @AGENTS.md
#   ├── AGENTS.md             instruções do INSTALADOR (a IA se auto-remove no final)
#   └── _setup/               contexto-modelos (11), AGENTS-final, skills (41), agents (23), scripts (install.sh p/ macOS e Linux, install.ps1 p/ Windows)
#
# Depois do setup, a pasta do comprador fica só com: CLAUDE.md, AGENTS.md, contexto/ e .claude/
#
# Uso:
#   ./scripts/gerar-zip.sh              # entrega: dist/o-mapa-da-ia.zip (sem data no nome)
#   ./scripts/gerar-zip.sh [versao]     # ex.: ./scripts/gerar-zip.sh 2026.10.05 -> dist/o-mapa-da-ia-2026.10.05.zip
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSAO="${1:-}"
STAGE_ROOT="$(mktemp -d)"
STAGE="$STAGE_ROOT/o-mapa-da-ia"
trap 'rm -rf "$STAGE_ROOT"' EXIT

mkdir -p "$STAGE/_setup/scripts"

# Raiz: só o que o comprador (e a IA dele) precisam ver primeiro
cp "$REPO_DIR/setup/LEIA-ME.md" "$STAGE/LEIA-ME.md"
cp "$REPO_DIR/setup/CLAUDE-raiz.md" "$STAGE/CLAUDE.md"
cp "$REPO_DIR/setup/AGENTS.md" "$STAGE/AGENTS.md"

# _setup: material que o instalador usa e apaga no final
cp -R "$REPO_DIR/setup/contexto-modelos" "$STAGE/_setup/contexto-modelos"
cp "$REPO_DIR/setup/AGENTS-final.md" "$STAGE/_setup/AGENTS-final.md"
cp -R "$REPO_DIR/skills" "$REPO_DIR/agents" "$STAGE/_setup/"
rm -f "$STAGE/_setup/agents/README.md" # doc do repo, não é um agent — fora do pacote
cp "$REPO_DIR/scripts/install.sh" "$REPO_DIR/scripts/install.ps1" "$REPO_DIR/scripts/manifest.tsv" "$STAGE/_setup/scripts/"
cp "$REPO_DIR/CATALOGO.md" "$REPO_DIR/TERCEIROS.md" "$REPO_DIR/LICENSE.md" "$STAGE/_setup/"

# Nada de segredo, ambiente virtual ou lixo de build dentro das skills (ex.: .env do video-use)
find "$STAGE" \( -name ".DS_Store" -o -name ".env" -o -name ".venv" -o -name "__pycache__" -o -name "*.egg-info" -o -name "node_modules" \) -prune -exec rm -rf {} +
chmod +x "$STAGE/_setup/scripts/install.sh"

mkdir -p "$REPO_DIR/dist"
SAIDA="$REPO_DIR/dist/o-mapa-da-ia${VERSAO:+-$VERSAO}.zip"
rm -f "$SAIDA"
(cd "$STAGE_ROOT" && zip -qr9 "$SAIDA" "o-mapa-da-ia")

echo "✅ $SAIDA ($(du -h "$SAIDA" | cut -f1 | tr -d ' '))"
echo "Conferência rápida (não deve listar nada):"
unzip -l "$SAIDA" | grep -E "\.git|TODO\.md|_clones|_arquivo|settings\.local|/\.env$|\.venv|o-mapa-da-ia/README\.md|o-mapa-da-ia/docs/|o-mapa-da-ia/skills/" || echo "  ok — nada interno no pacote"
