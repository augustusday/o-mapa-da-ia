#!/usr/bin/env bash
# O Mapa da IA — instalador de skills e agents para Claude Code / Claude Cowork
#
# Uso:
#   ./scripts/install.sh                          # menu interativo: escolha os packs
#   ./scripts/install.sh --all                    # instala tudo
#   ./scripts/install.sh --pack seo --pack marketing
#   ./scripts/install.sh --listar [--pack X]      # só lista, não instala
#   ./scripts/install.sh --projeto [...]          # instala no .claude/ do diretório atual
#
# Packs disponíveis:
#   seo · marketing · documentos · design · video · financas · mercado-financeiro · produtividade

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO_DIR/scripts/manifest.tsv"
DESTINO="$HOME/.claude"
MODO="instalar"
PACKS=""
TODOS_PACKS="seo marketing documentos design video financas mercado-financeiro produtividade"

slug_da_categoria() {
  case "$1" in
    "SEO") echo seo ;;
    "Marketing") echo marketing ;;
    "Documentos & Escritório") echo documentos ;;
    "Design") echo design ;;
    "Vídeo & Motion") echo video ;;
    "Finanças Empresariais") echo financas ;;
    "Mercado Financeiro") echo mercado-financeiro ;;
    "Produtividade & Criação") echo produtividade ;;
    *) echo outros ;;
  esac
}

descricao_do_pack() {
  case "$1" in
    seo) echo "SEO completo: auditorias, conteúdo, SEO local e técnico" ;;
    marketing) echo "Copywriting, ads, cold email, CRO, pricing, lançamentos" ;;
    documentos) echo "Suíte Studio: Word, Excel, PowerPoint e PDF" ;;
    design) echo "Design de interfaces (Apple + Emil Kowalski)" ;;
    video) echo "HyperFrames: vídeos e motion graphics por IA" ;;
    financas) echo "Finanças do negócio: planejamento, valuation, pitch" ;;
    mercado-financeiro) echo "Avançado: bancos, fundos, M&A, research" ;;
    produtividade) echo "Criação de skills e MCPs, artefatos web, arte, temas" ;;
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
    --listar) MODO="listar" ;;
    --projeto) DESTINO="$(pwd)/.claude" ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//' | sed '1d'; exit 0 ;;
    *) echo "Opção desconhecida: $1 (use --help)"; exit 1 ;;
  esac
  shift
done

echo "🗺️  O Mapa da IA"
echo

# Sem pack escolhido: menu interativo (ou lista geral no --listar)
if [ -z "$PACKS" ]; then
  i=1
  for p in $TODOS_PACKS; do
    ns=$(contar "$p" skill); na=$(contar "$p" agent)
    extra=""
    [ "$na" -gt 0 ] && extra=" + $na sub-agents"
    printf "  %d) %-18s %2d skills%s — %s\n" "$i" "$p" "$ns" "$extra" "$(descricao_do_pack "$p")"
    i=$((i + 1))
  done
  echo
  if [ "$MODO" = "listar" ]; then
    echo "Para ver o conteúdo de um pack: ./scripts/install.sh --listar --pack <nome>"
    exit 0
  fi
  if [ ! -t 0 ]; then
    echo "Escolha os packs com --pack <nome> (repetível) ou --all. Ex.:"
    echo "  ./scripts/install.sh --pack seo --pack marketing"
    exit 1
  fi
  printf 'Quais packs instalar? (números ou nomes separados por espaço, ou "tudo"): '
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
      rm -rf "$DESTINO/skills/$nome"
      cp -R "$origem" "$DESTINO/skills/$nome"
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
  echo "🎉 $instalados item(ns) instalado(s). Abra uma nova sessão do Claude Code para usar."
  echo "   Para adicionar outro pack depois, rode o instalador de novo."
fi
