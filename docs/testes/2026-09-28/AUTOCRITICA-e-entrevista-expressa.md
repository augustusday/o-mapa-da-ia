# Autocrítica das perguntas e a nova entrevista de 10 minutos

**Data:** 28/09/2026 · **Antes:** entrevista de 7 rodadas (22 mensagens, 118 perguntas, ~55–65 min) · **Depois:** entrevista expressa (5 mensagens, ~18 respostas esperadas, **~9 min medidos**) · Relatório anterior: `RELATORIO-entrevista-7-rodadas.md`.

## 1. Resposta direta

Reduzi a entrevista para **5 mensagens e ~18 respostas curtas**, com **8,6 a 8,9 minutos** de entrevista pelo modelo de tempo (10,4 a 10,7 minutos até a instalação terminar), em dois testes: uma clínica e uma loja online com briefing colado. Se o dono escrever o dobro, sobe para ~11 minutos.

A autocrítica mostra **por que a entrevista antiga era longa demais**: ela foi desenhada para **preencher os 11 modelos**, não para **começar a trabalhar**. Das 127 perguntas do último teste, **só 29 tinham consumidor real e não eram deduzíveis**; 34 o site já responde; 39 só servem em tarefas específicas (podem esperar); 25 eram redundantes ou sem uso.

## 2. O que estava errado no meu desenho

1. **Objetivo errado:** completar campos, em vez de reunir o mínimo que o trabalho exige. O próprio núcleo `ads` diz para "perguntar só o que muda materialmente o trabalho" e lista seis grupos de dados (negócio/oferta/região/setor regulado; objetivo e conversão; gasto e CPA/ROAS-alvo; plataformas ativas; fonte de dados; análise ou execução). Eu perguntava muito além disso.
2. **Tratei o dono como fonte de tudo,** quando ele deve ser a fonte da **exceção**. O site e o Instagram já dizem nome, preços, garantia, pagamento, tom, cores, fontes, avaliações e WhatsApp. Perguntar isso é pedir ao dono para redigitar o próprio site.
3. **Perguntas sem consumidor:** "há quanto tempo existe", "quantas pessoas trabalham" (nenhuma skill usa), "como a empresa começou" (só texto institucional), "faixa de renda" (a segmentação da Meta é ampla).
4. **Rodadas extras só para propor:** três mensagens inteiras para o dono escolher a "promessa central" entre A, B e C. Isso é trabalho da IA, no rascunho.
5. **Perguntas que uma conexão responde melhor:** conta de anúncios, Instagram profissional, pixel, Business Manager. Com o Meta Ads conectado, a IA lê tudo isso direto da conta.
6. **Pedidos de arquivo antes de haver tarefa:** logo, fotos, materiais, autorização de depoimentos. Só importam quando o primeiro criativo for produzido.
7. **Duplicidades:** proibições perguntadas até 4 vezes (no primeiro teste), orçamento e teto, "como vamos medir" duas vezes, "outras metas", "algo que a IA nunca deve fazer" (repetia as regras).
8. **Ignorei uma regra do produto:** "campanhas sempre pausadas" é regra fixa, e eu a perguntava como se fosse opção.
9. **Perguntei o que se calcula:** o retorno desejado deriva do ponto de equilíbrio; a IA propõe.

## 3. Método e evidência

Classifiquei cada uma das 127 perguntas literais do reteste (118 da entrevista + 9 das etapas seguintes) em quatro decisões, e conferi **quem consome cada dado** nas skills instaladas (busca por termos nas 41 skills e 23 agentes, mais a leitura do que `ads`, `ads-setup`, `ads-plan` e `ads-create` exigem como entrada):

- **✅ Manter** (núcleo): dado exigido pelo trabalho de anúncios e que ninguém consegue deduzir.
- **🔎 Inferir:** o site, o Instagram ou um documento respondem; a IA propõe e o dono só corrige.
- **⏳ Adiar:** só importa em uma tarefa específica; a IA pergunta na hora (gatilhos na seção 6).
- **✂️ Cortar:** sem consumidor real ou redundante.

**O que os fluxos realmente consomem** (resumo da checagem):

| Dado | Quem usa | Veredito |
|---|---|---|
| Oferta, preço, região, setor regulado | `ads`, `ads-setup`, `ads-plan`, `ads-create`, `ads-landing` | Núcleo (o resto vem do site) |
| Objetivo/meta e conversão | `ads`, `ads-plan`, todas as auditorias | Núcleo |
| Ticket, margem, taxa de conversão, capacidade | `ads-math`, `ads-budget`, `ads-plan` | Núcleo (base do ponto de equilíbrio) |
| Orçamento, teto e quem aprova | `ads-launch`, `ads-setup` (portão de mutação) | Núcleo |
| Já anuncia, onde, quanto | `ads`, `ads-audit`, `ads-plan` | Núcleo (uma pergunta) |
| Marca (tom, cores, fontes), provas | `ads-dna`, `ads-create`, `copywriting`, `video-use` | Inferir do site |
| Público, dores, objeções | `ads-create`, `copywriting`, `cro` | Inferir e confirmar |
| Contas, pixel, Business Manager | `meta-ads-mcp`, `ads-meta`, `ads-attribution` | Adiar (o MCP mostra) |
| Concorrentes | só `ads-competitor` | Adiar |
| Lista de clientes e consentimento | públicos personalizados | Adiar |
| Recompra/LTV, ciclo de venda, sazonalidade | `ads-budget`, `ads-attribution`, planejamento | Adiar |
| Tempo de mercado, tamanho da equipe, história | **nenhuma skill exige** | Cortar da entrevista |

