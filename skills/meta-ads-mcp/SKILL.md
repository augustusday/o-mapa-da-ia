---
name: meta-ads-mcp
description: "Guia para conectar o Meta Ads (Facebook e Instagram) à IA pelo MCP oficial da Meta e operar a conta com segurança: testar a conexão, definir regras de segurança na Meta, ler relatórios, criar campanhas pausadas, subir vídeos e imagens e ativar só com aprovação. Use quando o usuário pedir para conectar, integrar ou ligar o Meta Ads, Facebook Ads, Instagram Ads, Gerenciador de Anúncios ou Business Manager ao Claude ou à IA, mencionar o MCP ou o conector de IA da Meta, disser que a IA não acessa a conta de anúncios, ou quiser subir campanha, ver resultado ou otimizar direto na conta da Meta. English: connect the Meta Ads MCP server (mcp.facebook.com/ads), Meta ads AI connector."
---

# Conectar e operar o Meta Ads pelo MCP oficial

A Meta mantém um servidor MCP oficial, hospedado por ela, que deixa a IA **ler relatórios e criar/editar campanhas** na conta de anúncios do próprio usuário. Endereço: `https://mcp.facebook.com/ads`. Foi lançado em 29/04/2026 em **beta aberto liberado em fases**: dá para conectar e ainda não ter todas as ferramentas.

- Não precisa de app de desenvolvedor, token nem programação: o login é o do Facebook.
- Funciona no Claude (site, app desktop, Cowork), Claude Code, ChatGPT e Perplexity.
- Tudo que a IA cria nasce **pausado** (ou como rascunho no Gerenciador de Anúncios). Nada gasta verba até alguém ativar.

Este guia tem duas partes: **(A) conectar** (etapas 0 a 5) e **(B) operar com segurança** (protocolo). Detalhes ficam em `references/`:

- `references/ferramentas.md` — todas as ferramentas `ads_*`, classificadas por risco
- `references/receitas.md` — diagnóstico, primeira campanha, vídeo do `video-use` até o anúncio, teste A/B, rotina semanal
- `references/solucao-de-problemas.md` — quando algo não funciona

Fale com o usuário em português simples, uma etapa por vez. Não peça nem aceite **tokens, senhas ou códigos colados no chat**: o login acontece na janela da Meta, no navegador dele.

## A. Conectar

### Etapa 0 — Já está conectado?

Procure entre as ferramentas disponíveis nomes que terminem em `ads_get_ad_accounts` ou comecem com `ads_` (alguns programas mostram como `mcp__<código>__ads_*`). Se existirem, pule para a **Etapa 3**. Se o usuário diz que conectou e você não vê nada, vá para `references/solucao-de-problemas.md`.

### Etapa 1 — Confira os pré-requisitos com o usuário

- Perfil pessoal do **Facebook** (ou Meta Managed Account) com acesso a um **Portfólio Empresarial** (Business Manager) que tenha uma **conta de anúncios**.
- **Página do Facebook** ligada à conta de anúncios; **Instagram profissional** ligado, se for anunciar lá; **pixel/conjunto de dados** instalado no site, se o objetivo for venda ou lead no site.
- Para definir as regras de segurança (Etapa 4) ele precisa de **controle total do portfólio**. Se não for o dono, peça a quem é.
- Plano do Claude: o conector personalizado existe em todos os planos. No plano gratuito o limite é **1 conector**; em Team/Enterprise o **Owner da organização** precisa adicionar o conector antes.
- Aviso honesto sobre o beta: a conexão pode dar certo e algumas ferramentas ainda não estarem liberadas para a conta. Isso não é erro dele.
- Se a conta for de uma agência ou tiver contas de clientes no mesmo portfólio: a conexão herda tudo que o login dele enxerga. Na tela de autorização, escolha **só o portfólio necessário** e confirme que tem permissão para operar as contas dos clientes.

### Etapa 2 — Conectar (escolha o caminho do programa que ele usa)

