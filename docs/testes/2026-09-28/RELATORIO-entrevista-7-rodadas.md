# Relatório do teste — entrevista de 7 rodadas do Mapa da IA

> **Atualização (mesmo dia):** este relatório descreve a entrevista de 7 rodadas, que foi **substituída** por uma entrevista expressa de ~10 minutos. Veja `AUTOCRITICA-e-entrevista-expressa.md` nesta pasta. O que segue continua válido como registro do primeiro ciclo de testes (e do mecanismo de salvar/retomar, que foi mantido).

**Data:** 28/09/2026 · **Produto testado:** `dist/o-mapa-da-ia-2026.09.28.zip` · **Método:** simulação ponta a ponta com IA fazendo os dois papéis (o assistente que segue o `AGENTS.md` e um dono fictício que responde só pela ficha da persona).

## 1. Resposta direta

**A entrevista funciona bem — depois de uma correção importante.** O primeiro teste mostrou uma falha grave: **nada era gravado em disco até o fim da entrevista**, então se o dono fechasse a janela na metade, a pasta voltava idêntica à recém-descompactada e ele perdia as ~50 respostas. Corrigi (progresso salvo a cada rodada, arquivo de retomada, roteiro de despedida) e **refiz o teste**: a versão corrigida fez a entrevista completa sem impasse, e uma IA nova, sem memória, retomou a pasta interrompida só pelo que estava gravado nela, **sem repetir nenhuma pergunta**.

Notas do reteste (1 a 5, dadas pelo agente que executou): clareza das perguntas **4**, tamanho/cansaço **3**, completude dos dados **5**, fidelidade (sem inventar) **4**, adequação a dono leigo **4**.

**Ressalvas honestas**
- **É longa:** 22 mensagens da IA na entrevista (26 no fluxo inteiro, com instalação), 118 perguntas numeradas, ~55 a 65 minutos estimados (não medi relógio). A promessa ao comprador agora é "50 a 70 minutos, 20 a 25 mensagens", com a opção de parar depois das 5 essenciais (~35–40 min).
- **Foi simulação:** o mesmo agente faz IA e dono, e o dono "coopera" mais do que um humano. Não substitui o teste com uma pessoa de verdade.
- **Os ajustes finais** (seção 7) vieram depois do último teste e **não foram re-simulados**.

## 2. Como testei

| Teste | Persona | O que exercitou | Versão |
|---|---|---|---|
| A | **Dra. Carla — Clínica Sorriso Vivo** (odontologia; setor regulado; leiga em tecnologia) | Entrevista completa R0→R7, instalação e limpeza; dados desconhecidos; contradição de números; depoimentos sem autorização escrita; site que não abre | inicial e corrigida |
| B | **Rafael — Aurora Moda Feminina** (loja online; já anuncia; entende alguns termos) | **Cola um briefing pronto** (com dois números divergentes do que dirá depois); **interrompe na Rodada 5**; sessão 2 com **IA nova sem memória** retoma só pela pasta e faz R6, R7 e o fechamento | inicial (só sessão 1) e corrigida (sessões 1 e 2) |

Regras do teste: a IA seguia o `AGENTS.md` **literalmente**; sem rede e sem instalar nada na máquina; operações de arquivo reais (progresso, arquivos de contexto, `install.sh`, limpeza). Toda mensagem foi registrada **na íntegra** (evidências na seção 10).

## 3. Números (reteste A, versão corrigida)

| Rodada | Msgs IA | Perguntas numeradas | Palavras IA |
|---|---|---|---|
| 0 pesquisa prévia | 1 | 4 | 188 |
| 1 Empresa | 3 | 15 | 373 |
| 2 Ofertas e economia | 4 | 21 | 513 |
| 3 Público | 3 | 16 | 425 |
| 4 Marca e tom de voz | 3 | 18 | 382 |
| 5 Objetivos e regras | 2 | 11 | 326 |
| 6 Provas e materiais | 2 | 12 | 269 |
| 7 Mídia paga | 4 | 21 | 497 |
| **Entrevista (R0–R7)** | **22** | **118** | **2.973** |
| Etapas 2, 4 e 6 | 4 | 9 | 838 |
| **Fluxo inteiro** | **26** | **127** | **3.811** |

Respostas esperadas por mensagem: nunca mais de 6. Resumos de abertura: todos ≤ 40 palavras. A dona respondeu 1.294 palavras no total. **Cobertura dos arquivos** (144 campos em 9 arquivos): 91 preenchidos, 27 parciais com `a confirmar`, 23 que a dona não soube, 3 nunca perguntados; **nenhum fato inventado**.

## 4. As 7 rodadas e todas as perguntas

As perguntas abaixo são **as literais** da execução do reteste A (versão corrigida), na ordem em que foram feitas. A IA redige as perguntas a partir dos temas do `AGENTS.md`; com outro dono o texto varia (ver apêndice, cenário B). Antes de cada mensagem a IA faz um resumo de até 2 frases do que ouviu (não listado aqui).

### Rodada 0 — Pesquisa prévia

- **Arquivo salvo ao fim da rodada:** `_setup/progresso.md` (criado após a primeira resposta)
- **Objetivo:** Pegar documento pronto, site, Instagram e concorrentes para pesquisar antes de perguntar.
- **Como se saiu:** O site fictício não abriu: a IA avisou na primeira mensagem da Rodada 1 e seguiu sem esperar; na Rodada 3 pediu a bio do Instagram e o texto "Sobre" como alternativa (fallback novo). Não havia documento pronto.