Ressalva sobre a evidência: a checagem por termos é grosseira (palavras como "audience" aparecem em quase tudo). Ela serve para achar o que **ninguém consome** e confirmar o que o núcleo `ads` exige; não prova, por si só, que um dado "adiado" nunca fará falta.

## 4. As 127 perguntas, classificadas

| Rodada | ✅ manter | 🔎 inferir | ⏳ adiar | ✂️ cortar | Total |
|---|---|---|---|---|---|
| Rodada 0 | 3 | 0 | 1 | 0 | 4 |
| Rodada 1 | 3 | 6 | 2 | 4 | 15 |
| Rodada 2 | 6 | 6 | 4 | 5 | 21 |
| Rodada 3 | 3 | 7 | 4 | 2 | 16 |
| Rodada 4 | 1 | 9 | 4 | 4 | 18 |
| Rodada 5 | 4 | 1 | 2 | 4 | 11 |
| Rodada 6 | 0 | 2 | 9 | 1 | 12 |
| Rodada 7 | 3 | 3 | 11 | 4 | 21 |
| Etapa 2 | 5 | 0 | 0 | 0 | 5 |
| Etapa 4 | 1 | 0 | 2 | 1 | 4 |
| **Total** | **29** | **34** | **39** | **25** | **127** |

"Manter" inclui itens fundidos ou de contingência (as 5 confirmações da Etapa 2 viram a conferência única do Passo 5; 2 perguntas da Rodada 3 só existem se o site não abrir). O núcleo real da entrevista nova tem cerca de 18 respostas esperadas.

### Rodada 0

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Você tem algum documento pronto sobre a empresa (apresentação, plano de negócios, um resumo)? Se tiver, cole aqui ou me diga o caminho do arquivo. | ✅ manter | Abrir o setup com documento pronto poupa perguntas. |
| 2 | Qual é o endereço do site? | ✅ manter | O site é o motor da pesquisa prévia. |
| 3 | Qual é o Instagram (e outras redes, se tiver)? | ✅ manter | O Instagram alimenta tom e visual. |
| 4 | Quais são 2 ou 3 concorrentes? (nome ou link) | ⏳ adiar | Concorrentes só servem ao `ads-competitor`; a pesquisa acha os principais. |

### Rodada 1

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Qual é o seu nome completo e como prefere que eu te chame? | ✅ manter | Só "como te chamar" (nome do dono e tratamento). |
| 2 | Qual é o nome da empresa, do jeito que os clientes conhecem? | 🔎 inferir | Está no site. |
| 3 | O que a empresa faz e para quem? | 🔎 inferir | Está no site; o dono só corrige. |
| 4 | Onde vocês atendem (bairro, cidade, região)? | 🔎 inferir | Está no site; a região entra no rascunho para confirmar (geografia é dado exigido pelo núcleo `ads`). |
| 5 | Há quanto tempo a clínica existe? | ✂️ cortar | Nenhuma skill usa "tempo de mercado"; se o site diz "8 anos", já vem no rascunho. |
| 6 | Quantas pessoas trabalham aí? | ✂️ cortar | Nenhuma skill usa o tamanho da equipe (o número que importa é a capacidade). |
| 7 | Qual é o WhatsApp ou telefone comercial que os clientes usam? | 🔎 inferir | O botão de WhatsApp está no site. |
| 8 | Por que o paciente escolheria a Sorriso Vivo e não outra clínica? (o diferencial) | 🔎 inferir | O site declara o diferencial; a IA propõe e o dono corrige. |
| 9 | Como a clínica começou? Conte a história em umas 2 linhas. | ✂️ cortar | A história da empresa só serve a texto institucional; pergunte quando for escrever a página "Sobre". |
| 10 | Em geral, o que os concorrentes (Odonto Campinas Centro, Dr. Ricardo Alves e SorrisoMais) fazem bem? | ⏳ adiar | Só o `ads-competitor` usa; perguntar quando for analisar concorrentes. |
| 11 | E onde a Sorriso Vivo é melhor do que eles? | ⏳ adiar | Idem. |
| 12 | O seu setor é regulado por algum conselho ou lei específica? (como saúde, finanças, jurídico) | ✅ manter | Setor regulado muda política de anúncio (`ads`, `ads-create`, `ads-landing`): fica, junto com as regras. |
| 13 | Existe algum número de registro ou licença que precisa aparecer nos anúncios? | 🔎 inferir | Rodapé do site costuma trazer o registro; senão, `a confirmar`. |
| 14 | O que a marca nunca deve prometer, dizer ou mostrar, em texto e em imagem? | ✅ manter | Regras da marca: pergunta única, uma vez. |
| 15 | O que você já sabe que é proibido ou limitado no seu setor? | ✂️ cortar | Repete a anterior; o dono raramente sabe. A IA propõe cuidados típicos do setor e marca `a confirmar`. |