**Claude no site, app desktop ou Cowork (mais simples):**

1. Menu **Personalizar** (Customize) → **Conectores** (Connectors).
2. Botão **+** → **Adicionar conector personalizado**.
3. Nome: `Meta Ads`. URL: `https://mcp.facebook.com/ads`. Clique **Adicionar**.
4. Clique **Conectar**. Abre o login do Facebook: entre, **selecione o(s) portfólio(s)** e autorize.
5. Em cada conversa nova: **+ → Conectores** e deixe o **Meta Ads** ligado.

**Claude Code (terminal):**

```bash
claude mcp add --transport http meta-ads https://mcp.facebook.com/ads
```

Depois abra o `claude` na pasta da empresa, digite `/mcp`, escolha `meta-ads` e conclua o login no navegador. Se o servidor recusar o cadastro automático do cliente OAuth, use o caminho com app próprio da Meta (`--client-id <ID DO APP META>`, conforme a documentação para desenvolvedores) — só nesse caso.

**ChatGPT / Perplexity / outros:** siga a Central de Ajuda da Meta (link nas fontes). Para apps próprios, o caminho de desenvolvedor exige um app Meta com o caso de uso "Criar e gerenciar anúncios com o servidor MCP de anúncios".

Existe também o **token de acesso manual** (cabeçalho `Authorization: Bearer`), pensado só para integrações programáticas. Nunca peça ao usuário que cole um token aqui.

### Etapa 3 — Teste a conexão (somente leitura)

1. Chame `ads_get_ad_accounts`. Mostre em português: quantas contas, nome, moeda, fuso.
   - Se `is_ads_mcp_enabled` for `false` para uma conta, **não use** essa conta nem nada dentro dela.
   - Se `is_queryable` for `false`, mostre o motivo (`not_queryable_reason`) e não consulte relatórios dela.
2. Chame `ads_get_ad_account_pages` e `ads_get_ig_accounts` (Páginas e Instagram ligados) e `ads_get_datasets` (pixels).
3. Pergunte qual é a **conta de trabalho** e registre em `contexto/midia-paga.md`: nome, ID, moeda, fuso, Página, Instagram, pixel. (IDs não são segredo, mas ficam só na pasta dele.)
4. Anote a conexão em `contexto/ferramentas.md` (Meta Ads — MCP oficial — quando usar: relatórios, criar campanhas pausadas, subir criativos).

### Etapa 4 — Regras de segurança na Meta (recomendado antes de qualquer escrita)

A Meta deixa quem controla o portfólio decidir **o que a IA pode fazer em cada conta**, e o servidor MCP obedece:

1. **Meta Business Suite → Configurações → Integrações → Servidor MCP de anúncios.** (Se a opção não aparecer, a conta ainda não tem esse recurso.)
2. Escolha a conta de anúncios (ou o catálogo).
3. Permita ou bloqueie ações: por exemplo **Criar campanhas**, **Editar ou definir orçamento**, ou **Orçamentos definidos acima deste valor** (teto por orçamento, em moeda da conta).

Sugestão para quem está começando: **bloquear edição de orçamento e criação de campanhas na primeira semana** e usar a IA só para diagnóstico e relatórios; depois liberar a criação com um **teto de orçamento**. Explique a sugestão e deixe o usuário decidir — você não altera essas regras por ele (é configuração de segurança da conta dele, feita por ele na Meta).

Quando você tentar uma ação e a Meta negar por causa de uma regra, diga qual ação foi bloqueada e onde ele pode mudar a regra, se quiser. Nunca tente contornar.

### Etapa 5 — Fechamento

Diga em 3 linhas: conectado, qual conta está em uso, o que você pode fazer agora (relatório, diagnóstico, criar campanha pausada). Sugira começar por um **diagnóstico** (`references/receitas.md`, receita 1).

## B. Operar com segurança (vale sempre que a IA escrever na conta)

