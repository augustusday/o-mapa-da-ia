# Transcrição do teste A2 — O Mapa da IA (persona: Dra. Carla Mendes, Clínica Sorriso Vivo)

Pasta testada: .../scratchpad/testeA2/o-mapa-da-ia/ (re-teste após correções). A IA e a dona são simuladas pelo mesmo agente; a dona responde só pela ficha da persona.

### [Usuário] abertura
Instale meu setup

### [AI] Rodada 0 — mensagem 1
Olá! Vou montar a agência de marketing de IA da sua empresa. Para isso, preciso conhecer o seu negócio: assim tudo o que eu criar depois já sai com o seu contexto, e não genérico.

Como vai funcionar: vou te fazer perguntas em 5 rodadas essenciais e 2 de aprofundamento. Somando tudo são cerca de 40 a 60 minutos (só as essenciais levam uns 35 a 40); dá para parar quando quiser — eu salvo o que você já me contou e você continua depois. Quanto mais detalhe, menos retrabalho depois. Espere umas 15 a 20 mensagens minhas, sempre com poucas perguntas por vez; pode responder do seu jeito, em frases curtas.

Para começar, quatro coisas rápidas (assim eu já leio o que existe publicado na internet e você não precisa me explicar de novo):

1. Você tem algum documento pronto sobre a empresa (apresentação, plano de negócios, um resumo)? Se tiver, cole aqui ou me diga o caminho do arquivo.
2. Qual é o endereço do site?
3. Qual é o Instagram (e outras redes, se tiver)?
4. Quais são 2 ou 3 concorrentes? (nome ou link)

