#!/usr/bin/env python3
"""Gera CATALOGO.md a partir de scripts/manifest.tsv + frontmatter das skills/agents.

Uso: python3 scripts/gerar-catalogo.py (na raiz do repo).
Ao adicionar/remover skill, atualize manifest.tsv (categoria<TAB>skill|agent<TAB>nome)."""
import os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = os.path.join(os.path.dirname(os.path.abspath(__file__)), "manifest.tsv")

FONTES = {
    "Tráfego Pago": ("[claude-ads](https://github.com/AgriciDaniel/claude-ads)", "MIT © Daniel Agrici"),
    "Marketing": ("[marketingskills](https://github.com/coreyhaines31/marketingskills)", "MIT © Corey Haines"),
    "Vídeo": ("[video-use](https://github.com/browser-use/video-use) e [hyperframes](https://github.com/heygen-com/hyperframes)",
              "MIT © Browser Use (video-use) · Apache-2.0 © HeyGen (hyperframes)"),
    "Conexões": ("**O Mapa da IA**", "autoral © 2026 Dayrell AI"),
}
ORDEM = ["Tráfego Pago", "Marketing", "Vídeo", "Conexões"]

DESCRICAO_CATEGORIA = {
    "Tráfego Pago": "A operação de anúncios da sua agência: diagnóstico de contas, planejamento de mídia, criativos, lançamento, testes, otimização, monitoramento e relatórios em 12 plataformas (Meta, Google, YouTube, TikTok, LinkedIn, Microsoft, Amazon, Apple, Pinterest, Reddit, Snapchat e X).",
    "Marketing": "O apoio de marketing da agência: texto de páginas de venda, edição de texto, redes sociais, pesquisa com clientes, psicologia de marketing e otimização de conversão (CRO). Trabalham em cima do seu contexto da empresa.",
    "Vídeo": "O editor de vídeo da sua agência: corta falas e pausas, corrige cor, queima legendas e cria animações e motion graphics a partir dos seus vídeos brutos — só conversando.",
    "Conexões": "Guias para ligar a IA às contas de anúncios de verdade, com um protocolo de segurança para ler relatórios, criar campanhas pausadas e ativar só com a sua aprovação.",
}

# Skills que dependem de serviço externo com conta, chave de API ou conexão autorizada
API_EXTERNA = {
    "video-use": "programas no computador (ffmpeg, Python) e uma chave do ElevenLabs para transcrever — a IA instala e guia",
    "meta-ads-mcp": "uma conta de anúncios da Meta e a conexão autorizada por você (guiada passo a passo)",
    "ads-generate": "um provedor de geração de imagens configurado",
    "ads-photoshoot": "um provedor de geração de imagens configurado",
}

def frontmatter_desc(path):
    try:
        with open(path, encoding="utf-8", errors="replace") as f:
            text = f.read()
    except FileNotFoundError:
        return ""
    m = re.match(r"^---\s*\n(.*?)\n---", text, re.S)
    if not m:
        return ""
    lines = m.group(1).split("\n")
    desc_lines, capturing = [], False
    for ln in lines:
        if re.match(r"^description\s*:", ln):
            val = ln.split(":", 1)[1].strip()
            if val in (">", ">-", "|", "|-", ""):
                capturing = True
            else:
                desc_lines.append(val)
                capturing = False
        elif capturing or (desc_lines and re.match(r"^\s+\S", ln) and not re.match(r"^\s*\w[\w-]*\s*:", ln)):
            if re.match(r"^\S", ln):
                capturing = False
                if re.match(r"^\w[\w-]*\s*:", ln):
                    break
            else:
                desc_lines.append(ln.strip())
        elif desc_lines:
            break
    desc = " ".join(desc_lines).strip().strip('"').strip("'")
    desc = re.sub(r"\s+", " ", desc)
    cut = desc
    m2 = re.match(r"^(.{40,220}?[.!?])\s", desc + " ")
    if m2:
        cut = m2.group(1)
    if len(cut) > 220:
        cut = cut[:217].rsplit(" ", 1)[0] + "…"
    return cut.replace("|", "\\|")

