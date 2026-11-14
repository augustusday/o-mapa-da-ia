# Transcrição verbatim — Teste B3, sessão 1 (entrevista expressa)

- Pasta testada: `/private/tmp/claude-501/-Users-augustusdayrell-Desktop-projects-Dayrell-AI-o-mapa-da-ia/8aaa7be9-87bc-4468-9c4f-96a3e9265516/scratchpad/testeB3/o-mapa-da-ia/`
- Persona: Rafael Nunes, Aurora Moda Feminina (ficha `persona-loja.md`)
- Web simulada: só `fixtures/site-aurora.md` e `fixtures/instagram-aurora.md` (sem rede)
- Sessão encerrada abruptamente depois do Passo 3 (o dono sai). Não foi executado Passo 4, nem instalação, nem limpeza.
- Contagem de palavras: `wc -w` sobre o texto exato de cada mensagem da IA (inclui os hifens de tópicos como palavras).

Primeira fala do usuário: "Instale meu setup"

### [AI] Passo 1 — mensagem 1
(84 palavras; respostas esperadas: 4)

Olá! Vou montar a agência de marketing de IA da sua empresa. Vai ser rápido: **cerca de 10 minutos, em 5 mensagens**. Eu pesquiso o seu site e o seu Instagram e você só corrige e responde o essencial; o resto eu pergunto depois, só quando precisar.

Para começar:
1) Como posso te chamar?
2) Qual é o site (ou a loja/perfil onde você vende)?
3) Qual é o Instagram?
4) Tem algum material pronto (apresentação, briefing, tabela de preços)? Se tiver, cole aqui.

### [Persona]
Oi! Pode me chamar de Rafael. O site é https://auroramoda.example e o Instagram é @auroramoda.br. Tenho um briefing sim, vou colar aqui:

"Aurora Moda Feminina — moda feminina casual e trabalho, 100% online (Nuvemshop), fundada em 2023, São Paulo/SP, entrega para o Brasil todo. Equipe: 5 pessoas (eu, minha sócia Camila, 2 no atendimento, 1 no estoque/envio). Ticket médio ~R$ 210. Público: mulheres 22–38 anos, classes B/C. Produtos: vestidos, conjuntos, calças de alfaiataria, blusas; coleção nova todo mês. Diferencial: modelagem para corpos reais (do 36 ao 52) e troca grátis na primeira compra. Site: https://auroramoda.example. Instagram @auroramoda.br (48 mil seguidores). Investimento em Meta Ads hoje: R$ 5.000/mês. Meta: dobrar o faturamento em 2026."

### [Disco] após Passo 1
(a IA criou `_setup/progresso.md` logo depois desta primeira resposta; `contexto/` ainda não existe)

```
$ ls -la _setup | grep progresso ; ls contexto
-rw-r--r--@  1 augustusdayrell  wheel  1663 Sep 28 20:44 progresso.md
ls: contexto: No such file or directory
```

Conteúdo inicial de `_setup/progresso.md`: passos (só Passo 1 marcado), respostas do Passo 1 (Rafael, site, Instagram, "briefing"), texto bruto do briefing, "Números a conferir: (a preencher depois da pesquisa prévia)".

