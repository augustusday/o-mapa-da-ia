# Avisos de Copyright e Atribuições (Third-Party Notices)

Parte do conteúdo deste produto é baseada em projetos open-source. Cada pasta de skill contém o arquivo `LICENSE`/`LICENSE.txt` original da sua fonte, conforme exigido pelas licenças. Abaixo, o resumo das fontes:

| Projeto | Autor / Copyright | Licença | O que foi incluído |
|---|---|---|---|
| [claude-ads](https://github.com/AgriciDaniel/claude-ads) | © 2026 Daniel Agrici (agricidaniel) | MIT | 32 skills de tráfego pago (núcleo `ads` + 31 skills de plataforma/fluxo) e 23 sub-agents, na versão de 11/09/2026. Omitidos os componentes de manutenção/release do repositório original (`ads-validate`, `ads-research`, agents `release-verifier` e `skill-reviewer`) e a infraestrutura Python/control-plane |
| [marketingskills](https://github.com/coreyhaines31/marketingskills) | © 2025 Corey Haines | MIT | 6 skills de apoio de marketing (`copywriting`, `copy-editing`, `social`, `customer-research`, `marketing-psychology`, `cro`), na versão de 04/09/2026. Omitidas as demais skills do repositório (fora do escopo de anúncios e criativos; a `competitor-profiling` depende dos MCPs pagos Firecrawl e DataForSEO) e os arquivos de avaliação (`evals/`) |
| [video-use](https://github.com/browser-use/video-use) | © 2026 Browser Use | MIT | Skill `video-use` (editor de vídeo por conversa): `SKILL.md`, scripts de `helpers/` e guia de instalação. Omitidos: a skill `manim-video` embutida no repositório (fora do escopo de anúncios e sem origem/licença própria declarada), testes, README, pôster e imagens |
| [hyperframes](https://github.com/heygen-com/hyperframes) | © HeyGen | Apache-2.0 | Skill `hyperframes` (ponto de entrada oficial; instala os workflows irmãos sob demanda) |

## Modificações realizadas

Conforme permitido pelas licenças, os seguintes ajustes foram feitos sobre o material original:

- **claude-ads:**
  - No `SKILL.md` do núcleo `ads`, as rotas `/ads validate`, `/ads research refresh` e `/ads status` (dependentes da infraestrutura Python não incluída) foram removidas, junto com as instruções de instalação/desinstalação do repositório original; os JSON Schemas de `claude_ads_core/schemas/v1/` foram realocados para `skills/ads/schemas/v1/` (e o schema `creative-worker-result` para `skills/ads/schemas/`), com os caminhos ajustados; textos que apontavam para manifests do control-plane passaram a indicar que esses arquivos não acompanham esta distribuição.
  - Ao final do `SKILL.md` do núcleo `ads` foi acrescentada a seção "Distribution notes (O Mapa da IA)": (1) uso dos arquivos de `contexto/` como fonte da coleta de contexto; (2) `refresh_due` vencido não bloqueia o trabalho (o `ads-research`, que atualiza as datas, não acompanha o produto); (3) o servidor MCP oficial da Meta, operado conforme a skill `meta-ads-mcp`, é reconhecido como adaptador de leitura e de escrita para a Meta — sujeito aos itens 2 a 6 do portão de mutação, com criação sempre pausada e ativação em confirmação separada; (4) idioma. Foi adicionada também uma linha de roteamento para `meta-ads-mcp` e um ponteiro no item 1 do portão de mutação.
  - Em `ads/references/mcp-integration.md` foi acrescentada a linha do MCP oficial da Meta na tabela de evidências de primeira parte.
  - Em `ads/references/image-providers.md` foi acrescentado um aviso de que o script `scripts/generate_image.py` (e o núcleo Python de que depende) não acompanha esta distribuição.
  - Aplicado o diff do upstream entre `669c760` (13/07/2026) e `ac21644` (11/09/2026) nos arquivos `ads/SKILL.md`, 8 referências (`bidding-strategies`, `compliance-requirements`, `compliance`, `conversion-tracking`, `google-audit`, `mcp-integration`, `meta-ai-stack`, `platform-specs`) e nas skills `ads-create`, `ads-google`, `ads-meta`, `ads-microsoft` e `ads-plan`.
- **marketingskills:** nas 6 skills, o passo "verificar o contexto de marketing do produto" (`.agents/product-marketing.md`) foi trocado pela leitura dos arquivos de `contexto/` da pasta do usuário; as referências cruzadas a skills não incluídas foram removidas das descrições e das listas "Related Skills", e as referências a `ab-testing` e `ad-creative` passaram a apontar para `ads-test` e `ads-create`.
- **video-use:**
  - Instalação adaptada para uma skill que já mora na pasta do usuário (sem clonar em `~/Developer` nem criar link simbólico); `install.md` reescrito (uv, ffmpeg completo com suporte a legendas, chave do ElevenLabs, variantes para PowerShell, aviso de custo da transcrição); referências ao Manim removidas do `SKILL.md` e do `pyproject.toml`.
  - Correções nos scripts de `helpers/`: chave vazia no `.env` tratada como ausente; caminhos com aspas simples e unidades de disco do Windows nas legendas (a legenda é copiada para `_subs.srt` e o ffmpeg roda na pasta de trabalho); leitura e escrita de texto em UTF-8 (acentos em português no Windows); mensagens de erro do ffmpeg exibidas; verificação antecipada de que o ffmpeg tem o filtro `subtitles` (libass) com instrução de instalação.
  - `pyproject.toml`: removidas as dependências não utilizadas (`librosa`, `matplotlib`) e marcado como `package = false`; acrescentado o `uv.lock` gerado.
  - `SKILL.md`: receita para saída vertical 9:16, correção de uma frase sobre uma opção inexistente do `render.py` e aviso de que o Remotion exige licença paga para empresas com mais de 3 funcionários.
- **hyperframes:** a descrição e um aviso no início do `SKILL.md` foram ajustados para que a edição de filmagem gravada seja roteada para a skill `video-use`, ficando o HyperFrames para animações, overlays e vídeos gerados.

## Avisos adicionais

- Os textos integrais das licenças MIT e Apache-2.0 acompanham cada componente na sua respectiva pasta.
- As marcas Meta, Facebook, Instagram, WhatsApp, Google, YouTube, TikTok, LinkedIn, Microsoft, Amazon, Apple, Pinterest, Reddit, Snapchat, X, Claude, ChatGPT e ElevenLabs pertencem aos seus respectivos titulares. Este produto não é afiliado, patrocinado nem endossado por eles.

O material autoral deste produto — organização, curadoria, documentação, instalador, roteiro de entrevista, modelos de contexto e a skill `meta-ads-mcp` (guia de conexão e operação do MCP oficial da Meta Ads) — é © 2026 Augustus Dayrell / Dayrell AI — veja [LICENSE.md](LICENSE.md).
