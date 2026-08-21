# 📚 Catálogo — O Mapa da IA

**159 skills** e **18 sub-agents**, organizados por área. Cada nome aponta para a pasta com o conteúdo completo.

| Área | Skills |
|---|---|
| [SEO](#seo) | 31 |
| [Marketing](#marketing) | 44 |
| [Documentos & Escritório](#documentos-escrit-rio) | 4 |
| [Design](#design) | 2 |
| [Vídeo & Motion](#v-deo-motion) | 1 |
| [Finanças Empresariais](#finan-as-empresariais) | 18 |
| [Mercado Financeiro](#mercado-financeiro) | 46 |
| [Produtividade & Criação](#produtividade-cria-o) | 13 |

🔑 = a skill usa um serviço externo que exige conta/chave de API (indicado na descrição). Todas as demais funcionam sem nenhuma configuração extra.

## SEO

Origem: [claude-seo](https://github.com/AgriciDaniel/claude-seo) — licença MIT © Daniel Agrici (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`seo`](skills/seo/) | Comprehensive SEO analysis for any website or business type. |
| [`seo-ahrefs`](skills/seo-ahrefs/) 🔑 | Ahrefs API analyst (extension). Reads referring domains, backlinks, organic keywords, and content explorer data via the tested @ahrefs/mcp@0.0.11 server. **(🔑 requer Ahrefs (pago))** |
| [`seo-audit`](skills/seo-audit/) | Full website SEO audit with parallel subagent delegation. |
| [`seo-backlinks`](skills/seo-backlinks/) | Backlink profile analysis: referring domains, anchor text distribution, toxic link detection, competitor gap analysis. |
| [`seo-bing`](skills/seo-bing/) 🔑 | Bing Webmaster Tools + IndexNow extension. **(🔑 requer credenciais Bing Webmaster (grátis))** |
| [`seo-cluster`](skills/seo-cluster/) | SERP-based semantic topic clustering for content architecture planning. |
| [`seo-competitor-pages`](skills/seo-competitor-pages/) | Generate SEO-optimized competitor comparison and alternatives pages. |
| [`seo-content`](skills/seo-content/) | Content quality and E-E-A-T analysis with AI citation readiness assessment. |
| [`seo-content-brief`](skills/seo-content-brief/) | Generate competitive SEO content briefs with per-section word counts, competitor scoring, keyword density guidance, and page-type templates. |
| [`seo-dataforseo`](skills/seo-dataforseo/) 🔑 | Live SEO data via DataForSEO MCP server: SERP analysis, keyword research (volume, difficulty, intent, trends), backlink profiles, on-page analysis, competitor and content analysis, business listings, AI visibility… **(🔑 requer DataForSEO (pago))** |
| [`seo-drift`](skills/seo-drift/) | SEO drift monitoring: capture baselines of SEO-critical elements, detect changes, and track regressions over time. |
| [`seo-ecommerce`](skills/seo-ecommerce/) | E-commerce SEO analysis: Google Shopping visibility, Amazon marketplace intelligence, product schema validation, competitor pricing analysis, and marketplace keyword gaps. |
| [`seo-firecrawl`](skills/seo-firecrawl/) 🔑 | Full-site crawling, scraping, and site mapping via Firecrawl MCP. **(🔑 requer Firecrawl (freemium))** |
| [`seo-flow`](skills/seo-flow/) | FLOW framework integration: evidence-led SEO using the Find → Leverage → Optimize → Win loop. |
| [`seo-geo`](skills/seo-geo/) | Optimize content for AI Overviews (formerly SGE), ChatGPT web search, Perplexity, and other AI-powered search experiences. |
| [`seo-google`](skills/seo-google/) 🔑 | Google SEO APIs: Search Console (Search Analytics, URL Inspection, Sitemaps), PageSpeed Insights v5, CrUX field data with 25-week history, Indexing API v3, and GA4 organic traffic. **(🔑 requer credenciais Google (grátis))** |
| [`seo-hreflang`](skills/seo-hreflang/) | Hreflang and international SEO audit, validation, and generation. |
| [`seo-image-gen`](skills/seo-image-gen/) 🔑 | AI image generation for SEO assets: OG/social preview images, blog hero images, schema images, product photography, infographics. **(🔑 requer API do Google Gemini)** |
| [`seo-images`](skills/seo-images/) | Image optimization analysis for SEO and performance. |
| [`seo-local`](skills/seo-local/) | Local SEO analysis covering Google Business Profile optimization, NAP consistency, citation health, review signals, local schema markup, location page quality, multi-location SEO, and industry-specific recommendations. |
| [`seo-maps`](skills/seo-maps/) | Maps intelligence for local SEO: geo-grid rank tracking, GBP profile auditing via API, review intelligence across Google/Tripadvisor/Trustpilot, cross-platform NAP verification, competitor radius mapping, and… |
| [`seo-page`](skills/seo-page/) | Deep single-page SEO analysis covering on-page elements, content quality, technical meta tags, schema, images, and performance. |
| [`seo-plan`](skills/seo-plan/) | Strategic SEO planning for new or existing websites. |
| [`seo-profound`](skills/seo-profound/) 🔑 | Profound LLM citation tracker (extension). **(🔑 requer Profound (pago))** |
| [`seo-programmatic`](skills/seo-programmatic/) | Programmatic SEO planning and analysis for pages generated at scale from data sources. |
| [`seo-schema`](skills/seo-schema/) | Detect, validate, and generate Schema.org structured data. |
| [`seo-seranking`](skills/seo-seranking/) 🔑 | SE Ranking AI visibility analyst (extension). **(🔑 requer SE Ranking (pago))** |
| [`seo-sitemap`](skills/seo-sitemap/) | Analyze existing XML sitemaps or generate new ones with industry templates. |
| [`seo-sxo`](skills/seo-sxo/) | Search Experience Optimization: reads Google SERPs backwards to detect page-type mismatches, derives user stories from search intent signals, and scores pages from multiple persona perspectives. |
| [`seo-technical`](skills/seo-technical/) | Technical SEO audit across 9 categories: crawlability, indexability, security, URL structure, mobile, Core Web Vitals, structured data, JavaScript rendering, and IndexNow protocol. |
| [`seo-unlighthouse`](skills/seo-unlighthouse/) | Multi-page Lighthouse audit via the MIT-licensed Unlighthouse CLI. |

## Marketing

Origem: [marketingskills](https://github.com/coreyhaines31/marketingskills) — licença MIT © Corey Haines (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`ab-testing`](skills/ab-testing/) | When the user wants to plan, design, or implement an A/B test or experiment, or build a growth experimentation program. |
| [`ad-creative`](skills/ad-creative/) | When the user wants to generate, iterate, or scale ad creative — headlines, descriptions, primary text, or full ad variations — for any paid advertising platform. |
| [`ads`](skills/ads/) | When the user wants help with paid advertising campaigns on Google Ads, Meta (Facebook/Instagram), LinkedIn, Twitter/X, or other ad platforms. |
| [`analytics`](skills/analytics/) | When the user wants to set up, improve, or audit analytics tracking and measurement. |
| [`aso`](skills/aso/) | When the user wants to audit or optimize an App Store or Google Play listing. |
| [`attribution`](skills/attribution/) | When the user wants to figure out which marketing actually drives conversions and revenue, choose or interpret an attribution model, or reconcile conflicting numbers across tools. |
| [`churn-prevention`](skills/churn-prevention/) | When the user wants to reduce churn, build cancellation flows, set up save offers, recover failed payments, or implement retention strategies. |
| [`co-marketing`](skills/co-marketing/) | When the user wants to find co-marketing partners, plan joint campaigns, or brainstorm partnership opportunities. |
| [`cold-email`](skills/cold-email/) | Write B2B cold emails and follow-up sequences that get replies. |
| [`community-marketing`](skills/community-marketing/) | Build and leverage online communities to drive product growth and brand loyalty. |
| [`competitor-profiling`](skills/competitor-profiling/) | When the user wants to research, profile, or analyze competitors from their URLs. |
| [`content-strategy`](skills/content-strategy/) | When the user wants to plan a content strategy, decide what content to create, or figure out what topics to cover. |
| [`copy-editing`](skills/copy-editing/) | When the user wants to edit, review, or improve existing marketing copy, or refresh outdated content. |
| [`copywriting`](skills/copywriting/) | When the user wants to write, rewrite, or improve marketing copy for any page — including homepage, landing pages, pricing pages, feature pages, about pages, or product pages. |
| [`cro`](skills/cro/) | When the user wants to optimize, improve, or increase conversions on any marketing page or form — including homepage, landing pages, pricing pages, feature pages, lead capture forms, or contact forms. |
| [`customer-research`](skills/customer-research/) | When the user wants to conduct, analyze, or synthesize customer research. |
| [`directory-submissions`](skills/directory-submissions/) | When the user wants to submit their product to startup, SaaS, AI, agent, MCP, no-code, or review directories for backlinks, domain rating, and discovery. |
| [`emails`](skills/emails/) | When the user wants to create or optimize an email sequence, drip campaign, automated email flow, or lifecycle email program. |
| [`free-tools`](skills/free-tools/) | When the user wants to plan, evaluate, or build a free tool for marketing purposes — lead generation, SEO value, or brand awareness. |
| [`image`](skills/image/) | When the user wants to create, generate, edit, or optimize images for marketing — blog heroes, social graphics, product mockups, profile banners, listing visuals, or brand assets. |
| [`influencer-marketing`](skills/influencer-marketing/) | When the user wants to run influencer, creator, or ambassador partnerships to promote their product — finding and vetting partners, structuring deals, briefing creators, disclosure compliance, and measuring ROI. |
| [`launch`](skills/launch/) | When the user wants to plan a product launch, feature announcement, or release strategy. |
| [`lead-magnets`](skills/lead-magnets/) | When the user wants to create, plan, or optimize a lead magnet for email capture or lead generation. |
| [`marketing-council`](skills/marketing-council/) | When the user wants multiple expert perspectives on a marketing question — a simulated board of advisors staffed by legendary marketers (Seth Godin, David Ogilvy, Eugene Schwartz, April Dunford, Rory Sutherland, Alex… |
| [`marketing-ideas`](skills/marketing-ideas/) | When the user needs marketing ideas, inspiration, or strategies for their SaaS or software product. |
| [`marketing-loops`](skills/marketing-loops/) | When the user wants to set up a recurring, self-running marketing workflow — a repeatable loop an AI agent runs on a cadence (weekly, daily, on a trigger) rather than a one-off task. |
| [`marketing-plan`](skills/marketing-plan/) | When the user needs a comprehensive marketing plan for a client, a company they advise, or their own product. |
| [`marketing-psychology`](skills/marketing-psychology/) | When the user wants to apply psychological principles, mental models, or behavioral science to marketing. |
| [`offers`](skills/offers/) | When the user wants to design, construct, or improve an offer — the thing they actually sell — including value framing, bonus stacking, guarantee design, scarcity/urgency, naming, and payment structure. |
| [`onboarding`](skills/onboarding/) | When the user wants to optimize post-signup onboarding, user activation, first-run experience, or time-to-value. |
| [`paywalls`](skills/paywalls/) | When the user wants to create or optimize in-app paywalls, upgrade screens, upsell modals, or feature gates. |
| [`popups`](skills/popups/) | When the user wants to create or optimize popups, modals, overlays, slide-ins, or banners for conversion purposes. |
| [`pricing`](skills/pricing/) | When the user wants help with pricing decisions, packaging, or monetization strategy. |
| [`product-marketing`](skills/product-marketing/) | When the user wants to create or update their product marketing context document. |
| [`prospecting`](skills/prospecting/) | When the user wants to find, qualify, and build a list of prospects to reach out to — across B2B SaaS, general B2B, or local small businesses. |
| [`public-relations`](skills/public-relations/) | When the user wants help with public relations, earned media, press coverage, journalist outreach, or media strategy (not pull requests). |
| [`referrals`](skills/referrals/) | When the user wants to create, optimize, or analyze a referral program, affiliate program, or word-of-mouth strategy. |
| [`revops`](skills/revops/) | When the user wants help with revenue operations, lead lifecycle management, or marketing-to-sales handoff processes. |
| [`sales-enablement`](skills/sales-enablement/) | When the user wants to create sales collateral, pitch decks, one-pagers, objection handling docs, or demo scripts. |
| [`signup`](skills/signup/) | When the user wants to optimize signup, registration, account creation, or trial activation flows. |
| [`site-architecture`](skills/site-architecture/) | When the user wants to plan, map, or restructure their website's page hierarchy, navigation, URL structure, or internal linking. |
| [`sms`](skills/sms/) | When the user wants to plan, build, or optimize SMS or MMS marketing — including welcome flows, abandoned cart texts, post-purchase, win-back, promotional sends, or transactional/auth SMS. |
| [`social`](skills/social/) | When the user wants help creating, scheduling, or optimizing social media content for LinkedIn, Twitter/X, Instagram, TikTok, Facebook, or other platforms, or wants to do social listening and engagement triage. |
| [`video`](skills/video/) | When the user wants to create, generate, or produce video content using AI tools or programmatic frameworks. |

## Documentos & Escritório

Origem: **O Mapa da IA** (suíte Studio) — licença autoral © 2026 Dayrell AI.

| Skill | O que faz |
|---|---|
| [`docx-studio`](skills/docx-studio/) | Cria e edita documentos Word (.docx) de verdade — relatórios, contratos, propostas, ofícios, currículos — com formatação profissional, tabelas, imagens, cabeçalhos e sumário. |
| [`pdf-studio`](skills/pdf-studio/) | Gera, lê e manipula arquivos PDF — extrai texto e tabelas, junta/divide/gira páginas, preenche formulários, aplica marca d'água e senha, e cria PDFs novos com layout profissional (relatórios, recibos, e-books). |
| [`pptx-studio`](skills/pptx-studio/) | Cria e edita apresentações PowerPoint (.pptx) reais — decks comerciais, aulas, relatórios executivos, pitches — com layout 16:9, paleta consistente, gráficos e notas do apresentador. |
| [`xlsx-studio`](skills/xlsx-studio/) | Cria e edita planilhas Excel (.xlsx) reais — relatórios financeiros, dashboards, controles, orçamentos — com fórmulas, formatação condicional, gráficos, filtros e congelamento de painéis. |

## Design

Origem: [emilkowalski/skills](https://github.com/emilkowalski/skills) — licença MIT © Emil Kowalski (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`apple-design`](skills/apple-design/) | Apple's approach to interface design and fluid, physical motion, translated for the web. |
| [`emil-design-eng`](skills/emil-design-eng/) | This skill encodes Emil Kowalski's philosophy on UI polish, component design, animation decisions, and the invisible details that make software feel great. |

## Vídeo & Motion

Origem: [hyperframes](https://github.com/heygen-com/hyperframes) — licença Apache-2.0 © HeyGen (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`hyperframes`](skills/hyperframes/) | Mandatory entry point: read this first for any request to make, create, edit, animate, or render a video, animation, or motion graphic, including a promo, explainer, captioned clip, title card, overlay, slideshow or… |

## Finanças Empresariais

Para gerir e apresentar o próprio negócio: planejamento, valuation, unit economics, pitch.

Origem: [anthropics/financial-services](https://github.com/anthropics/financial-services) — licença Apache-2.0 © Anthropic (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`3-statement-model`](skills/3-statement-model/) | Complete, populate and fill out 3-statement financial model templates (Income Statement, Balance Sheet, Cash Flow Statement) . |
| [`ai-readiness`](skills/ai-readiness/) | Scan the portfolio for the highest-leverage AI opportunities and rank where to deploy operating-partner time. |
| [`audit-xls`](skills/audit-xls/) | Audit a spreadsheet for formula accuracy, errors, and common mistakes. |
| [`clean-data-xls`](skills/clean-data-xls/) | Clean up messy spreadsheet data — trim whitespace, fix inconsistent casing, convert numbers-stored-as-text, standardize dates, remove duplicates, and flag mixed-type columns. |
| [`client-report`](skills/client-report/) | Generate professional client-facing performance reports with portfolio returns, allocation breakdowns, and market commentary. |
| [`competitive-analysis`](skills/competitive-analysis/) | Framework for building competitive landscape decks — market positioning, competitor deep-dives, comparative analysis, strategic synthesis. |
| [`comps-analysis`](skills/comps-analysis/) | Build institutional-grade comparable company analyses with operating metrics, valuation multiples, and statistical benchmarking in Excel/spreadsheet format. |
| [`dcf-model`](skills/dcf-model/) | Real DCF (Discounted Cash Flow) model creation for equity valuation. |
| [`financial-plan`](skills/financial-plan/) | Build or update a comprehensive financial plan covering retirement projections, education funding, estate planning, and cash flow analysis. |
| [`funding-digest`](skills/funding-digest/) | Generate a polished one-page PowerPoint slide summarizing key takeaways from recent funding rounds and notable capital markets activity across a user's watched sectors or companies. |
| [`investment-proposal`](skills/investment-proposal/) | Create professional investment proposals for prospective clients. |
| [`pitch-deck`](skills/pitch-deck/) | Populates investment banking pitch deck templates with data from source files. |
| [`ppt-template-creator`](skills/ppt-template-creator/) | Creates self-contained PPT template SKILLS (not presentations) from user-provided PowerPoint templates. |
| [`pptx-author`](skills/pptx-author/) | Produce a .pptx file on disk (headless) instead of driving a live PowerPoint document — for managed-agent sessions with no open Office app. |
| [`tear-sheet`](skills/tear-sheet/) | Generate professional company tear sheets using S&P Capital IQ data via the Kensho LLM-ready API MCP server. |
| [`unit-economics`](skills/unit-economics/) | Analyze unit economics for PE targets — ARR cohorts, LTV/CAC, net retention, payback periods, revenue quality, and margin waterfall. |
| [`variance-commentary`](skills/variance-commentary/) | Write flux commentary for every P&L and balance-sheet line over threshold — current vs prior period and vs budget, with the driver explained from underlying activity. |
| [`xlsx-author`](skills/xlsx-author/) | Produce a .xlsx file on disk (headless) instead of driving a live Excel workbook — for managed-agent sessions with no open Office app. |

## Mercado Financeiro

Para profissionais de bancos, fundos, M&A e research — conteúdo avançado.

Origem: [anthropics/financial-services](https://github.com/anthropics/financial-services) — licença Apache-2.0 © Anthropic (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`accrual-schedule`](skills/accrual-schedule/) | Build the period-end accrual schedule — for each accrual, compute the entry, cite the support, and draft the JE. |
| [`bond-futures-basis`](skills/bond-futures-basis/) | Analyze the bond futures basis by pricing futures, identifying the cheapest-to-deliver, and comparing with yield curves to assess delivery option value and basis trading opportunities. |
| [`bond-relative-value`](skills/bond-relative-value/) | Perform relative value analysis on bonds by combining pricing, yield curve context, credit spreads, and scenario stress testing. |
| [`break-trace`](skills/break-trace/) | Root-cause a reconciliation break to its source transaction or posting — follow the audit trail from the break row back to the originating entry on each side and state what differs and why. |
| [`buyer-list`](skills/buyer-list/) | Build and organize a universe of potential acquirers for sell-side M&A processes. |
| [`catalyst-calendar`](skills/catalyst-calendar/) | Build and maintain a calendar of upcoming catalysts across a coverage universe — earnings dates, conferences, product launches, regulatory decisions, and macro events. |
| [`cim-builder`](skills/cim-builder/) | Structure and draft a Confidential Information Memorandum for sell-side M&A processes. |
| [`client-review`](skills/client-review/) | Prepare for client review meetings with portfolio performance summary, allocation analysis, talking points, and action items. |
| [`datapack-builder`](skills/datapack-builder/) | Build professional financial services data packs from various sources including CIMs, offering memorandums, SEC filings, web search, or MCP servers. |
| [`dd-checklist`](skills/dd-checklist/) | Generate and track comprehensive due diligence checklists tailored to the target company's sector, deal type, and complexity. |
| [`dd-meeting-prep`](skills/dd-meeting-prep/) | Prepare for due diligence meetings — management presentations, expert network calls, customer references, and advisor sessions. |
| [`deal-screening`](skills/deal-screening/) | Quickly screen inbound deal flow — CIMs, teasers, and broker materials — against the fund's investment criteria. |
| [`deal-sourcing`](skills/deal-sourcing/) | PE deal sourcing workflow — discover target companies, check CRM for existing relationships, and draft personalized founder outreach emails. |
| [`deal-tracker`](skills/deal-tracker/) | Track multiple live deals with milestones, deadlines, action items, and status updates. |
| [`deck-refresh`](skills/deck-refresh/) | Updates a presentation with new numbers — quarterly refreshes, earnings updates, comp rolls, rebased market data. |
| [`earnings-analysis`](skills/earnings-analysis/) | Create professional equity research earnings update reports (8-12 pages, 3,000-5,000 words) analyzing quarterly results for companies already under coverage. |
| [`earnings-preview`](skills/earnings-preview/) | Build pre-earnings analysis with estimate models, scenario frameworks, and key metrics to watch. |
| [`equity-research`](skills/equity-research/) | Generate comprehensive equity research snapshots combining analyst consensus estimates, company fundamentals, historical prices, and macroeconomic context. |
| [`fixed-income-portfolio`](skills/fixed-income-portfolio/) | Review fixed income portfolios by pricing multiple bonds, retrieving reference data, analyzing cashflows, and running scenario analysis. |
| [`fx-carry-trade`](skills/fx-carry-trade/) | Evaluate FX carry trade opportunities by combining spot rates, forward points, interest rate differentials, volatility surface analysis, and historical price trends. |
| [`gl-recon`](skills/gl-recon/) | Reconcile general ledger to subledger for a trade date or period — match at the position or transaction level, surface breaks, and classify each break by likely cause. |
| [`ib-check-deck`](skills/ib-check-deck/) | Investment banking presentation quality checker. |
| [`ic-memo`](skills/ic-memo/) | Draft a structured investment committee memo for PE deal approval. |
| [`idea-generation`](skills/idea-generation/) | Systematic stock screening and investment idea sourcing. |
| [`initiating-coverage`](skills/initiating-coverage/) | Create institutional-quality equity research initiation reports through a 5-task workflow. |
| [`kyc-doc-parse`](skills/kyc-doc-parse/) | Parse an investor or client onboarding packet into structured KYC fields — identity, ownership, control, source of funds, and document inventory. |
| [`kyc-rules`](skills/kyc-rules/) | Apply the firm's KYC/AML rules grid to a parsed onboarding record — assign a risk rating, list every rule outcome with the rule cited, and flag what's missing or escalation-worthy. |
| [`lbo-model`](skills/lbo-model/) | This skill should be used when completing LBO (Leveraged Buyout) model templates in Excel for private equity transactions, deal materials, or investment committee presentations. |
| [`macro-rates-monitor`](skills/macro-rates-monitor/) | Build macroeconomic and rates dashboards combining macro indicators, yield curves, inflation breakevens, and swap rates. |
| [`merger-model`](skills/merger-model/) | Build accretion/dilution analysis for M&A transactions. |
| [`model-update`](skills/model-update/) | Update financial models with new data — quarterly earnings, management guidance, macro changes, or revised assumptions. |
| [`morning-note`](skills/morning-note/) | Draft concise morning meeting notes summarizing overnight developments, trade ideas, and key events for coverage stocks. |
| [`nav-tieout`](skills/nav-tieout/) | Tie an LP statement to the fund's NAV pack — recompute the LP's capital account from the NAV components and flag any line that doesn't agree. |
| [`option-vol-analysis`](skills/option-vol-analysis/) | Analyze option volatility by combining vol surface data, option pricing with Greeks, and historical price data to assess implied vs realized volatility. |
| [`portfolio-monitoring`](skills/portfolio-monitoring/) | Track and analyze portfolio company performance against plan. |
| [`portfolio-rebalance`](skills/portfolio-rebalance/) | Analyze portfolio allocation drift and generate rebalancing trade recommendations across accounts. |
| [`process-letter`](skills/process-letter/) | Draft process letters and bid instructions for sell-side M&A processes. |
| [`returns-analysis`](skills/returns-analysis/) | Build quick IRR/MOIC sensitivity tables for PE deal evaluation. |
| [`roll-forward`](skills/roll-forward/) | Build a roll-forward schedule for a balance-sheet account — beginning balance plus activity less reversals equals ending balance, with each component tied to GL. |
| [`sector-overview`](skills/sector-overview/) | Create comprehensive industry and sector landscape reports covering market dynamics, competitive positioning, key players, and thematic trends. |
| [`strip-profile`](skills/strip-profile/) | Creates professional investment banking strip profiles (company profiles) for pitch books, deal materials, and client presentations. |
| [`swap-curve-strategy`](skills/swap-curve-strategy/) | Analyze the interest rate swap curve by pricing swaps at multiple tenors, overlaying government and inflation curves, and identifying curve trade opportunities. |
| [`tax-loss-harvesting`](skills/tax-loss-harvesting/) | Identify tax-loss harvesting opportunities across taxable accounts. |
| [`teaser`](skills/teaser/) | Draft anonymous one-page company teasers for sell-side M&A processes. |
| [`thesis-tracker`](skills/thesis-tracker/) | Maintain and update investment theses for portfolio positions and watchlist names. |
| [`value-creation-plan`](skills/value-creation-plan/) | Structure post-acquisition value creation plans with revenue, cost, and operational levers mapped to an EBITDA bridge. |

## Produtividade & Criação

Origem: [anthropics/skills](https://github.com/anthropics/skills) — licença Apache-2.0 © Anthropic (mantida na pasta de cada skill).

| Skill | O que faz |
|---|---|
| [`algorithmic-art`](skills/algorithmic-art/) | Creating algorithmic art using p5.js with seeded randomness and interactive parameter exploration. |
| [`brand-guidelines`](skills/brand-guidelines/) | Applies Anthropic's official brand colors and typography to any sort of artifact that may benefit from having Anthropic's look-and-feel. |
| [`canvas-design`](skills/canvas-design/) | Create beautiful visual art in .png and .pdf documents using design philosophy. |
| [`claude-api`](skills/claude-api/) | Reference for the Claude API / Anthropic SDK — model ids, pricing, params, streaming, tool use, MCP, agents, caching, token counting, model migration. |
| [`discernment-nudge`](skills/discernment-nudge/) | After you give a substantive answer or draft that the user may act on — advice or recommendations, drafted artifacts such as goals, plans, pitches, proposals, or emails, estimates or projections, analysis or… |
| [`frontend-design`](skills/frontend-design/) | Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one. |
| [`internal-comms`](skills/internal-comms/) | A set of resources to help me write all kinds of internal communications, using the formats that my company likes to use. |
| [`mcp-builder`](skills/mcp-builder/) | Guide for creating high-quality MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools. |
| [`skill-creator`](skills/skill-creator/) | Create new skills, modify and improve existing skills, and measure skill performance. |
| [`slack-gif-creator`](skills/slack-gif-creator/) | Knowledge and utilities for creating animated GIFs optimized for Slack. |
| [`theme-factory`](skills/theme-factory/) | Toolkit for styling artifacts with a theme. |
| [`web-artifacts-builder`](skills/web-artifacts-builder/) | Suite of tools for creating elaborate, multi-component claude.ai HTML artifacts using modern frontend web technologies (React, Tailwind CSS, shadcn/ui). |
| [`webapp-testing`](skills/webapp-testing/) | Toolkit for interacting with and testing local web applications using Playwright. |

## Sub-agents (Claude Code)

Origem: [claude-seo](https://github.com/AgriciDaniel/claude-seo) — MIT © Daniel Agrici. Instalados em `~/.claude/agents/` junto com o pack SEO; são acionados automaticamente pelas skills de SEO ou sob demanda.

| Agent | O que faz |
|---|---|
| [`seo-backlinks`](agents/seo-backlinks.md) | Backlink profile analyst using free and paid sources. |
| [`seo-cluster`](agents/seo-cluster.md) | Semantic topic clustering analysis using SERP overlap methodology. |
| [`seo-content`](agents/seo-content.md) | Content quality reviewer. Evaluates E-E-A-T signals, readability, content depth, AI citation readiness, and thin content detection. |
| [`seo-dataforseo`](agents/seo-dataforseo.md) | DataForSEO data analyst. Fetches live SERP data, keyword metrics, backlink profiles, on-page analysis, content analysis, business listings, and AI visibility checks via DataForSEO MCP tools. |
| [`seo-drift`](agents/seo-drift.md) | SEO drift analysis agent. Captures baselines of SEO-critical page elements and compares against stored snapshots to detect regressions. |
| [`seo-ecommerce`](agents/seo-ecommerce.md) | E-commerce SEO analyst. Validates product schema, analyzes Google Shopping and Amazon marketplace visibility, identifies pricing gaps, and recommends product page optimizations. |
| [`seo-flow`](agents/seo-flow.md) | FLOW framework prompt analyst. Reads the target URL, selects relevant FLOW stage prompts, applies them, and returns structured output with stage label and evidence requirements. |
| [`seo-geo`](agents/seo-geo.md) | GEO and AI search specialist. Analyzes AI crawler accessibility, llms.txt presence (optional; ignored by Google Search), passage-level citability, brand mention signals, and platform-specific optimization for Google… |
| [`seo-google`](agents/seo-google.md) | Google SEO API analyst. Fetches CWV field data via CrUX, indexation status via GSC, and organic traffic via GA4 for enriched audit data. |
| [`seo-image-gen`](agents/seo-image-gen.md) | SEO image analyst. Audits existing OG/social preview images, identifies missing or low-quality images, and creates an image generation plan with prompts for key pages. |
| [`seo-local`](agents/seo-local.md) | Local SEO specialist. Analyzes GBP signals, NAP consistency, citations, reviews, local schema, location page quality, and industry-specific local factors for brick-and-mortar, SAB, and multi-location businesses. |
| [`seo-maps`](agents/seo-maps.md) | Maps intelligence specialist. Geo-grid rank tracking, GBP profile auditing, review intelligence, cross-platform NAP verification, and competitor radius mapping via DataForSEO and free APIs. |
| [`seo-performance`](agents/seo-performance.md) | Performance analyzer. Measures and evaluates Core Web Vitals and page load performance. |
| [`seo-schema`](agents/seo-schema.md) | Schema markup expert. Detects, validates, and generates Schema.org structured data in JSON-LD format. |
| [`seo-sitemap`](agents/seo-sitemap.md) | Sitemap architect. Validates XML sitemaps, generates new ones with industry templates, and enforces quality gates for location pages. |
| [`seo-sxo`](agents/seo-sxo.md) | Search Experience Optimization analyst. Performs SERP backwards analysis to detect page-type mismatches, derives user stories from intent signals, and scores pages from multiple persona perspectives. |
| [`seo-technical`](agents/seo-technical.md) | Technical SEO specialist. Analyzes crawlability, indexability, security, URL structure, mobile optimization, Core Web Vitals, and JavaScript rendering. |
| [`seo-visual`](agents/seo-visual.md) | Visual analyzer. Captures screenshots, tests mobile rendering, and analyzes above-the-fold content using Playwright. |

---

Atribuições completas e licenças: [TERCEIROS.md](TERCEIROS.md).
