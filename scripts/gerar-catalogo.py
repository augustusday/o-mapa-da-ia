#!/usr/bin/env python3
"""Gera CATALOGO.md a partir de scripts/manifest.tsv + frontmatter das skills/agents.

Uso: python3 scripts/gerar-catalogo.py (na raiz do repo).
Ao adicionar/remover skill, atualize manifest.tsv (categoria<TAB>skill|agent<TAB>nome)."""
import os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = os.path.join(os.path.dirname(os.path.abspath(__file__)), "manifest.tsv")

FONTES = {
    "SEO": ("[claude-seo](https://github.com/AgriciDaniel/claude-seo)", "MIT © Daniel Agrici"),
    "Marketing": ("[marketingskills](https://github.com/coreyhaines31/marketingskills)", "MIT © Corey Haines"),
    "Documentos & Escritório": ("**O Mapa da IA** (suíte Studio)", "autoral © 2026 Dayrell AI"),
    "Design": ("[emilkowalski/skills](https://github.com/emilkowalski/skills)", "MIT © Emil Kowalski"),
    "Vídeo & Motion": ("[hyperframes](https://github.com/heygen-com/hyperframes)", "Apache-2.0 © HeyGen"),
    "Finanças Empresariais": ("[anthropics/financial-services](https://github.com/anthropics/financial-services)", "Apache-2.0 © Anthropic"),
    "Mercado Financeiro": ("[anthropics/financial-services](https://github.com/anthropics/financial-services)", "Apache-2.0 © Anthropic"),
    "Produtividade & Criação": ("[anthropics/skills](https://github.com/anthropics/skills)", "Apache-2.0 © Anthropic"),
}
ORDEM = ["SEO", "Marketing", "Documentos & Escritório", "Design", "Vídeo & Motion",
         "Finanças Empresariais", "Mercado Financeiro", "Produtividade & Criação"]

DESCRICAO_CATEGORIA = {
    "Finanças Empresariais": "Para gerir e apresentar o próprio negócio: planejamento, valuation, unit economics, pitch.",
    "Mercado Financeiro": "Para profissionais de bancos, fundos, M&A e research — conteúdo avançado.",
}

# Skills que dependem de serviço externo com chave de API / credencial
API_EXTERNA = {
    "seo-ahrefs": "Ahrefs (pago)",
    "seo-dataforseo": "DataForSEO (pago)",
    "seo-seranking": "SE Ranking (pago)",
    "seo-profound": "Profound (pago)",
    "seo-firecrawl": "Firecrawl (freemium)",
    "seo-image-gen": "API do Google Gemini",
    "seo-google": "credenciais Google (grátis)",
    "seo-bing": "credenciais Bing Webmaster (grátis)",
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

def anchor(txt):
    return re.sub(r"[^a-z0-9]+", "-", txt.lower()).strip("-")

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
out.append("🔑 = a skill usa um serviço externo que exige conta/chave de API (indicado na descrição). "
           "Todas as demais funcionam sem nenhuma configuração extra.\n")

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
out.append("Origem: [claude-seo](https://github.com/AgriciDaniel/claude-seo) — MIT © Daniel Agrici. "
           "Instalados em `~/.claude/agents/` junto com o pack SEO; são acionados automaticamente pelas skills de SEO ou sob demanda.\n")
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