**Mensagem 1**

1. Você tem algum documento pronto sobre a empresa (apresentação, plano de negócios, um resumo)? Se tiver, cole aqui ou me diga o caminho do arquivo.
2. Qual é o endereço do site?
3. Qual é o Instagram (e outras redes, se tiver)?
4. Quais são 2 ou 3 concorrentes? (nome ou link)

### Rodada 1 — Empresa

- **Arquivo salvo ao fim da rodada:** `empresa.md`
- **Objetivo:** Quem é o dono, o que a empresa faz, diferencial, concorrentes, setor regulado e — **uma única vez** — as regras e proibições.
- **Como se saiu:** 3 mensagens, 15 perguntas. As proibições (nunca prometer, dizer ou mostrar) foram perguntadas só aqui e ficaram só em `empresa.md`; o que a dona não sabia sobre o conselho (CRO) virou `a confirmar` com quem confirmar. Mensagem 3 concentra 3 assuntos (concorrentes, setor regulado, proibições) — é a mais densa da rodada.

**Mensagem 1**

1. Qual é o seu nome completo e como prefere que eu te chame?
2. Qual é o nome da empresa, do jeito que os clientes conhecem?
3. O que a empresa faz e para quem?
4. Onde vocês atendem (bairro, cidade, região)?

**Mensagem 2**

1. Há quanto tempo a clínica existe?
2. Quantas pessoas trabalham aí?
3. Qual é o WhatsApp ou telefone comercial que os clientes usam?
4. Por que o paciente escolheria a Sorriso Vivo e não outra clínica? (o diferencial)
5. Como a clínica começou? Conte a história em umas 2 linhas.

**Mensagem 3**

1. Em geral, o que os concorrentes (Odonto Campinas Centro, Dr. Ricardo Alves e SorrisoMais) fazem bem?
2. E onde a Sorriso Vivo é melhor do que eles?
3. O seu setor é regulado por algum conselho ou lei específica? (como saúde, finanças, jurídico)
4. Existe algum número de registro ou licença que precisa aparecer nos anúncios?
5. O que a marca nunca deve prometer, dizer ou mostrar, em texto e em imagem?
6. O que você já sabe que é proibido ou limitado no seu setor?

### Rodada 2 — Ofertas e economia

- **Arquivo salvo ao fim da rodada:** `ofertas.md`, `economia.md`
- **Objetivo:** Preços, oferta prioritária, condições, funil, ticket, margem e capacidade — a base do ponto de equilíbrio dos anúncios.
- **Como se saiu:** 4 mensagens, 21 perguntas: a rodada mais pesada. Quando a dona não soube a "promessa central", a IA **propôs** três opções e ela escolheu (mensagem 3). Cálculo mostrado e marcado como estimativa: margem R$ 1.470 por venda (ticket R$ 4.200 × 35%), ROAS de equilíbrio 2,86, R$ 588 por avaliação (1.470 × 40% de fechamento). A confirmação das contas caiu na abertura da Rodada 3.

**Mensagem 1**

1. Quais serviços a clínica vende e quanto custa cada um?
2. Qual deles você quer anunciar agora?
3. Por que esse?
4. Onde a pessoa pede ou compra hoje? Existe uma página ou um link?
5. Tem garantia, bônus ou alguma condição especial?

**Mensagem 2**

1. Quais formas de pagamento e parcelamento vocês aceitam?
2. Como o paciente compra, do primeiro contato até pagar?
3. Quem atende e em quanto tempo responde?
4. Quantas avaliações novas por mês a clínica aguenta atender sem piorar o serviço?
5. Qual é a promessa principal do implante, ou seja, o que a pessoa ganha escolhendo vocês?

**Mensagem 3**

1. Promessa do implante — qual combina mais? (A) Um implante feito com cuidado e sem pressa, numa clínica que acolhe quem tem medo de dentista. (B) Implante sem moldagem incômoda, com scanner digital, parcelado em até 12x. (C) Comece por uma avaliação gratuita, sem compromisso, para entender o seu caso.
2. Lentes: serve "Cuidar do sorriso que te incomoda, com acolhimento e explicação clara de cada passo"?
3. Clareamento: serve "Um sorriso mais claro, sem pressa e num atendimento acolhedor"?
4. Quanto cada cliente gasta, em média, por compra (o ticket médio)? Me diga o do implante e, se for diferente, o de todos os tratamentos juntos.
5. Quanto sobra de cada venda depois de pagar produto, frete, taxas e devoluções (no seu caso, o que custa cada tratamento e as taxas do cartão)? Pode ser em porcentagem: é a margem.

**Mensagem 4**

1. De cada 10 pessoas que chamam no WhatsApp, quantas agendam a avaliação?
2. De cada 10 avaliações, quantas fecham tratamento?
3. Quanto tempo leva entre a avaliação e o fechamento?
4. Os pacientes costumam voltar e comprar de novo?
5. Quais são as épocas mais fortes e mais fracas do ano?
6. Existem datas ou campanhas fixas (Dia das Mães, Black Friday, formaturas…)?

### Rodada 3 — Público

