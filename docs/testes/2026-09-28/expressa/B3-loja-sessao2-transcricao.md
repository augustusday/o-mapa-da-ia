# Transcrição — SESSÃO 2 (retomada) do teste B3 "express" — Aurora Moda Feminina

Pasta testada: `.../scratchpad/testeB3/o-mapa-da-ia/`. A IA (eu) só conhecia o que estava dentro da pasta.

## Estado da pasta ao abrir

Raiz (`ls -la`): `AGENTS.md` (17.697 bytes, o instalador), `CLAUDE.md` (só `@AGENTS.md`), `LEIA-ME.md`, `_setup/`, `contexto/`. Não existe `.claude/`, não existe `materiais/`.

`_setup/`: `AGENTS-final.md`, `CATALOGO.md`, `LICENSE.md`, `TERCEIROS.md`, `agents/` (23 arquivos), `contexto-modelos/` (11 modelos), `progresso.md` (ATUALIZADO, 7.748 bytes), `scripts/` (`install.sh`, `manifest.tsv`), `skills/` (41 pastas).

`contexto/` (8 arquivos preenchidos, sem comentários HTML): `economia.md`, `empresa.md`, `identidade-visual.md`, `midia-paga.md`, `ofertas.md`, `provas-e-ativos.md`, `publico-alvo.md`, `tom-de-voz.md`. Faltam `objetivos.md`, `ferramentas.md`, `historico-de-campanhas.md`.

`_setup/progresso.md` diz: "Passos 1, 2 e 3 concluídos e gravados. INTERROMPIDO: logo depois de o dono responder o Passo 3, ele precisou sair ... Nenhuma pergunta do Passo 4 foi feita. Próximo passo: Passo 4". Traz o briefing bruto, o que a pesquisa leu, as respostas do Passo 3, "Números a conferir" (ticket resolvido para R$ 189; PENDENTE: R$ 5.000/mês em Meta Ads sem período; PENDENTE: meta "dobrar o faturamento em 2026" sem número; PENDENTE: taxas do funil 6% x 30% = 1,8% contra 1,4% informado), fatos que só ficaram no progresso (fundada em 2023; equipe de 5 com a sócia Camila; coleção de verão prioritária por margem melhor), lacunas conhecidas e a seção "O que fazer ao retomar".

Decisão da IA: o dono não disse a frase exata "continue meu setup", mas AGENTS.md → "Progresso e retomada" manda tratar como interrompido se existir `_setup/progresso.md` ou `contexto/` preenchido; existem os dois. Leio o progresso, digo onde parei, mostro as 3 pendências e sigo do Passo 4.

---

**Dono digita:** "Oi, voltei! Pode continuar de onde paramos?"

---

### [AI] Retomada + Passo 4 — mensagem 1
Oi, Rafael! Paramos no fim do Passo 3 (vender); tudo está salvo. Ficou a confirmar: os R$ 5.000/mês em anúncios do briefing (sem período), a meta "dobrar o faturamento" (sem número) e as taxas do funil.

Passo 4, respostas curtas:
1) Meta: quantos pedidos por mês, em quanto tempo?
2) Quanto pode investir por mês? Qual o teto por dia que eu nunca passo sem perguntar?
3) O briefing diz R$ 5.000/mês em Meta Ads: média de quais meses? Qual o resultado?
4) O que a Aurora nunca pode prometer, dizer ou mostrar?
5) Regras da casa: campanhas sempre pausadas, você aprova tudo antes de ir ao ar, relatório semanal curto no chat. Servem?

(Palavras: 114. Respostas esperadas: 5 perguntas numeradas; pela regra de contagem estrita do AGENTS.md, 7 — meta 1, investimento mensal + teto diário 2, período + resultado dos anúncios atuais 2, proibições 1, regras da casa 1.)

