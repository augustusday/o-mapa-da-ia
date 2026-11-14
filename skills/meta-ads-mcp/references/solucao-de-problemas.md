# Solução de problemas — Meta Ads MCP

Comece sempre por: **a conexão existe?** (há ferramentas `ads_*` disponíveis?) e **a conta certa está selecionada?** (`ads_get_ad_accounts`).

## Conexão

| Sintoma | Causas prováveis | O que fazer |
|---|---|---|
| Não consigo adicionar o conector | Plano gratuito já tem 1 conector; Team/Enterprise: só o Owner adiciona | Remover o outro conector, ou pedir ao Owner da organização |
| Login funciona, mas nenhuma conta de anúncios aparece | Portfólio não foi selecionado na tela de autorização; o usuário não tem papel na conta de anúncios; beta ainda não liberado para o portfólio | Reconectar e marcar o portfólio certo; conferir, no Business Suite, se o usuário tem papel na conta de anúncios; aguardar a liberação do beta |
| A conta aparece, mas `is_ads_mcp_enabled` é falso | A conta ainda não está habilitada para o servidor | Não use essa conta. Informe ao dono; tente outra conta habilitada |
| `is_queryable` falso | A conta não aceita consulta de relatório por enquanto | Mostre o `not_queryable_reason`; não insista |
| Ferramentas somem no meio da conversa | Conector desligado nessa conversa; sessão expirou | Claude: **+ → Conectores** e ligar o Meta Ads; se pedir, **Conectar** de novo. Claude Code: `/mcp` → reautenticar |
| "Não autorizado" / erro de permissão | Token expirado; usuário sem permissão naquela conta | Reconectar; conferir permissões do usuário |
| Claude Code recusa o cadastro do cliente OAuth | O servidor exige um app Meta próprio nesse cliente | Use `claude mcp add --transport http --client-id <ID DO APP META> meta-ads https://mcp.facebook.com/ads` (app criado no painel de desenvolvedores da Meta com o caso de uso "Criar e gerenciar anúncios com o servidor MCP de anúncios") |
| Ferramenta que deveria existir não aparece | Beta em fases | Diga que não está liberada; não improvise por outro caminho |

## Escrita

| Sintoma | Causas prováveis | O que fazer |
|---|---|---|
| Ação negada citando regra | Regra do **Servidor MCP de anúncios** no Business Suite (ex.: criar campanhas bloqueado, teto de orçamento) | Diga qual ação foi bloqueada e onde ele pode mudar a regra (Configurações → Integrações → Servidor MCP de anúncios). Nunca contorne |
| Rejeição de validação ao criar campanha | Objetivo antigo (não `OUTCOME_*`); meta de otimização incompatível com o objetivo | Use a lista `valid_optimization_goals` devolvida pela criação da campanha |
| "Meta de desempenho não disponível" em vendas no site | Falta `promoted_object` com `pixel_id` | Localize o pixel (`ads_get_datasets`) e informe `pixel_id` + `custom_event_type` |
| Falha em lead ads | A Página não aceitou os termos de Lead Ads | Oriente o dono a aceitar em facebook.com/legal/leadgen/tos e tente de novo |
| Falha em anúncio para WhatsApp/Messenger | Página/WhatsApp sem vínculo, `promoted_object.page_id` ausente | Confirme o vínculo no Gerenciador; envie `page_id` |
| "Página do Facebook ausente" | `page_id` não informado no criativo | Pegue a Página com `ads_get_ad_account_pages` ou `ads_get_pages_for_business` |
| Criativo de vídeo recusado | `video_id` ainda `processing`; falta miniatura | Aguardar `ready` em `ads_get_ad_videos`; enviar imagem de capa |
| Upload por URL falha | Link não é direto (página HTML, Drive/Dropbox com login) | Usar link público direto, o upload local (`LOCAL_FILE`) ou a biblioteca do Gerenciador |
| Não existe upload local | Programa sem suporte a MCP Apps (ex.: Claude Code no terminal) | Use URL pública ou suba pelo Gerenciador de Anúncios |
| O anúncio "sumiu" depois de editar | Editar entidade ativa a pausou (`status_forced_to_paused`) | Explique ao dono, revise e reative com confirmação |
| Criei tudo e nada entrega | Algum nível ainda pausado (campanha, conjunto e anúncio precisam estar ativos); erro de entrega; reprovação | `ads_get_ad_entities` (`effective_status`), `ads_get_errors`; reprovação de política aparece no Gerenciador |
| Duplicou a campanha depois de um erro | Repetiu a criação sem reler | Leia a conta pelo nome antes de repetir; pause o duplicado (nunca exclua) |

## Conta e política

- **Conta restrita ou desativada:** não é causada pelo uso do MCP. Restrições vêm da violação dos Padrões de Publicidade ou de questões de pagamento/segurança. Use `ads_get_help_article` e a Central de Ajuda "Solucionar problemas de uma conta desativada ou restrita".
- **Anúncio reprovado:** `ads_get_errors` mostra só erros de configuração. Reprovação de política é vista no Gerenciador; ajuste o criativo (novo criativo + novo anúncio) e consulte `ads/references/compliance.md`.
- **Forma de pagamento com falha:** resolve-se no Gerenciador/Configurações de Cobrança; a IA não mexe em pagamento.

## Quando escalar

Se a Meta mudar telas, nomes de ferramentas ou regras, siga o que aparece na tela e a documentação oficial (links no `SKILL.md`), avise o usuário da diferença e sugira registrar o achado em `contexto/ferramentas.md`.
