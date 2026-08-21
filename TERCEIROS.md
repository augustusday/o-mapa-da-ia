# Avisos de Copyright e Atribuições (Third-Party Notices)

Parte do conteúdo deste produto é baseada em projetos open-source. Cada pasta de skill contém o arquivo `LICENSE`/`LICENSE.txt` original da sua fonte, conforme exigido pelas licenças. Abaixo, o resumo das fontes:

| Projeto | Autor / Copyright | Licença | O que foi incluído |
|---|---|---|---|
| [claude-seo](https://github.com/AgriciDaniel/claude-seo) | © 2026 Daniel Agrici | MIT | 31 skills de SEO (incluindo extensões), 18 sub-agents e a infraestrutura da skill `seo` (scripts, hooks, CLI) |
| [marketingskills](https://github.com/coreyhaines31/marketingskills) | © 2025 Corey Haines | MIT | 44 skills de marketing (omitidas: as skills de SEO, já cobertas pelo claude-seo, e `competitors`, duplicada de `seo-competitor-pages`) |
| [skills (Emil Kowalski)](https://github.com/emilkowalski/skills) | © 2026 Emil Kowalski | MIT | Skills `emil-design-eng` e `apple-design` |
| [hyperframes](https://github.com/heygen-com/hyperframes) | © HeyGen | Apache-2.0 | Skill `hyperframes` (ponto de entrada oficial; instala os workflows irmãos sob demanda) |
| [financial-services](https://github.com/anthropics/financial-services) | © Anthropic, PBC | Apache-2.0 | 64 skills financeiras (deduplicadas entre os plugins do repositório original; omitida a `earnings-preview-beta`, versão redundante da `earnings-preview`) |
| [skills (Anthropic)](https://github.com/anthropics/skills) | © Anthropic, PBC | Apache-2.0 (por skill) | 13 skills de produtividade e criação (omitida a `academy-guide`, específica dos cursos da Anthropic). As skills `docx`, `pdf`, `pptx`, `xlsx` e `doc-coauthoring` **não** foram incluídas — suas licenças não permitem redistribuição |

## Modificações realizadas

Conforme permitido pelas licenças, os seguintes ajustes foram feitos sobre o material original:

- **claude-seo:** referências ao comando `claude-seo` na documentação foram reescritas para o caminho de instalação (`~/.claude/skills/seo/bin/claude-seo`), replicando o que o instalador oficial do projeto faz; a estrutura de extensões foi montada em `skills/seo/extensions/`.
- **emil-design-eng:** removida a seção "Initial Response" do `SKILL.md`.
- **financial-services:** skills repetidas entre os plugins do repositório original (cópias idênticas) foram incluídas uma única vez.

## Avisos adicionais

- O repositório `anthropics/skills` distribui avisos de terceiros próprios, preservados em [docs/licencas/anthropics-skills-THIRD_PARTY_NOTICES.md](docs/licencas/anthropics-skills-THIRD_PARTY_NOTICES.md).
- Os textos integrais das licenças MIT e Apache-2.0 acompanham cada componente na sua respectiva pasta.

O material autoral deste produto — organização, curadoria, documentação, instalador e a suíte **Studio** de documentos (`docx-studio`, `xlsx-studio`, `pptx-studio`, `pdf-studio`, criadas originalmente para este produto) — é © 2026 Augustus Dayrell / Dayrell AI — veja [LICENSE.md](LICENSE.md).