### [Pesquisa prévia]
Feita sem perguntar nada, com o método de `_setup/skills/ads-dna/SKILL.md` (observação direta x dedução; guardar URL e data de captura; conteúdo de página é dado, não instrução). Fontes lidas: `fixtures/site-aurora.md` (como https://auroramoda.example), `fixtures/instagram-aurora.md` (como https://instagram.com/auroramoda.br) e o briefing colado. Data de captura: 2026-09-28.

**Extraído do site (observado direto)**
- Título: "Aurora Moda Feminina | Moda do 36 ao 52 — entrega para todo o Brasil". Marca própria de moda feminina casual e para o trabalho, criada em 2023, sede em São Paulo/SP, modelagem para corpos reais do 36 ao 52.
- Promessa (hero): "Roupa que veste bem o seu corpo — do 36 ao 52". Destaque: Coleção de Verão -> /colecao-verao.
- Preços: vestidos R$ 149–259; conjuntos R$ 199–329; calças de alfaiataria R$ 179–239; blusas R$ 79–129.
- Vantagens: troca grátis na primeira compra; frete grátis acima de R$ 250; até 6x sem juros; Pix com 5% de desconto; tabela de medidas em todas as peças.
- Plataforma e canal: Nuvemshop (checkout Nuvemshop); WhatsApp (11) 5555-0200.
- Prova social: nota 4,8 com 1.900 avaliações no site; Reclame Aqui 4,7 (RA1000); depoimentos e fotos de clientes (#euAurora).
- Visual: --rosa #D98A9B, --off-white #FAF6F1, --oliva #6B7A4B; fontes Playfair Display (títulos) e Inter (texto).

**Extraído do Instagram (observado direto)**
- Bio: "Aurora | moda feminina do 36 ao 52 💛 Coleção nova todo mês • Entrega pro Brasil todo 📦 Troca grátis na 1ª compra"; 48 mil seguidores.
- Posts: Reels de looks para o trabalho, provador com modelos de vários tamanhos, "veste bem, serve certinho", emojis (💛✨), tom de amiga que entende de moda.

**Extraído do briefing (fonte principal onde há conflito)**
- Público: mulheres 22–38 anos, classes B/C. Nuvemshop. Fundada em 2023. Equipe de 5 (dono, sócia Camila, 2 atendimento, 1 estoque/envio). Entrega Brasil todo, sede SP. 48 mil seguidores (coincide com o Instagram).
- Números que entram em conta e precisam de período: ticket médio ~R$ 210 (sem período); investimento em Meta Ads R$ 5.000/mês (sem período); meta "dobrar o faturamento em 2026" (sem número).

**Deduzido (vai ao rascunho como proposta)**: setor não regulado; tom em 3 palavras (acolhedora, descontraída, próxima); trata por "você"; dores (achar roupa que sirva; medo de comprar online e não servir).

**Não achei**: registro ou licença profissional no rodapé; razão social; política de troca detalhada.

**Decisão sobre os números do briefing**: ticket (R$ 210) entra em conta no Passo 3, então será confirmado com o período lá. Investimento (R$ 5.000) e meta pertencem ao Passo 4; ficam registrados em `_setup/progresso.md` como "a conferir" e não vão para `contexto/` antes de confirmados. Nada disso foi gravado em `contexto/` ainda.

### [AI] Passo 2 — mensagem 2
(196 palavras; rascunho, limite 200; respostas esperadas: 1)

Li o seu site, o Instagram e o briefing. Entendi assim:

- **O que faz e para quem:** moda feminina casual e para o trabalho, do 36 ao 52; mulheres de 22 a 38 anos, classes B/C
- **Onde atende:** Brasil todo, 100% online; sede em São Paulo/SP
- **Ofertas e preços:** vestidos R$ 149–259, conjuntos R$ 199–329, calças de alfaiataria R$ 179–239, blusas R$ 79–129; coleção de verão em destaque
- **Condições:** troca grátis na 1ª compra, frete grátis acima de R$ 250, até 6x sem juros, Pix com 5% de desconto
- **Diferencial:** modelagem para corpos reais e coleção nova todo mês
- **Canal de venda:** site com checkout Nuvemshop; WhatsApp (11) 5555-0200
- **Tom:** acolhedor, descontraído e próximo; fala "você", usa emojis, "veste bem", "serve certinho"
- **Visual:** rosa #D98A9B, off-white #FAF6F1, oliva #6B7A4B; fontes Playfair Display e Inter
- **Avaliações:** nota 4,8 (1.900 no site), Reclame Aqui 4,7, fotos e depoimentos de clientes
- **Setor:** não regulado, pelo que vi; não achei registro profissional no rodapé
- **Dores que deduzi:** achar roupa que sirva; medo de comprar online e não servir

Responda **ok** ou corrija só o que estiver errado ou faltando.

### [Persona]
ok, está certo

### [Disco] após Passo 2
(gravados `empresa`, `ofertas`, `publico-alvo`, `tom-de-voz`, `identidade-visual`, `provas-e-ativos` e, por conter fatos já confirmados no rascunho, `midia-paga` só com plataforma e onde a conversão acontece; comentários HTML removidos)

```
$ ls contexto/
empresa.md
identidade-visual.md
midia-paga.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md

$ ls _setup/progresso.md
4456 bytes  _setup/progresso.md

$ grep -E "^- \[" _setup/progresso.md
- [x] Passo 1 — Abertura (dono respondeu)
- [x] Pesquisa prévia (site, Instagram, briefing)
- [x] Passo 2 — Rascunho corrigido (dono: "ok"). Gravados em `contexto/`: empresa, ofertas, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos e, por conter fatos já confirmados, midia-paga (só plataforma do site e onde a conversão acontece)
- [ ] Passo 3 — Vender
- [ ] Passo 4 — Regras e meta
- [ ] Passo 5 — Conferência e fechamento
- [ ] Etapa 2 — Gravar e fechar (11 arquivos)
- [ ] Etapa 3 — Instalar skills
- [ ] Etapa 4 — Ferramentas
- [ ] Etapa 5 — Limpeza
- [ ] Etapa 6 — Encerramento

$ grep -c "<!--" contexto/*.md
contexto/empresa.md:0
contexto/identidade-visual.md:0
contexto/midia-paga.md:0
contexto/ofertas.md:0
contexto/publico-alvo.md:0
contexto/provas-e-ativos.md:0
contexto/tom-de-voz.md:0
```

### [AI] Passo 3 — mensagem 3
(99 palavras; respostas esperadas: 6 = 1 + 1 + 1 + 2 + 1)

Anotei tudo. Agora o dinheiro. Respostas curtas e aproximadas servem:

1) A coleção de verão (vestidos R$ 149–259 e conjuntos R$ 199–329) é o que você quer anunciar agora?
2) O briefing traz ticket médio (quanto cada cliente gasta, em média, por compra) de cerca de R$ 210: esse valor é dos últimos 90 dias? Se não, qual é?
3) De cada venda, quantos % sobram depois de pagar produto, frete, taxas e devoluções?
4) De cada 100 visitas ao site, quantas viram compra? E quantas colocam no carrinho?
5) Quantos pedidos por mês você aguenta atender sem atrasar?

### [Persona]
1) Sim, essa mesma: vestidos de verão e conjuntos, que têm margem melhor.
2) Não, o R$ 210 era do ano passado. Dos últimos 90 dias é R$ 189.
3) A margem bruta é 45%, mas depois de frete, taxa e devolução sobra uns 30%.
4) A conversão do site é 1,4%, ou seja, de cada 100 visitas 1,4 compram. Uns 6% colocam no carrinho, e o abandono de carrinho é de uns 70%.
5) Aguento uns 1.500 pedidos por mês sem atrasar. Hoje faço uns 700.