def anchor(txt):  # slug no estilo do GitHub (mantém acentos)
    return re.sub(r"[^\w\s-]", "", txt.lower()).strip().replace(" ", "-")

skills, agents = {}, []
with open(MANIFEST, encoding="utf-8") as f:
    for row in f:
        cat, tipo, nome = row.rstrip("\n").split("\t")
        if tipo == "skill":
            skills.setdefault(cat, []).append(nome)
        else:
            agents.append((cat, nome))

out = []
out.append("# 📚 Catálogo — O Mapa da IA\n")
total = sum(len(v) for v in skills.values())
out.append(f"**{total} skills** e **{len(agents)} sub-agents**, organizados por área. "
           "Cada nome aponta para a pasta com o conteúdo completo.\n")
out.append("| Área | Skills |\n|---|---|")
for cat in ORDEM:
    if cat in skills:
        out.append(f"| [{cat}](#{anchor(cat)}) | {len(skills[cat])} |")
out.append("")
if API_EXTERNA:
    out.append("🔑 = a skill precisa de uma conta, chave ou conexão externa (indicado na linha da skill). "
               "As demais funcionam sem nenhuma configuração extra.\n")
else:
    out.append("Todas as skills funcionam sem nenhuma configuração extra.\n")

for cat in ORDEM:
    if cat not in skills:
        continue
    fonte, lic = FONTES[cat]
    out.append(f"## {cat}\n")
    if cat in DESCRICAO_CATEGORIA:
        out.append(DESCRICAO_CATEGORIA[cat] + "\n")
    out.append(f"Origem: {fonte} — licença {lic}" +
               (" (mantida na pasta de cada skill).\n" if "autoral" not in lic else ".\n"))
    out.append("| Skill | O que faz |\n|---|---|")
    for nome in sorted(skills[cat]):
        desc = frontmatter_desc(os.path.join(ROOT, "skills", nome, "SKILL.md"))
        chave = ""
        if nome in API_EXTERNA:
            chave = " 🔑"
            desc = f"{desc} **(🔑 requer {API_EXTERNA[nome]})**"
        out.append(f"| [`{nome}`](skills/{nome}/){chave} | {desc} |")
    out.append("")

out.append("## Sub-agents (Claude Code)\n")
out.append("Origem: [claude-ads](https://github.com/AgriciDaniel/claude-ads) — MIT © Daniel Agrici. "
           "Instalados em `.claude/agents/` da sua pasta junto com o pack Tráfego Pago; são acionados automaticamente pelas skills de ads ou sob demanda (funcionam no Claude Code).\n")
out.append("| Agent | O que faz |\n|---|---|")
for cat, nome in sorted(agents, key=lambda x: x[1]):
    desc = frontmatter_desc(os.path.join(ROOT, "agents", nome + ".md"))
    out.append(f"| [`{nome}`](agents/{nome}.md) | {desc} |")
out.append("")
out.append("---\n\nAtribuições completas e licenças: [TERCEIROS.md](TERCEIROS.md).")

with open(os.path.join(ROOT, "CATALOGO.md"), "w", encoding="utf-8") as f:
    f.write("\n".join(out) + "\n")

print(f"CATALOGO.md gerado: {total} skills, {len(agents)} agents")
for cat in ORDEM:
    if cat in skills:
        print(f"  {cat}: {len(skills[cat])}")
faltando = [n for v in skills.values() for n in v
            if not os.path.isfile(os.path.join(ROOT, "skills", n, "SKILL.md"))]
if faltando:
    print("⚠️ NO MANIFEST MAS SEM PASTA:", ", ".join(faltando))
    sys.exit(1)
extras = sorted(set(os.listdir(os.path.join(ROOT, "skills"))) -
                {n for v in skills.values() for n in v} - {"README.md"})
if extras:
    print("⚠️ PASTA SEM ENTRADA NO MANIFEST:", ", ".join(extras))
    sys.exit(1)
