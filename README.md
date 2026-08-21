# 🗺️ O Mapa da IA

**159 skills e 18 sub-agents prontos** para instalar nas principais ferramentas de IA agêntica: Claude Code, Claude Cowork, Codex e outras.

Você não precisa aprender engenharia de prompt, nem montar agentes do zero. Clone, instale, use.

---

## O que vem dentro

| Área | Skills | Destaques |
|---|---|---|
| 🔍 SEO | 31 | Auditoria completa de sites, SEO técnico, local, e-commerce, GEO/citações em IA |
| 📣 Marketing | 44 | Copywriting, ads, cold email, CRO, pricing, lançamentos, retenção |
| 📄 Documentos & Escritório | 4 | Suíte Studio (autoral): Word, Excel, PowerPoint e PDF de verdade, em qualquer plataforma |
| 💼 Finanças Empresariais | 18 | Planejamento financeiro, valuation, unit economics, pitch deck |
| 📈 Mercado Financeiro | 46 | Avançado: modelos DCF/LBO, earnings, IC memos, KYC, fund admin |
| 🎨 Design | 2 | Filosofia de design da Apple e design engineering de Emil Kowalski |
| 🎬 Vídeo & Motion | 1 | HyperFrames: vídeos, explainers e motion graphics por IA |
| 🛠️ Produtividade & Criação | 13 | Criação de skills e MCPs, artefatos web, arte algorítmica, temas |

Além disso, **18 sub-agents** de SEO para o Claude Code, acionados automaticamente pelas skills.

> 📚 Lista completa com descrições: [CATALOGO.md](CATALOGO.md)

| Pasta | O que é |
|---|---|
| [`skills/`](skills/) | As 159 skills — pacotes de instruções que ensinam a IA a executar tarefas específicas |
| [`agents/`](agents/) | Sub-agents especializados — assistentes com papel, ferramentas e comportamento definidos |
| [`docs/`](docs/) | Guias de instalação passo a passo por plataforma |
| [`scripts/`](scripts/) | Instalador automático (1 comando) |

> 📖 **Comece por aqui:** [docs/comece-aqui.md](docs/comece-aqui.md)

## Instalação rápida (Claude Code)

```bash
git clone https://github.com/augustusday/o-mapa-da-ia.git
cd o-mapa-da-ia
./scripts/install.sh
```

O instalador abre um **menu de packs** — instale só as áreas que o seu negócio usa (recomendado: menos skills instaladas = respostas mais rápidas e precisas da IA). Para instalar direto, sem menu:

```bash
./scripts/install.sh --pack seo --pack marketing   # packs escolhidos
./scripts/install.sh --all                         # tudo de uma vez
```

As skills vão para `~/.claude/skills/` e os agents para `~/.claude/agents/`. Na próxima sessão do Claude Code, tudo já estará disponível.

Para outras plataformas, veja os guias em [`docs/instalacao/`](docs/instalacao/).

## Requisitos

- **Claude Code** (CLI, app desktop ou extensão de IDE) — ou outra plataforma compatível listada nos guias
- macOS ou Linux para o instalador automático (no Windows, siga o passo a passo manual dos guias)

## Suporte

<!-- TODO: adicionar canal de suporte (e-mail, comunidade, WhatsApp etc.) -->

## Licença

Este é um produto pago. O uso é pessoal e intransferível — veja [LICENSE.md](LICENSE.md).
Componentes baseados em projetos open-source mantêm suas licenças originais na pasta de cada skill — atribuições completas em [TERCEIROS.md](TERCEIROS.md).
