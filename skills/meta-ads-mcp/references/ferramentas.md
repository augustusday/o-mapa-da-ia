# Mapa de ferramentas do MCP da Meta (`ads_*`)

Lista conferida em 28/09/2026 contra a documentação oficial e o servidor conectado. É um beta em fases: **a lista que o servidor entrega na hora prevalece**. Se uma ferramenta daqui não existir, ou existir uma nova, use o bom senso do grupo de risco abaixo.

## Grupos de risco

| Grupo | Significado | Como agir |
|---|---|---|
| 🟢 Leitura | Não altera nada | Pode usar livremente para responder ao pedido do dono |
| 🟡 Escrita reversível | Cria ou edita, mas nasce pausado/rascunho ou dá para desfazer | Só depois do **plano aprovado** (protocolo, itens 2–4) |
| 🟠 Atenção | Pode gastar verba, mexer em medição ou usar dados de pessoas | Aprovação específica e explicação do efeito |
| 🔴 Exclui ou desconecta | Difícil ou impossível de desfazer | **Não usar** por conta própria; recusar pedidos de "apagar tudo"; oferecer pausar/arquivar |

## Descoberta de conta

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_get_ad_accounts` | 🟢 | Contas de anúncios acessíveis (nome, moeda, fuso, `is_ads_mcp_enabled`, `is_queryable`) |
| `ads_get_ad_account_pages` | 🟢 | Páginas já usadas em anúncios da conta |
| `ads_get_pages_for_business` / `ads_get_user_pages` | 🟢 | Páginas do portfólio / do usuário |
| `ads_get_ig_accounts` / `ads_get_ig_media` | 🟢 | Instagram ligado e posts elegíveis para impulsionar |
| `ads_get_field_context` | 🟢 | Metadados de campos (filtros, valores aceitos) — consulte antes de filtrar `ads_get_ad_entities` |

## Relatórios e diagnóstico

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_get_ad_entities` | 🟢 | Campanhas, conjuntos e anúncios com métricas, filtros, quebras e datas. **Principal ferramenta de relatório**; também mostra rascunhos (`object_state=draft`) |
| `ads_insights_advertiser_context` | 🟢 | Resumo do negócio e do funil (ajuda a escolher o objetivo) |
| `ads_insights_performance_trend` | 🟢 | Evolução de CPC, CPM, custo por resultado, ROAS, CTR, conversão |
| `ads_insights_anomaly_signal` | 🟢 | Variações fora do padrão |
| `ads_insights_auction_ranking_benchmarks` | 🟢 | Quais anúncios ganham o leilão e onde investir em lance/qualidade |
| `ads_insights_industry_benchmark` | 🟢 | Comparação com anunciantes parecidos |
| `ads_get_opportunity_score` | 🟢 | Pontuação de otimização (0–100) e recomendações |
| `ads_get_errors` | 🟢 | Erros que bloqueiam a entrega (só configuração — não mostra reprovação de política nem restrição de conta) |
| `ads_get_help_article` | 🟢 | Busca na Central de Ajuda da Meta para Empresas |
| `ads_library_search` | 🟢 | Biblioteca de Anúncios pública: pesquisa de concorrentes e inspiração |
| `ads_account_get_activity_logs` | 🟢 | Histórico de atividade da conta (quem mudou o quê) |

## Sinais: pixel, eventos e conversões

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_get_datasets`, `ads_get_dataset_details`, `ads_get_dataset_stats`, `ads_get_dataset_quality` | 🟢 | Pixels/conjuntos de dados, volume de eventos (até 28 dias), qualidade de correspondência (EMQ) e frescor |
| `ads_get_customconversions` | 🟢 | Conversões personalizadas |
| `ads_pixel_event_read`, `ads_pixel_parameter_read` | 🟢 | Regras de evento e parâmetros do pixel |
| `ads_pixel_event_create`, `ads_pixel_parameter_create` | 🟡 | Novo evento (nasce inativo) / novo parâmetro |
| `ads_pixel_event_update`, `ads_pixel_parameter_update` | 🟠 | Ativar/desativar regra ou mudar parâmetro **altera a medição** e o que a Meta otimiza |
| `ads_pixel_event_delete`, `ads_pixel_parameter_delete` | 🔴 | Exclusão |

## Campanhas, conjuntos e anúncios

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_create_campaign` | 🟡 | Campanha **pausada**. Objetivo só em valores ODAX (`OUTCOME_*`); orçamento no nível da campanha (CBO) por padrão |
| `ads_create_ad_set` | 🟡 | Conjunto **pausado** com público, orçamento (só se a campanha não tem — ABO) e meta de otimização |
| `ads_create_ad` | 🟡 | Anúncio **pausado**/rascunho com criativo. Em contas com modo rascunho, fica no rascunho do Gerenciador até publicar |
| `ads_update_entity` | 🟠 | Renomear, orçamento, público, agenda, status. `status: ACTIVE` = ativar (mesma confirmação de `ads_activate_entity`). Editar entidade ativa a **pausa**. Nunca `DELETED` |
| `ads_activate_entity` | 🟠 | **Publica/ativa e começa a gastar.** Só com confirmação explícita, de cima para baixo (campanha → conjunto → anúncio). `PUBLISHING` = enviado, não publicado |
| `ads_boost_ig_post` | 🟡 | Impulsiona um post do Instagram (modo plano `confirmed=false`, depois `true`). **Default: EUA, ~US$ 5/dia, 6 dias** — sempre sobrescreva |