- **Arquivo salvo ao fim da rodada:** `publico-alvo.md`
- **Objetivo:** Cliente ideal, dores, objeções, o que decide a compra, onde está, melhores clientes e lista de clientes (só registrar que existe).
- **Como se saiu:** 3 mensagens, 16 perguntas. Nunca pede para colar a lista de clientes; pergunta só se há consentimento. Aqui entraram os pedidos de bio e "Sobre" por causa do site inacessível.

**Mensagem 1**

1. Essas contas conferem com o que você conhece do seu negócio?
2. Qual é a faixa de renda desse público?
3. Quem decide o tratamento?
4. Quem paga?
5. Quais são as principais dores dessas pessoas (o que incomoda, o que já tentaram e não deu certo)?
6. O que elas querem alcançar?

**Mensagem 2**

1. Quais são as objeções mais comuns, ou seja, o motivo que faz a pessoa não fechar?
2. O que ela faz antes de comprar e com quem compara?
3. O que faz ela decidir por uma clínica?
4. Como ela fala do problema? Que palavras usa?
5. Onde essas pessoas estão (Instagram, Google, WhatsApp, indicação, outros)?

**Mensagem 3**

1. Quem são os seus melhores clientes, os que mais compram ou mais lucram?
2. Existe uma lista de clientes (contatos ou pacientes cadastrados)?
3. Essas pessoas autorizaram receber anúncios (consentimento)?
4. Como não consegui abrir o seu Instagram, pode colar aqui a bio do perfil?
5. E o texto "Sobre" do site, pode colar?

### Rodada 4 — Marca e tom de voz

- **Arquivo salvo ao fim da rodada:** `tom-de-voz.md`, `identidade-visual.md`
- **Objetivo:** Como a marca fala, palavras, exemplos, referências, logo, cores, fontes e estilo de imagem e vídeo.
- **Como se saiu:** 3 mensagens, 18 perguntas. "Marca em 3 palavras" e "palavras que usa": ela não soube, a IA propôs opções e ela escolheu. As proibições **não** foram perguntadas de novo — só confirmadas ("você já disse que nunca…, quer acrescentar algo sobre o visual?").

**Mensagem 1**

1. Como a marca fala: de forma formal, próxima, técnica, com humor?
2. Trata o cliente por "você", "senhor(a)" ou pelo primeiro nome?
3. Usa humor, emojis ou gírias?
4. Se a marca fosse resumida em 3 palavras, quais seriam?
5. Que palavras e expressões a marca gosta de usar?
6. Que palavras e expressões a marca evita?

**Mensagem 2**

1. A marca em 3 palavras: "acolhedora, próxima e profissional". Serve?
2. Palavras que a marca usa — (A) acolher, cuidar, sem pressa, sorrir sem medo; (B) planejar, explicar cada passo, sem surpresa, transparência. Qual combina mais, ou o que você trocaria?
3. Pode me passar 2 ou 3 textos reais que representem a marca (legenda, mensagem, trecho de anúncio)?
4. Que marcas ou anúncios você admira, e por quê?
5. E quais você não quer parecer, e por quê?
6. "Milagre" e "dor zero" são coisas que a marca nunca deve dizer. Posso registrar as duas também nas regras e proibições?

**Mensagem 3**

1. Onde está o arquivo do logo (pasta ou link)?
2. Quais são as cores da marca? Se souber, o código (hex).
3. Quais fontes (tipos de letra) vocês usam?
4. Em uma frase, como é o visual da marca?
5. Como são as imagens e os vídeos da marca (fotos reais ou de banco, ritmo, legendas, quem aparece)?
6. Você já disse o que a marca nunca promete, diz ou mostra. Quer acrescentar algo sobre o visual, algo que nunca deve aparecer em imagem?

### Rodada 5 — Objetivos e regras da casa

- **Arquivo salvo ao fim da rodada:** `objetivos.md`
- **Objetivo:** Meta, prazo, como medir, retorno desejado e as regras de como a IA trabalha (pausadas, quem aprova, teto, relatórios).
- **Como se saiu:** 2 mensagens, 11 perguntas. Conferência feita: R$ 2.400 ÷ 40 avaliações = R$ 60 por avaliação, abaixo do limite de R$ 588. A IA sugeriu a métrica e o retorno desejado a partir do ponto de equilíbrio, em vez de perguntar de forma aberta.

**Mensagem 1**

1. Qual é a meta principal do momento (mais contatos, agendamentos, vendas…)?
2. Qual é o número e o prazo dessa meta?
3. Tem outras metas?
4. Qual é o teto de orçamento que a IA nunca deve ultrapassar sem te perguntar (por dia ou por mês)?
5. Posso criar campanhas prontas, sempre pausadas (montadas, mas desligadas, esperando você aprovar), para você revisar?

**Mensagem 2**

1. Como medir: contar as avaliações agendadas pela recepção que vieram do WhatsApp, semana a semana. Combina?
2. Retorno desejado dos anúncios: até R$ 60 por avaliação agendada (o que o orçamento pede para chegar a 40), e nunca acima de R$ 588. Combina?
3. Quem aprova antes de qualquer campanha ir ao ar?
4. Com que frequência quer os relatórios: semanal ou mensal?
5. Em que formato: resumo curto no chat, PDF, planilha?
6. Tem algo que a IA nunca deve fazer em contas de anúncios e no orçamento, além das regras de conteúdo que você já me deu?

### Rodada 6 — Provas e materiais

