#!/usr/bin/env bash
# O Mapa da IA — instalador de skills e agents
#
# Uso:
#   ./scripts/install.sh                          # modo guiado: escolha os packs e a pasta
#   ./scripts/install.sh --pasta ~/Empresa --all  # instala tudo na pasta da empresa
#   ./scripts/install.sh --pack ads --pack marketing --pasta ~/Empresa
#   ./scripts/install.sh --global --all           # instala no computador todo (~/.claude)
#   ./scripts/install.sh --listar [--pack X]      # só lista, não instala
#
# Packs disponíveis:
#   ads · marketing · video · conexoes

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO_DIR/scripts/manifest.tsv"
DESTINO=""
PASTA_EMPRESA=""
MODO="instalar"
PACKS=""
TODOS_PACKS="ads marketing video conexoes"

slug_da_categoria() {
  case "$1" in
    "Tráfego Pago") echo ads ;;
    "Marketing") echo marketing ;;
    "Vídeo") echo video ;;
    "Conexões") echo conexoes ;;
    *) echo outros ;;
  esac
}

descricao_do_pack() {
  case "$1" in
    ads) echo "Tráfego pago em 12 plataformas: diagnóstico, planejamento, criativos, lançamento, otimização, relatórios" ;;
    marketing) echo "Apoio de marketing: copy, edição de texto, redes sociais, pesquisa com clientes, conversão" ;;
    video) echo "Editor de vídeo por IA (video-use) e HyperFrames: cortes, legendas, animações" ;;
    conexoes) echo "Guia de conexão com o Meta Ads (MCP oficial da Meta) e protocolo de segurança" ;;
  esac
}

contar() { # contar <slug> <skill|agent>
  local n=0 cat tipo nome
  while IFS="$(printf '\t')" read -r cat tipo nome; do
    [ "$tipo" = "$2" ] || continue
    [ "$(slug_da_categoria "$cat")" = "$1" ] && n=$((n + 1))
  done < "$MANIFEST"
  echo "$n"
}

pack_valido() {
  case " $TODOS_PACKS " in *" $1 "*) return 0 ;; *) return 1 ;; esac
}

limpar_caminho() { # remove aspas e espaços que vêm ao arrastar a pasta para o terminal
  local c="$1"
  c="${c#"${c%%[![:space:]]*}"}"; c="${c%"${c##*[![:space:]]}"}"
  c="${c%\'}"; c="${c#\'}"; c="${c%\"}"; c="${c#\"}"
  case "$c" in "~"*) c="$HOME${c#\~}" ;; esac
  echo "${c%/}"
}

usar_pasta() { # define o destino como <pasta-da-empresa>/.claude
  local p; p="$(limpar_caminho "$1")"
  if [ -z "$p" ] || [ ! -d "$p" ]; then
    echo "❌ Pasta não encontrada: ${p:-"(vazio)"}"
    return 1
  fi
  PASTA_EMPRESA="$p"
  DESTINO="$p/.claude"
}

while [ $# -gt 0 ]; do
  case "$1" in
    --pack)
      shift
      if ! pack_valido "${1:-}"; then
        echo "Pack desconhecido: '${1:-}'. Disponíveis: $TODOS_PACKS"; exit 1
      fi
      PACKS="$PACKS $1"
      ;;
    --all|--tudo) PACKS="$TODOS_PACKS" ;;
    --pasta) shift; usar_pasta "${1:-}" || exit 1 ;;
    --projeto) usar_pasta "$(pwd)" || exit 1 ;;
    --global) DESTINO="$HOME/.claude" ;;
    --listar) MODO="listar" ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//' | sed '1d'; exit 0 ;;
    *) echo "Opção desconhecida: $1 (use --help)"; exit 1 ;;
  esac
  shift
done

echo "🗺️  O Mapa da IA"
echo

# ── Escolha dos packs ────────────────────────────────────────────────
if [ -z "$PACKS" ]; then
  i=1
  for p in $TODOS_PACKS; do
    ns=$(contar "$p" skill); na=$(contar "$p" agent)
    extra=""
    [ "$na" -gt 0 ] && extra=" + $na sub-agents"
    rotulo="skills"; [ "$ns" -eq 1 ] && rotulo="skill "
    printf "  %d) %-18s %2d %s%s — %s\n" "$i" "$p" "$ns" "$rotulo" "$extra" "$(descricao_do_pack "$p")"
    i=$((i + 1))
  done
  echo
  if [ "$MODO" = "listar" ]; then
    echo "Para ver o conteúdo de um pack: ./scripts/install.sh --listar --pack <nome>"
    exit 0
  fi
  if [ ! -t 0 ]; then
    echo "Escolha os packs com --pack <nome> (repetível) ou --all, e a pasta com --pasta <caminho>. Ex.:"
    echo "  ./scripts/install.sh --pasta ~/MinhaEmpresa --pack ads --pack video"
    exit 1
  fi
  printf 'Quais áreas instalar? (números ou nomes separados por espaço, ou "tudo"): '
  read -r resposta
  for escolha in $resposta; do
    case "$escolha" in
      tudo|all) PACKS="$TODOS_PACKS" ;;
      *)
        if pack_valido "$escolha"; then
          PACKS="$PACKS $escolha"
        else
          i=1; achou=""
          for p in $TODOS_PACKS; do
            [ "$i" = "$escolha" ] && { PACKS="$PACKS $p"; achou=1; }
            i=$((i + 1))
          done
          [ -z "$achou" ] && { echo "Opção inválida: $escolha"; exit 1; }
        fi
        ;;
    esac
  done
  echo