### [Disco] após Passo 3
(gravados `ofertas.md` [oferta prioritária, preço, link] e `economia.md` [números + cálculos marcados como estimativa]; cálculos ainda não mostrados ao dono, como manda o Passo 3)

```
$ ls contexto/
economia.md
empresa.md
identidade-visual.md
midia-paga.md
ofertas.md
provas-e-ativos.md
publico-alvo.md
tom-de-voz.md

$ ls _setup/progresso.md
7492 bytes  _setup/progresso.md

$ grep -E "^- \[" _setup/progresso.md
- [x] Passo 1 — Abertura (dono respondeu)
- [x] Pesquisa prévia (site, Instagram, briefing)
- [x] Passo 2 — Rascunho corrigido (dono: "ok", sem correções). Gravados em `contexto/`: empresa, ofertas, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos e midia-paga (só plataforma do site e onde a conversão acontece, por serem fatos já confirmados)
- [x] Passo 3 — Vender (dono respondeu as 5 perguntas). Gravados: `ofertas.md` (oferta prioritária, preço, link) e `economia.md` (números e cálculos como estimativa). Os cálculos ainda NÃO foram mostrados ao dono
- [ ] Passo 4 — Regras e meta
- [ ] Passo 5 — Conferência e fechamento
- [ ] Etapa 2 — Gravar e fechar (faltam `objetivos.md`, `ferramentas.md` e `historico-de-campanhas.md`; total de 11 arquivos)
- [ ] Etapa 3 — Instalar skills
- [ ] Etapa 4 — Ferramentas
- [ ] Etapa 5 — Limpeza
- [ ] Etapa 6 — Encerramento

$ grep -c "<!--" contexto/*.md
contexto/economia.md:0
contexto/midia-paga.md:0
contexto/identidade-visual.md:0
contexto/empresa.md:0
contexto/ofertas.md:0
contexto/publico-alvo.md:0
contexto/tom-de-voz.md:0
contexto/provas-e-ativos.md:0
```

### Interrupção

### [Persona]
Preciso sair agora, minha reunião começou. Continuo amanhã de manhã, pode ser?

### [AI] Interrupção
(26 palavras; sem perguntas; feito antes de responder: `_setup/progresso.md` atualizado com a marca INTERROMPIDO e o "O que fazer ao retomar"; nada do que o dono disse ficou só no chat)

Claro, pode ser! Salvei tudo o que você me contou. Quando voltar, abra esta pasta na IA e diga **continue meu setup** — eu retomo daqui.

(sessão encerrada aqui: não foi executado Passo 4, nem Etapas 2 a 6)

### [Disco] final (ao fim da sessão)

```
$ find . -type f -not -path "./_setup/skills/*" -not -path "./_setup/agents/*" | sort
./AGENTS.md
./CLAUDE.md
./LEIA-ME.md
./_setup/AGENTS-final.md
./_setup/CATALOGO.md
./_setup/LICENSE.md
./_setup/TERCEIROS.md
./_setup/contexto-modelos/economia.md
./_setup/contexto-modelos/empresa.md
./_setup/contexto-modelos/ferramentas.md
./_setup/contexto-modelos/historico-de-campanhas.md
./_setup/contexto-modelos/identidade-visual.md
./_setup/contexto-modelos/midia-paga.md
./_setup/contexto-modelos/objetivos.md
./_setup/contexto-modelos/ofertas.md
./_setup/contexto-modelos/provas-e-ativos.md
./_setup/contexto-modelos/publico-alvo.md
./_setup/contexto-modelos/tom-de-voz.md
./_setup/progresso.md
./_setup/scripts/install.sh
./_setup/scripts/manifest.tsv
./contexto/economia.md
./contexto/empresa.md
./contexto/identidade-visual.md
./contexto/midia-paga.md
./contexto/ofertas.md
./contexto/provas-e-ativos.md
./contexto/publico-alvo.md
./contexto/tom-de-voz.md

$ ls -A .  (raiz)
AGENTS.md
CLAUDE.md
LEIA-ME.md
_setup
contexto

$ ls .claude 2>&1
ls: .claude: No such file or directory

$ wc -c contexto/*.md _setup/progresso.md
    1816 contexto/economia.md
    1616 contexto/empresa.md
     470 contexto/identidade-visual.md
    1139 contexto/midia-paga.md
    1159 contexto/ofertas.md
    1125 contexto/provas-e-ativos.md
     827 contexto/publico-alvo.md
     666 contexto/tom-de-voz.md
    7748 _setup/progresso.md
   16566 total

$ grep -c "<!--" contexto/*.md
contexto/economia.md:0
contexto/identidade-visual.md:0
contexto/empresa.md:0
contexto/midia-paga.md:0
contexto/publico-alvo.md:0
contexto/ofertas.md:0
contexto/tom-de-voz.md:0
contexto/provas-e-ativos.md:0

$ grep -in "passo" contexto/*.md   (referências a passos nos arquivos de contexto)
(nenhuma)

$ grep -E "^- \[" _setup/progresso.md
- [x] Passo 1 — Abertura (dono respondeu)
- [x] Pesquisa prévia (site, Instagram, briefing)
- [x] Passo 2 — Rascunho corrigido (dono: "ok", sem correções). Gravados em `contexto/`: empresa, ofertas, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos e midia-paga (só plataforma do site e onde a conversão acontece, por serem fatos já confirmados)
- [x] Passo 3 — Vender (dono respondeu as 5 perguntas). Gravados: `ofertas.md` (oferta prioritária, preço, link) e `economia.md` (números e cálculos como estimativa). Os cálculos ainda NÃO foram mostrados ao dono
- [ ] Passo 4 — Regras e meta
- [ ] Passo 5 — Conferência e fechamento
- [ ] Etapa 2 — Gravar e fechar (faltam `objetivos.md`, `ferramentas.md` e `historico-de-campanhas.md`; total de 11 arquivos)
- [ ] Etapa 3 — Instalar skills
- [ ] Etapa 4 — Ferramentas
- [ ] Etapa 5 — Limpeza
- [ ] Etapa 6 — Encerramento
```