## Criativos e mídia

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_creative_upload_media` | 🟡 | Sobe imagem ou vídeo: `LOCAL_FILE` (abre um app de upload; só onde há MCP Apps, ex.: Claude no site/desktop; JPEG, PNG, GIF, MP4, MOV) ou `URL` (link público direto). Vídeo processa de forma assíncrona |
| `ads_creative_upload_local_image` + `ads_finalize_local_ad_image_upload` | 🟡 | Par usado pelo app de upload local (imagem até 30 MiB, vídeo até 100 MiB). Normalmente disparado pelo app, não à mão |
| `ads_create_creative` | 🟡 | Cria criativo: imagem, vídeo, vídeo por posicionamento, carrossel estático, carrossel de catálogo Advantage+, post existente, parceria. **Vídeo exige `video_id` + miniatura** (`image_hash` ou `image_url`). Campo `self_ai_disclosure`: pergunte ao dono |
| `ads_get_creatives`, `ads_get_creative_ads` | 🟢 | Criativos da conta e onde são usados |
| `ads_get_ad_images`, `ads_get_ad_videos` | 🟢 | Biblioteca de mídia; use `ads_get_ad_videos` para saber se o vídeo já está `ready` |
| `ads_get_ad_preview` | 🟢 | Prévia do anúncio por posicionamento (Feed, Stories, Reels…) |
| `ads_creative_update` | 🟡 | Só nome/rótulos/status do criativo (mídia e texto são imutáveis) |
| `ads_creative_delete` | 🔴 | Exclusão de criativo |
| `ads_delete_local_ad_image` | 🔴 | Exclusão de imagem da biblioteca |

## Públicos

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_get_ad_account_custom_audiences`, `ads_get_custom_audience`, `ads_get_custom_audience_adsets` | 🟢 | Listar públicos, detalhes e conjuntos que os usam |
| `ads_create_custom_audience`, `ads_update_custom_audience` | 🟠 | Público de lista de clientes, site, semelhante (lookalike), engajamento… — **lista de clientes = dados pessoais** |
| `ads_update_custom_audience_users` | 🟠 | Adiciona/remove pessoas de uma lista (dados com hash). Só com autorização do dono e base legal (LGPD) |
| `ads_delete_custom_audience` | 🔴 | Exclusão de público |

## Testes A/B e estudos de incrementalidade

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_experiment_list_tests`, `ads_experiment_abtest_get_test`, `ads_experiment_lift_get_test`, `ads_experiment_check_eligibility` | 🟢 | Listar, ler resultado, checar elegibilidade |
| `ads_experiment_abtest_create_test`, `ads_experiment_lift_create_test` | 🟡 | Criar teste/estudo. Confirme datas e orçamento: o teste pode começar a rodar na data marcada |
| `ads_experiment_abtest_update_test` | 🟡 | Editar ou cancelar o teste |

## Catálogo (e-commerce)

| Ferramenta | Grupo | Para quê |
|---|---|---|
| `ads_catalog_list_catalogs`, `ads_catalog_get_businesses`, `ads_catalog_get_data_sources`, `ads_catalog_list_products`, `ads_catalog_list_product_sets`, `ads_catalog_list_product_feeds`, `ads_catalog_get_feed_rules`, `ads_catalog_get_product_feed_upload_sessions`, `ads_catalog_list_partner_integrations` | 🟢 | Inventário do catálogo |
| `ads_catalog_get_diagnostics`, `ads_catalog_get_dynamic_ads_health` | 🟢 | Erros/avisos do catálogo e se está saudável para anúncios de catálogo Advantage+ |
| `ads_catalog_list_dpa_eligible_catalogs`, `ads_catalog_get_suggested_filter` | 🟢 | Catálogos elegíveis a anúncios dinâmicos de produto e filtro sugerido para o conjunto de produtos |
| `ads_catalog_event_source_get`, `…_get_catalogs`, `…_get_health`, `…_get_recommendations` | 🟢 | Fontes de evento ligadas ao catálogo e taxa de correspondência |
| `ads_catalog_create`, `ads_catalog_update_catalog`, `ads_catalog_product_create`, `ads_catalog_update_product`, `ads_catalog_create_product_set`, `ads_catalog_update_product_set`, `ads_catalog_create_product_feed`, `ads_catalog_update_product_feed`, `ads_catalog_create_product_feed_upload_session`, `ads_catalog_create_feed_rule` | 🟡 | Criar/editar catálogo, produtos, conjuntos, feeds e regras |
| `ads_catalog_event_source_connect` | 🟡 | Ligar pixel/app ao catálogo |
| `ads_catalog_event_source_disconnect` | 🔴 | Desligar fonte de evento |
| `ads_catalog_delete_product`, `ads_catalog_product_set_delete`, `ads_catalog_product_feed_delete`, `ads_catalog_product_feed_delete_rule` | 🔴 | Exclusões (apagar um feed remove também os produtos que ele trouxe) |

## Ferramentas internas

`ads_log_ui_interaction` e `ads_get_ad_preview_screenshot` servem os apps de interface do conector. Não são para uso direto.

As ferramentas de upload local (`ads_creative_upload_local_image`, `ads_finalize_local_ad_image_upload`, `ads_delete_local_ad_image`) e essas duas internas só aparecem em clientes que têm apps de interface (MCP Apps); em outros clientes a lista fica sem elas e o upload é por `URL`. Ver 05/10/2026.