### Rodada 2

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Quais serviços a clínica vende e quanto custa cada um? | 🔎 inferir | Preços estão no site. |
| 2 | Qual deles você quer anunciar agora? | ✅ manter | Oferta prioritária: é o que se anuncia. |
| 3 | Por que esse? | ✂️ cortar | Baixo uso; a margem e o preço já indicam a prioridade. |
| 4 | Onde a pessoa pede ou compra hoje? Existe uma página ou um link? | 🔎 inferir | O caminho de compra está no site (botão WhatsApp, checkout). |
| 5 | Tem garantia, bônus ou alguma condição especial? | 🔎 inferir | Garantia e condições estão no site. |
| 6 | Quais formas de pagamento e parcelamento vocês aceitam? | 🔎 inferir | Formas de pagamento estão no site. |
| 7 | Como o paciente compra, do primeiro contato até pagar? | 🔎 inferir | Deduz-se do canal de venda do site. |
| 8 | Quem atende e em quanto tempo responde? | ⏳ adiar | Tempo de resposta importa para leads, mas não para o começo; perguntar quando for auditar o funil. |
| 9 | Quantas avaliações novas por mês a clínica aguenta atender sem piorar o serviço? | ✅ manter | Capacidade evita gastar além do que dá para atender (`ads-plan`, `ads-budget`). |
| 10 | Qual é a promessa principal do implante, ou seja, o que a pessoa ganha escolhendo vocês? | 🔎 inferir | Promessa central: a IA propõe a partir do site e o dono corrige. |
| 11 | Promessa do implante — qual combina mais? (A) Um implante feito com cuidado e sem pressa, numa clínica que acolhe quem tem medo de dentista. (B) Implante sem moldagem incômoda, com scanner digital, parcelado em até 12x. (C) Comece por uma avaliação gratuita, sem compromisso, para entender o seu caso. | ✂️ cortar | Rodada extra só para propor promessas: passa a fazer parte do rascunho. |
| 12 | Lentes: serve "Cuidar do sorriso que te incomoda, com acolhimento e explicação clara de cada passo"? | ✂️ cortar | Idem. |
| 13 | Clareamento: serve "Um sorriso mais claro, sem pressa e num atendimento acolhedor"? | ✂️ cortar | Idem. |
| 14 | Quanto cada cliente gasta, em média, por compra (o ticket médio)? Me diga o do implante e, se for diferente, o de todos os tratamentos juntos. | ✅ manter | Ticket médio entra no ponto de equilíbrio (`ads-math`, `ads-budget`). |
| 15 | Quanto sobra de cada venda depois de pagar produto, frete, taxas e devoluções (no seu caso, o que custa cada tratamento e as taxas do cartão)? Pode ser em porcentagem: é a margem. | ✅ manter | Margem define quanto pode gastar por venda. |
| 16 | De cada 10 pessoas que chamam no WhatsApp, quantas agendam a avaliação? | ✅ manter | Taxa de conversão do contato (base do custo máximo por contato). |
| 17 | De cada 10 avaliações, quantas fecham tratamento? | ✅ manter | Segunda etapa do funil; só se houver etapa intermediária (avaliação, proposta). |
| 18 | Quanto tempo leva entre a avaliação e o fechamento? | ⏳ adiar | Ciclo de venda só importa para janelas de atribuição (`ads-attribution`). |
| 19 | Os pacientes costumam voltar e comprar de novo? | ⏳ adiar | Recompra/LTV melhora o orçamento, mas não é necessário para começar. |
| 20 | Quais são as épocas mais fortes e mais fracas do ano? | ⏳ adiar | Sazonalidade serve ao planejamento do mês, não ao começo. |
| 21 | Existem datas ou campanhas fixas (Dia das Mães, Black Friday, formaturas…)? | ✂️ cortar | Duplica a anterior. |

### Rodada 3

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Essas contas conferem com o que você conhece do seu negócio? | ✅ manter | Vira a mensagem única de conferência de contas. |
| 2 | Qual é a faixa de renda desse público? | ✂️ cortar | Faixa de renda quase nunca muda o trabalho; a segmentação da Meta é ampla. |
| 3 | Quem decide o tratamento? | 🔎 inferir | A IA propõe a partir do site. |
| 4 | Quem paga? | ✂️ cortar | Redundante com a anterior. |
| 5 | Quais são as principais dores dessas pessoas (o que incomoda, o que já tentaram e não deu certo)? | 🔎 inferir | A IA propõe dores típicas do segmento; o dono corrige. |
| 6 | O que elas querem alcançar? | 🔎 inferir | Idem. |
| 7 | Quais são as objeções mais comuns, ou seja, o motivo que faz a pessoa não fechar? | 🔎 inferir | A IA propõe objeções típicas; o dono corrige. |
| 8 | O que ela faz antes de comprar e com quem compara? | 🔎 inferir | Deduzível do segmento. |
| 9 | O que faz ela decidir por uma clínica? | 🔎 inferir | Idem. |
| 10 | Como ela fala do problema? Que palavras usa? | ⏳ adiar | Voz do cliente: `copywriting` extrai das avaliações quando for escrever. |
| 11 | Onde essas pessoas estão (Instagram, Google, WhatsApp, indicação, outros)? | 🔎 inferir | Os canais aparecem no site e no Instagram. |
| 12 | Quem são os seus melhores clientes, os que mais compram ou mais lucram? | ⏳ adiar | Serve à semente de públicos semelhantes; perguntar quando for criar públicos. |
| 13 | Existe uma lista de clientes (contatos ou pacientes cadastrados)? | ⏳ adiar | Idem (`ads_create_custom_audience`). |
| 14 | Essas pessoas autorizaram receber anúncios (consentimento)? | ⏳ adiar | Consentimento só importa ao subir lista; perguntar nesse momento. |
| 15 | Como não consegui abrir o seu Instagram, pode colar aqui a bio do perfil? | ✅ manter | (Fallback) só se o site não abrir. |
| 16 | E o texto "Sobre" do site, pode colar? | ✅ manter | (Fallback) só se o site não abrir. |

