# Receitas — Meta Ads pelo MCP

Cada receita usa o protocolo da seção B do `SKILL.md` (plano aprovado → criar pausado → verificar → ativar só com confirmação). Antes de qualquer uma, leia `contexto/` (empresa, ofertas, economia, público, tom de voz, identidade visual, mídia paga, objetivos) e **não pergunte de novo o que já está lá**.

## 1. Diagnóstico da conta (somente leitura)

Objetivo: entender o estado da conta sem alterar nada. Bom primeiro uso depois de conectar.

1. `ads_get_ad_accounts` → confirme a conta de trabalho (moeda, fuso, `is_ads_mcp_enabled`).
2. `ads_insights_advertiser_context` → resumo do negócio e do funil.
3. `ads_get_ad_entities` em `level=campaign` (depois `ad_set` e `ad`) para os **últimos 30 dias** e o período anterior: gasto, impressões, cliques, CTR, CPC, CPM, resultados, custo por resultado, `effective_status`. Consulte `ads_get_field_context` se não souber os nomes de campo.
4. `ads_insights_performance_trend` e `ads_insights_anomaly_signal` → tendências e quebras.
5. `ads_get_errors` → o que bloqueia entrega.
6. Sinais: `ads_get_datasets`, `ads_get_dataset_stats`, `ads_get_dataset_quality` (qualidade de correspondência), `ads_get_customconversions`.
7. `ads_get_opportunity_score`, `ads_insights_industry_benchmark`, `ads_insights_auction_ranking_benchmarks`.
8. Passe os dados para a skill **`ads-meta`** (auditoria) — ela decide o que é `unknown` e o que é achado — e monte o relatório com **`ads-report`**. Conta nova ou pixel novo: siga o contrato de "cold start" da `ads-meta`; não critique criativo só porque não há histórico.
9. Entregue ao dono, em português simples: o que está bom, os 3 maiores problemas, as 3 ações de maior impacto e o que **não** mexer ainda. Ações são **rascunhos** até ele aprovar.

## 2. Primeira campanha (criação pausada)

Pré-requisitos: diagnóstico feito (ou conta nova), `contexto/economia.md` preenchido (CPA máximo, margem), criativos prontos (receita 3), plano de mídia aprovado (`ads-plan`).

**Passo a passo**

1. Escolha o objetivo pelo que o negócio vende, não pelo que é moda. Combinações aceitas pelo servidor (objetivo → meta de otimização padrão):

   | Situação do dono | `objective` | `optimization_goal` | `destination_type` | Observações |
   |---|---|---|---|---|
   | Vender no site | `OUTCOME_SALES` | `OFFSITE_CONVERSIONS` (ou `VALUE`) | `WEBSITE` | `promoted_object` com `pixel_id` e `custom_event_type` (ex.: `PURCHASE`). Sem pixel o servidor rejeita |
   | Gerar contatos no site | `OUTCOME_LEADS` | `OFFSITE_CONVERSIONS` | `WEBSITE` | Evento `LEAD` no pixel. Alternativa: formulário da Meta com `LEAD_GENERATION` — a Página precisa ter aceitado os termos de Lead Ads |
   | Conversas no WhatsApp | `OUTCOME_LEADS` (ou `OUTCOME_ENGAGEMENT`) | `CONVERSATIONS` | `WHATSAPP` | `promoted_object.page_id`; CTA `WHATSAPP_MESSAGE`. O WhatsApp precisa estar ligado à Página (normalmente); se a criação falhar por isso, oriente o vínculo no Gerenciador |
   | Levar visitas ao site | `OUTCOME_TRAFFIC` | `LANDING_PAGE_VIEWS` ou `LINK_CLICKS` | `WEBSITE` | Não exige pixel; prefira `LANDING_PAGE_VIEWS` |
   | Ser lembrado / alcance | `OUTCOME_AWARENESS` | `REACH` | — | Só faz sentido com orçamento para frequência e mensagem de marca |
   | Visitas ao perfil do Instagram | `OUTCOME_TRAFFIC` | `PROFILE_VISIT` ou `VISIT_INSTAGRAM_PROFILE` | `INSTAGRAM_PROFILE` | — |

   Objetivos antigos (`LINK_CLICKS`, `CONVERSIONS`, `REACH` como objetivo…) são rejeitados. Use a lista `valid_optimization_goals` que `ads_create_campaign` devolve.
2. **Orçamento:** confirme com o dono o **valor e a cadência** (por dia ou total). Em reais, o servidor recebe centavos. Padrão: orçamento na campanha (CBO); só use orçamento por conjunto (ABO) se ele pedir. Não estime pelo "valor por mês" — pergunte quanto por dia ou o total da campanha.
3. **Público:** segmentação ampla por local + Advantage+ (padrão). Negócio local: cidade/região ou raio ao redor do endereço, conforme a resposta da ferramenta; alcance nacional: `{"geo_locations":{"countries":["BR"]}}`. Interesses só com IDs reais.
4. **Posicionamentos:** automáticos (Advantage+) a menos que o dono peça restrição.
5. **Categorias especiais:** confira se o negócio se enquadra (crédito, emprego, moradia, política) e declare em `special_ad_categories`.
6. Mostre o **plano completo** ao dono e espere o "pode criar". Grave o `mutation-plan`.
7. Crie na ordem: `ads_create_campaign` → `ads_create_ad_set` → `ads_create_creative` → `ads_create_ad`. Tudo pausado/rascunho.
8. Verifique com `ads_get_ad_entities` (nível campanha, conjunto e anúncio, com `effective_status`) e `ads_get_ad_preview`. Se o dono aprovar as prévias, siga; senão ajuste (criativo novo, não edição).
9. Pergunte se quer ativar agora. Se sim: `ads_activate_entity` de cima para baixo, e releia o estado. Se a resposta for `PUBLISHING`, diga "enviado para publicação" e confirme depois.
10. Registre em `contexto/historico-de-campanhas.md`: data, campanha e IDs, orçamento, hipótese, quem aprovou, como reverter, quando reavaliar. Combine as janelas de revisão (24 h para erros de entrega, 3 a 7 dias para primeiros sinais, a maturidade real depende do volume de conversões) — não pause nem mexa no orçamento por reflexo antes de haver dados suficientes.