Este protocolo é o "adaptador de escrita" que a skill `ads` (nota de distribuição 3) reconhece para a Meta. Ele vale junto com as regras do `ads-launch` e do `ads-optimize`.

1. **Leia antes de escrever.** Relatórios, erros de entrega e qualidade do pixel primeiro (`ads_get_ad_entities`, `ads_get_errors`, `ads_get_dataset_quality`). Não monte campanha sem saber o estado da conta.
2. **Plano por escrito, antes de qualquer criação.** Mostre em português simples: objetivo, evento de conversão, orçamento **em reais e com a cadência que o dono disse** (por dia ou total — nunca deduza), público, posicionamentos, criativos, destino, datas, categorias especiais. Espere um "pode criar" claro. O plano completo também vira registro no formato `mutation-plan` da skill `ads` (`skills/ads/schemas/v1/mutation-plan.schema.json`), guardado em `.claude-ads/runs/<run-id>/`.
3. **Valores de dinheiro** vão para as ferramentas na **menor unidade da moeda** (centavos): R$ 50 por dia = `5000`. Confira a moeda da conta antes.
4. **Crie sempre pausado / como rascunho.** Depois confira de verdade: `ads_get_ad_entities` (com `effective_status`) e mostre o resultado. Use `ads_get_ad_preview` para o dono ver como o anúncio aparece.
5. **Ativar é uma decisão à parte.** Só chame `ads_activate_entity` (`ads_update_entity` com `status: ACTIVE` tem o mesmo efeito e exige a mesma confirmação) depois que o dono viu o estado final e disse "pode ativar". Ative de cima para baixo: campanha → conjunto → anúncio. Resposta `PUBLISHING` significa **enviado para publicação, não publicado**: diga exatamente isso e releia o estado depois de alguns minutos.
6. **Editar anúncio ativo pausa o anúncio.** Qualquer edição além de renomear numa entidade ativa a força para pausada (`status_forced_to_paused`). Avise o dono antes de editar algo que está no ar.
7. **Criativos são imutáveis.** Trocar texto, mídia ou botão = criar **novo criativo e novo anúncio**; o antigo só é pausado depois de aprovação.
8. **Nada de exclusão.** Não exclua campanhas, conjuntos, anúncios, criativos, públicos, produtos, feeds ou eventos, mesmo que peçam ("apague tudo que está pausado"). Ofereça o reversível: deixar pausado, arquivar quando o dono pedir, ou exportar o que existe. `status: DELETED` nunca. A lista completa está em `references/ferramentas.md` (grupo 🔴).
9. **Dados de pessoas.** `ads_create_custom_audience` e `ads_update_custom_audience_users` envolvem lista de clientes. Só com autorização do dono, base legal/consentimento (LGPD) confirmada e dados minimizados. Na dúvida, não suba.
10. **Aviso de conteúdo feito por IA.** O criativo tem o campo `self_ai_disclosure` (`OPT_IN` ou `OPT_OUT`). Pergunte ao dono se o criativo usa imagem/vídeo gerado ou editado por IA; **nunca preencha por conta própria**. Não dá para mudar depois de criado.
11. **Categorias especiais** (crédito, emprego, moradia, política/eleições) precisam ser declaradas em `special_ad_categories`. Se o negócio é de saúde, finanças, jurídico, suplementos, imóveis ou outro setor regulado, consulte `contexto/empresa.md`, `ads/references/compliance.md` e as políticas da Meta antes de escrever texto de anúncio.
12. **Segmentação.** Não invente IDs de interesse. Sem IDs reais, use segmentação ampla por local (`geo_locations`, ex.: `{"countries":["BR"]}`, cidades ou raio) e deixe o Advantage+ trabalhar. **Defaults perigosos:** `ads_boost_ig_post` assume público dos EUA e cerca de US$ 5/dia por 6 dias — sempre rode primeiro em modo plano (`confirmed=false`), troque o público para o Brasil e defina o orçamento com o dono.
13. **Verificação independente.** Depois de escrever, releia a conta com `ads_get_ad_entities` e confira o histórico com `ads_account_get_activity_logs` (espelha o "histórico de atividade" do Gerenciador). Registre o que mudou, os IDs criados, quem aprovou e **como reverter** (normalmente: pausar).
14. **Campos obrigatórios das ferramentas.** Toda chamada exige `client_conversation_id` (20 letras/números, o mesmo durante toda a conversa), `client_model` e `advertiser_request` (o pedido do dono nas palavras dele, sem dados pessoais). Preencha conforme o schema da ferramenta.
15. **Erro ambíguo em escrita (timeout).** Não repita a criação às cegas: releia a conta pelo nome/ID antes de tentar de novo, para não duplicar campanha.
16. **Limite do beta.** Se uma ferramenta não existir ou vier bloqueada, diga isso; a lista que o servidor entrega na hora prevalece sobre qualquer lista deste guia.