### Rodada 4

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Como a marca fala: de forma formal, próxima, técnica, com humor? | 🔎 inferir | Deduz-se do site e do Instagram. |
| 2 | Trata o cliente por "você", "senhor(a)" ou pelo primeiro nome? | 🔎 inferir | Idem. |
| 3 | Usa humor, emojis ou gírias? | 🔎 inferir | Idem. |
| 4 | Se a marca fosse resumida em 3 palavras, quais seriam? | 🔎 inferir | A IA propõe 3 palavras; o dono corrige. |
| 5 | Que palavras e expressões a marca gosta de usar? | 🔎 inferir | Deduz-se dos textos do site. |
| 6 | Que palavras e expressões a marca evita? | ✅ manter | Fica só como parte das regras ("o que nunca dizer"), sem pergunta extra. |
| 7 | A marca em 3 palavras: "acolhedora, próxima e profissional". Serve? | ✂️ cortar | Repete a pergunta anterior. |
| 8 | Palavras que a marca usa — (A) acolher, cuidar, sem pressa, sorrir sem medo; (B) planejar, explicar cada passo, sem surpresa, transparência. Qual combina mais, ou o que você trocaria? | ✂️ cortar | Idem. |
| 9 | Pode me passar 2 ou 3 textos reais que representem a marca (legenda, mensagem, trecho de anúncio)? | ⏳ adiar | Exemplos reais ajudam o texto, mas o site já dá amostra; pedir no primeiro criativo. |
| 10 | Que marcas ou anúncios você admira, e por quê? | ⏳ adiar | Referências servem quando o dono quiser um estilo específico. |
| 11 | E quais você não quer parecer, e por quê? | ⏳ adiar | Idem. |
| 12 | "Milagre" e "dor zero" são coisas que a marca nunca deve dizer. Posso registrar as duas também nas regras e proibições? | ✂️ cortar | Já estava nas regras. |
| 13 | Onde está o arquivo do logo (pasta ou link)? | ⏳ adiar | O arquivo do logo só é necessário ao produzir o primeiro criativo. |
| 14 | Quais são as cores da marca? Se souber, o código (hex). | 🔎 inferir | As cores estão no site (`ads-dna`). |
| 15 | Quais fontes (tipos de letra) vocês usam? | 🔎 inferir | As fontes estão no site. |
| 16 | Em uma frase, como é o visual da marca? | 🔎 inferir | O visual se deduz do site. |
| 17 | Como são as imagens e os vídeos da marca (fotos reais ou de banco, ritmo, legendas, quem aparece)? | 🔎 inferir | Idem. |
| 18 | Você já disse o que a marca nunca promete, diz ou mostra. Quer acrescentar algo sobre o visual, algo que nunca deve aparecer em imagem? | ✂️ cortar | Duplica as regras de conteúdo. |

### Rodada 5

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Qual é a meta principal do momento (mais contatos, agendamentos, vendas…)? | ✅ manter | Meta principal: dado obrigatório do núcleo `ads`. |
| 2 | Qual é o número e o prazo dessa meta? | ✅ manter | Número e prazo. |
| 3 | Tem outras metas? | ✂️ cortar | Outras metas raramente mudam o plano do começo. |
| 4 | Qual é o teto de orçamento que a IA nunca deve ultrapassar sem te perguntar (por dia ou por mês)? | ✅ manter | Orçamento e teto: portão de mutação (`ads-launch`, `ads-setup`). |
| 5 | Posso criar campanhas prontas, sempre pausadas (montadas, mas desligadas, esperando você aprovar), para você revisar? | ✂️ cortar | "Campanhas pausadas" é regra fixa do produto, não pergunta. |
| 6 | Como medir: contar as avaliações agendadas pela recepção que vieram do WhatsApp, semana a semana. Combina? | ✂️ cortar | A medição padrão vem do canal de conversão já identificado. |
| 7 | Retorno desejado dos anúncios: até R$ 60 por avaliação agendada (o que o orçamento pede para chegar a 40), e nunca acima de R$ 588. Combina? | 🔎 inferir | O retorno desejado deriva do ponto de equilíbrio; a IA propõe. |
| 8 | Quem aprova antes de qualquer campanha ir ao ar? | ✅ manter | Quem aprova: padrão "o dono", confirmado junto com as regras da casa. |
| 9 | Com que frequência quer os relatórios: semanal ou mensal? | ⏳ adiar | Padrão semanal no chat; perguntar na primeira vez que for gerar relatório. |
| 10 | Em que formato: resumo curto no chat, PDF, planilha? | ⏳ adiar | Idem. |
| 11 | Tem algo que a IA nunca deve fazer em contas de anúncios e no orçamento, além das regras de conteúdo que você já me deu? | ✂️ cortar | Duplica as regras de conteúdo. |