## 3. Do vídeo do `video-use` ao anúncio

O `video-use` entrega `edit/final.mp4` (e o `preview.mp4`). Antes de subir:

1. **Verifique o arquivo:** `ffprobe` (proporção, duração, áudio presente) e **peça aprovação do dono** para o vídeo final. Você mede o áudio, mas não "ouve": diga isso.
2. **Formato:** para Reels e Stories o ponto de partida é vertical 9:16; para Feed, 4:5 ou 1:1. Confirme medidas, duração e tamanho atuais nas especificações oficiais (`ads/references/meta-creative-specs.md` explica como resolver) e pela prévia (`ads_get_ad_preview`) — não use números de memória.
3. **Subir o vídeo** (três caminhos, do mais fácil ao mais manual):
   1. `ads_creative_upload_media` com `upload_source=LOCAL_FILE`: abre um app de upload para o dono escolher o arquivo do computador (MP4 ou MOV, até 100 MiB). Só funciona em programas com suporte a MCP Apps (Claude no site ou no app desktop). No Claude Code, no terminal, não há esse app.
   2. `ads_creative_upload_media` com `upload_source=URL`, `media_type=VIDEO` e um **link público direto** do arquivo. Links de Google Drive/Dropbox que pedem login não funcionam.
   3. O dono sobe pelo **Gerenciador de Anúncios → biblioteca de mídia**; depois você pega o `video_id` com `ads_get_ad_videos`.
4. **Aguarde o processamento:** o vídeo só serve para criativo quando `ads_get_ad_videos` mostrar `ready` (`processing` = espere).
5. **Miniatura:** criativo de vídeo precisa de uma imagem de capa (`image_hash` ou `image_url`). Extraia um quadro forte com `ffmpeg` e suba como imagem pelo mesmo `ads_creative_upload_media` (`media_type=IMAGE`).
6. **Criativo:** `ads_create_creative` com `video_id`, miniatura, `page_id`, texto principal, título, `link_url` e botão (`call_to_action_type`, ex.: `WHATSAPP_MESSAGE`, `SHOP_NOW`, `LEARN_MORE`, `SIGN_UP`, `GET_QUOTE`, `BOOK_NOW`). Para o mesmo anúncio em vários formatos, use `placement_videos` (2 a 10 vídeos, com um vídeo reserva).
7. **Aviso de IA:** pergunte se o vídeo/imagem usa mídia gerada ou editada por IA (locução sintética, imagem gerada, retoque pesado). O dono decide `self_ai_disclosure`.
8. Continue pelo passo 7 da receita 2 (`ads_create_ad`, verificação, aprovação, ativação).

## 4. Teste A/B de criativo

1. Formule uma hipótese e mude **uma variável só** (gancho, formato, oferta, prova). Use a skill `ads-test` para tamanho de amostra, duração e critério de decisão.
2. `ads_experiment_check_eligibility` → só depois `ads_experiment_abtest_create_test` (defina as células).
3. Confirme datas e orçamento com o dono: o teste pode começar na data marcada.
4. Acompanhe com `ads_experiment_abtest_get_test`. Decida pelo critério combinado antes do teste, não pelo palpite depois.

## 5. Rotina semanal (leitura + recomendações)

Em uma passada de leitura: `ads_get_ad_entities` (7 e 30 dias), `ads_insights_performance_trend`, `ads_insights_anomaly_signal`, `ads_get_errors`, `ads_get_dataset_quality`, `ads_account_get_activity_logs`. Entregue em português, em no máximo 10 linhas: resultado da semana contra a meta (`contexto/objetivos.md` e `economia.md`), o que mudou, o que está travado, **3 ações recomendadas** (rascunhos), qual criativo novo precisa entrar (fadiga: frequência subindo e CTR caindo). Use `ads-monitor` e `ads-report`.

## 6. Renovar criativo (fadiga)

1. Sinal: frequência alta, CTR/taxa de conversão caindo, custo por resultado subindo, no mesmo conjunto.
2. Novo conceito (`ads-create` + `video-use`), **não só um recorte do mesmo vídeo**.
3. Suba o criativo novo no **mesmo conjunto**, pausado; mostre a prévia; aprove; ative o novo.
4. Só depois de aprovação explícita, pause o antigo (pausar, nunca excluir).

## 7. Catálogo (loja virtual)

Somente leitura primeiro: `ads_catalog_get_diagnostics`, `ads_catalog_get_dynamic_ads_health`, `ads_catalog_event_source_get_health`. Erros de feed e itens sem visibilidade aparecem aí. Correções em produtos/feeds são 🟡 (plano aprovado); exclusões são 🔴 (não fazer).