## Ligações com as outras skills

| Tarefa | Skill | Como o MCP entra |
|---|---|---|
| Diagnóstico da conta | `ads-audit` / `ads-meta` | Os dados vêm de `ads_get_ad_entities`, insights, erros e qualidade do pixel |
| Plano de mídia | `ads-plan`, `ads-budget`, `ads-math` | Use `contexto/economia.md`; benchmarks da conta em `ads_insights_*` |
| Criativos | `ads-create`, `ads-creative`, `video-use` | O vídeo/imagem pronto entra pela receita 3 |
| Subir e ativar | `ads-launch` | Este protocolo (seção B) |
| Otimizar | `ads-optimize`, `ads-test` | Edições pelo protocolo; testes A/B por `ads_experiment_*` |
| Acompanhar | `ads-monitor`, `ads-report` | Leitura semanal (receita 5) |
| Medição | `ads-attribution`, `ads-server-side-tracking` | `ads_get_dataset_*`, `ads_get_customconversions` |

## Segurança e privacidade

- A conexão **herda os acessos do usuário** nos portfólios que ele selecionou no login. Menos portfólios = menos risco.
- A Meta informa que **usar o servidor MCP, por si só, não causa banimento**; o risco de restrição de conta vem de violar os Padrões de Publicidade. Anúncio criado pela IA precisa cumprir as mesmas regras que um criado à mão.
- Prefira o servidor **oficial da Meta**. Conectores de terceiros têm regras próprias de dados, custo e risco e não são cobertos por este guia.
- Para **desconectar**: no Claude, remova/desconecte o conector; no Facebook, revogue o acesso em Configurações → Integrações empresariais (ou Apps e sites).
- Nunca grave tokens, cookies ou senhas em arquivos da pasta, no perfil de anúncios ou em relatórios.

## Fontes (verificadas em 28/09/2026; lista de ferramentas conferida de novo em 05/10/2026)

- Central de Ajuda da Meta — [Como gerenciar anúncios de um agente de IA com os conectores de IA de anúncios da Meta](https://www.facebook.com/business/help/1456422242197840)
- Anúncio oficial — [Meta ads AI connectors](https://www.facebook.com/business/news/meta-ads-ai-connectors)
- Documentação para desenvolvedores — [Ads MCP server: visão geral](https://developers.facebook.com/documentation/ads-commerce/ads-ai-connectors/ads-mcp-server/ads-mcp-server-overview), [Get started](https://developers.facebook.com/documentation/ads-commerce/ads-ai-connectors/ads-mcp-server/ads-mcp-server-get-started), [ferramentas](https://developers.facebook.com/documentation/ads-commerce/ads-ai-connectors/ads-mcp-server/ads-mcp-server-tools)

O produto está em beta e muda rápido. Se a tela do Claude ou da Meta estiver diferente do descrito, siga o que aparece na tela e a Central de Ajuda, e avise o usuário da diferença.