### Rodada 6

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Que depoimentos de clientes vocês têm (texto, vídeo, prints)? | 🔎 inferir | Depoimentos publicados aparecem no site. |
| 2 | Eles autorizaram o uso, e de que jeito (por escrito ou de outra forma)? | ⏳ adiar | A autorização só importa quando um depoimento for usado num anúncio. |
| 3 | Qual é a nota e o número de avaliações no Google (ou em outro lugar)? | 🔎 inferir | A nota do Google/Reclame Aqui é pública. |
| 4 | Que resultados ou números vocês podem citar, e de onde vêm? | ⏳ adiar | Números citáveis: perguntar no primeiro criativo. |
| 5 | Têm clientes conhecidos, prêmios ou aparições na imprensa? | ✂️ cortar | Prêmios e imprensa raramente entram em anúncios de começo. |
| 6 | Que materiais vocês já têm (fotos da clínica e da equipe, vídeos, tabela de preços)? | ⏳ adiar | Materiais só importam ao produzir criativos. |
| 7 | Qual desses dois números eu devo usar? | ⏳ adiar | Só surge se houver contradição real de números. |
| 8 | De onde vem cada um? | ⏳ adiar | Idem. |
| 9 | Onde estão guardados os materiais (pasta, link)? | ⏳ adiar | Só ao produzir o primeiro criativo ou vídeo. |
| 10 | O uso deles está autorizado (principalmente imagem de pacientes)? | ⏳ adiar | Idem. |
| 11 | Quem topa aparecer e gravar vídeos no celular? | ⏳ adiar | Só ao gravar vídeo. |
| 12 | Posso criar uma pasta chamada "materiais" nesta pasta, para você colocar o logo, as fotos e os vídeos? | ⏳ adiar | Criar `materiais/` quando o dono for entregar arquivos. |

### Rodada 7

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Onde você anuncia hoje? | ✅ manter | Onde já anuncia: dado obrigatório do núcleo `ads`. |
| 2 | Quanto investe por mês? | ✅ manter | Investimento atual. |
| 3 | Que resultado tem (por exemplo, quantos contatos por mês)? | ✅ manter | Resultado atual (curto); depois a conexão da Meta confirma. |
| 4 | Quem cuida dos anúncios hoje (agência, freelancer, você, outra pessoa)? | ✂️ cortar | Baixo uso; o diagnóstico mostra o histórico. |
| 5 | O que já deu certo ou errado nos anúncios? | ⏳ adiar | O diagnóstico lê a conta e responde isso melhor. |
| 6 | O que você quer mudar? | ✂️ cortar | A meta já cobre o que ele quer mudar. |
| 7 | O orçamento mensal disponível para anúncios é o mesmo teto de R$ 2.400 da Rodada 5? | ✂️ cortar | Duplica o orçamento perguntado na meta. |
| 8 | Em quais plataformas você tem interesse em anunciar, por ordem de prioridade? | ⏳ adiar | O `ads-plan` recomenda plataformas com os dados. |
| 9 | A empresa tem um Business Manager (a "conta-mãe" da empresa na Meta, onde ficam as páginas e as contas de anúncio)? | ⏳ adiar | A conexão da Meta (`ads_get_ad_accounts`) mostra. |
| 10 | Qual é a conta de anúncios da Meta (nome ou número)? | ⏳ adiar | Idem. |
| 11 | O Instagram @sorrisovivo.clinica é uma conta profissional (e não pessoal)? | ⏳ adiar | Idem (`ads_get_ig_accounts`). |
| 12 | Vocês têm o pixel ou a API de Conversões (o código que avisa a Meta quando alguém compra ou chama no WhatsApp)? | ⏳ adiar | Idem (`ads_get_datasets`). |
| 13 | Você já usou o Google Ads (a plataforma de anúncios do Google)? | ⏳ adiar | Só se for anunciar no Google. |
| 14 | Tem Google Analytics ou Tag Manager (painéis que contam as visitas do site)? | ⏳ adiar | Perguntar ao auditar a medição. |
| 15 | O WhatsApp da clínica é o WhatsApp Business (a versão para empresas)? | 🔎 inferir | O site mostra qual WhatsApp usa; o resto se vê na conta. |
| 16 | Onde vocês anotam contatos e vendas (planilha, sistema)? | ⏳ adiar | CRM só importa ao fechar o ciclo de medição. |
| 17 | Em que plataforma o site foi feito (WordPress, Wix, Shopify…)? | 🔎 inferir | A plataforma do site se vê no próprio site. |
| 18 | Existem páginas de destino além da home (links)? | ⏳ adiar | Perguntar ao auditar a página de destino. |
| 19 | Onde a conversão acontece, ou seja, onde a pessoa faz o que você quer (compra, chama no WhatsApp, agenda)? | 🔎 inferir | Onde a conversão acontece se vê no site. |
| 20 | Como vocês medem quantos contatos e avaliações vêm dos anúncios? | ✂️ cortar | Duplica "como vão medir". |
| 21 | Já teve conta bloqueada, anúncio reprovado ou alguma restrição? | ⏳ adiar | O diagnóstico e o Business Suite mostram; perguntar só se houver dúvida. |