fi

# ── Escolha do destino ───────────────────────────────────────────────
if [ "$MODO" = "instalar" ] && [ -z "$DESTINO" ]; then
  if [ ! -t 0 ]; then
    echo "Indique onde instalar: --pasta <caminho da pasta da empresa> ou --global"; exit 1
  fi
  echo "Onde instalar?"
  echo "  1) Na pasta da minha empresa (recomendado) — as skills funcionam quando a IA trabalha nessa pasta"
  echo "  2) No computador todo — as skills funcionam em qualquer pasta"
  printf 'Escolha [1/2]: '
  read -r onde
  case "$onde" in
    2) DESTINO="$HOME/.claude" ;;
    *)
      while [ -z "$DESTINO" ]; do
        printf 'Caminho da pasta da empresa (dica: arraste a pasta para esta janela e dê Enter): '
        read -r caminho
        [ -z "$caminho" ] && { echo "Cancelado."; exit 1; }
        usar_pasta "$caminho" || true
      done
      ;;
  esac
  echo
fi

[ "$MODO" = "instalar" ] && echo "Destino: $DESTINO" && echo

instalados=0
while IFS="$(printf '\t')" read -r cat tipo nome; do
  slug="$(slug_da_categoria "$cat")"
  case " $PACKS " in *" $slug "*) ;; *) continue ;; esac

  if [ "$tipo" = "skill" ]; then
    origem="$REPO_DIR/skills/$nome"
    if [ ! -d "$origem" ]; then echo "  ⚠️  pasta ausente no repo: $nome"; continue; fi
    if [ "$MODO" = "listar" ]; then
      echo "  [skill · $slug] $nome"
    else
      mkdir -p "$DESTINO/skills"
      # Ao reinstalar/atualizar, preserva o que é do comprador dentro da skill:
      # a chave da API (.env) e o ambiente Python (.venv) — ex.: video-use
      guardado=""
      if [ -d "$DESTINO/skills/$nome" ]; then
        for item in .env .venv; do
          if [ -e "$DESTINO/skills/$nome/$item" ]; then
            [ -z "$guardado" ] && guardado="$(mktemp -d)"
            mv "$DESTINO/skills/$nome/$item" "$guardado/$item"
          fi
        done
      fi
      rm -rf "$DESTINO/skills/$nome"
      cp -R "$origem" "$DESTINO/skills/$nome"
      if [ -n "$guardado" ]; then
        for item in .env .venv; do
          [ -e "$guardado/$item" ] && mv "$guardado/$item" "$DESTINO/skills/$nome/$item"
        done
        rm -rf "$guardado"
      fi
      echo "  ✅ skill: $nome"
    fi
  else
    origem="$REPO_DIR/agents/$nome.md"
    if [ ! -f "$origem" ]; then echo "  ⚠️  agent ausente no repo: $nome"; continue; fi
    if [ "$MODO" = "listar" ]; then
      echo "  [agent · $slug] $nome"
    else
      mkdir -p "$DESTINO/agents"
      cp "$origem" "$DESTINO/agents/$nome.md"
      echo "  ✅ agent: $nome"
    fi
  fi
  instalados=$((instalados + 1))
done < "$MANIFEST"

echo
if [ "$instalados" -eq 0 ]; then
  echo "Nada instalado — confira os packs escolhidos."
elif [ "$MODO" = "listar" ]; then
  echo "$instalados item(ns) no(s) pack(s):$PACKS"
else
  echo "🎉 $instalados item(ns) instalado(s)."
  if [ -n "$PASTA_EMPRESA" ]; then
    echo "   Abra o Claude Code ou o Cowork NA PASTA \"$PASTA_EMPRESA\" para usar as skills."
  else
    echo "   Abra uma nova sessão do Claude Code para usar."
  fi
  echo "   Para adicionar outro pack depois, rode o instalador de novo."
fi