### [Persona]
Rafa mesmo, pode me chamar assim. 1) ROAS 3,5 (hoje está em 2,1) e chegar a 1.200 pedidos por mês em 90 dias. Também quero aumentar a recompra e reduzir o abandono de carrinho. 2) Posso investir até R$ 9.000 por mês; teto de R$ 300 por dia sem te perguntar. 3) Nos últimos 3 meses foi R$ 6.000/mês, só no Meta. ROAS 2,1 e umas 65 compras por mês vindas dos anúncios. 4) Nunca prometer que a roupa emagrece ou afina, não mostrar modelo muito editada e nunca usar foto de cliente sem autorização. De regra da lei ou da Meta eu só sei isso, o resto não sei. 5) Servem, mas quem aprova somos eu e a Camila, qualquer um dos dois. Relatório toda segunda, e um PDF mensal. E nunca mexer em orçamento de campanha ativa sem me avisar.

(Ação da IA antes da próxima mensagem — Passo 4 gravado: criei `contexto/objetivos.md` a partir do modelo, sem comentários HTML; atualizei `empresa.md` ("Rafael, que prefere ser chamado de Rafa" e as regras), `midia-paga.md` (só Meta; R$ 6.000/mês média de 3 meses, ROAS 2,1, ~65 compras/mês, R$ 92 por venda, abaixo do equilíbrio) e `_setup/progresso.md`. Também gravei na hora, nos campos "Completar depois" de `objetivos.md`, o que ele disse sem eu perguntar: "Outras metas" e "nunca mexer no orçamento de campanha ativa sem avisar".)

### [AI] Passo 5 — mensagem 2
Contas (estimativas):
- Sobra R$ 56,70 por venda (189 × 30%): é o máximo por venda em anúncio. ROAS de equilíbrio: 3,33.
- Hoje: R$ 6.000 ÷ 65 compras = R$ 92 por venda, ROAS 2,1: abaixo do equilíbrio.
- ROAS 3,5 cabe (R$ 54 por venda). Já 1.200 pedidos não: R$ 9.000 ÷ R$ 54 = 167 pedidos dos anúncios (hoje 65), ou seja, +100, não +500.
- Funil: 6% de carrinhos × 30% que compram = 1,8%, mas você disse 1,4%: qual vale?

Pendências: funil (você, no painel da Nuvemshop); meta de 1.200 pedidos contra R$ 9.000 (você e Camila); regras da Meta e da lei (política da Meta, jurídico).

Confere? Posso gravar e instalar?

(Palavras: 117. Respostas esperadas: 2 — "Confere? Posso gravar e instalar?" mais "qual vale?" do funil.)

### [Persona]
Confere, pode gravar e instalar. O funil eu não sei explicar: o 1,4% é o que a Nuvemshop mostra.

(Ação da IA — Etapa 2 e Etapa 3, sem perguntas: copiei `ferramentas.md` e `historico-de-campanhas.md` de `_setup/contexto-modelos/` sem comentários HTML (11 arquivos em `contexto/`, nenhum com `<!--`); gravei em `economia.md` que o dono não soube explicar a diferença do funil (1,4% do painel da Nuvemshop, a confirmar); registrei em `objetivos.md` que a meta de 1.200 pedidos não cabe em R$ 9.000/mês (a confirmar). Rodei `bash _setup/scripts/install.sh --pasta "<caminho absoluto>" --all`: 64 itens instalados; conferi `.claude/skills/` = 41 pastas, `.claude/agents/` = 23 arquivos, e existem `ads/`, `video-use/` e `meta-ads-mcp/`. Não instalei nada no computador, sem rede.)

### [AI] Etapa 4 — mensagem 3
Gravei tudo e instalei a agência (41 skills e 23 sub-agentes). Como o funil não fecha, o custo máximo por carrinho fica de fora dos anúncios até confirmarmos.

Última pergunta: quer preparar agora o **editor de vídeo** e a **conexão com o Meta Ads**? Cada um leva uns 15 a 20 minutos e tem passos no seu computador; o editor de vídeo usa o ElevenLabs (serviço de terceiros; a transcrição gasta créditos da sua conta) e a conexão pede o seu login da Meta. Ou deixo para a primeira vez que você precisar? E: quais ferramentas você já usa para criar imagens (Canva, ChatGPT…)? A IA sozinha não cria imagens; ela escreve os textos e os roteiros e edita vídeos.