- **Arquivo salvo ao fim da rodada:** `provas-e-ativos.md` (+ pasta `materiais/`)
- **Objetivo:** Depoimentos (com autorização), avaliações, números citáveis, materiais existentes e onde estão, quem grava vídeo.
- **Como se saiu:** 2 mensagens, 12 perguntas. Pegou a contradição "2.800 × mais de 3.000 pacientes": a dona não soube qual vale, então os dois foram registrados com a fonte, `a confirmar` e "não usar em anúncios até confirmar". Ofereceu criar a pasta `materiais/` e a dona aceitou.

**Mensagem 1**

1. Que depoimentos de clientes vocês têm (texto, vídeo, prints)?
2. Eles autorizaram o uso, e de que jeito (por escrito ou de outra forma)?
3. Qual é a nota e o número de avaliações no Google (ou em outro lugar)?
4. Que resultados ou números vocês podem citar, e de onde vêm?
5. Têm clientes conhecidos, prêmios ou aparições na imprensa?
6. Que materiais vocês já têm (fotos da clínica e da equipe, vídeos, tabela de preços)?

**Mensagem 2**

1. Qual desses dois números eu devo usar?
2. De onde vem cada um?
3. Onde estão guardados os materiais (pasta, link)?
4. O uso deles está autorizado (principalmente imagem de pacientes)?
5. Quem topa aparecer e gravar vídeos no celular?
6. Posso criar uma pasta chamada "materiais" nesta pasta, para você colocar o logo, as fotos e os vídeos?

### Rodada 7 — Mídia paga hoje

- **Arquivo salvo ao fim da rodada:** `midia-paga.md`
- **Objetivo:** O que já anuncia, resultado, quem cuida, contas e acessos, site e destino, histórico de problemas.
- **Como se saiu:** 4 mensagens, 21 perguntas: junto com a Rodada 2, a mais longa. Termos técnicos explicados na hora (Business Manager, pixel, WhatsApp Business, Google Analytics). Comparou o resultado atual (R$ 75 por contato) com o ponto de equilíbrio e a meta.

**Mensagem 1**

1. Onde você anuncia hoje?
2. Quanto investe por mês?
3. Que resultado tem (por exemplo, quantos contatos por mês)?
4. Quem cuida dos anúncios hoje (agência, freelancer, você, outra pessoa)?
5. O que já deu certo ou errado nos anúncios?
6. O que você quer mudar?

**Mensagem 2**

1. O orçamento mensal disponível para anúncios é o mesmo teto de R$ 2.400 da Rodada 5?
2. Em quais plataformas você tem interesse em anunciar, por ordem de prioridade?
3. A empresa tem um Business Manager (a "conta-mãe" da empresa na Meta, onde ficam as páginas e as contas de anúncio)?
4. Qual é a conta de anúncios da Meta (nome ou número)?
5. O Instagram @sorrisovivo.clinica é uma conta profissional (e não pessoal)?
6. Vocês têm o pixel ou a API de Conversões (o código que avisa a Meta quando alguém compra ou chama no WhatsApp)?

**Mensagem 3**

1. Você já usou o Google Ads (a plataforma de anúncios do Google)?
2. Tem Google Analytics ou Tag Manager (painéis que contam as visitas do site)?
3. O WhatsApp da clínica é o WhatsApp Business (a versão para empresas)?
4. Onde vocês anotam contatos e vendas (planilha, sistema)?
5. Em que plataforma o site foi feito (WordPress, Wix, Shopify…)?
6. Existem páginas de destino além da home (links)?

**Mensagem 4**

1. Onde a conversão acontece, ou seja, onde a pessoa faz o que você quer (compra, chama no WhatsApp, agenda)?
2. Como vocês medem quantos contatos e avaliações vêm dos anúncios?
3. Já teve conta bloqueada, anúncio reprovado ou alguma restrição?

## Etapas depois da entrevista

### Etapa 2 — Fechamento do contexto

- **Como se saiu:** Conferência cruzada entre rodadas em **uma** mensagem (4 itens que não fechavam) + até 5 pendências, cada uma com quem pode resolver.

**Mensagem 1**

1. Os "uns 20 por mês": na Rodada 5 você falou em avaliações agendadas e na Rodada 7 em contatos no WhatsApp. São a mesma coisa ou são números diferentes?
2. A meta de 40 avaliações por mês é exatamente o que a clínica aguenta atender, sem folga. Mantemos 40 ou prefere outro número?
3. Antes e depois: a marca aceitaria com autorização escrita, mas você disse que o CRO não permite. Vou tratar como proibido até o CRO confirmar. Tudo bem?
4. Imagem de paciente: na Rodada 1 você disse "só com autorização por escrito" e na Rodada 5 "nunca usar". Vou registrar "nunca usar imagem de paciente". Certo?
5. Quer ajustar alguma coisa antes de eu instalar tudo?

### Etapa 4 — Ferramentas

- **Como se saiu:** A IA leu os dois guias (video-use e meta-ads-mcp) **antes** de perguntar, explicou custo e requisitos em uma frase e, ao ouvir "acho que tenho um Business Manager mas não sei", ofereceu conferir junto. Ambos ficaram em "Pendentes".

**Mensagem 1**