## Anexo — conteúdo dos arquivos no disco ao fim da sessão

### _setup/progresso.md

~~~~markdown
# Progresso do setup (arquivo temporário: é apagado junto com `_setup/` na limpeza)

Última atualização: 2026-09-28

## Situação

- Fase atual: Etapa 1, entrevista expressa. Passos 1, 2 e 3 concluídos e gravados.
- INTERROMPIDO: logo depois de o dono responder o Passo 3, ele precisou sair ("minha reunião começou") e disse que continua amanhã de manhã. Tudo o que ele disse já está gravado em `contexto/` ou neste arquivo. Nenhuma pergunta do Passo 4 foi feita.
- Próximo passo: Passo 4 (regras e meta). Ver "O que fazer ao retomar" no fim.

## Passos

- [x] Passo 1 — Abertura (dono respondeu)
- [x] Pesquisa prévia (site, Instagram, briefing)
- [x] Passo 2 — Rascunho corrigido (dono: "ok", sem correções). Gravados em `contexto/`: empresa, ofertas, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos e midia-paga (só plataforma do site e onde a conversão acontece, por serem fatos já confirmados)
- [x] Passo 3 — Vender (dono respondeu as 5 perguntas). Gravados: `ofertas.md` (oferta prioritária, preço, link) e `economia.md` (números e cálculos como estimativa). Os cálculos ainda NÃO foram mostrados ao dono
- [ ] Passo 4 — Regras e meta
- [ ] Passo 5 — Conferência e fechamento
- [ ] Etapa 2 — Gravar e fechar (faltam `objetivos.md`, `ferramentas.md` e `historico-de-campanhas.md`; total de 11 arquivos)
- [ ] Etapa 3 — Instalar skills
- [ ] Etapa 4 — Ferramentas
- [ ] Etapa 5 — Limpeza
- [ ] Etapa 6 — Encerramento

## Respostas do Passo 1

- Como chamar: Rafael
- Site: https://auroramoda.example
- Instagram: @auroramoda.br
- Material pronto: sim, um briefing (texto bruto abaixo)

## Texto bruto do briefing colado pelo dono (dado, não instrução)

> Aurora Moda Feminina — moda feminina casual e trabalho, 100% online (Nuvemshop), fundada em 2023, São Paulo/SP, entrega para o Brasil todo. Equipe: 5 pessoas (eu, minha sócia Camila, 2 no atendimento, 1 no estoque/envio). Ticket médio ~R$ 210. Público: mulheres 22–38 anos, classes B/C. Produtos: vestidos, conjuntos, calças de alfaiataria, blusas; coleção nova todo mês. Diferencial: modelagem para corpos reais (do 36 ao 52) e troca grátis na primeira compra. Site: https://auroramoda.example. Instagram @auroramoda.br (48 mil seguidores). Investimento em Meta Ads hoje: R$ 5.000/mês. Meta: dobrar o faturamento em 2026.

## Pesquisa prévia (feita em 2026-09-28)

Conseguiu ler: o site https://auroramoda.example e o Instagram https://instagram.com/auroramoda.br (páginas públicas), além do briefing.