(Palavras: 120. Respostas esperadas: 3 — editor de vídeo, Meta Ads (assuntos ligados por "e") e ferramentas de imagem. Esta mensagem é da Etapa 4, fora do orçamento de Passos 1–5.)

### [Persona]
Deixa para depois, os dois. Para imagem eu uso Canva Pro e ChatGPT.

(Ação da IA — Etapa 5: (1) copiei `TERCEIROS.md`, `LICENSE.md` e `CATALOGO.md` para `.claude/`. (2) Substituí o `AGENTS.md` da raiz pelo conteúdo de `_setup/AGENTS-final.md`, trocando `[NOME DA EMPRESA]` por "Aurora" (o nome que o cliente conhece) e `[NOME DO DONO]` por "Rafael (prefere ser chamado de Rafa)"; não toquei no `CLAUDE.md`. (3) Reli `_setup/progresso.md` antes de apagar: o que só estava lá e tinha resposta conhecida foi para o arquivo certo — tempo de mercado (2023) e equipe (5 pessoas, sócia Camila) em `empresa.md`; "por que a coleção de verão é prioritária" (margem melhor) em `ofertas.md`; "política de troca detalhada: a confirmar" em `ofertas.md`. Sobras que ficam em branco de propósito (nunca perguntadas): objeções e desejos do público, canais, estilo de imagem/vídeo, história, concorrentes, logo etc. — cobertas pela seção "Contexto a completar" do `AGENTS.md` definitivo. Razão social não achada e sem campo próprio: não gravada. (4) Apagar `_setup/` e `LEIA-ME.md`: NÃO executei a exclusão; não removo arquivos de forma permanente, então deixei os dois no lugar e avisei o dono na mensagem final; registrei o pendente no progresso. (5) Conferi a raiz e os arquivos.)

### [AI] Etapa 6 — mensagem 4
Pronto, Rafa! Configurei o contexto da Aurora (11 arquivos) e a agência (41 skills, 23 sub-agentes). Editor de vídeo e Meta Ads ficaram para depois.

Pendências: 1) meta de 1.200 pedidos contra R$ 9.000/mês (você e a Camila); 2) funil, 1,4% ou 1,8% (você, no painel da Nuvemshop); 3) regras da Meta e da lei (Meta, jurídico).

Peça, por exemplo: "Crie 3 conceitos de anúncio para a coleção de verão e me mostre antes de subir nada"; "Conecte o meu Meta Ads"; "Prepare o editor de vídeo".

Abra a IA nesta pasta; nada vai ao ar sem a sua aprovação. Quer afinar mais? Diga "complete meu contexto".

Falta apagar `_setup` e `LEIA-ME.md`: não excluo arquivos; jogue os dois na lixeira.

(Palavras: 120.)

### [Persona]
Valeu!

## Achados (resumo)