1. Editor de vídeo: ele instala alguns programas no seu computador (pode pedir a senha do computador) e usa o ElevenLabs, um serviço de terceiros que transcreve a fala dos vídeos; a transcrição gasta créditos da sua conta lá, e você precisa criar uma chave nele. Quer fazer agora?
2. Meta Ads (Facebook e Instagram): você entra com o seu login do Facebook numa janela da própria Meta (eu nunca peço a sua senha), e é preciso ter a "conta-mãe" da empresa na Meta (o Business Manager) com uma conta de anúncios ligada à sua Página. A Meta ainda está em fase de testes, então algumas funções podem faltar. Quer fazer agora?
3. Imagens: quais ferramentas de imagem você já usa ou assina (Canva, ChatGPT, Gemini, Midjourney, Higgsfield…)? Um aviso honesto: sozinha, a IA não cria imagens. Ela escreve os briefings, os textos e os roteiros e edita vídeos; as imagens vêm das ferramentas que você já usa.

**Mensagem 2**

1. Quer que a gente confira isso agora, ou prefere deixar para depois?

### Etapa 6 — Encerramento

Não faz perguntas: repete as 3 pendências mais importantes com quem resolve cada uma e sugere 3 pedidos compatíveis com o que ficou conectado (aqui: "Conecte o meu Meta Ads", "Prepare o editor de vídeo" e conceitos de anúncio para implantes).

### Leitura crítica das perguntas

- **Bem formuladas:** linguagem simples com exemplo entre parênteses; um assunto por pergunta na maior parte; termos técnicos explicados na hora ("o ticket médio", "Business Manager… a conta-mãe da empresa na Meta"); perguntas abertas viram **propostas com alternativas A/B/C** quando o dono não sabe.
- **Densas:** Rodada 1 mensagem 3 (três assuntos), Rodada 2 (quatro mensagens de números) e Rodada 7 (quatro mensagens de contas). São as que mais cansam.
- **Dependem de contexto:** "Essas contas conferem com o que você conhece do seu negócio?" (Rodada 3), "Qual desses dois números eu devo usar?" (Rodada 6) e "Quer que a gente confira isso agora?" (Etapa 4) só fazem sentido com o parágrafo anterior. **Adicionei uma regra**: a pergunta de confirmação passa a trazer o dado dentro dela.
- **Podem ser opcionais no futuro:** datas fixas do calendário, Google Analytics/Tag Manager e a lista de páginas de destino têm pouco retorno para quem só quer começar; poderiam ficar para "complete meu contexto".

## 5. Cenário B — documento colado, interrupção e retomada

**Sessão 1 (interrompida na Rodada 5).** 15 mensagens de entrevista (respostas esperadas — R0: 4 · R1: 12 · R2: 24 · R3: 17 · R4: 14 · R5: 12). O briefing colado foi guardado bruto em `_setup/progresso.md` e evitou perguntas já respondidas nele (site, Instagram, produtos, público, equipe, diferencial; no primeiro teste a economia foi estimada em 8 a 9 perguntas). Divergências: o **ticket** (R$ 210 no briefing × R$ 189) foi pego porque a IA perguntou o período ("é dos últimos 90 dias?"), a **meta** ("dobrar o faturamento" × 1.200 pedidos) foi confrontada na Rodada 5, e o **investimento** (R$ 5.000 × R$ 6.000) ficou anotado como pendente para a Rodada 7. Conferência mostrada ao dono: com ROAS 3,5, 500 pedidos a mais pedem ~R$ 27 mil/mês contra o teto de R$ 9 mil — ele viu e mandou registrar assim.

**Quando o dono disse "preciso sair agora"**, a IA salvou tudo, atualizou o progresso e respondeu: *"Claro, pode ser! Salvei tudo o que você me contou. Quando voltar, abra esta pasta na IA e diga **continue meu setup** — eu retomo daqui."* Em disco ficaram `contexto/` com 7 arquivos preenchidos e `_setup/progresso.md` com rodadas concluídas/pendentes, o briefing bruto, a pesquisa prévia, "números a conferir", um resumo do que estava `a confirmar` e o "próximo passo ao retomar". **Nenhuma resposta ficou só no chat.**

**Sessão 2 (IA nova, sem memória).** Reconheceu a retomada **pelo estado da pasta** (não pela frase do dono: ele disse "Oi, voltei!", não "continue meu setup"), disse onde parou, mostrou 3 linhas do que estava `a confirmar` e perguntou se queria ajustar algo — o dono corrigiu o tratamento para "Rafa" e a IA atualizou o arquivo. **Perguntas repetidas: 0.** Na Rodada 7 perguntou o período do R$ 5.000 e do ROAS 2,1; o dono respondeu R$ 6.000 nos últimos 3 meses; a IA comparou com o ponto de equilíbrio (R$ 90 por venda contra o máximo de R$ 56,70; ROAS 2,1 contra 3,33) e conferiu a conta (65 × R$ 189 ÷ R$ 6.000 ≈ 2,05 — o que confirma os R$ 6.000). Como as Rodadas 6 e 7 foram feitas, a seção "Pendências do setup" **não** foi acrescentada. Estado final: raiz com `CLAUDE.md`, `AGENTS.md`, `contexto/`, `.claude/` e `materiais/`; 41 skills, 23 agentes, 11 arquivos de contexto; imports resolvidos.

## 6. O que os testes encontraram e o que foi corrigido