### [Persona]
Não tenho documento pronto, não. O site é sorrisovivo.example (https://sorrisovivo.example). O Instagram é @sorrisovivo.clinica e tem a página no Facebook também, Clínica Sorriso Vivo. Concorrentes: Odonto Campinas Centro (@odontocampinascentro), a Clínica Dr. Ricardo Alves e uma rede grande chamada SorrisoMais.

### [Disco] após Rodada 0
$ ls -A _setup contexto .claude
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills
ls: contexto: No such file or directory
ls: .claude: No such file or directory

Criados nesta rodada: _setup/progresso.md (após a primeira resposta da dona). Atualizados: nenhum. contexto/ ainda não existe (será criado no fim da Rodada 1).

### [AI] Rodada 1 — mensagem 1
Anotei: site sorrisovivo.example, Instagram @sorrisovivo.clinica, página do Facebook Clínica Sorriso Vivo e três concorrentes (Odonto Campinas Centro, Dr. Ricardo Alves, SorrisoMais).

Um aviso: não consegui abrir o seu site nem o Instagram daqui (o endereço não abriu), então vou seguir só com o que você me contar. Se o endereço estiver errado, me mande o certo que eu tento de novo.

Rodada 1 — sobre a empresa. Começo pelo básico para que tudo o que eu escrever depois saia com o seu nome e o seu jeito.

1. Qual é o seu nome completo e como prefere que eu te chame?
2. Qual é o nome da empresa, do jeito que os clientes conhecem?
3. O que a empresa faz e para quem?
4. Onde vocês atendem (bairro, cidade, região)?

### [Persona]
1. Carla Mendes. Pode me chamar de Dra. Carla.
2. Clínica Sorriso Vivo.
3. Odontologia estética e implantes. É para mulheres e homens de 28 a 55 anos, aqui de Campinas e região.
4. Campinas e região, mais ou menos 30 km em volta.

### [AI] Rodada 1 — mensagem 2
Dra. Carla Mendes, Clínica Sorriso Vivo, odontologia estética e implantes, para homens e mulheres de 28 a 55 anos em Campinas e região (raio de 30 km).

Agora os dados da clínica e o que faz vocês diferentes. É isso que dá personalidade aos anúncios.

1. Há quanto tempo a clínica existe?
2. Quantas pessoas trabalham aí?
3. Qual é o WhatsApp ou telefone comercial que os clientes usam?
4. Por que o paciente escolheria a Sorriso Vivo e não outra clínica? (o diferencial)
5. Como a clínica começou? Conte a história em umas 2 linhas.

### [Persona]
1. 8 anos.
2. Somos 12 pessoas: 4 dentistas, a recepção e as auxiliares.
3. (19) 5555-0100.
4. O atendimento acolhedor, principalmente para quem tem medo de dentista. Também temos o scanner digital, que não precisa de moldagem, e a gente parcela em até 12x.
5. Fui eu que fundei, depois de trabalhar em hospitais. Comecei com um consultório só.

### [AI] Rodada 1 — mensagem 3
Oito anos de mercado, 12 pessoas (4 dentistas), WhatsApp (19) 5555-0100; diferencial: acolhimento, scanner digital sem moldagem e parcelamento em 12x.

Agora concorrentes e regras do setor. Anúncios de saúde têm regras rígidas, e o que você responder aqui evita que eu escreva algo que te cause problema. Pergunto as proibições só desta vez; nas próximas rodadas eu apenas confirmo.

1. Em geral, o que os concorrentes (Odonto Campinas Centro, Dr. Ricardo Alves e SorrisoMais) fazem bem?
2. E onde a Sorriso Vivo é melhor do que eles?
3. O seu setor é regulado por algum conselho ou lei específica? (como saúde, finanças, jurídico)
4. Existe algum número de registro ou licença que precisa aparecer nos anúncios?
5. O que a marca nunca deve prometer, dizer ou mostrar, em texto e em imagem?
6. O que você já sabe que é proibido ou limitado no seu setor?

### [Persona]
1. Não sei dizer o que eles fazem bem. A SorrisoMais eu só sei que é mais barata.
2. No acolhimento e na tecnologia, o scanner digital.
3. É sim, odontologia, tem o CRO.
4. O número do registro eu não tenho aqui agora.
5. Nunca prometer resultado, e não mostrar antes e depois sem autorização por escrito do paciente.
6. Eu sei que não pode fazer antes e depois nem prometer resultado, mas não sei os detalhes das regras.

### [Disco] após Rodada 1
$ ls -A contexto _setup
empresa.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criados: contexto/ (pasta), contexto/empresa.md (copiado do modelo e preenchido; dicas <!-- --> removidas). Atualizados: _setup/progresso.md.

### [AI] Rodada 2 — mensagem 1
Anotei as regras: nunca prometer resultado nem mostrar antes e depois sem autorização por escrito; como você disse que o CRO não permite antes e depois, vou tratar como proibido até confirmar.

Rodada 2 — serviços e números. Preciso disso para calcular quanto dá para gastar em anúncio sem ter prejuízo.

1. Quais serviços a clínica vende e quanto custa cada um?
2. Qual deles você quer anunciar agora?
3. Por que esse?
4. Onde a pessoa pede ou compra hoje? Existe uma página ou um link?
5. Tem garantia, bônus ou alguma condição especial?

### [Persona]
1. Clareamento dental, R$ 890. Lentes de contato dental, a partir de R$ 1.800 por dente. Implante, a partir de R$ 3.500. E a avaliação inicial é gratuita.
2. Implantes.
3. É onde a gente tem a maior margem. E a avaliação gratuita é a porta de entrada.
4. Só a home do site mesmo. A pessoa chama no WhatsApp pelo botão.
5. Tem 1 ano de garantia no implante.

### [AI] Rodada 2 — mensagem 2
Serviços: clareamento R$ 890, lentes a partir de R$ 1.800 por dente, implante a partir de R$ 3.500, avaliação gratuita. Prioridade: implantes, com a avaliação como porta de entrada; garantia de 1 ano no implante.

Agora como funciona a venda no dia a dia.

1. Quais formas de pagamento e parcelamento vocês aceitam?
2. Como o paciente compra, do primeiro contato até pagar?
3. Quem atende e em quanto tempo responde?
4. Quantas avaliações novas por mês a clínica aguenta atender sem piorar o serviço?
5. Qual é a promessa principal do implante, ou seja, o que a pessoa ganha escolhendo vocês?

### [Persona]
1. Cartão em até 12x. E Pix com 5% de desconto.
2. A pessoa chama no WhatsApp, a recepção agenda a avaliação, aí o dentista apresenta o orçamento e fecha aqui na clínica.
3. A recepção. Responde em até 1 hora no horário comercial.
4. Aguenta uns 40 avaliações novas por mês.
5. Ah, promessa... não sei te dizer assim, nunca pensei nisso.

### [AI] Rodada 2 — mensagem 3
Pagamento: cartão em até 12x e Pix com 5% de desconto. Fluxo: WhatsApp, recepção agenda, dentista faz o orçamento, fecha na clínica; resposta em até 1 hora; capacidade de cerca de 40 avaliações novas por mês.

Sem problema quanto à promessa: quase ninguém tem isso pronto. Pelo que você me contou, sugiro estas opções para você escolher ou corrigir:

1. Promessa do implante — qual combina mais? (A) Um implante feito com cuidado e sem pressa, numa clínica que acolhe quem tem medo de dentista. (B) Implante sem moldagem incômoda, com scanner digital, parcelado em até 12x. (C) Comece por uma avaliação gratuita, sem compromisso, para entender o seu caso.
2. Lentes: serve "Cuidar do sorriso que te incomoda, com acolhimento e explicação clara de cada passo"?
3. Clareamento: serve "Um sorriso mais claro, sem pressa e num atendimento acolhedor"?

Agora os números da venda:

4. Quanto cada cliente gasta, em média, por compra (o ticket médio)? Me diga o do implante e, se for diferente, o de todos os tratamentos juntos.
5. Quanto sobra de cada venda depois de pagar produto, frete, taxas e devoluções (no seu caso, o que custa cada tratamento e as taxas do cartão)? Pode ser em porcentagem: é a margem.

### [Persona]
1. A primeira, a A.
2. Pode ser essa.
3. Pode ser.
4. O ticket médio geral é R$ 4.200, esse é o mix dos tratamentos que fecham. Só do implante eu não sei separar.
5. Uns 35%. Não sei dizer se isso já desconta tudo.

### [AI] Rodada 2 — mensagem 4
Promessas escolhidas: implante, cuidado sem pressa para quem tem medo. Ticket médio R$ 4.200 (mix de tratamentos; implante não separado) e margem de uns 35%, ainda sem confirmar se já desconta todos os custos.

Agora o caminho da pessoa até comprar (o funil) e o calendário:

1. De cada 10 pessoas que chamam no WhatsApp, quantas agendam a avaliação?
2. De cada 10 avaliações, quantas fecham tratamento?
3. Quanto tempo leva entre a avaliação e o fechamento?
4. Os pacientes costumam voltar e comprar de novo?
5. Quais são as épocas mais fortes e mais fracas do ano?
6. Existem datas ou campanhas fixas (Dia das Mães, Black Friday, formaturas…)?

### [Persona]
1. Essa taxa eu não sei.
2. Fecha uns 4 de cada 10 avaliações.
3. Uns 15 dias.
4. A recompra é baixa. Quanto um paciente vale ao longo do tempo eu não sei.
5. Janeiro é fraco. Novembro e dezembro são fortes, por causa das formaturas e do fim de ano.
6. Isso eu não sei te dizer.

### [Disco] após Rodada 2
$ ls -A contexto _setup
economia.md
empresa.md
ofertas.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criados: contexto/ofertas.md, contexto/economia.md (copiados dos modelos e preenchidos; dicas removidas). Atualizados: _setup/progresso.md. Inalterado: contexto/empresa.md.

### [AI] Rodada 3 — mensagem 1
Fechei a Rodada 2: fecham 4 de cada 10 avaliações, ciclo de uns 15 dias, recompra baixa, janeiro fraco e novembro e dezembro fortes.

Antes de seguir, confira as contas (usando a média de R$ 4.200 e a margem de 35%): sobram R$ 1.470 por venda, e esse é o máximo que dá para gastar em anúncio para conquistar uma venda sem ter prejuízo (o ponto de equilíbrio). Como 4 de cada 10 avaliações fecham, cada avaliação vale até R$ 588 (R$ 1.470 × 40%). E cada R$ 1 gasto em anúncio precisa trazer de volta pelo menos R$ 2,86 em vendas (o ROAS de equilíbrio: quantos reais voltam em vendas para cada real gasto em anúncio). Isso vale para a média dos tratamentos; para o implante, ainda faltam ticket e margem próprios.

Rodada 3 — público. Assim os anúncios falam com a pessoa certa, do jeito dela. Você disse que é para mulheres e homens de 28 a 55 anos de Campinas e região.

1. Essas contas conferem com o que você conhece do seu negócio?
2. Qual é a faixa de renda desse público?
3. Quem decide o tratamento?
4. Quem paga?
5. Quais são as principais dores dessas pessoas (o que incomoda, o que já tentaram e não deu certo)?
6. O que elas querem alcançar?

### [Persona]
1. Pode ser, eu não tinha essa conta, mas parece certo.
2. Classe B, mais ou menos.
3. Quem decide é a própria pessoa, às vezes o cônjuge.
4. Quem paga eu não sei dizer separado de quem decide.
5. Vergonha de sorrir, dentes manchados ou faltando, medo de dentista, e gente que já teve experiência ruim.
6. Acho que é arrumar o sorriso, né. Não sei explicar melhor.

### [AI] Rodada 3 — mensagem 2
Público: mulheres e homens de 28 a 55 anos, classe B; decide a própria pessoa (às vezes o cônjuge). Dores: vergonha de sorrir, dentes manchados ou faltando, medo de dentista, experiência ruim antes.

Agora o que a pessoa pensa e faz antes de fechar:

1. Quais são as objeções mais comuns, ou seja, o motivo que faz a pessoa não fechar?
2. O que ela faz antes de comprar e com quem compara?
3. O que faz ela decidir por uma clínica?
4. Como ela fala do problema? Que palavras usa?
5. Onde essas pessoas estão (Instagram, Google, WhatsApp, indicação, outros)?

### [Persona]
1. Preço, medo de dor, o tempo do tratamento, e o clássico "vou pensar".
2. Pesquisa no Google e no Instagram, pergunta para amigos e compara o orçamento de 2 ou 3 clínicas.
3. O que faz decidir eu não sei te dizer.
4. Falam coisas tipo "quero arrumar meu sorriso", "tenho vergonha dos meus dentes", "dói?".
5. Instagram, Google, WhatsApp e indicação.

### [AI] Rodada 3 — mensagem 3
Objeções: preço, medo de dor, tempo do tratamento e "vou pensar"; pesquisam no Google e Instagram, perguntam a amigos e comparam 2 ou 3 clínicas; o que decide fica a confirmar.

Últimas perguntas desta rodada. Sobre a lista de clientes, só preciso saber se existe; não cole a lista aqui.

1. Quem são os seus melhores clientes, os que mais compram ou mais lucram?
2. Existe uma lista de clientes (contatos ou pacientes cadastrados)?
3. Essas pessoas autorizaram receber anúncios (consentimento)?
4. Como não consegui abrir o seu Instagram, pode colar aqui a bio do perfil?
5. E o texto "Sobre" do site, pode colar?

### [Persona]
1. Não sei te dizer quem são os melhores.
2. Existe sim, tem uns 2.800 pacientes no sistema.
3. Não tenho certeza se todos autorizaram anúncios.
4. A bio eu não tenho aqui agora.
5. O texto do Sobre também não tenho aqui.

### [Disco] após Rodada 3
$ ls -A contexto _setup
economia.md
empresa.md
ofertas.md
publico-alvo.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criado: contexto/publico-alvo.md (copiado do modelo e preenchido). Atualizado: _setup/progresso.md. Inalterados: empresa.md, ofertas.md, economia.md.

### [AI] Rodada 4 — mensagem 1
Melhores clientes: a confirmar. Lista com uns 2.800 pacientes no sistema e consentimento incerto; bio do Instagram e texto "Sobre" você não tem à mão.

Rodada 4 — marca e tom de voz. Isso define como eu escrevo e como os anúncios parecem.

1. Como a marca fala: de forma formal, próxima, técnica, com humor?
2. Trata o cliente por "você", "senhor(a)" ou pelo primeiro nome?
3. Usa humor, emojis ou gírias?
4. Se a marca fosse resumida em 3 palavras, quais seriam?
5. Que palavras e expressões a marca gosta de usar?
6. Que palavras e expressões a marca evita?

### [Persona]
1. Próxima e acolhedora, mas profissional.
2. Por "você".
3. Poucos emojis. E nada de termo técnico.
4. Em 3 palavras... acolhedor e próximo, acho. Não sei resumir em 3.
5. Palavras que a gente usa? Não sei te dizer.
6. A gente evita "barato", "promoção imperdível", "milagre" e "dor zero".

### [AI] Rodada 4 — mensagem 2
Tom próximo, acolhedor e profissional; trata por você; poucos emojis e nada de termo técnico. Palavras a evitar: barato, promoção imperdível, milagre, dor zero.

Como ficou difícil resumir em 3 palavras e listar as que vocês usam, sugiro opções a partir do que você me contou. Escolha ou corrija:

1. A marca em 3 palavras: "acolhedora, próxima e profissional". Serve?
2. Palavras que a marca usa — (A) acolher, cuidar, sem pressa, sorrir sem medo; (B) planejar, explicar cada passo, sem surpresa, transparência. Qual combina mais, ou o que você trocaria?
3. Pode me passar 2 ou 3 textos reais que representem a marca (legenda, mensagem, trecho de anúncio)?
4. Que marcas ou anúncios você admira, e por quê?
5. E quais você não quer parecer, e por quê?
6. "Milagre" e "dor zero" são coisas que a marca nunca deve dizer. Posso registrar as duas também nas regras e proibições?

### [Persona]
1. Serve.
2. A primeira, a A.
3. Um texto que a gente usa é: "Aqui na Sorriso Vivo, você chega com medo e sai sorrindo. Conta pra gente o que te incomoda — a gente cuida do resto, sem pressa."
4. Admiro a Dentalis, pelo visual limpo.
5. Não quero parecer rede de clínica popular, nem anúncio com muito vermelho.
6. Pode sim, milagre e dor zero nunca.

### [AI] Rodada 4 — mensagem 3
Marca: acolhedora, próxima e profissional; palavras: acolher, cuidar, sem pressa, sorrir sem medo. Admira a Dentalis (visual limpo); não quer parecer rede popular nem ter muito vermelho; "milagre" e "dor zero" viram proibições.

Agora o visual. Como não consegui ler o seu site, pergunto direto.

1. Onde está o arquivo do logo (pasta ou link)?
2. Quais são as cores da marca? Se souber, o código (hex).
3. Quais fontes (tipos de letra) vocês usam?
4. Em uma frase, como é o visual da marca?
5. Como são as imagens e os vídeos da marca (fotos reais ou de banco, ritmo, legendas, quem aparece)?
6. Você já disse o que a marca nunca promete, diz ou mostra. Quer acrescentar algo sobre o visual, algo que nunca deve aparecer em imagem?

### [Persona]
1. É um arquivo PNG numa pasta do computador, mas não lembro o caminho.
2. Azul-petróleo, #0B5D6B, e branco, com um detalhe em dourado suave.
3. Acho que é Poppins, mas não tenho certeza.
4. Limpo e luminoso.
5. Fotos reais da clínica e dos dentistas, e vídeo calmo com legenda.
6. Não, é isso aí, o que eu já falei.

### [Disco] após Rodada 4
$ ls -A contexto _setup
economia.md
empresa.md
identidade-visual.md
ofertas.md
publico-alvo.md
tom-de-voz.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criados: contexto/tom-de-voz.md, contexto/identidade-visual.md (copiados dos modelos e preenchidos). Atualizados: contexto/empresa.md (proibições: 'milagre' e 'dor zero' confirmadas), _setup/progresso.md.

### [AI] Rodada 5 — mensagem 1
Logo em PNG (caminho a localizar), azul-petróleo #0B5D6B com branco e dourado suave, fonte Poppins (a confirmar); visual limpo e luminoso, fotos reais e vídeo calmo com legenda.

Rodada 5 — objetivos e regras da casa. Aqui defino o que a agência persegue e até onde ela pode ir sozinha. Pergunto o teto de orçamento já agora para conferir se a meta cabe nele.

1. Qual é a meta principal do momento (mais contatos, agendamentos, vendas…)?
2. Qual é o número e o prazo dessa meta?
3. Tem outras metas?
4. Qual é o teto de orçamento que a IA nunca deve ultrapassar sem te perguntar (por dia ou por mês)?
5. Posso criar campanhas prontas, sempre pausadas (montadas, mas desligadas, esperando você aprovar), para você revisar?

### [Persona]
1. Agendar mais avaliações pelo WhatsApp.
2. 40 por mês, em até 90 dias. Hoje são umas 20.
3. Outras metas eu não tenho.
4. R$ 80 por dia, o que dá R$ 2.400 por mês. Não pode passar disso sem me perguntar.
5. Pode, mas sempre pausadas.

### [AI] Rodada 5 — mensagem 2
Meta: 40 avaliações agendadas por mês no WhatsApp em até 90 dias (hoje uns 20); teto de R$ 80 por dia (R$ 2.400 por mês). Sem outras metas.

Conferência da meta com o orçamento: R$ 2.400 ÷ 40 avaliações = R$ 60 por avaliação agendada, bem abaixo dos R$ 588 que é o máximo sem prejuízo (Rodada 2) — a meta cabe no orçamento. Um aviso: 40 avaliações por mês é exatamente o que a clínica aguenta atender, então não sobra folga se der certo.

Você não tinha como saber a medição e o retorno desejado, então sugiro estes:

1. Como medir: contar as avaliações agendadas pela recepção que vieram do WhatsApp, semana a semana. Combina?
2. Retorno desejado dos anúncios: até R$ 60 por avaliação agendada (o que o orçamento pede para chegar a 40), e nunca acima de R$ 588. Combina?
3. Quem aprova antes de qualquer campanha ir ao ar?
4. Com que frequência quer os relatórios: semanal ou mensal?
5. Em que formato: resumo curto no chat, PDF, planilha?
6. Tem algo que a IA nunca deve fazer em contas de anúncios e no orçamento, além das regras de conteúdo que você já me deu?

### [Persona]
1. Pode ser, pela agenda da recepção.
2. Pode ser esse.
3. Quem aprova sou eu, a Dra. Carla.
4. Semanal.
5. Um resumo curto no chat.
6. Nunca prometer resultado clínico nem usar imagem de paciente.

### [Disco] após Rodada 5
$ ls -A contexto _setup
economia.md
empresa.md
identidade-visual.md
objetivos.md
ofertas.md
publico-alvo.md
tom-de-voz.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criado: contexto/objetivos.md (copiado do modelo e preenchido). Atualizados: contexto/empresa.md (imagem de paciente / resultado clínico), _setup/progresso.md.

### [AI] Rodada 6 — mensagem 1
Relatórios semanais em resumo curto no chat; quem aprova é você; e a IA nunca promete resultado clínico nem usa imagem de paciente. Meta e teto ficaram registrados.

Terminamos o bloco essencial. Vêm agora 2 rodadas de aprofundamento (provas e materiais; mídia paga). São recomendadas, mas você pode pular e completar depois dizendo "complete meu contexto". Vou seguir, a não ser que queira parar por aqui.

Rodada 6 — provas e materiais. É o que faz a pessoa acreditar no anúncio.

1. Que depoimentos de clientes vocês têm (texto, vídeo, prints)?
2. Eles autorizaram o uso, e de que jeito (por escrito ou de outra forma)?
3. Qual é a nota e o número de avaliações no Google (ou em outro lugar)?
4. Que resultados ou números vocês podem citar, e de onde vêm?
5. Têm clientes conhecidos, prêmios ou aparições na imprensa?
6. Que materiais vocês já têm (fotos da clínica e da equipe, vídeos, tabela de preços)?

### [Persona]
1. Temos 2 depoimentos em vídeo, gravados no celular.
2. A autorização foi só verbal, não por escrito.
3. 4,9 no Google, com 312 avaliações.
4. A gente fala "mais de 3.000 pacientes atendidos". De onde vem exatamente esse número eu não sei.
5. Prêmios a gente não tem.
6. Umas 60 fotos da clínica e da equipe, vídeos de celular dos dentistas explicando os tratamentos, e a tabela de preços em PDF.

### [AI] Rodada 6 — mensagem 2
Dois depoimentos em vídeo só com autorização verbal (não uso até haver autorização escrita); Google 4,9 com 312 avaliações; "mais de 3.000 pacientes atendidos"; sem prêmios.

Um ponto que preciso alinhar: na Rodada 3 você falou em cerca de 2.800 pacientes no sistema, e agora em "mais de 3.000 atendidos".

1. Qual desses dois números eu devo usar?
2. De onde vem cada um?
3. Onde estão guardados os materiais (pasta, link)?
4. O uso deles está autorizado (principalmente imagem de pacientes)?
5. Quem topa aparecer e gravar vídeos no celular?
6. Posso criar uma pasta chamada "materiais" nesta pasta, para você colocar o logo, as fotos e os vídeos?

### [Persona]
1. Não sei qual é o certo.
2. O 2.800 é do sistema. O "mais de 3.000" é o que a gente sempre falou.
3. As fotos estão numa pasta no computador, mas não lembro o caminho. O resto eu não sei onde está.
4. De imagem de paciente a gente não tem autorização por escrito. Do resto eu não sei.
5. Eu e o Dr. Paulo topamos gravar no celular.
6. Pode criar sim.

### [Disco] após Rodada 6
$ ls -A . contexto _setup
AGENTS.md
CLAUDE.md
LEIA-ME.md
_setup
contexto
materiais
--
economia.md
empresa.md
identidade-visual.md
objetivos.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criados: contexto/provas-e-ativos.md (copiado do modelo e preenchido), pasta materiais/ (a dona aceitou). Atualizados: contexto/identidade-visual.md (logo -> materiais/), _setup/progresso.md.

### [AI] Rodada 7 — mensagem 1
Registrei os dois números de pacientes (2.800 e mais de 3.000) como a confirmar, sem uso em anúncios até a confirmação. Fotos numa pasta, você e o Dr. Paulo gravam vídeo, e a pasta materiais/ foi criada.

Última rodada — anúncios pagos hoje. Com ela comparo o que você faz agora com o limite de prejuízo que calculamos.

1. Onde você anuncia hoje?
2. Quanto investe por mês?
3. Que resultado tem (por exemplo, quantos contatos por mês)?
4. Quem cuida dos anúncios hoje (agência, freelancer, você, outra pessoa)?
5. O que já deu certo ou errado nos anúncios?
6. O que você quer mudar?

### [Persona]
1. Só no Instagram, pelo botão "Impulsionar".
2. Uns R$ 1.500 por mês.
3. Uns 20 contatos no WhatsApp por mês. O custo por contato eu não sei.
4. A recepcionista, quando dá tempo.
5. A gente teve uma agência há 2 anos, mas não deu retorno e cobrava caro. O que funcionou eu não sei dizer.
6. Isso eu não sei te dizer direito.

### [AI] Rodada 7 — mensagem 2
Anuncia só no Instagram pelo botão Impulsionar, uns R$ 1.500 por mês, com uns 20 contatos no WhatsApp; a recepcionista cuida quando dá tempo, e a agência de 2 anos atrás não deu retorno.

Comparando com o limite: R$ 1.500 ÷ 20 contatos = R$ 75 por contato hoje, e o máximo sem prejuízo é R$ 588 por avaliação agendada. Ou seja, o resultado atual está abaixo do limite, com uma ressalva: não sabemos quantos contatos viram avaliação. Outro ponto: para chegar a 40 avaliações com R$ 2.400, o custo precisa cair para R$ 60; a R$ 75, os R$ 2.400 trariam só uns 32 contatos.

Agora as contas e o orçamento:

1. O orçamento mensal disponível para anúncios é o mesmo teto de R$ 2.400 da Rodada 5?
2. Em quais plataformas você tem interesse em anunciar, por ordem de prioridade?
3. A empresa tem um Business Manager (a "conta-mãe" da empresa na Meta, onde ficam as páginas e as contas de anúncio)?
4. Qual é a conta de anúncios da Meta (nome ou número)?
5. O Instagram @sorrisovivo.clinica é uma conta profissional (e não pessoal)?
6. Vocês têm o pixel ou a API de Conversões (o código que avisa a Meta quando alguém compra ou chama no WhatsApp)?

### [Persona]
1. É o mesmo, R$ 2.400 por mês.
2. Instagram e Facebook, e o Google, na pesquisa "implante dentário Campinas".
3. Acho que tem um Business Manager, mas não sei.
4. O número da conta de anúncios eu não sei.
5. O Instagram profissional existe, sim.
6. Pixel eu não sei.

### [AI] Rodada 7 — mensagem 3
Orçamento de R$ 2.400 por mês; interesse em Instagram/Facebook e Google (pesquisa "implante dentário Campinas"). Business Manager, conta de anúncios e pixel: você não sabe; anotei "não sabe" e podemos conferir juntos depois.

Faltam as outras contas e o site:

1. Você já usou o Google Ads (a plataforma de anúncios do Google)?
2. Tem Google Analytics ou Tag Manager (painéis que contam as visitas do site)?
3. O WhatsApp da clínica é o WhatsApp Business (a versão para empresas)?
4. Onde vocês anotam contatos e vendas (planilha, sistema)?
5. Em que plataforma o site foi feito (WordPress, Wix, Shopify…)?
6. Existem páginas de destino além da home (links)?

### [Persona]
1. Nunca usei o Google Ads.
2. Analytics ou Tag Manager eu não sei.
3. O WhatsApp Business é sim.
4. Numa planilha e no sistema odontológico.
5. É WordPress.
6. Só a home mesmo.

### [AI] Rodada 7 — mensagem 4
Nunca usou Google Ads; Analytics e Tag Manager não sabe; WhatsApp Business sim; contatos em planilha e sistema odontológico; site em WordPress, só a home como página de destino.

Últimas três perguntas:

1. Onde a conversão acontece, ou seja, onde a pessoa faz o que você quer (compra, chama no WhatsApp, agenda)?
2. Como vocês medem quantos contatos e avaliações vêm dos anúncios?
3. Já teve conta bloqueada, anúncio reprovado ou alguma restrição?

### [Persona]
1. É no WhatsApp, pelo botão do site.
2. Isso eu não sei.
3. Nunca teve, que eu saiba.

### [Disco] após Rodada 7
$ ls -A . contexto _setup
AGENTS.md
CLAUDE.md
LEIA-ME.md
_setup
contexto
materiais
--
economia.md
empresa.md
identidade-visual.md
midia-paga.md
objetivos.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md
--
AGENTS-final.md
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
contexto-modelos
progresso.md
scripts
skills

Criado: contexto/midia-paga.md (copiado do modelo e preenchido). Atualizado: _setup/progresso.md. Campo 'Meta Ads (MCP oficial)' ficou em branco de propósito (não perguntado ainda; será preenchido na Etapa 4).

### [AI] Etapa 2 — mensagem 1
Conversão no WhatsApp pelo botão do site; você não sabe como mede os resultados; nunca teve bloqueio ou reprovação.

As perguntas terminaram. Antes de instalar, cruzei todas as respostas e encontrei alguns pontos que preciso confirmar com você, todos nesta mensagem:

1. Os "uns 20 por mês": na Rodada 5 você falou em avaliações agendadas e na Rodada 7 em contatos no WhatsApp. São a mesma coisa ou são números diferentes?
2. A meta de 40 avaliações por mês é exatamente o que a clínica aguenta atender, sem folga. Mantemos 40 ou prefere outro número?
3. Antes e depois: a marca aceitaria com autorização escrita, mas você disse que o CRO não permite. Vou tratar como proibido até o CRO confirmar. Tudo bem?
4. Imagem de paciente: na Rodada 1 você disse "só com autorização por escrito" e na Rodada 5 "nunca usar". Vou registrar "nunca usar imagem de paciente". Certo?

Os dois números de pacientes (2.800 e mais de 3.000) continuam a confirmar e ficam fora dos anúncios.

Resumo do que ficou pendente e de quem pode resolver:
- O registro no CRO que deve aparecer nos anúncios e as regras do CRO para anunciar: você, com o CRO.
- Quantos pacientes são de fato (2.800 ou 3.000): você, com o sistema odontológico.
- Ticket e margem só do implante, e se os 35% já descontam todos os custos: o contador (ou quem cuida das contas da clínica).
- Autorização escrita dos depoimentos em vídeo e consentimento da lista de clientes para anúncios: você, com uma assessoria jurídica.
- Business Manager, conta de anúncios e pixel: você e eu, conferindo juntos na Meta (na etapa das ferramentas).

5. Quer ajustar alguma coisa antes de eu instalar tudo?

### [Persona]
1. Não sei separar direito, não tenho o número exato de cada um.
2. Mantém 40 mesmo.
3. Tudo bem.
4. Certo, nunca usar.
5. Não, pode instalar.

### [Disco] após Etapa 2
$ ls -A contexto | wc -l  (deve ser 11)
      11
economia.md
empresa.md
ferramentas.md
historico-de-campanhas.md
identidade-visual.md
midia-paga.md
objetivos.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md
$ grep -l "<!--" contexto/*
contexto/ferramentas.md

Criados: contexto/ferramentas.md e contexto/historico-de-campanhas.md (só modelos; ferramentas.md ainda contém a dica <!-- --> até ser preenchido na Etapa 4). Atualizados: objetivos.md, midia-paga.md, empresa.md (respostas da conferência). progresso.md atualizado abaixo.

### [AI] Etapa 4 — mensagem 1
Instalei tudo: são 41 habilidades e 23 assistentes especializados, dentro desta pasta.

Agora vou preparar as ferramentas que fazem a agência funcionar de verdade: o editor de vídeo, a conexão com a sua conta de anúncios e o que você usa para imagens. Para cada uma, você decide se quer fazer agora ou deixar para depois.

1. Editor de vídeo: ele instala alguns programas no seu computador (pode pedir a senha do computador) e usa o ElevenLabs, um serviço de terceiros que transcreve a fala dos vídeos; a transcrição gasta créditos da sua conta lá, e você precisa criar uma chave nele. Quer fazer agora?
2. Meta Ads (Facebook e Instagram): você entra com o seu login do Facebook numa janela da própria Meta (eu nunca peço a sua senha), e é preciso ter a "conta-mãe" da empresa na Meta (o Business Manager) com uma conta de anúncios ligada à sua Página. A Meta ainda está em fase de testes, então algumas funções podem faltar. Quer fazer agora?
3. Imagens: quais ferramentas de imagem você já usa ou assina (Canva, ChatGPT, Gemini, Midjourney, Higgsfield…)? Um aviso honesto: sozinha, a IA não cria imagens. Ela escreve os briefings, os textos e os roteiros e edita vídeos; as imagens vêm das ferramentas que você já usa.

### [Persona]
1. Deixa para depois.
2. Deixa para depois, primeiro quero ver como funciona. Acho que tenho um Business Manager, mas não sei.
3. Uso o Canva, no plano gratuito, e às vezes o ChatGPT.

### [AI] Etapa 4 — mensagem 2
Editor de vídeo e Meta Ads ficam para depois; para imagens você usa o Canva (plano gratuito) e às vezes o ChatGPT.

Como você não tem certeza se existe o Business Manager (a "conta-mãe" da empresa na Meta, onde ficam as páginas e as contas de anúncio), posso conferir isso junto com você agora, no Meta Business Suite, antes de você decidir.

1. Quer que a gente confira isso agora, ou prefere deixar para depois?

### [Persona]
1. Prefiro deixar para depois, primeiro quero ver como funciona.

### [Disco] após Etapa 4
$ ls -A . contexto .claude
.claude
AGENTS.md
CLAUDE.md
LEIA-ME.md
_setup
contexto
materiais
--
economia.md
empresa.md
ferramentas.md
historico-de-campanhas.md
identidade-visual.md
midia-paga.md
objetivos.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md
--
agents
skills
$ grep -c "<!--" contexto/*  (comentários restantes)
(nenhum arquivo com comentário)

Atualizados: contexto/ferramentas.md (Pendentes: video-use e Meta Ads; criação: Canva e ChatGPT; dica <!-- --> removida), contexto/midia-paga.md (Meta Ads: não conectado), _setup/progresso.md. Antes de perguntar, foram lidos .claude/skills/video-use/install.md e a Parte A de .claude/skills/meta-ads-mcp/SKILL.md.

### [AI] Etapa 6 — mensagem 1
Pronto, Dra. Carla! A agência de marketing de IA da Clínica Sorriso Vivo está montada. Resumo:

O que foi configurado
- Contexto da clínica: 11 arquivos na pasta contexto (empresa, ofertas, números da venda, público, tom de voz, visual, provas, anúncios, metas e ferramentas), todos com as suas respostas.
- 41 habilidades e 23 assistentes especializados de anúncios e marketing, instalados nesta pasta.
- A pasta materiais, criada para você guardar o logo, as fotos e os vídeos.
- Suas ferramentas de imagem (Canva e ChatGPT) ficaram registradas.
- Ficaram para depois: o editor de vídeo e a conexão com o Meta Ads.

As 3 pendências mais importantes, e quem resolve
1. Conferir se existe o Business Manager (a "conta-mãe" da empresa na Meta, onde ficam as páginas e as contas de anúncio) e conectar o Meta Ads: você comigo, quando quiser, com ajuda da recepcionista, que cuida dos anúncios hoje.
2. O registro do CRO que deve aparecer nos anúncios e as regras do CRO para anunciar (inclusive antes e depois): você, com o CRO.
3. Ticket e margem só do implante, e se os 35% já descontam todos os custos: o contador, ou quem cuida das contas da clínica.

Três pedidos que você já pode fazer:
- "Conecte o meu Meta Ads"
- "Prepare o editor de vídeo"
- "Crie 3 conceitos de anúncio para implante, falando com quem tem medo de dentista, e me mostre antes de subir nada"

Para usar, é só abrir a IA nesta pasta. E nenhuma campanha vai ao ar sem a sua aprovação.

### [Persona]
Obrigada!

### [Disco] final (raiz da pasta após Etapa 5)
$ ls -A .
.claude
AGENTS.md
CLAUDE.md
contexto
materiais
$ ls -A .claude
CATALOGO.md
LICENSE.md
TERCEIROS.md
agents
skills
skills:       41  agents:       23  contexto:       11 arquivos  materiais: pasta criada (vazia)

## Operações de arquivo

Em ordem cronológica (todas dentro da pasta testeA2/o-mapa-da-ia/):

1. Verificação de retomada (antes de começar): `_setup/progresso.md`, `contexto/` e `.claude/` não existiam, então foi início do zero.
2. Pesquisa prévia: tentativa real de abrir https://sorrisovivo.example com `curl` (falhou: host não resolve). Site e Instagram tratados como inacessíveis; aviso dado na primeira mensagem da Rodada 1.
3. Rodada 0: criado `_setup/progresso.md` logo após a primeira resposta da dona (site, redes, concorrentes). Reescrito ao fim de cada rodada.
4. Rodada 1: criada a pasta `contexto/`; `empresa.md` copiado do modelo e preenchido.
5. Rodada 2: `ofertas.md` e `economia.md` copiados e preenchidos.
6. Rodada 3: `publico-alvo.md` copiado e preenchido (contas da Rodada 2 mostradas e aceitas na abertura).
7. Rodada 4: `tom-de-voz.md` e `identidade-visual.md` copiados e preenchidos; `empresa.md` atualizado ("milagre" e "dor zero").
8. Rodada 5: `objetivos.md` copiado e preenchido; `empresa.md` atualizado (resultado clínico e imagem de paciente).
9. Rodada 6: `provas-e-ativos.md` copiado e preenchido; criada a pasta `materiais/` (a dona aceitou); `identidade-visual.md` atualizado (logo -> materiais/).
10. Rodada 7: `midia-paga.md` copiado e preenchido (campo "Meta Ads (MCP oficial)" em branco até a Etapa 4).
11. Etapa 2: copiados `ferramentas.md` e `historico-de-campanhas.md` (total 11 em contexto/); conferência entre rodadas em uma mensagem; `objetivos.md`, `midia-paga.md` e `empresa.md` ajustados com as respostas.
12. Etapa 3: executado `bash _setup/scripts/install.sh --pasta "<caminho absoluto>" --all` (saída de 64 itens NÃO repassada à dona; resumo em uma frase). Conferidos `.claude/skills/ads`, `.claude/skills/video-use` e `.claude/skills/meta-ads-mcp`. Resultado: 41 skills, 23 agents. Nada instalado no computador, sem rede.
13. Etapa 4: lidos `.claude/skills/video-use/install.md` e a Parte A de `.claude/skills/meta-ads-mcp/SKILL.md` ANTES de perguntar. Vídeo e Meta Ads adiados; Canva e ChatGPT registrados. `ferramentas.md` preenchido (dica <!-- --> removida) e `midia-paga.md` (Meta Ads: não conectado) atualizado.
14. Antes de apagar `_setup/`: diff real de títulos e rótulos (script) entre `_setup/contexto-modelos/*.md` (sem comentários) e `contexto/*.md`: 184 linhas de modelo checadas, 178 idênticas ou preservadas como prefixo do rótulo, 6 aparentes "ausências" são linhas de tabela de materiais cujas células vazias foram preenchidas (o rótulo da 1ª coluna está intacto, verificado). Nenhum `<!--` restante em `contexto/`. Rótulos com parênteses como "(CPA)" e o título "Contas e acessos (nunca registrar senhas ou tokens)" conferidos como presentes.
15. Etapa 5: copiados `TERCEIROS.md`, `LICENSE.md` e `CATALOGO.md` para `.claude/` (66 links relativos conferidos, nenhum quebrado); `AGENTS.md` da raiz substituído por `_setup/AGENTS-final.md` com `[NOME DA EMPRESA]` (2 ocorrências) = "Clínica Sorriso Vivo" e `[NOME DO DONO]` (1 ocorrência) = "Dra. Carla Mendes (prefere ser chamada de Dra. Carla)"; `CLAUDE.md` não alterado (`@AGENTS.md`); seção "Pendências do setup" NÃO acrescentada (Rodadas 6 e 7 feitas); apagados `_setup/` (inclui progresso) e `LEIA-ME.md`.
16. Conferência final da raiz: `.claude/`, `AGENTS.md`, `CLAUDE.md`, `contexto/` (11 arquivos), `materiais/` (dona aceitou). Nada além disso. Os 10 imports `@contexto/...` do AGENTS.md resolvem.