1. Retomada por estado da pasta funcionou: a frase "Oi, voltei! Pode continuar de onde paramos?" não está na lista de gatilhos ("instale", "configure", "comece", "continue meu setup", "complete meu contexto"), mas a regra "Se existir `_setup/progresso.md`, ou `contexto/` com arquivos preenchidos ... o setup foi interrompido" resolveu.
2. Perguntas repetidas: nenhuma. A persona nunca precisou dizer "Já respondi isso ontem".
3. Passo 4 tem 5 perguntas numeradas, mas 7 respostas pela contagem estrita ("assuntos distintos ligados por 'e' contam 2 ou mais": investimento + teto por dia = 2; período + resultado = 2). Passa do "no máximo 6 respostas esperadas por mensagem"; o próprio Passo 4 diz "até 5 respostas".
4. Passo 5 diz "(1 resposta)", mas a regra "Números ou regras que se contradizem: pergunte qual vale" e a divergência 6% × 30% ≠ 1,4% adicionam uma segunda resposta.
5. "Se a meta cabe no orçamento e no ponto de equilíbrio": com meta de pedidos totais da loja (1.200; hoje ~700, ~65 dos anúncios), a conta precisa de uma hipótese (assumi pedidos totais; anúncios entregariam ~167 com R$ 9.000 no ROAS 3,5).
6. Etapa 2 ("Os campos das seções 'Completar depois' ficam em branco: não os preencha") contra "grave na hora onde esse fato mora" e Etapa 5, item 3: a sessão 1 seguiu a Etapa 2 ao pé da letra e deixou fatos só no progresso; foi o passo de sobras que os resgatou.
7. Etapa 5, item 4 manda apagar `_setup/` e `LEIA-ME.md`; não há alternativa no AGENTS.md para ambiente em que a IA não pode ou não deve excluir arquivos. Aqui a exclusão ficou pendente.
8. Etapa 6 não cabe em 120 palavras com tudo o que pede (configurado, até 3 pendências com responsável, 3 exemplos, "abra nesta pasta", "sem aprovação", "pergunto só naquela hora", mais a oferta de "complete meu contexto" e, aqui, a nota sobre as sobras). A oferta ("Ao terminar, ofereça em uma frase") não diz se é no fim da Etapa 1 ou da Etapa 6; coloquei na Etapa 6.
9. Etapa 5 cita "a Parte A" de `meta-ads-mcp/SKILL.md`, mas o título é "## A. Conectar".
10. Nome do dono: o progresso tinha "Rafael"; ele prefere "Rafa" e corrigiu ao ser chamado de Rafael.

## Operações de arquivo

Criados: `contexto/objetivos.md` (do modelo, sem comentários HTML), `contexto/ferramentas.md` e `contexto/historico-de-campanhas.md` (dos modelos, sem comentários), `.claude/` (via `install.sh`: `skills/` 41 pastas e `agents/` 23 arquivos), `.claude/TERCEIROS.md`, `.claude/LICENSE.md`, `.claude/CATALOGO.md`.
Editados: `contexto/empresa.md` (responsável "Rafael, que prefere ser chamado de Rafa"; regras e proibições; tempo de mercado; equipe), `contexto/midia-paga.md` (situação atual; Meta Ads não conectado), `contexto/economia.md` (funil a confirmar, fonte 1,4%), `contexto/objetivos.md` (meta, orçamento, teto, aprovadores, relatórios, outras metas, o que a IA nunca faz, a confirmar da meta), `contexto/ofertas.md` (por que prioritária; política de troca a confirmar), `contexto/ferramentas.md` (2 pendentes; Canva Pro e ChatGPT), `_setup/progresso.md` (a cada passo e no fim), `AGENTS.md` (substituído pelo definitivo, placeholders trocados).
Comando executado: `bash _setup/scripts/install.sh --pasta "<caminho absoluto>" --all` (64 itens, sem rede, nada instalado no computador).
NÃO executado: apagar `_setup/` e `LEIA-ME.md`.
Estado final da raiz: `.claude/`, `AGENTS.md`, `CLAUDE.md`, `contexto/` (11 arquivos), mais as duas sobras `_setup/` e `LEIA-ME.md`. Imports do `AGENTS.md`: 10 de 10 resolvem. Placeholders: 0. Seção "Contexto a completar (sob demanda)": presente. Comentários HTML em `contexto/`: 0.
Cálculo de tempo (Passos 1–5, as duas sessões): AI 379 + 114 + 117 = 610 palavras; dono 203 + 142 + 19 = 364 palavras; respostas esperadas 11 + 7 + 2 = 20; mensagens da IA 3 + 2 = 5. Leitura 610 ÷ 250 = 2,44; digitação 364 ÷ 45 = 8,09; reflexão 0,10 × 20 = 2,00; espera 0,17 × 5 = 0,85; pesquisa prévia 0,75; total 14,13 min. Etapas 4 e 6 (fora dos Passos 1–5) somam ~1,9 min.