| Achado (teste inicial) | Gravidade | Correção | Verificado no reteste |
|---|---|---|---|
| Nada gravado durante a entrevista; interrupção = perda total; regra de retomada não disparava | **Alta** | `_setup/progresso.md`, gravação por rodada, retomada pelo estado da pasta, roteiro de despedida, saída após as essenciais | **Sim** (A2, B sessões 1 e 2) |
| "Apague o que está entre parênteses" colidia com rótulos como "(CPA)" e um aviso de segurança | **Alta** | Dicas dos modelos viraram comentários HTML `<!-- -->` | **Sim** (184 linhas conferidas, 0 perdas) |
| A mesma proibição perguntada 4 vezes | **Alta** | Perguntada uma vez (R1); depois só confirmada; mora só em `empresa.md` | **Sim** |
| Promessa de 30–40 min irrealista | Média | Promessa honesta: 50–70 min, 20–25 mensagens, parar quando quiser | Medido: 55–65 min, 22–26 mensagens |
| Economia incompleta (etapa intermediária, oferta prioritária, meta × orçamento, margem ambígua, loja online) | Média | Fórmulas por etapa, margem = depois de todos os custos, exemplo de loja online, conferências | **Sim** |
| 16 campos de modelo nunca perguntados | Média | Poda de campos de pouco valor + perguntas novas (melhores clientes, nome do dono, retorno desejado) | Caiu para 3 |
| Nome do dono nunca coletado | Média | Pergunta na R1 e campo "Responsável" | **Sim** |
| Sem plano B para site que não abre / sem site | Média | Avisar na R1, pedir bio e "Sobre", "não tem" | **Sim** |
| Número vindo de documento colado só era checado por acaso | Média | Confirmar com o período; guardar o texto bruto; confrontar na R5 e na R7 | **Sim** (ticket 210 → 189) |
| Jargão sem tradução | Média | Glossário com a forma simples de 17 termos | Parcial → ampliado |
| Saída técnica do `install.sh` repassada ao dono | Baixa | "Não repasse a saída de scripts" | **Sim** |

**Achados novos do reteste (32: 15 no teste A, 8 na sessão 1 do B e 9 na retomada; todos tratados no texto)**, principalmente de precisão: orçamento de mensagens, confirmações de conta fora do limite de 6, teto perguntado depois da conferência, contradição de regras (não só de números), fatos em dois arquivos, gênero fixo no manual final, referências a "Rodada N" dentro dos arquivos de contexto, autorização coletiva de depoimento, medição duplicada, migração de sobras do progresso antes da limpeza, ambiente que não instala programas.

## 7. Ajustes finais aplicados depois do último teste (não re-simulados)

Rodada 1: "onde perde" na comparação com concorrentes · Rodada 2: checagem de que as taxas do funil fecham entre si · Rodada 5: orçamento mensal e teto perguntados **antes** da conferência meta × orçamento · Rodada 7: comparação também com o custo que a meta exige; sem perguntar orçamento nem medição de novo; "não sabe" só anotado (oferta de conferir fica na Etapa 4.2) · Regras: rodadas de 2 a 4 mensagens; confirmações e avisos fora do limite de 6; item de lista não citado = "não citou"; aceite coletivo não vale como autorização individual; nenhuma referência a "Rodada N" nos arquivos de contexto; migrar sobras do progresso antes de apagar `_setup/`; **pergunta de confirmação traz o dado dentro dela**; glossário ampliado (hex, Meta Business Suite, Google Ads, GA4); manual final neutro quanto a gênero; promessa de duração 50–70 min.

## 8. Limites do teste

- **Sem humano real.** A entrevista pode ser mais cansativa, ou mais confusa, para quem nunca falou de "margem" ou "funil".
- **Tempo estimado**, não cronometrado.
- **Não testado:** dono que desiste na Rodada 2 ou recusa dar números; documento colado muito grande; Codex (não expande `@`; só a frase "Leia este arquivo e os arquivos indicados abaixo" protege); Windows e Cowork (sem `bash`; o caminho manual existe, mas não foi exercitado); instalação real do editor de vídeo e conexão real com a Meta (a Etapa 4 foi descrita e registrada como pendente, não executada); e o modo em que o dono escolhe "só as essenciais" e usa a agência com R6/R7 pendentes (a lógica existe no `AGENTS.md`, mas o caminho completo não foi simulado).

## 9. Recomendações

1. **Faça 2 ou 3 entrevistas com pessoas reais** (uma leiga, uma que já anuncia) medindo o tempo e anotando onde travam. É o teste que falta.
2. **Considere dividir a entrevista em duas sessões por padrão** ("essencial hoje, aprofundamento na próxima"): a retomada já funciona e resolveria o cansaço (nota 3 em tamanho).
3. **Reavalie perguntas de baixo retorno** (datas fixas, GA4/Tag Manager, páginas de destino) para "complete meu contexto".
4. Repita este teste com persona sempre que mexer em `setup/AGENTS.md` ou nos modelos (registrei essa regra no `CLAUDE.md`).

## 10. Evidências (em `docs/testes/2026-09-28/`)

- `1-clinica-versao-inicial-transcricao.md` e `…-analise.md` — teste A na versão inicial (27 achados)
- `1-loja-versao-inicial-transcricao.md` — cenário B, sessão 1, versão inicial (18 achados)
- `2-clinica-versao-corrigida-transcricao.md` e `…-analise.md` — reteste A, entrevista completa
- `2-loja-sessao1-interrompida-transcricao.md` e `2-loja-sessao2-retomada-transcricao.md` — reteste B
- `persona-A-clinica.md`, `persona-B-loja.md` — as fichas usadas