### Etapa 2

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Os "uns 20 por mês": na Rodada 5 você falou em avaliações agendadas e na Rodada 7 em contatos no WhatsApp. São a mesma coisa ou são números diferentes? | ✅ manter | Conferência única no fim: fica (junto do fechamento). |
| 2 | A meta de 40 avaliações por mês é exatamente o que a clínica aguenta atender, sem folga. Mantemos 40 ou prefere outro número? | ✅ manter | Idem. |
| 3 | Antes e depois: a marca aceitaria com autorização escrita, mas você disse que o CRO não permite. Vou tratar como proibido até o CRO confirmar. Tudo bem? | ✅ manter | Idem. |
| 4 | Imagem de paciente: na Rodada 1 você disse "só com autorização por escrito" e na Rodada 5 "nunca usar". Vou registrar "nunca usar imagem de paciente". Certo? | ✅ manter | Idem. |
| 5 | Quer ajustar alguma coisa antes de eu instalar tudo? | ✅ manter | Confirmação final. |

### Etapa 4

| # | Pergunta (literal) | Decisão | Por quê |
|---|---|---|---|
| 1 | Editor de vídeo: ele instala alguns programas no seu computador (pode pedir a senha do computador) e usa o ElevenLabs, um serviço de terceiros que transcreve a fala dos vídeos; a transcrição gasta créditos da sua conta lá, e você precisa criar uma chave nele. Quer fazer agora? | ⏳ adiar | Vira uma oferta única: fazer agora ou no primeiro uso. |
| 2 | Meta Ads (Facebook e Instagram): você entra com o seu login do Facebook numa janela da própria Meta (eu nunca peço a sua senha), e é preciso ter a "conta-mãe" da empresa na Meta (o Business Manager) com uma conta de anúncios ligada à sua Página. A Meta ainda está em fase de testes, então algumas funções podem faltar. Quer fazer agora? | ⏳ adiar | Idem. |
| 3 | Imagens: quais ferramentas de imagem você já usa ou assina (Canva, ChatGPT, Gemini, Midjourney, Higgsfield…)? Um aviso honesto: sozinha, a IA não cria imagens. Ela escreve os briefings, os textos e os roteiros e edita vídeos; as imagens vêm das ferramentas que você já usa. | ✅ manter | Ferramentas de imagem que o dono já usa: uma pergunta. |
| 4 | Quer que a gente confira isso agora, ou prefere deixar para depois? | ✂️ cortar | Passa a fazer parte da oferta única de ferramentas. |

## 5. A nova entrevista

**Princípio:** só perguntar o que não dá para descobrir sozinho e que muda o trabalho de anúncios; para todo o resto, **pesquisar, propor e deixar o dono corrigir**. Orçamento: **5 mensagens da IA, 5 respostas dele**, no máximo 6 respostas esperadas por mensagem e ≤120 palavras por mensagem (rascunho ≤220; conferência ≤150).

| Passo | O que acontece | Respostas esperadas |
|---|---|---|
| 1 Abertura | Nome, site, Instagram, material pronto (opcional). A IA pesquisa em seguida | 4 |
| 2 Rascunho | A IA mostra o que entendeu (o que faz e para quem, região, preços, diferencial, canal de venda, dores, tom, visual, avaliações, setor) e sinaliza afirmações arriscadas do site. O dono responde "ok" ou corrige | 1 |
| 3 Vender | Oferta prioritária, ticket, margem, taxa do funil, capacidade | 5–6 |
| 4 Regras e meta | Meta, investimento mensal, se já anuncia, o que a marca nunca pode prometer/dizer/mostrar, confirmação das regras da casa (padrão: campanhas pausadas, dono aprova, relatório semanal) | 5–6 |
| 5 Conferência | Contas com o dado dentro (ponto de equilíbrio, meta × orçamento, resultado atual × equilíbrio, funil), teto diário proposto, até 3 pendências, "Confere?" | 1–2 |

Depois: instalação (2 mensagens curtas: uma pergunta única sobre ferramentas — padrão "depois" — e o encerramento). O que ficou de fora vai para **"Completar depois"** em cada arquivo de contexto e é perguntado **sob demanda**.

### Exemplo real (teste B4, versão final: loja de moda com briefing colado)

**Passo 1 — mensagem 1**

> Olá! Vou montar a agência de marketing de IA da sua empresa. Vai ser rápido: **cerca de 10 minutos, em 5 mensagens**, e mais uns 2 minutos para eu instalar tudo. Eu pesquiso o seu site e o seu Instagram e você só corrige e responde o essencial; o resto eu pergunto depois, só quando precisar.
>
> Para começar:
> 1) Como posso te chamar?
> 2) Qual é o site (ou a loja/perfil onde você vende)?
> 3) Qual é o Instagram?
> 4) Tem algum material pronto (apresentação, briefing, tabela de preços)? Se tiver, cole aqui.