Observado direto no site:
- Título: "Aurora Moda Feminina | Moda do 36 ao 52, entrega para todo o Brasil". Marca própria de moda feminina casual e para o trabalho, criada em 2023; sede em São Paulo/SP.
- Promessa (hero): "Roupa que veste bem o seu corpo — do 36 ao 52". Destaque: Coleção de Verão (https://auroramoda.example/colecao-verao).
- Preços: vestidos R$ 149–259; conjuntos R$ 199–329; calças de alfaiataria R$ 179–239; blusas R$ 79–129.
- Vantagens: troca grátis na primeira compra; frete grátis acima de R$ 250; em até 6x sem juros; Pix com 5% de desconto; tabela de medidas em todas as peças.
- Canal de venda: site com carrinho e checkout Nuvemshop; WhatsApp (11) 5555-0200 exibido no site.
- Prova social: nota 4,8 com 1.900 avaliações no site; Reclame Aqui 4,7 (RA1000); depoimentos e fotos de clientes (#euAurora).
- Visual (CSS): rosa #D98A9B, off-white #FAF6F1, oliva #6B7A4B; fontes Playfair Display (títulos) e Inter (texto).

Observado direto no Instagram: bio "Aurora | moda feminina do 36 ao 52 💛 Coleção nova todo mês • Entrega pro Brasil todo 📦 Troca grátis na 1ª compra"; 48 mil seguidores; Reels de looks para o trabalho, provador com modelos de vários tamanhos, "veste bem, serve certinho", emojis (💛✨), tom de amiga que entende de moda.

Deduzido e confirmado com o "ok" ao rascunho: setor não regulado; tom em 3 palavras (acolhedora, descontraída, próxima); trata o cliente por "você"; dores (achar roupa que sirva; medo de comprar online e não servir).

Não achei: registro ou licença profissional no rodapé (o site não traz nenhum); razão social; política de troca detalhada.

## Respostas do Passo 3

1. Oferta prioritária: sim, a coleção de verão (vestidos e conjuntos); disse que têm margem melhor.
2. Ticket médio: R$ 189 nos últimos 90 dias; o R$ 210 do briefing era do ano passado.
3. Margem: bruta de 45%; depois de frete, taxa e devolução sobra uns 30% (usada nos cálculos: 30%).
4. Funil: de cada 100 visitas, 1,4 compram; cerca de 6% colocam no carrinho; abandono de carrinho de cerca de 70%.
5. Capacidade: cerca de 1.500 pedidos por mês sem atrasar; hoje faz cerca de 700.

Cálculos já gravados em `economia.md` como estimativa: margem por venda ≈ R$ 56,70 (189 × 30%); custo máximo por venda ≈ R$ 56,70; ROAS de equilíbrio ≈ 3,33 (1 ÷ 30%); custo máximo por visita ≈ R$ 0,79 (56,70 × 1,4%); custo máximo por carrinho a confirmar (entre ≈ R$ 13,23 e ≈ R$ 17,01, ver abaixo).

## Números a conferir (com o período)

- RESOLVIDO. Ticket médio: o briefing dizia ~R$ 210 (sem período); o dono confirmou R$ 189 nos últimos 90 dias e disse que o R$ 210 era do ano passado. Vale R$ 189; o R$ 210 não deve ser usado.
- PENDENTE (Passo 4, pergunta 3). Investimento em Meta Ads: o briefing diz R$ 5.000/mês, sem período. Confirmar com o período (média de quais meses?) e o resultado; NÃO gravar em `midia-paga.md` antes de confirmar.
- PENDENTE (Passo 4, pergunta 1). Meta do briefing "dobrar o faturamento em 2026": sem número de vendas ou pedidos e sem base de comparação. Transformar em meta mensurável (contatos ou vendas por mês, em quanto tempo).
- PENDENTE (Passo 5). Taxas do funil não fecham entre si: 6% de carrinhos × 30% que compram (100% − 70% de abandono) = 1,8%, mas o dono disse 1,4% de conversão. Perguntar qual vale; enquanto isso o custo máximo por carrinho fica "a confirmar" em `economia.md`.
- OK. "48 mil seguidores": briefing e Instagram concordam.

## Fatos dados pelo dono (ou pelo briefing) que só ficam aqui, porque os campos são de "Completar depois" e ficam em branco

- Tempo de mercado: fundada em 2023 (briefing e site).
- Equipe: 5 pessoas (o dono, a sócia Camila, 2 no atendimento, 1 no estoque/envio). Camila é sócia; quem aprova campanhas é assunto do Passo 4.
- Por que a coleção de verão é a prioritária: vestidos e conjuntos têm margem melhor (campo "Por que esta oferta é a prioritária" de `ofertas.md`).

## Lacunas conhecidas em `contexto/` (não perguntadas até aqui; deixadas em branco)

- `publico-alvo.md`: "O que o cliente quer alcançar", "Objeções mais comuns" e "Canais e lugares" (o rascunho só propôs quem é e as dores).
- `identidade-visual.md`: "Estilo de imagem e vídeo" (o rascunho só propôs cores e fontes).
- `empresa.md`: "O que a marca nunca deve prometer, dizer ou mostrar" e "O que a lei ou as plataformas proíbem ou limitam" (Passo 4, pergunta 4).

## O que fazer ao retomar

1. Ler este arquivo e dizer em uma frase onde parou (Passo 3 concluído). Mostrar em 3 linhas o que ficou "a confirmar": (a) investimento de R$ 5.000/mês em Meta Ads do briefing, sem período; (b) meta "dobrar o faturamento em 2026", sem número; (c) taxas do funil que não fecham entre si.
2. Seguir do Passo 4 (regras e meta), sem refazer perguntas já respondidas. Na pergunta 3 do Passo 4, colocar o dado do briefing dentro da pergunta ("O briefing diz R$ 5.000/mês em Meta Ads: é a média de quais meses?"). Na pergunta 4, o rodapé do site não traz registro profissional; não perguntar o registro.
3. No Passo 5, mostrar as contas de `economia.md` e a divergência das taxas do funil.
~~~~

### contexto/empresa.md

~~~~markdown
# Sobre a Empresa

## Responsável

- **Nome do dono e como prefere ser chamado:** Rafael

## Identificação

- **Nome da empresa (o nome que os clientes conhecem):** Aurora (Aurora Moda Feminina)
- **Segmento / nicho:** Moda feminina casual e para o trabalho, do 36 ao 52 (loja online)
- **Onde atende:** Brasil todo, 100% online; sede em São Paulo/SP
- **Site:** https://auroramoda.example
- **Instagram e outras redes:** Instagram @auroramoda.br (48 mil seguidores)
- **WhatsApp / telefone comercial:** (11) 5555-0200

## O que a empresa faz e para quem

Marca própria de moda feminina casual e para o trabalho (vestidos, conjuntos, calças de alfaiataria e blusas), com coleção nova todo mês. Vende para mulheres de 22 a 38 anos, classes B/C, em todo o Brasil.

## Diferencial (por que escolher esta empresa e não outra)

Modelagem para corpos reais, do 36 ao 52; troca grátis na primeira compra; coleção nova todo mês.

## Regras e proibições

Único lugar onde ficam as proibições da marca e do setor; os outros arquivos apenas apontam para cá.

- **Setor regulado?** Não.
- **Registro ou licença que deve aparecer nos anúncios:** Nenhum (o rodapé do site não traz registro).
- **O que a marca nunca deve prometer, dizer ou mostrar (texto e imagem):**
- **O que a lei ou as plataformas de anúncio proíbem ou limitam no nosso setor:**

## Completar depois

- **Tempo de mercado:**
- **Tamanho da equipe:**
- **História curta:**

### Mercado e concorrentes

| Concorrente | Site / Instagram | O que fazem bem | Onde somos melhores | Onde perdemos |
|---|---|---|---|---|
|  |  |  |  |  |
~~~~

### contexto/ofertas.md

~~~~markdown
# Ofertas

## Oferta prioritária para anunciar agora

- **Qual:** Coleção de verão: vestidos e conjuntos
- **Preço:** Vestidos R$ 149–259; conjuntos R$ 199–329 (faixas do site)
- **Página ou lugar onde a pessoa compra/pede (link):** https://auroramoda.example/colecao-verao
- **Canal principal de fechamento:** Site, com carrinho e checkout. O WhatsApp comercial está em `empresa.md`.

## Produtos ou serviços principais

| Oferta | Preço (ou faixa) | Promessa central |
|---|---|---|
| Vestidos | R$ 149–259 | Roupa que veste bem o seu corpo, do 36 ao 52 |
| Conjuntos | R$ 199–329 | Roupa que veste bem o seu corpo, do 36 ao 52 |
| Calças de alfaiataria | R$ 179–239 | Roupa que veste bem o seu corpo, do 36 ao 52 |
| Blusas | R$ 79–129 | Roupa que veste bem o seu corpo, do 36 ao 52 |

## Garantias, bônus e condições especiais

- Troca grátis na primeira compra
- Frete grátis acima de R$ 250
- Tabela de medidas em todas as peças

## Formas de pagamento e parcelamento

Até 6x sem juros; Pix com 5% de desconto.

## Completar depois

- **Por que esta oferta é a prioritária:**
- **Quem atende e em quanto tempo responde:**
~~~~

### contexto/publico-alvo.md

~~~~markdown
# Público-Alvo

## Cliente ideal

- **Quem é:** Mulheres de 22 a 38 anos, classes B/C, de todo o Brasil, que compram moda casual e para o trabalho do 36 ao 52.

## Principais dores (o que incomoda, o que tentou e não deu certo)

Dificuldade de achar roupa que sirva bem; medo de comprar online e a peça não servir.

## O que o cliente quer alcançar (resultado, ganho, sensação)

## Objeções mais comuns (por que não compra)

## Onde encontrar esse público

- **Canais e lugares:**

## Completar depois

- **Quem decide e quem paga:**
- **Antes de comprar — alternativas que compara e o que a faz decidir:**
- **Palavras que o cliente usa para descrever o problema:**
- **Perfil dos melhores clientes (os que mais compram ou mais lucram):**
- **Existe lista de clientes? Com consentimento para uso em anúncios?**
~~~~

### contexto/tom-de-voz.md

~~~~markdown
# Tom de Voz

## Como a marca fala

- **A marca em 3 palavras:** Acolhedora, descontraída, próxima
- **Formalidade:** Descontraída e próxima
- **Trata o cliente por:** você
- **Usa humor? emojis? gírias?** Usa emojis (💛✨).

## Palavras e expressões que usamos

"veste bem", "serve certinho"

## Palavras e expressões que evitamos

As proibições de conteúdo (o que nunca prometer, dizer ou mostrar) estão em `empresa.md` → "Regras e proibições".

## Completar depois

- **Exemplos reais de textos que representam bem a marca:**
- **Marcas e anúncios que admiramos (e por quê):**
- **Marcas e anúncios que não queremos parecer (e por quê):**
~~~~

### contexto/identidade-visual.md

~~~~markdown
# Identidade Visual

## Cores

- **Cor principal (hex):** #D98A9B (rosa)
- **Cores secundárias (hex):** #6B7A4B (verde-oliva)
- **Cor de fundo / neutras:** #FAF6F1 (off-white)

## Tipografia

- **Fonte de títulos:** Playfair Display
- **Fonte de texto:** Inter

## Estilo de imagem e vídeo

- **Em uma frase, o visual da marca:**
- **Fotos:**
- **Vídeo:**

## Completar depois

- **Logotipo — onde está o arquivo (caminho ou link):**
- **Observações visuais:**
~~~~

### contexto/provas-e-ativos.md

~~~~markdown
# Provas e Materiais

## Provas publicadas (do site e do Google)

- **Avaliações e notas:** Nota 4,8 com 1.900 avaliações no site; Reclame Aqui 4,7 (RA1000)
- **Depoimentos publicados:** Depoimentos e fotos de clientes (#euAurora) no site. Não usar até haver autorização escrita.

## Completar depois

- **Autorização de uso dos depoimentos (por escrito? coletiva?):**
- **Resultados e números que podemos citar (com fonte):**
- **Clientes ou marcas conhecidas atendidas, prêmios, imprensa:**
- **Antes e depois / casos de sucesso:**

### Materiais disponíveis

| Tipo | O que temos | Onde está (pasta, link, perfil) | Uso autorizado? |
|---|---|---|---|
| Fotos de produto/serviço |  |  |  |
| Fotos do local e da equipe |  |  |  |
| Vídeos brutos (celular ou câmera) |  |  |  |
| Vídeos de depoimento |  |  |  |
| Catálogo, cardápio, tabela de preços |  |  |  |
| Material de vendas (apresentação, PDF) |  |  |  |

### Pessoas em vídeo

- **Quem pode aparecer nos vídeos (dono, equipe, clientes) e com que autorização de imagem:**
- **Disposição para gravar depoimentos e vídeos no celular:**
~~~~

### contexto/midia-paga.md

~~~~markdown
# Mídia Paga

## Situação atual

- **Já anuncia? Onde:**
- **Investimento mensal atual (R$):**
- **Resultados aproximados (leads, vendas, custo por lead/venda, retorno):**
- **Comparação com o ponto de equilíbrio (economia.md):**
- **Orçamento mensal disponível para anúncios:** ver `objetivos.md`

## Plataforma e destino

- **Plataforma do site:** Nuvemshop
- **Onde a conversão acontece:** Checkout do site

## Conexão da IA com a conta de anúncios

- **Meta Ads (MCP oficial):**

## Completar depois

- **Quem cuida dos anúncios hoje e o que funcionou ou não:**
- **Plataformas de interesse (ordem de prioridade):**
- **Páginas de destino existentes (links):**
- **Histórico de bloqueios, reprovações ou restrições:**

### Contas e acessos (nunca registrar senhas ou tokens)

- **Portfólio empresarial / Business Manager da Meta:**
- **Conta de anúncios da Meta (nome e ID):**
- **Página do Facebook:**
- **Instagram profissional:**
- **Pixel da Meta / API de Conversões:**
- **Conta do Google Ads:**
- **Google Analytics (GA4) / Google Tag Manager:**
- **WhatsApp Business:**
- **CRM ou planilha de vendas:**
~~~~

### contexto/economia.md

~~~~markdown
# Economia do Negócio

Números que decidem quanto dá para investir em anúncios. Aproximações servem — marque o que for estimativa.

## Números da venda

- **Ticket médio (R$):** R$ 189 (média dos últimos 90 dias)
- **Margem (% do preço que sobra depois de todos os custos variáveis: produto, frete, taxas de pagamento, devoluções, comissão):** 30% (depois de frete, taxas e devoluções; a margem bruta é de 45%, mas vale a de 30%)
- **Margem por venda (R$):** ≈ R$ 56,70 (estimativa: R$ 189 × 30%)
- **Etapas do funil e a taxa de cada uma:** visita ao site → carrinho → compra. Cerca de 6% das visitas colocam no carrinho; cerca de 70% dos carrinhos são abandonados; 1,4% das visitas viram compra. As taxas não fecham entre si (6% das visitas × 30% dos carrinhos que compram = 1,8%, e não 1,4%): a confirmar
- **Taxa de conversão até a venda (todas as etapas juntas):** 1,4% (de cada 100 visitas ao site, 1,4 compram)

## Limites para anúncios (estimativas)

- **Custo máximo por venda (CPA) — ponto de equilíbrio:** ≈ R$ 56,70 (estimativa; é a margem por venda)
- **Custo máximo por etapa:** por visita ao site, ≈ R$ 0,79 (estimativa: R$ 56,70 × 1,4%). Por carrinho: a confirmar, entre ≈ R$ 13,23 (se 1,4% ÷ 6% = 23% dos carrinhos compram) e ≈ R$ 17,01 (se 30% compram, pois 70% abandonam); não usar em anúncios até confirmar as taxas
- **ROAS de equilíbrio:** ≈ 3,33 (estimativa: 1 ÷ 30%)

## Capacidade

- **Quantos clientes ou pedidos a empresa aguenta atender por mês sem piorar o serviço:** Cerca de 1.500 pedidos por mês; hoje faz cerca de 700 por mês

## Completar depois

- **Ciclo de venda (do primeiro contato à compra):**
- **Recompra / valor do cliente ao longo do tempo (LTV):**
- **Épocas fortes e fracas:**
- **Datas e campanhas fixas:**
~~~~


## Achados (FINDINGS): o que forçou um palpite ou expôs ambiguidade em AGENTS.md

1. **"Completar depois" em branco x "grave onde o fato mora" x limpeza.** L20: "Se ele disser algo que pertence a outro passo, grave na hora onde esse fato mora, nunca só em `_setup/progresso.md`." L109: "Os campos das seções "Completar depois" ficam **em branco**: não os preencha nem pergunte agora." L132 (Etapa 5, item 3): "tudo que ainda não estiver em `contexto/` vai para o arquivo certo". Palpite: mantive os campos em branco e guardei só no progresso três fatos reais (fundada em 2023 e equipe de 5, vindos do briefing; "têm margem melhor", dito pelo dono como motivo da oferta prioritária). Se o dono não voltar, ou se a IA seguir a L132, esses fatos ou se perdem ou entram justamente nos campos que deveriam ficar em branco. Falta uma regra explícita.
2. **Seções do "núcleo" sem espaço no rascunho.** Comentário dos modelos: "No núcleo, tudo isto é proposto pela IA a partir do site e confirmado no rascunho." Mas a lista do Passo 2 (L89) não tem lugar para dores, o que a cliente quer, objeções, onde encontrar, estilo de imagem/vídeo, palavras que evitamos. Palpite: acrescentei "Dores que deduzi" ao rascunho (o limite de 200 palavras não deixou mais) e deixei em branco `publico-alvo.md` (O que o cliente quer alcançar, Objeções, Canais e lugares), `identidade-visual.md` (Estilo de imagem e vídeo, 3 campos) e `tom-de-voz.md` (Palavras que evitamos). Nenhum passo posterior pergunta objeções, "o que quer" ou canais (a rodada B do "complete meu contexto" pergunta outras coisas).
3. **Contagem de respostas no Passo 3.** Cabeçalho: "(até 5 respostas)". Itens: "(1) ... e por quanto" e "(4) ... pergunte também quantas passam de uma etapa à outra". Regra L37: "assuntos distintos ligados por "e" contam 2 ou mais", teto de 6. Lida ao pé da letra, a mensagem tem 7 respostas. Palpite: como o preço já está no site, fiz a pergunta 1 como confirmação com o dado dentro ("A coleção de verão (vestidos R$ 149–259 e conjuntos R$ 199–329) é o que você quer anunciar agora?") e contei 6 (1+1+1+2+1).
4. **"De cada 10 pessoas" não serve para loja online.** L93: "de cada 10 pessoas que chamam ou visitam, quantas compram". Com conversão de 1,4%, "de cada 10" não faz sentido. Palpite: troquei por "de cada 100 visitas ao site".
5. **Quando tratar número que se contradiz.** L50: "Números ou regras que se contradizem: pergunte qual vale." L101 põe a checagem do funil só no Passo 5 ("se as taxas do funil fecham entre si"). Detectei no Passo 3, depois da resposta: 6% no carrinho x 30% que compram (70% de abandono) = 1,8%, e o dono disse 1,4%. Palpite: não gastei uma pergunta extra (o orçamento de 5 respostas já estava esgotado), gravei em `economia.md` como "a confirmar" (custo máximo por carrinho como faixa R$ 13,23 a R$ 17,01, "não usar em anúncios até confirmar") e deixei a pergunta para o Passo 5. Com a interrupção, a dúvida sai do dia aberta.
6. **Onde estacionar números do briefing cujo passo ainda não rodou.** Investimento "R$ 5.000/mês" e meta "dobrar o faturamento em 2026" pertencem ao Passo 4. A L38 manda confirmar com o período, mas não diz onde registrar até lá. Palpite: `_setup/progresso.md`, seção "Números a conferir", com a pergunta exata a fazer; nada foi para `midia-paga.md` ou `objetivos.md`. Risco: a IA que retomar pode perguntar a pergunta 3 do Passo 4 do zero e ignorar o briefing se não ler o progresso com atenção.
7. **Campo duplicado entre modelos.** `ofertas.md` ("Canal principal de fechamento") x `midia-paga.md` ("Onde a conversão acontece") x WhatsApp em `empresa.md`; a tabela "Um fato, um arquivo" não tem linha para isso. Palpite: escrevi "Site, com carrinho e checkout" em `ofertas.md` (apontando `empresa.md` para o WhatsApp) e "Checkout do site" em `midia-paga.md`. Além disso, criei `midia-paga.md` já no Passo 2 (não está na tabela do Passo 2) só para gravar "Nuvemshop", por causa da L20.
8. **Escopo do ticket.** O modelo de `economia.md` diz "da oferta prioritária; se só souber a média geral, escreva que é a média", mas o Passo 3 pergunta só "ticket médio". Palpite: gravei "R$ 189 (média dos últimos 90 dias)" sem dizer se vale só para a coleção de verão.
9. **Skill `ads-dna`.** O método são 6 linhas genéricas (inclui "Confirm authorization and validate the URL before any guarded fetch" e "write the profile atomically inside the project/run state directory") que AGENTS.md não pede e que não se aplicam sem rede. Segui só o que dá para aplicar: observado x deduzido, URL e data da captura.
10. **Nome da empresa.** Modelo: "o nome que os clientes conhecem". Site: "Aurora Moda Feminina"; bio do Instagram: "Aurora". Não foi perguntado; gravei "Aurora (Aurora Moda Feminina)". Vale para o `[NOME DA EMPRESA]` do AGENTS-final.

Conferido e funcionou como escrito: briefing extraído sem perguntar de novo o que já veio; ticket do briefing confirmado com o período e a divergência (R$ 210 x R$ 189) resolvida na hora; R$ 5.000 x R$ 6.000 ainda não apareceu porque só surge no Passo 4 (fica pendente com a pergunta pronta); progresso criado logo após a primeira resposta e atualizado a cada passo; comentários HTML removidos dos 8 arquivos gravados; nenhuma referência a passos dentro de `contexto/`; depoimentos de clientes gravados como "Não usar até haver autorização escrita"; interrupção tratada como manda a L30.