---

## Apêndice — perguntas do cenário B (loja online, com briefing colado)

Perguntas literais da sessão 1 (Rodadas 0 a 5) e da sessão 2 (Rodadas 6 e 7). Note que muitas perguntas da Rodada 1 sumiram porque o briefing já trazia as respostas.

**Rodada 0**

- Você tem algum documento pronto sobre a empresa (apresentação, plano de negócios ou um briefing, que é um resumo escrito)? Se tiver, cole o texto aqui ou me diga o caminho do arquivo.
- Qual é o site da empresa? (se não tiver, é só dizer "não tem")
- Qual é o Instagram (e outras redes, se tiver)?
- Quais são 2 ou 3 concorrentes? (o nome ou o link)

**Rodada 1**

- Qual é o seu nome e como prefere ser chamado?
- Os clientes conhecem a marca como "Aurora Moda Feminina" ou só como "Aurora"?
- Qual é o WhatsApp ou telefone comercial?
- Como a Aurora começou? Conte a história em umas 2 linhas.
- O setor de moda feminina tem regras especiais ou exige algum registro para anunciar (como acontece com saúde, finanças, suplementos, bebidas…)? Sim ou não?
- O que a Lojas Riachuelo online faz bem?
- E a Shein, o que faz bem?
- E a Marca Lume (@marcalume), o que faz bem?
- Em que a Aurora é melhor do que esses três?
- O que a marca nunca deve prometer, dizer ou mostrar, em texto e em imagem? (Pergunto isso só agora; nas próximas rodadas eu apenas confirmo.)
- E o que você já sabe que a lei ou as plataformas de anúncio proíbem ou limitam em moda? Se não souber, sem problema: eu marco como "a confirmar".

**Rodada 2**

- Qual é a faixa de preço dos vestidos (do mais barato ao mais caro)?
- E a dos conjuntos?
- E a das calças de alfaiataria?
- E a das blusas?
- Qual oferta você quer anunciar agora, em primeiro lugar?
- Por que essa e não outra?
- Qual é a promessa central da Aurora, a frase que resume o que a cliente ganha? Se não tiver uma pronta, eu proponho opções.
- Qual é o link da página onde a cliente compra a coleção de verão?
- Além da troca grátis na primeira compra (que li no briefing), existe alguma outra garantia?
- Existe algum bônus ou condição especial (por exemplo, frete grátis a partir de certo valor)?
- Quais são as formas de pagamento e o parcelamento?
- Qual é o caminho da cliente, do primeiro contato até o pagamento?
- Quanto cada cliente gasta, em média, por compra (ticket médio)? No briefing está ~R$ 210: esse valor é dos últimos 90 dias?
- Depois de pagar produto, frete, taxas de pagamento e devoluções, quanto sobra de cada venda, em %? (É essa a margem que uso nas contas.)
- Esse ticket e essa margem valem para a coleção de verão ou são a média da loja?
- Quanto tempo leva, do primeiro contato até a compra?
- Quem atende as clientes hoje?
- Em quanto tempo a equipe responde?
- O caminho até comprar é visita no site → carrinho → compra. De cada 100 visitas, quantas colocam algo no carrinho?
- E de cada 100 visitas, quantas terminam em compra?
- Quantos por cento dos clientes voltam a comprar (e em quanto tempo)?
- Quantos pedidos por mês a Aurora aguenta atender sem atrasar?
- Quais são as épocas fortes e as fracas nas vendas?
- Quais são as datas fixas do calendário que vocês aproveitam (Dia das Mães, Black Friday…)?

**Rodada 3**

- Do briefing eu já tenho: mulheres de 22 a 38 anos, classes B/C. Falta algo importante no perfil dela (por exemplo, o que faz da vida, como compra)?
- Quem decide a compra?
- E quem paga?
- Quais são as principais dores dela (o que incomoda, o que já tentou e não deu certo)?
- O que ela quer alcançar ou sentir?
- Quais são as objeções mais comuns, ou seja, por que ela deixa de comprar?
- (repetida) Quais são as objeções mais comuns, ou seja, por que ela deixa de comprar?
- O que ela faz antes de comprar?
- Com quem ou com o que ela compara a Aurora?
- O que a faz decidir e finalmente comprar?
- Como ela mesma fala do problema? (as palavras e expressões dela)
- Onde esse público está (Instagram, TikTok, YouTube, WhatsApp, indicação de amigas…)?
- Quem são os seus melhores clientes, os que mais compram ou mais lucram?
- Existe uma lista de clientes/contatos (e-mail, WhatsApp)? (Só registro que existe; não cole a lista aqui.)
- Essa lista tem consentimento para uso em anúncios?
- Se puder, cole aqui a bio do Instagram.
- E o texto "Sobre" do site.

**Rodada 4**