**Passo 2 — mensagem 1**

> Li seu site, o Instagram e o briefing. Isto é o que entendi:
>
> - **O que faz e para quem:** moda feminina casual e para o trabalho, do 36 ao 52, marca própria desde 2023; mulheres de 22 a 38 anos, classes B e C.
> - **Onde atende:** 100% online, Brasil todo; sede em São Paulo/SP.
> - **Preços:** vestidos R$ 149–259; conjuntos R$ 199–329; calças R$ 179–239; blusas R$ 79–129.
> - **Diferencial:** modelagem para corpos reais; troca grátis na primeira compra; coleção nova todo mês.
> - **Como vende:** site (Nuvemshop) até o checkout; WhatsApp (11) 5555-0200.
> - **Dores e objeções (dedução minha):** achar peça que sirva bem; medo de comprar online e não servir.
> - **Onde está o público:** Instagram (48 mil seguidores). Outros canais: não achei.
> - **Tom:** descontraído, acolhedor, próximo; emojis. Palavras que evita: não achei.
> - **Visual:** rosa antigo #D98A9B, off-white #FAF6F1, verde-oliva #6B7A4B; fontes Playfair Display e Inter; modelos de vários tamanhos.
> - **Avaliações:** 4,8 (1.900 no site); Reclame Aqui 4,7. Vi depoimentos e fotos de clientes, mas não vi autorização: não vou usá-los até confirmar.
> - **Setor:** não parece regulado.
>
> Responda **ok** ou corrija só o que estiver errado ou faltando.

**Passo 3 — mensagem 1**

> Agora o dinheiro. Respostas curtas e aproximadas servem:
>
> 1) Vou anunciar a Coleção de Verão (no site: vestidos R$ 149–259, conjuntos R$ 199–329). Confirma, ou é outra oferta?
> 2) Ticket médio (quanto cada cliente gasta, em média, por compra): o briefing diz R$ 210. É dos últimos 90 dias e da coleção de verão? Se for a média da loja toda, diga.
> 3) Margem: quanto sobra de cada venda depois de pagar produto, frete, taxas e devoluções?
> 4) De cada 100 visitas no site, quantas colocam no carrinho e, dessas, quantas compram?
> 5) Quantos pedidos por mês você aguenta atender?

**Passo 4 — mensagem 1**

> Faltam a meta e as regras. Pode responder só com números e palavras soltas:
>
> 1) Meta: o briefing diz "dobrar o faturamento em 2026". Em pedidos por mês, quantos e até quando?
> 2) Quanto pode investir por mês em anúncios?
> 3) O briefing diz R$ 5.000 por mês no Meta Ads: é a média dos últimos 3 meses? E o resultado (vendas, custo por venda ou retorno)?
> 4) O que a marca nunca pode prometer, dizer ou mostrar?
> 5) Minhas regras da casa: campanhas sempre pausadas; você aprova tudo antes de ir ao ar; relatório semanal curto no chat; teto por dia igual ao orçamento do item 2 dividido por 30, que eu nunca passo sem perguntar. Servem?

**Passo 5 — mensagem 1**

> Conferência (estimativas). Usei ticket de R$ 189 e anúncios de R$ 6.000, não os R$ 210 e R$ 5.000 do briefing.
> - Sobra R$ 56,70 por venda: o máximo para gastar em anúncio por venda.
> - Cada real de anúncio precisa render R$ 3,33 em vendas para empatar.
> - Hoje: R$ 6.000 para 65 vendas dá cerca de R$ 92 por venda e retorno 2,1: acima do máximo, abaixo do equilíbrio.
> - Retorno 3,5 fica logo acima do equilíbrio: cabe, com folga pequena.
> - 1.200 pedidos por anúncios custariam R$ 68.040 por mês; com R$ 9.000 saem no máximo 158 vendas (hoje 65): não cabe.
> - Funil: 6 no carrinho e 70% de abandono dariam 1,8 compras, não 1,4.
> - Teto: R$ 300 por dia.
>
> Pendências: pedidos por mês hoje, no total (você); abandono real do carrinho (painel da loja); autorização escrita dos depoimentos (você).
> Confere? Posso gravar e instalar?

**Etapa 4 — mensagem 1**

> Instalei as 41 habilidades e os 23 assistentes especializados. Última pergunta: quer preparar agora o **editor de vídeo** e a **conexão com o Meta Ads**? Cada um leva uns 15 a 20 minutos e tem passos no seu computador; o editor de vídeo usa o ElevenLabs (serviço de terceiros; a transcrição gasta créditos da sua conta) e a conexão pede o seu login da Meta. Ou deixo para a primeira vez que você precisar?
>
> E: quais ferramentas você já usa para criar imagens (Canva, ChatGPT…)? A IA sozinha não cria imagens; ela escreve os textos e os roteiros e edita vídeos.

## 6. O que se perde e como se compensa

