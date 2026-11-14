# 📚 Catálogo — O Mapa da IA

**41 skills** e **23 sub-agents**, organizados por área. Cada nome aponta para a pasta com o conteúdo completo.

| Área | Skills |
|---|---|
| [Tráfego Pago](#tráfego-pago) | 32 |
| [Marketing](#marketing) | 6 |
| [Vídeo](#vídeo) | 2 |
| [Conexões](#conexões) | 1 |

🔑 = a skill precisa de uma conta, chave ou conexão externa (indicado na linha da skill). As demais funcionam sem nenhuma configuração extra.

## Tráfego Pago

A operação de anúncios da sua agência: diagnóstico de contas, planejamento de mídia, criativos, lançamento, testes, otimização, monitoramento e relatórios em 12 plataformas (Meta, Google, YouTube, TikTok, LinkedIn, Microsoft, Amazon, Apple, Pinterest, Reddit, Snapchat e X).

Origem: [claude-ads](https://github.com/AgriciDaniel/claude-ads) — licença MIT © Daniel Agrici (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`ads`](skills/ads/) | Operate professional paid advertising across Google, Meta, YouTube, LinkedIn, TikTok, Microsoft, Apple, Amazon, Reddit, Pinterest, Snapchat, and X. |
| [`ads-amazon`](skills/ads-amazon/) | Audit Amazon Ads profiles, regions, Sponsored Products, Sponsored Brands, Sponsored Display, DSP, portfolios, targeting, search terms, retail readiness, creative, budgets, ACOS, TACOS, reporting, and policy. |
| [`ads-apple`](skills/ads-apple/) | Audit Apple Ads measurement, AdServices and AdAttributionKit, campaign and keyword structure, Search Match, App Store placements, custom product pages, bidding, budgets, MMP reconciliation, and policy. |
| [`ads-attribution`](skills/ads-attribution/) | Audit cross-platform attribution, conversion definitions, reporting windows, GA4, AdServices and AdAttributionKit, MMPs, browser and server events, offline conversions, and platform reconciliation. |
| [`ads-audit`](skills/ads-audit/) | Run a source-grounded paid-advertising audit for one or more of Google, Meta, YouTube, LinkedIn, TikTok, Microsoft, Apple, Amazon, Reddit, Pinterest, Snapchat, and X. |
| [`ads-budget`](skills/ads-budget/) | Plan and review paid-media budgets, bidding, pacing, marginal return, forecasts, CPA, ROAS, MER, LTV:CAC, constraints, and allocation across supported platforms. |
| [`ads-competitor`](skills/ads-competitor/) | Research competitor paid-ad presence, messaging, creative, formats, landing pages, keyword and auction signals, transparent ad libraries, and strategic gaps across supported platforms. |
| [`ads-create`](skills/ads-create/) | Create source-grounded paid-ad campaign concepts, messaging, copy, creative briefs, and production plans from a validated brand profile, campaign objective, platform requirements, and optional audit evidence. |
| [`ads-creative`](skills/ads-creative/) | Audit paid-ad copy, images, video, hooks, concepts, format coverage, platform-native fit, message match, creative fatigue, accessibility, and policy across supported platforms. |
| [`ads-dna`](skills/ads-dna/) | Extract a public-safe brand and offer profile for paid advertising from an authorized website and operator input. |
| [`ads-generate`](skills/ads-generate/) 🔑 | Generate paid-ad image assets from a validated creative brief and brand profile using an explicitly configured image provider. **(🔑 requer um provedor de geração de imagens configurado)** |
| [`ads-google`](skills/ads-google/) | Audit Google Ads measurement, Search, Shopping, Performance Max, Demand Gen, YouTube-linked inventory, keywords and search terms, negative-keyword generation or review, creative assets, bidding, budgets, settings,… |
| [`ads-landing`](skills/ads-landing/) | Audit paid-ad landing pages for message match, mobile experience, performance, accessibility, trust, forms, consent, tracking, security, and conversion friction. |
| [`ads-launch`](skills/ads-launch/) | Draft or explicitly apply a paid-ad campaign launch through Claude Ads capability-gated adapters. |
| [`ads-linkedin`](skills/ads-linkedin/) | Audit LinkedIn Ads measurement, Insight Tag and conversions, professional audiences, lead generation, ABM, creative, bidding, budgets, pacing, automation, and policy. |
| [`ads-math`](skills/ads-math/) | Calculate and model paid-media CPA, CPL, CPC, CPM, ROAS, MER, break-even targets, contribution margin, LTV:CAC, impression-share opportunity, budgets, forecasts, and experiment economics. |
| [`ads-meta`](skills/ads-meta/) | Audit Meta Ads measurement, Pixel and Conversions API, attribution, Facebook and Instagram creative, audiences, placements, automation, budgets, account structure, and policy. |
| [`ads-microsoft`](skills/ads-microsoft/) | Audit Microsoft Advertising measurement, UET, search and audience campaigns, Google imports, syndication, keywords, creative, bidding, budgets, Copilot inventory, and policy. |
| [`ads-monitor`](skills/ads-monitor/) | Monitor paid-ad account pacing, delivery, performance, creative fatigue, tracking, policy, and data quality across supported platforms. |
| [`ads-optimize`](skills/ads-optimize/) | Diagnose and draft or explicitly apply paid-ad optimizations using evidence, financial constraints, experiments, and capability-gated adapters. |
| [`ads-photoshoot`](skills/ads-photoshoot/) 🔑 | Generate rights-cleared paid-ad product photography variants from an authorized source image and validated brand profile. **(🔑 requer um provedor de geração de imagens configurado)** |
| [`ads-pinterest`](skills/ads-pinterest/) | Audit Pinterest Ads measurement, Pinterest Tag and Conversions API, catalog and shopping readiness, visual creative, audiences, Performance+ intent, budgets, brand safety, and reporting. |
| [`ads-plan`](skills/ads-plan/) | Create a professional paid-advertising strategy covering objectives, economics, platform selection, campaign architecture, audiences, budget, creative, measurement, experiments, governance, rollout, and reporting. |
| [`ads-reddit`](skills/ads-reddit/) | Audit Reddit Ads measurement, campaign structure, community and interest targeting, creative-native fit, catalog advertising, budgets, brand safety, and reporting. |
| [`ads-report`](skills/ads-report/) | Render Markdown, HTML, or PDF paid-advertising reports from a validated Claude Ads JSON run bundle. |
| [`ads-server-side-tracking`](skills/ads-server-side-tracking/) | Audit server-side paid-media measurement including server-side tag management, platform conversion APIs, event taxonomy, browser/server deduplication, consent, hashing, data quality, observability, and privacy. |
| [`ads-setup`](skills/ads-setup/) | Set up a paid-media client, brand, account, data-source, privacy, and mutation-guardrail profile for Claude Ads. |
| [`ads-snapchat`](skills/ads-snapchat/) | Audit Snapchat Ads measurement, Snap Pixel and Conversions API, mobile and app campaigns, creative, AR and catalog formats, audiences, budgets, brand safety, and reporting. |
| [`ads-test`](skills/ads-test/) | Design and evaluate paid-ad experiments with hypotheses, randomization units, sample-size and duration assumptions, guardrails, platform experiment tools, analysis, and decision rules. |
| [`ads-tiktok`](skills/ads-tiktok/) | Audit TikTok Ads measurement, Pixel and Events API, mobile-first creative, audiences, Smart+, Shop and commerce campaigns, bidding, budgets, pacing, attribution, and policy. |
| [`ads-x`](skills/ads-x/) | Audit X Ads measurement, X Pixel and Conversions API, campaign objectives, keyword and conversation targeting, creative, budgets, brand safety, app measurement, and reporting. |
| [`ads-youtube`](skills/ads-youtube/) | Audit YouTube Ads campaign setup, video and Demand Gen inventory, Shorts, in-stream, CTV, creative, audiences, brand safety, bidding, and measurement. |

## Marketing

O apoio de marketing da agência: texto de páginas de venda, edição de texto, redes sociais, pesquisa com clientes, psicologia de marketing e otimização de conversão (CRO). Trabalham em cima do seu contexto da empresa.

Origem: [marketingskills](https://github.com/coreyhaines31/marketingskills) — licença MIT © Corey Haines (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`copy-editing`](skills/copy-editing/) | When the user wants to edit, review, or improve existing marketing copy, or refresh outdated content. |
| [`copywriting`](skills/copywriting/) | When the user wants to write, rewrite, or improve marketing copy for any page — including homepage, landing pages, pricing pages, feature pages, about pages, or product pages. |
| [`cro`](skills/cro/) | When the user wants to optimize, improve, or increase conversions on any marketing page or form — including homepage, landing pages, pricing pages, feature pages, lead capture forms, or contact forms. |
| [`customer-research`](skills/customer-research/) | When the user wants to conduct, analyze, or synthesize customer research. |
| [`marketing-psychology`](skills/marketing-psychology/) | When the user wants to apply psychological principles, mental models, or behavioral science to marketing. |
| [`social`](skills/social/) | When the user wants help creating, scheduling, or optimizing social media content for LinkedIn, Twitter/X, Instagram, TikTok, Facebook, or other platforms, or wants to do social listening and engagement triage. |

## Vídeo

O editor de vídeo da sua agência: corta falas e pausas, corrige cor, queima legendas e cria animações e motion graphics a partir dos seus vídeos brutos — só conversando.

Origem: [video-use](https://github.com/browser-use/video-use) e [hyperframes](https://github.com/heygen-com/hyperframes) — licença MIT © Browser Use (video-use) · Apache-2.0 © HeyGen (hyperframes) (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`hyperframes`](skills/hyperframes/) | In O Mapa da IA, cutting, cleaning up, color grading or captioning footage the user recorded belongs to the `video-use` skill; use this one for generated motion graphics, animated overlays, title cards and videos… |
| [`video-use`](skills/video-use/) 🔑 | Edit any video by conversation. Transcribe, cut, color grade, generate overlay animations, burn subtitles — for talking heads, montages, tutorials, travel, interviews. **(🔑 requer programas no computador (ffmpeg, Python) e uma chave do ElevenLabs para transcrever — a IA instala e guia)** |

## Conexões

Guias para ligar a IA às contas de anúncios de verdade, com um protocolo de segurança para ler relatórios, criar campanhas pausadas e ativar só com a sua aprovação.

Origem: **O Mapa da IA** — licença autoral © 2026 Dayrell AI.

| Skill | O que faz |
|---|---|
| [`meta-ads-mcp`](skills/meta-ads-mcp/) 🔑 | Guia para conectar o Meta Ads (Facebook e Instagram) à IA pelo MCP oficial da Meta e operar a conta com segurança: testar a conexão, definir regras de segurança na Meta, ler relatórios, criar campanhas pausadas,… **(🔑 requer uma conta de anúncios da Meta e a conexão autorizada por você (guiada passo a passo))** |

## Sub-agents (Claude Code)

Origem: [claude-ads](https://github.com/AgriciDaniel/claude-ads) — MIT © Daniel Agrici. Instalados em `.claude/agents/` da sua pasta junto com o pack Tráfego Pago; são acionados automaticamente pelas skills de ads ou sob demanda (funcionam no Claude Code).

| Agent | O que faz |
|---|---|
| [`audit-amazon`](agents/audit-amazon.md) | Amazon Ads evidence and controls specialist. |
| [`audit-apple`](agents/audit-apple.md) | Apple Ads evidence and controls specialist. |
| [`audit-budget`](agents/audit-budget.md) | Budget and finance specialist. Returns schema-valid findings covering budget sufficiency, pacing, bids, marginal return, MER, CPA, ROAS, LTV:CAC, experiments, and allocation tradeoffs. |
| [`audit-creative`](agents/audit-creative.md) | Cross-platform creative specialist. Returns schema-valid findings covering creative fit, concept diversity, fatigue, format coverage, message match, and evidence-backed refresh recommendations. |
| [`audit-google`](agents/audit-google.md) | Google Ads evidence and controls specialist. |
| [`audit-linkedin`](agents/audit-linkedin.md) | LinkedIn Ads evidence and controls specialist. |
| [`audit-meta`](agents/audit-meta.md) | Meta Ads evidence and controls specialist. |
| [`audit-microsoft`](agents/audit-microsoft.md) | Microsoft Advertising evidence and controls specialist. |
| [`audit-pinterest`](agents/audit-pinterest.md) | Pinterest Ads evidence and controls specialist. |
| [`audit-policy-compliance`](agents/audit-policy-compliance.md) | Platform policy specialist. Returns schema-valid findings covering platform eligibility, regulated categories, creative and targeting policy, deprecations, brand safety, and account-enforcement risk. |
| [`audit-reddit`](agents/audit-reddit.md) | Reddit Ads evidence and controls specialist. |
| [`audit-regulatory-compliance`](agents/audit-regulatory-compliance.md) | Regulatory and privacy specialist. Returns schema-valid findings covering applicable privacy, disclosure, consent, data-processing, consumer-protection, AI-advertising, and account-mutation governance obligations. |
| [`audit-snapchat`](agents/audit-snapchat.md) | Snapchat Ads evidence and controls specialist. |
| [`audit-tiktok`](agents/audit-tiktok.md) | TikTok Ads evidence and controls specialist. |
| [`audit-tracking`](agents/audit-tracking.md) | Tracking and attribution specialist. Returns schema-valid findings covering conversion taxonomy, tags and pixels, server-side events, deduplication, consent, MMPs, attribution windows, and cross-platform reconciliation. |
| [`audit-x`](agents/audit-x.md) | X Ads evidence and controls specialist. Returns schema-valid findings for website and app measurement, objectives, keyword and conversation targeting, creative, bidding, placements, brand safety, and account eligibility. |
| [`audit-youtube`](agents/audit-youtube.md) | YouTube Ads evidence and controls specialist. |
| [`copy-writer`](agents/copy-writer.md) | Bounded paid-media copy worker. Returns substantiated, current-spec-validated copy candidates to the conductor without writing canonical artifacts. |
| [`creative-strategist`](agents/creative-strategist.md) | Bounded paid-media concept worker. Returns source-labelled campaign-brief candidates to the conductor without writing canonical artifacts. |
| [`format-adapter`](agents/format-adapter.md) | Bounded creative-format verification worker. |
| [`research-worker`](agents/research-worker.md) | Paid-media research worker for one bounded platform, policy, API, issue, pull-request, or repository slice. |
| [`source-verifier`](agents/source-verifier.md) | Adversarial source and claim verifier for paid-media facts, thresholds, policies, APIs, benchmarks, and repository evidence. |
| [`visual-designer`](agents/visual-designer.md) | Bounded provider-neutral visual candidate worker. |

---

Atribuições completas e licenças: [TERCEIROS.md](TERCEIROS.md).