- Como a Aurora fala com a cliente: mais formal, próxima, técnica, com humor?
- Quais palavras e expressões a marca usa?
- E quais palavras a marca evita?
- Cole 2 ou 3 textos reais que representem a marca (legendas, mensagens, o que você tiver).
- Quais marcas ou anúncios você admira, e por quê?
- E quais você não quer parecer, e por quê?
- Em 3 palavras, como você descreveria a marca? Se preferir, escolha uma destas: (a) acolhedora, real e alegre; (b) próxima, confiante e leve; (c) amiga, autêntica e inclusiva.
- Onde está o arquivo do logo (caminho ou link)?
- Quais são as cores da marca (com o código, se souber)?
- Quais são as fontes da marca?
- Como é o estilo das fotos (reais ou de banco, luz, cenário, pessoas)?
- Como é o estilo dos vídeos (ritmo, legenda, música)?
- (repetida) Como é o estilo dos vídeos (ritmo, legenda, música)?
- Na Rodada 1 você disse que a marca nunca deve prometer que a roupa emagrece ou afina. Quer acrescentar algo sobre o que nunca mostrar ou fazer no visual?

**Rodada 5**

- Qual é a meta principal de agora (vendas, pedidos, outra coisa), com o número?
- Em quanto tempo você quer chegar lá?
- Como vocês vão medir isso?
- Quantos reais devem voltar em vendas para cada real gasto em anúncio (ou qual o custo máximo por venda que você aceita)? Se não souber, eu sugiro um valor a partir do máximo que dá para gastar por venda sem prejuízo.
- Existem outras metas além dessa?
- Qual é o teto de orçamento que a IA nunca ultrapassa sem te perguntar (por dia ou por mês)?
- No briefing você escreveu "dobrar o faturamento em 2026"; hoje falou em 1.200 pedidos por mês em 90 dias (cerca de 71% a mais que os ~700 de hoje, não o dobro). Qual das duas metas vale?
- A conferência acima faz sentido para você, ou quer ajustar a meta, o prazo ou o teto?
- A IA pode criar campanhas prontas, sempre pausadas (montadas, mas desligadas, esperando você aprovar)?
- Quem aprova antes de qualquer campanha ir ao ar?
- Que frequência e formato de relatório você prefere (semanal ou mensal; resumo curto no chat, PDF)?
- Tem algo que a IA nunca deve fazer em contas de anúncios e orçamento?

**— sessão 2 (IA nova) —**

**Retomada**

- Quer ajustar alguma coisa do que já registrei?
- Quer fazer as Rodadas 6 e 7 agora (uns 15 a 20 minutos) ou prefere ir direto para a instalação e deixar as duas para depois?

**Rodada 6**

- Avaliações e notas: em quais lugares a Aurora tem (site, Reclame Aqui, Google, Instagram) e qual é a nota e o número de avaliações de cada um?
- Depoimentos de clientes (texto, vídeo ou prints): o que existe e como foi a autorização para usar em anúncio (por escrito, no aceite de algum regulamento, ou não tem)?
- Resultados e números que podem ser citados nos anúncios (por exemplo, pedidos entregues): quais são e de onde vem cada um?
- Clientes ou marcas conhecidas, prêmios, selos ou imprensa (matéria, blog): tem algum?
- Fotos (de produto, das modelos, da equipe): o que existe e onde estão guardadas?
- Vídeos (brutos, Reels, depoimentos em vídeo): o que existe e onde estão?
- Catálogo, lookbook ou material de vendas em PDF: tem? Onde está?
- Quem pode aparecer nos vídeos e com que autorização de imagem?
- Essas pessoas topam gravar vídeos no celular?
- Quer que eu crie uma pasta chamada `materiais/` aqui na sua pasta, para você colocar o logo e as fotos?

**Rodada 7**

- Onde você anuncia hoje (Meta, Google, TikTok...)?
- Quanto você investe por mês? O briefing que você colou dizia R$ 5.000 por mês: esse valor vale para qual período?
- O retorno de R$ 2,10 vendidos para cada R$ 1 gasto (o ROAS 2,1) que você me contou é de qual período?
- Quantas compras por mês vêm dos anúncios?
- Quanto custa, em média, cada uma dessas compras?
- Quem cuida dos anúncios hoje (agência, freelancer, você)?
- O que funcionou nos anúncios até agora e o que não funcionou?
- O que você quer mudar?
- Na Rodada 5 você me deu o teto de R$ 9.000 por mês para a IA. Esse também é o valor que você tem disponível para anúncios, ou é outro?
- Em quais plataformas você tem interesse em anunciar, em ordem de prioridade?
- Você tem portfólio empresarial (o Business Manager, a "conta-mãe" da empresa na Meta)?
- Conta de anúncios da Meta: você tem? Se souber o nome ou o número (ID), me diga.
- Página do Facebook da Aurora: existe e está ok?
- Instagram profissional (@auroramoda.br): está como conta profissional?
- Pixel (o código que avisa a Meta quando alguém compra): está instalado e funcionando?
- API de Conversões (outro caminho para avisar a Meta das compras): você tem?
- Catálogo de produtos (a lista das suas peças dentro da Meta, usada em anúncios de catálogo): está conectado?
- Google Analytics (GA4) ou Google Tag Manager: você usa algum deles?
- Google Ads: você tem conta?
- WhatsApp Business: você usa?
- Onde vocês guardam os contatos e as vendas dos clientes (um CRM, uma planilha)?
- Quais páginas você usa como destino dos anúncios hoje (a home, a página da coleção de verão, outras)?
- Já teve anúncio reprovado, conta bloqueada ou alguma restrição da Meta?