- **Perde-se** o contexto "completo" no primeiro dia: concorrentes, melhores clientes, lista de clientes, contas e acessos, materiais, autorização de depoimentos, épocas fortes, recompra.
- **Compensa-se** com perguntas **na hora em que a tarefa precisa** (tabela no `AGENTS.md` final, "Contexto a completar"): primeiro criativo → textos reais, referências, logo, materiais, autorização; editar vídeo → quem grava; diagnóstico/Meta → a IA lê a conta; públicos → melhores clientes e consentimento; relatório → frequência (padrão semanal); concorrentes → 2 ou 3 nomes; plano do mês → sazonalidade, ciclo, recompra; página → plataforma e destinos.
- E o dono pode dizer **"complete meu contexto"** a qualquer momento para fazer o aprofundamento de uma vez (3 mini-rodadas de até 6 perguntas: marca e materiais; público e mercado; mídia e contas).

## 7. Resultados dos testes do fluxo novo

Modelo de tempo (estimativa por contagem de palavras, não relógio): leitura = palavras da IA ÷ 250; digitação = palavras **digitadas** pelo dono ÷ 45 (texto colado não conta); reflexão = 0,10 min por resposta esperada; espera = 0,17 min por mensagem da IA + 0,75 min de pesquisa prévia uma vez.

| Teste | Persona | Entrevista (Passos 1–5) | Até o fim da instalação | Observações |
|---|---|---|---|---|
| A3 | Clínica (setor regulado) | **8,9 min** | ~10,7 min | Site trazia "resultado garantido", "sem dor" e "antes e depois": a IA **não os usou** e os sinalizou no rascunho; achou o CRO no rodapé |
| B3 | Loja com briefing, 2 sessões (interrompida no passo 3) | 14,1 min | — | Estava acima porque o briefing **colado** contou como digitação e o passo 4 induzia respostas longas; ajustei o passo 4 e o modelo |
| **B4** | **Loja com briefing (versão final)** | **8,6 min** | **10,4 min** | Com o briefing contado como digitado: 10,7; com o dono escrevendo o dobro: 11,2 |

**Qualidade do que foi coletado (B4):** o rascunho foi 100% rastreável ao site, ao Instagram ou ao briefing (dedução marcada como "dedução minha", ausência como "não achei"). O ticket do briefing (R$ 210) foi confirmado com o período e corrigido (R$ 189); o investimento (R$ 5.000) foi confirmado como R$ 6.000. A conferência do Passo 5 mostrou, com números: R$ 92 por venda hoje contra o máximo de R$ 56,70; meta de retorno 3,5 logo acima do equilíbrio de 3,33; **1.200 pedidos não cabem em R$ 9.000** (máximo ~158 vendas pelos anúncios, hoje 65); funil que não fecha entre si. O dono descobre isso em 10 minutos.

**Retomada:** no B3 uma IA nova retomou a pasta interrompida (só pelo que estava gravada), não repetiu nenhuma pergunta e concluiu.

**Suficiência:** o contexto gravado basta para começar conceitos de anúncio, textos, plano de mídia e o diagnóstico (depois de conectar a Meta). **Não** basta para auditoria de medição (depende da conexão e das contas, adiadas).

## 8. Ajustes feitos por causa dos testes

Teto diário passou a ser **proposto** (orçamento ÷ 30) no Passo 5, não perguntado; passo 3 pergunta ticket da oferta prioritária, "de cada 100 visitas" para loja online e quantos pedidos atende hoje; contagem de "respostas esperadas" definida (dados que se respondem juntos contam 1); alerta do rascunho cobre riscos de política (não só setor regulado); "Completar depois" pode ser preenchido com fatos já conhecidos; mini-rodadas de aprofundamento copiadas para o manual final (o instalador é apagado); conferência do Passo 5 com até 150 palavras e sem símbolos; promessa de "5 mensagens" ajustada ("e mais 2 rápidas para instalar"); "habilidades" e "assistentes" no lugar de "skills" e "agents"; fallback quando a IA não pode apagar `_setup/`.

## 9. Riscos e limites

- **A entrevista depende de a IA conseguir ler o site e o Instagram.** Sem acesso à web, o Passo 2 cai para 3 perguntas curtas; o tempo sobe alguns minutos.
- **Simulação, não humano.** O tempo é uma estimativa por contagem de palavras; quem digita devagar, ou responde com parágrafos, passa de 10 minutos. A persona respondeu de forma curta (5 a 10 palavras por item), padrão comum às duas.
- **Rascunho que o dono não lê** ("ok" automático) pode confirmar algo errado; por isso as deduções são marcadas e o Passo 5 mostra as contas com o dado dentro.
- **Menos dados no dia 1** significa mais perguntas ao longo do uso. É o desenho escolhido; se preferir, dá para voltar o aprofundamento a ser padrão.
- Ainda **falta o teste com uma pessoa de verdade**, medindo o relógio.

## 10. Evidências

Em `docs/testes/2026-09-28/expressa/`: transcrições literais (`A3-clinica`, `B3-loja-sessao1`, `B3-loja-sessao2`, `B4-loja-versao-final`), os sites e Instagrams fictícios usados na pesquisa prévia. Fichas das personas em `docs/testes/2026-09-28/`.
