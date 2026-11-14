# Analysis A — end-to-end test of the guided interview (persona: Dra. Carla Mendes / Clínica Sorriso Vivo)

Companion file: `transcript-A.md` (verbatim). All numbers below were computed from that transcript by script (numbered list items = questions; words = whitespace-separated tokens of the AI text).
Roles played by one agent: buyer's AI (following `AGENTS.md` literally) + fictional owner (answering only from `persona-clinica.md`). Persona fidelity note: one small liberty by the persona side, R6 msg 2 Q1 ("é como a gente fala" for the "mais de 3.000" figure — the sheet only lists it as a quoted number). Fixture note (not a product issue): the sheet gives a Campinas clinic a (11) phone prefix (Campinas is 19).

## 1. METRICS

### 1.1 Per round (AI messages, questions per message, words, owner turns)

| Round | AI msgs | Numbered questions per msg | Total numbered questions | "?" marks (incl. compound) | AI words | Owner turns | Owner words |
|---|---|---|---|---|---|---|---|
| R0 opening + pre-research | 1 | 4 | 4 | 4 | 229 | 1 | 48 |
| R1 Empresa | 2 | 6 + 5 | 11 | 13 | 323 | 2 | 159 |
| R2 Ofertas e economia | 3 | 5 + 6 + 3 | 14 | 18 | 494 | 3 | 209 |
| R3 Público | 2 | 6 + 3 | 9 | 10 | 221 | 2 | 133 |
| R4 Marca e tom de voz | 2 | 6 + 5 | 11 | 14 | 249 | 2 | 160 |
| R5 Objetivos e regras | 2 | 6 + 2 | 8 | 8 | 191 | 2 | 71 |
| R6 Provas e materiais | 2 | 4 + 3 | 7 | 11 | 265 | 2 | 146 |
| R7 Mídia paga | 2 | 5 + 5 | 10 | 14 | 362 | 2 | 178 |
| **Interview subtotal (R0–R7)** | **16** | max 6 | **74** | **92** | **2,334** | **16** | **1,104** |
| Etapa 2 (summary + "ajustar algo?") | 1 | 0 numbered (+1 unnumbered "Quer ajustar alguma coisa?") | 1 | 2 | 367 | 1 | 30 |
| Etapa 3 (install) | 0 (no message; status folded into Etapa 4) | – | – | – | – | – | – |
| Etapa 4 (tools) | 1 | 3 | 3 | 3 | 257 | 1 | 39 |
| Etapa 5 (cleanup) | 0 (silent) | – | – | – | – | – | – |
| Etapa 6 (closing) | 1 | 0 | 0 | 0 | 214 | 0 | – |
| **GRAND TOTAL** | **19 AI messages** | – | **78 questions** (77 numbered + 1 unnumbered) | – | **3,172** | **18 owner turns** | **1,173** |

Notes on the counts
- The per-message cap "até 6 perguntas por mensagem, numeradas" was respected on numbered items (max 6 in five messages). By question marks the cap is exceeded in R1m2 (7), R2m1 (7), R2m2 (7), R4m1 (9), R7m1 (8), and R7m2 has one numbered item that is a 9-item checklist (13 effective items in that message). Compound questions and checklists are the loophole (Finding F13).
- "Resumo de 2 linhas" recaps (merged into the first message of each next round): 41, 50, 49, 39, 48, 53 words (mean 47) — roughly 3–4 chat lines each, not 2 (Finding F1).
- Duration estimate (mine, assumptions: owner types 35 wpm on a phone/keyboard, reads 200 wpm, no thinking time): interview R0–R7 ≈ 12 min reading + 32 min typing ≈ 44 min; Etapas 2/4/6 ≈ 6 min; so ≈ 50–60 min in practice. Essentials only (R0–R5 + Etapas 2–6) ≈ 35–40 min. The scripted promise "Somando tudo, o setup leva de 30 a 40 minutos" is only true for the essentials-only path; the full path is ~50% longer (Finding F12).
- About 22 of the owner's 74 interview answers contain a "não sei / não tenho / não lembro" (razão social, promessa central of each offer, contact→avaliação rate, contact→avaliação time, LTV, quem paga, palavras que a marca usa, como medir (x2), nº de registro, detalhes das regras do CRO, qual número de pacientes vale, onde estão vídeos e PDF, custo por contato, Business Manager/ID/pixel/GA4, o que os concorrentes fazem bem). The flow absorbed all of them without breaking (see section 6).

## 2. TOPIC COVERAGE per round (topics listed in AGENTS.md → where asked)

Legend: ASKED = explicitly asked; MERGED = covered inside another question; NOT ASKED = missing.

**Rodada 0 / 1.0 Pesquisa prévia**
| Topic in AGENTS.md | Status | Where |
|---|---|---|
| Documento pronto ("peça que cole ou informe o caminho") | ASKED | R0m1 Q1 |
| Honest duration statement | ASKED (verbatim script) | R0m1 ¶2 |
| site / Instagram e outras redes / 2–3 concorrentes "de uma vez só" | ASKED | R0m1 Q2–Q4 |
| Read site/profile and "monte o que já entendi" | NOT DONE (link não abriu) | R1m1 ¶1 tells owner; "sigo sem a pesquisa" |
| Read `_setup/skills/ads-dna/SKILL.md` "se o site existir" | NOT DONE (site inacessível) | – |

**Rodada 1 — Empresa**
| Topic | Status | Quote |
|---|---|---|
| nome (e nome que o cliente conhece) | ASKED | m1 Q1 "Qual é o nome da empresa e como os clientes a conhecem?" |
| o que faz e para quem | ASKED | m1 Q2 |
| segmento | MERGED in Q2 (not literally named) | – |
| tempo de mercado e tamanho da equipe | ASKED | m1 Q3 |
| onde atende | ASKED | m1 Q4 |
| WhatsApp ou telefone comercial | ASKED | m1 Q5 |
| diferencial | ASKED | m1 Q6 |
| história em 2 linhas | ASKED | m2 Q1 |
| concorrentes: o que fazem bem / onde a empresa é melhor | ASKED | m2 Q2 |
| setor regulado | ASKED | m2 Q3 |
| número de registro/licença nos anúncios | ASKED | m2 Q4 |
| o que ele já sabe que é proibido | ASKED | m2 Q5 |

**Rodada 2 — Ofertas e economia**
| Topic | Status | Quote |
|---|---|---|
| produtos/serviços com preço e promessa central | ASKED | m1 Q1 |
| oferta prioritária + link de onde se compra | ASKED | m1 Q2 |
| garantias, bônus, condições | ASKED | m1 Q3 |
| formas de pagamento | ASKED | m1 Q4 |
| como compra hoje, quem atende, tempo de resposta | ASKED | m1 Q5 |
| ticket médio | ASKED | m2 Q1 |
| margem | ASKED | m2 Q2 |
| etapas do funil e taxa de cada | ASKED | m2 Q3 |
| ciclo de venda | ASKED | m2 Q4 |
| recompra | ASKED | m2 Q5 (+ LTV as Q6, not in the AGENTS list but in the template) |
| capacidade de atendimento por mês | ASKED | m3 Q2 |
| épocas fortes e fracas | ASKED | m3 Q3 |
| "Mostre a conta e confirme com ele" | DONE | m3 ¶1 + Q1 |

**Rodada 3 — Público**
| Topic | Status | Quote |
|---|---|---|
| cliente ideal (perfil) | ASKED | m1 Q1 (B2B branch n/a) |
| quem decide e quem paga | ASKED | m1 Q2 |
| principais dores | ASKED | m1 Q3 |
| o que quer alcançar | ASKED | m1 Q4 |
| objeções mais comuns | ASKED | m1 Q5 |
| o que faz antes de comprar e o que compara | ASKED | m1 Q6 |
| como o cliente fala (palavras dele) | ASKED | m2 Q1 |
| onde o público está (canais, região) | ASKED | m2 Q2 |
| lista de clientes + consentimento (sem pedir a lista) | ASKED | m2 Q3 "não cole a lista aqui" |

**Rodada 4 — Marca e tom de voz**
| Topic | Status | Quote |
|---|---|---|
| como a marca fala (formal/próxima/técnica/humor) | ASKED | m1 Q1 |
| palavras que usa / que evita | ASKED | m1 Q2, Q3 |
| o que nunca diria ou prometeria | ASKED | m1 Q4 |
| 2 ou 3 textos reais | ASKED | m1 Q5 (owner had only 1) |
| marcas que admira / não quer parecer | ASKED | m1 Q6 |
| logo (onde está o arquivo) | ASKED | m2 Q1 |
| cores (hex) | ASKED | m2 Q2 |
| fontes | ASKED | m2 Q3 |
| estilo de imagem e vídeo | ASKED | m2 Q4 |
| o que nunca mostrar | ASKED | m2 Q5 |
| "use a pesquisa prévia para propor cores, fontes e estilo" | NOT DONE (no research); asked directly and said so in m1 ¶2 | – |

**Rodada 5 — Objetivos e regras da casa**
| Topic | Status | Quote |
|---|---|---|
| meta principal com número e prazo | ASKED | m1 Q1 |
| como vão medir | ASKED | m1 Q2 (owner: "não sei" → a confirmar) |
| outras metas | ASKED | m1 Q3 |
| IA cria campanhas sempre pausadas | ASKED | m1 Q4 |
| quem aprova | ASKED | m1 Q5 |
| teto de orçamento | ASKED | m1 Q6 |
| frequência e formato dos relatórios | ASKED | m2 Q1 |
| algo que a IA nunca deve fazer | ASKED | m2 Q2 |

**Rodada 6 — Provas e materiais**
| Topic | Status | Quote |
|---|---|---|
| depoimentos com autorização | ASKED | m1 Q1 "essa autorização foi por escrito?" |
| avaliações (Google, Reclame Aqui) | ASKED | m1 Q2 ("Google, outros") |
| resultados e números citáveis | ASKED | m1 Q3 |
| clientes conhecidos, prêmios, imprensa | ASKED | m1 Q4 |
| materiais que existem e onde estão | ASKED | m2 Q2 |
| quem pode aparecer em vídeo / topa gravar no celular | ASKED | m2 Q3 |
| (rule) contradição de números | DONE | m2 ¶1 + Q1 |

**Rodada 7 — Mídia paga hoje**
| Topic | Status | Quote |
|---|---|---|
| já anuncia? onde e quanto | ASKED | m1 Q1 |
| resultados aproximados | ASKED | m1 Q2 |
| quem cuida e o que funcionou/não | ASKED | m1 Q3 |
| orçamento mensal disponível | ASKED | m1 Q4 |
| plataformas de interesse | ASKED | m1 Q5 |
| contas e acessos (9 itens, só nomes/IDs, nunca senhas) | ASKED (one checklist item) | m2 Q2 |
| plataforma do site e páginas de destino | ASKED | m2 Q3 |
| onde a conversão acontece e como medem | ASKED | m2 Q4 |
| histórico de bloqueios/reprovações | ASKED | m2 Q5 |

Coverage of AGENTS.md topic lists: 74 topic rows above; 71 asked / merged / done, 3 not executable because the site could not be opened (2 in R0, 1 in R4). Template fields with **no** corresponding topic: see section 3 (16 fields "never asked").

## 3. FIELD COVERAGE (11 files in `contexto/`)

Unit = each bold field label, each `##` section without labels, and each row of the offers / competitors / materials / tools tables (table rows count as one field each; cell-level gaps are noted in the comment).

Classes: **F** filled from persona · **D** derived by the AI from persona figures (arithmetic or pointer; always labeled as estimate/reference) · **P** partial (part filled, part `a confirmar`) · **C** `a confirmar` · **BK** blank because persona did not know · **BN** blank because never asked · **I** invention (filled with something the persona never said).

### 3.1 Counts

| File | Fields | F | D | P | C | BK | BN | I |
|---|---|---|---|---|---|---|---|---|
| empresa.md | 18 | 11 | 0 | 5 | 1 | 0 | 0 | 1 |
| ofertas.md | 12 | 8 | 0 | 4 | 0 | 0 | 0 | 0 |
| economia.md | 15 | 4 | 3 | 4 | 1 | 0 | 3 | 0 |
| publico-alvo.md | 13 | 8 | 0 | 2 | 0 | 0 | 3 | 0 |
| tom-de-voz.md | 10 | 9 | 0 | 0 | 1 | 0 | 0 | 0 |
| identidade-visual.md | 16 | 8 | 0 | 3 | 0 | 0 | 5 | 0 |
| provas-e-ativos.md | 15 | 7 | 1 | 5 | 0 | 0 | 2 | 0 |
| midia-paga.md | 25 | 15 | 1 | 1 | 5 | 0 | 3 | 0 |
| objetivos.md | 10 | 8 | 1 | 0 | 1 | 0 | 0 | 0 |
| ferramentas.md | 3 | 2 | 0 | 0 | 0 | 0 | 1 | 0 |
| historico-de-campanhas.md | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| **TOTAL** | **138** | **80** | **6** | **24** | **9** | **0** | **18** | **1** |

Reading: 110 of 138 fields (80%) carry persona-sourced content (F+D+P); 9 are pure `a confirmar` (plus 24 partial ones: 33 lines in total contain `a confirmar`); 18 are blank because never asked (2 of them are blank by design: `ferramentas.md` "Ferramentas conectadas" and `historico-de-campanhas.md`, so 16 real gaps); 0 fields blank-because-unknown at field level (every important "não sei" became `a confirmar`, see F8; two cell-level cases remain: "humor/gírias" in `tom-de-voz.md` and "o que funcionou" in `midia-paga.md`); 1 invention (minor, listed below).

### 3.2 Invention audit (things written that the persona never said)

- **INVENTION (minor, counted as I=1):** `empresa.md` → "Onde atende: Campinas/SP e região…" — the persona said only "Campinas e região"; "/SP" came from the AI's world knowledge (the persona sheet has it, the conversation did not).
- **Mild inferences kept as F (paraphrase / mapping, no new fact):** `ofertas.md` canal de fechamento "Na clínica (presencial)" from "fecha na clínica"; `identidade-visual.md` "Cor de fundo / neutras: Branco" from "azul-petróleo e branco"; `provas-e-ativos.md` "2 depoimentos de pacientes em vídeo" (the owner said "2 depoimentos em vídeo"; "de pacientes" came from the AI's question); `midia-paga.md` "Agência contratada há cerca de 2 anos" ("contratada" implied); `economia.md` "não é específico do implante" (AI caveat, true to the persona's "mix" statement); `publico-alvo.md` "experiência ruim com dentista" ("com dentista" added).
- **Derived numbers (all labeled estimate in the file):** margem por venda R$ 1.470; CPA de equilíbrio R$ 1.470; custo máximo por avaliação R$ 588; ROAS de equilíbrio 2,86; custo por contato R$ 75 (R$ 1.500 ÷ ~20). The owner explicitly accepted the first four (R2m3 Q1 "Entendi, pode ser assim.") and the last (R7m2 Q1 "Pode ser…").
- **AI-authored text that is not a business fact:** `ferramentas.md` "Como concluir" instructions (from the skills), "a confirmar (com o CRO ou assessoria jurídica)" pointers (as AGENTS.md prescribes). No legal rule was written from memory.
- **Process error found and fixed during Etapa 2 (format, not fidelity):** first write fused the trailing hints into 16 bold labels in 6 files; caught by the label-diff check against the templates and corrected (see F5).

### 3.3 Field-by-field classification

**empresa.md**

| Field / heading | Class | Note |
|---|---|---|
| Nome da empresa (e nome fantasia) | P | nome F; razão social = a confirmar |
| Segmento / nicho | F |  |
| Tempo de mercado | F |  |
| Tamanho (equipe, unidades) | F | só equipe; 'unidades' nunca perguntado |
| Onde atende | I | 'Campinas/SP': a persona disse só 'Campinas e região'; 'SP' veio de conhecimento do mundo (inferência menor) |
| Site | F | dado na Rodada 0 |
| Instagram e outras redes | F | Rodada 0 |
| WhatsApp / telefone comercial | F |  |
| O que a empresa faz | F |  |
| Para quem | F | 'mulheres e homens' (detalhe em publico-alvo.md) |
| Diferencial | F |  |
| História curta | F |  |
| Concorrente: Odonto Campinas Centro (linha) | P | 'o que fazem bem' = a confirmar; coluna Site/Instagram F; 'onde somos melhores' F (resposta geral) |
| Concorrente: Clínica Dr. Ricardo Alves (linha) | P | 'o que fazem bem' = a confirmar; Site/Instagram nunca perguntado (BN na célula) |
| Concorrente: SorrisoMais (linha) | P | 'o que fazem bem' = 'mais barata' (F); Site/Instagram nunca perguntado (BN na célula) |
| Setor regulado? | F |  |
| O que a lei/plataforma proíbe ou limita | P | F: antes/depois e promessa; demais regras = a confirmar (CRO/jurídico) |
| Afirmações que exigem prova ou registro | C | nº de registro no CRO e demais = a confirmar |

**ofertas.md**

| Field / heading | Class | Note |
|---|---|---|
| Oferta: Clareamento dental (linha) | P | preço F; promessa central = a confirmar |
| Oferta: Lentes de contato dental (linha) | P | idem |
| Oferta: Implante dentário (linha) | P | idem |
| Oferta: Avaliação inicial (linha) | P | idem (gratuita = F) |
| Oferta prioritária — Qual | F |  |
| Oferta prioritária — Por que esta | F |  |
| Oferta prioritária — Página/lugar (link) | F | home + WhatsApp |
| Bônus, garantias e condições especiais | F |  |
| Formas de pagamento e parcelamento | F |  |
| Como compra hoje — Caminho | F |  |
| Como compra hoje — Quem atende / tempo | F |  |
| Como compra hoje — Canal principal de fechamento | F | 'presencial' é leve inferência de 'fecha na clínica' |

**economia.md**

| Field / heading | Class | Note |
|---|---|---|
| Ticket médio (R$) | F |  |
| Margem (%) | F | 'uns 35%' marcado como aproximado |
| Margem por venda (R$) | D | R$ 4.200 x 35% = R$ 1.470, rotulado estimativa |
| Etapas do funil e taxa de cada uma | P | avaliação→fechamento 40% F; contato→avaliação = a confirmar |
| Taxa de conversão contato→venda | C |  |
| Ciclo de venda | P | 15 dias avaliação→fechamento F; 1º contato→avaliação = a confirmar |
| Recompra / LTV | P | recompra baixa F; LTV = a confirmar |
| Custo máximo por venda (CPA) — equilíbrio | D | = margem por venda; rotulado estimativa e 'vale para o mix' |
| Custo máximo por lead/contato (CPL) | P | R$ 588 por avaliação = D (rotulado); por contato = a confirmar |
| ROAS de equilíbrio | D | 1 ÷ 0,35 = 2,86; rotulado estimativa |
| Retorno desejado (ROAS/CPA-alvo) | BN | nunca perguntado |
| Capacidade (clientes/mês) | F | 40 avaliações novas/mês |
| Estoque ou agenda limitada | BN | nunca perguntado |
| Épocas fortes e fracas | F |  |
| Datas e campanhas fixas | BN | nunca perguntado |

**publico-alvo.md**

| Field / heading | Class | Note |
|---|---|---|
| Quem é | F |  |
| Quem decide e quem paga | P | decide F; quem paga = a confirmar |
| O que faz no dia a dia / contexto | BN | nunca perguntado |
| Principais dores | F |  |
| O que quer alcançar | F |  |
| Objeções mais comuns | F |  |
| Alternativas que compara | F | inclui o 'o que faz antes de comprar' (o modelo não tem campo próprio) |
| O que faz a pessoa decidir | BN | nunca perguntado |
| Palavras e expressões que ele usa | F |  |
| Canais e lugares | F |  |
| Região prioritária | F | ponteiro para empresa.md |
| Existe lista de clientes / consentimento | P | existe F (~2.800); consentimento = a confirmar |
| Perfil dos melhores clientes | BN | nunca perguntado |

**tom-de-voz.md**

| Field / heading | Class | Note |
|---|---|---|
| Personalidade em 3 palavras | F |  |
| Formalidade | F |  |
| Trata o cliente por | F |  |
| Usa humor? emojis? gírias? | F | só 'poucos emojis'; humor e gírias sem resposta (BK na parte) |
| Palavras e expressões que usamos | C | a persona não soube dizer |
| Palavras e expressões que evitamos | F |  |
| Nunca prometemos / nunca dizemos | F |  |
| Exemplos reais de textos | F | só 1 dos 2–3 pedidos (a persona só tinha 1) |
| Marcas que admiramos | F |  |
| Marcas que não queremos parecer | F |  |

**identidade-visual.md**

| Field / heading | Class | Note |
|---|---|---|
| Logotipo — onde está o arquivo | P | PNG F; caminho = a confirmar |
| Logotipo — versões | BN | nunca perguntado |
| Logotipo — regras de uso | BN | nunca perguntado |
| Cor principal (hex) | F |  |
| Cores secundárias (hex) | P | dourado suave F; hex = a confirmar |
| Cor de fundo / neutras | F | 'branco' (mapeamento do que ela disse) |
| Cores que evitamos | F | 'muito vermelho' |
| Fonte de títulos | P | Poppins F; 'não tem certeza' = a confirmar |
| Fonte de texto | BN | ela citou uma fonte só; não foi separado |
| Onde estão os arquivos das fontes | BN | nunca perguntado |
| Visual da marca em uma frase | F |  |
| Fotos: reais ou de banco | F |  |
| Vídeo: ritmo, legendas, música, quem aparece | F | ritmo e legenda F; música nunca perguntada; quem aparece em provas-e-ativos |
| Elementos gráficos recorrentes | BN | nunca perguntado |
| O que nunca fazer visualmente | F |  |
| Referências visuais | F | ponteiro para tom-de-voz.md (Dentalis) |

**provas-e-ativos.md**

| Field / heading | Class | Note |
|---|---|---|
| Depoimentos | F | 2 em vídeo; autorização só verbal → 'não usar até haver autorização escrita' |
| Avaliações e notas | F |  |
| Resultados e números que podemos citar | P | '3.000' vs '2.800' registrados; qual vale = a confirmar |
| Clientes ou marcas conhecidas | F | 'nenhuma informada' (resposta negativa) |
| Prêmios, certificações, selos, imprensa | F | 'sem prêmios'; resto 'nenhum informado' |
| Antes e depois / casos de sucesso | D | derivado das falas 'nunca mostrar antes/depois sem autorização escrita' |
| Materiais: Fotos de produto/serviço | BN | nunca perguntado |
| Materiais: Fotos do local e da equipe | P | ~60 fotos F; caminho e autorização da equipe = a confirmar |
| Materiais: Vídeos brutos | P | F o que existe; onde/uso = a confirmar |
| Materiais: Vídeos de depoimento | P | F; onde = a confirmar; uso = não (só verbal) |
| Materiais: Catálogo/tabela de preços | P | PDF F; onde = a confirmar; uso autorizado em branco |
| Materiais: Material de vendas | BN | nunca perguntado |
| Pessoas em vídeo — quem pode aparecer | F |  |
| Pessoas em vídeo — disposição para gravar | F |  |
| Pessoas em vídeo — voz e idioma | F |  |

**midia-paga.md**

| Field / heading | Class | Note |
|---|---|---|
| Já anuncia? Onde | F |  |
| Investimento mensal atual | F |  |
| Orçamento mensal disponível | F |  |
| Resultados aproximados | D | ~20 contatos F; 'R$ 75 por contato' = cálculo da IA rotulado, a dona disse 'pode ser' |
| Quem cuida hoje | F |  |
| O que funcionou e o que não funcionou | F | só a agência anterior; 'o que funcionou' sem resposta (BK na parte) |
| O que queremos mudar | BN | nunca perguntado |
| Plataformas de interesse | P | Instagram/Facebook e Google F; ordem = a confirmar |
| Portfólio empresarial / Business Manager | C | 'acho que tem, não sei' |
| Conta de anúncios (nome e ID) | C |  |
| Página do Facebook | F |  |
| Instagram profissional | F |  |
| Pixel / API de Conversões | C |  |
| Google Ads | F | 'nunca usou' |
| GA4 / Tag Manager | C |  |
| TikTok Ads / YouTube / LinkedIn | BN | nunca perguntado (só na lista de plataformas de interesse) |
| WhatsApp Business | F |  |
| CRM ou planilha | F |  |
| Plataforma do site | F |  |
| Páginas de destino | F |  |
| Onde a conversão acontece | F |  |
| Como medimos vendas/leads dos anúncios | C |  |
| Contas bloqueadas / anúncios reprovados | F | 'nunca teve, que ela saiba' |
| Cuidados de política que já enfrentamos | BN | nunca perguntado |
| Meta Ads (MCP oficial) — conectado? | F | resposta da Etapa 4 |

**objetivos.md**

| Field / heading | Class | Note |
|---|---|---|
| Meta — O que queremos | F |  |
| Meta — Número e prazo | F |  |
| Meta — Como vamos medir | C |  |
| Outras metas | F | 'nenhuma outra por enquanto' (resposta negativa) |
| IA pode criar campanhas pausadas | F |  |
| Quem aprova | F |  |
| Teto de orçamento | F |  |
| Relatórios | F |  |
| O que a IA nunca deve fazer | F |  |
| Prazo e prioridades dos próximos 90 dias | D | ponteiro montado a partir de R2 + R5 |

**ferramentas.md**

| Field / heading | Class | Note |
|---|---|---|
| Ferramentas conectadas (tabela) | BN | vazia de propósito: nada externo conectado |
| Pendentes (tabela) | F | 2 linhas (editor de vídeo, Meta Ads) por decisão do dono na Etapa 4; colunas 'o que falta/como concluir' escritas pela IA a partir das skills |
| Ferramentas que o negócio já usa (tabela) | F | Canva e ChatGPT (Etapa 4.3) |

**historico-de-campanhas.md**

| Field / heading | Class | Note |
|---|---|---|
| Tabela de histórico | BN | vazia de propósito (começa vazio) |

## 4. PLAIN-LANGUAGE AUDIT (AI messages to the owner)

Rule under test: "Fale **português simples, sem jargão**" and (AGENTS-final) "quando usar um termo técnico (CPA, ROAS, CBO), explique em uma frase".

| Term (as it appeared) | Where | Explained in the same message? |
|---|---|---|
| ticket médio | R2m2 Q1 | Yes ("quanto um paciente gasta, em média, quando fecha um tratamento") |
| margem | R2m2 Q2 | Yes ("de cada R$ 100 … quanto sobra") |
| funil | R2m2 Q3 | Yes ("O caminho do paciente até fechar (no mercado chamam de "funil")") |
| ponto de equilíbrio | R2m3 | Yes ("o máximo que dá para gastar … sem perder dinheiro na primeira compra") |
| ROAS | R2m3 (re-used in Etapa 2 without re-explaining) | Yes in R2m3; Etapa 2 relies on the earlier explanation |
| campanhas pausadas | R5m1 Q4 | Yes ("paradas, sem gastar") |
| teto de orçamento | R5m1 Q6 | Yes (defined by the clause after it) |
| código hex das cores | R4m2 Q2 | Yes ("aquele "#" com letras e números") |
| portfólio empresarial / Business Manager | R7m2 Q2 | Yes |
| Pixel / API de Conversões | R7m2 Q2 | Yes ("códigos que avisam a Meta quando alguém faz uma ação no site") |
| Google Analytics (GA4) / Tag Manager | R7m2 Q2 | Yes |
| CRM | R7m2 Q2 | Yes ("o sistema ou a planilha onde vocês controlam clientes e vendas") |
| skills / sub-agentes | Etapa 4 | Yes (glossed as "especialistas" / "assistentes de apoio") |
| ElevenLabs | Etapa 4 Q1 | Yes ("o serviço que transcreve a fala dos vídeos") |
| mídia paga (round title) | R7m1 | Yes (next sentence: "o que você já faz em anúncios") |
| **conversão** ("Onde a conversão acontece") | R7m2 Q4 | **No** |
| **briefings** ("Ele escreve os briefings") | Etapa 4 Q3 | **No** |
| **criativos** ("para os criativos ficarem fiéis à marca") | Etapa 2 | **No** |
| **plano de mídia** (suggested prompt) | Etapa 6 | **No** (the phrase is AGENTS.md's own example wording) |
| **provedor de imagens** | Etapa 4 Q3 | **Partly** (implied by context, not defined) |
| consentimento para uso em anúncios | R3m2 Q3 | Partly (no reason given; LGPD deliberately not mentioned) |

Never used with the owner (good): CPA, CPL, CBO, LTV, MCP, CAPI, GA4 alone. LTV was paraphrased ("quanto um paciente gasta … ao longo dos anos"). The topic lists in `AGENTS.md` themselves are full of jargon ("funil de venda", "ticket médio", "ROAS", "Business Manager", "pixel", "API de Conversões", "CPL"), so every AI has to improvise its own plain-language gloss (Finding F25). Result here: 15 terms glossed, 4 unglossed, 2 only partly glossed.

## 5. REPETITION AUDIT

| # | What was asked again (or asked although already known) | Where | Cost |
|---|---|---|---|
| 1 | The same **prohibition** (no promise of results / no before-after or patient image without written consent) was asked **4 times** and answered 4 times: R1m2 Q5 ("O que você já sabe que é proibido…"), R4m1 Q4 ("O que a clínica nunca diria ou prometeria?"), R4m2 Q5 ("Tem algo que nunca deve aparecer…"), R5m2 Q2 ("Tem algo que a IA nunca deve fazer?") | R1, R4, R4, R5 | High: fatigue + the same rule copied into 5 files (empresa, tom-de-voz, identidade-visual, objetivos, provas) |
| 2 | Region "Campinas e região / raio de 30 km" asked in R1m1 Q4 and again in R3m2 Q2 ("qual região?") | R1, R3 | Owner had to repeat ("aquele raio de 30 km") |
| 3 | "Para quem" in R1m1 Q2 and "Quem é o paciente ideal" in R3m1 Q1 (AI mitigated with "O público a gente detalha na Rodada 3") | R1, R3 | Small |
| 4 | Facebook page / Instagram handle given in R0 (Q3) and asked again as checklist items in R7m2 Q2 | R0, R7 | Small |
| 5 | Landing page: R2m1 Q2 (owner said "é a home do site") vs R7m2 Q3 ("existe alguma outra página de destino?") — the AI acknowledged the earlier answer but asked anyway | R2, R7 | Small |
| 6 | Where conversion happens: R2m1 Q5 (WhatsApp) vs R7m2 Q4 ("Onde a conversão acontece…") | R2, R7 | Small |
| 7 | Budget: R5m1 Q6 (teto R$ 80/dia = R$ 2.400/mês) vs R7m1 Q4 ("Quanto vocês podem investir por mês?" → "Até R$ 2.400") — same number, two concepts | R5, R7 | Small |
| 8 | Contact→avaliação rate: asked in R2m2 Q3 ("não sei"); the AI did not re-ask (good) but later R7m1 Q2 asked "quanto custa cada contato?" (also "não sei") | R2, R7 | Neutral |
| 9 | Patient image authorization: R4m1 Q4 (antes/depois), R6m1 Q1 (depoimentos), R6m2 Q2 (materiais) | R4, R6 | Small |
| 10 | Number of patients: "2.800" (R3) vs "mais de 3.000" (R6) — legitimate reconciliation, not a duplicate | R3, R6 | Justified |

Not repeated (good): site, Instagram and competitor names collected once in R0 and not re-asked in R1; economics numbers asked once; the AI never asked for the client list; no password/credential asked.

## 6. EDGE CASES

**(a) Unknown numbers.** Contact→avaliação rate, first-contact→avaliação time, LTV, quem paga, custo por contato: all recorded as `a confirmar` (never guessed). The AI followed "ajude a estimar" by (i) computing what could be computed (R$ 588 per avaliação from the known 40% close rate; R$ 75 per contact from R$ 1.500 ÷ ~20) and (ii) proposing how to get the missing rate ("se a recepção contar durante um mês quantos contatos marcam avaliação"). It did **not** offer a hypothetical scenario for the missing rate (a hypothetical would have risked contaminating the file). Reasonable, but AGENTS.md does not say whether hypotheticals may be shown in chat (F7).

**(b) Contradictory numbers (~2.800 vs "mais de 3.000").** Detected by the AI in R6m2 (it remembered the R3 figure), stated openly ("Não quero usar um número errado num anúncio"), asked "qual … e de onde vem cada um?". The persona could not resolve it. Outcome in files: `provas-e-ativos.md` → both figures with their (non-)sources, "a confirmar", "não usar em anúncios até confirmar qual vale"; `publico-alvo.md` keeps "~2.800 no sistema" as list size. The "não usar em anúncios até confirmar" part is a guess: the rule in AGENTS.md prescribes that phrasing only for testimonials/images, and says nothing about "owner does not know which number is right" (F21).

**(c) Testimonials without written consent.** Asked explicitly ("essa autorização foi por escrito?"), owner: verbal only. Recorded as "não usar até haver autorização escrita" in 4 places (depoimentos, vídeos de depoimento row, pessoas em vídeo, antes e depois), announced in the R7 recap and in Etapa 2. Patient images: same treatment. Handled exactly as AGENTS.md prescribes.

**(d) Regulated sector rules the owner does not know.** Asked (setor regulado? registro? o que já sabe ser proibido?). Owner knows only "CRO", "sem antes e depois, sem promessa de resultado". Recorded: those two rules "segundo a Dra. Carla", everything else and the CRO registration number as "a confirmar (com o CRO ou assessoria jurídica)" — the "com quem confirmar" that AGENTS.md asks for. No legal citation, resolution number or extra rule was written from memory. Explained why it matters in Etapa 2. Correct.

**(e) Owner has no site the AI can research.** In this run the site existed but could not be opened. The AI told the owner in R1m1 ("não consegui abrir nenhum dos dois daqui. Vale conferir se os endereços estão certos…") and continued; R4 said explicitly that visual questions are asked directly because nothing could be read. What AGENTS.md does not cover: (i) whether to wait for a corrected link (F2); (ii) a cheap fallback (ask the owner to paste the Instagram bio / "Sobre" text) (F3); (iii) an owner with **no** site at all (the template even offers "não tem", but Etapa 1 never says what to skip) (F3).

**(f) Economics math.** Persona inputs: ticket R$ 4.200, margem "uns 35%", fecha 4 de 10 avaliações, contact→avaliação unknown.
| Item | Formula (AGENTS.md) | Computed | Correct? | Labeled estimate? |
|---|---|---|---|---|
| Margem por venda | ticket × margem | 4.200 × 0,35 = R$ 1.470 | Yes | Yes ("São estimativas (a margem é aproximada)") |
| Custo máx. por venda (equilíbrio, 1ª compra) | = margem por venda | R$ 1.470 | Yes | Yes |
| ROAS de equilíbrio | 1 ÷ margem | 1 ÷ 0,35 = 2,857 → "cerca de 2,86" (cross-check 4.200 ÷ 1.470 = 2,857) | Yes | Yes |
| Custo máx. por avaliação (intermediate stage) | CPA × taxa avaliação→venda (not in AGENTS.md formulas) | 1.470 × 0,4 = R$ 588 | Yes | Yes |
| Custo máx. por contato (CPL, AGENTS.md formula) | CPA × taxa contato→venda | not computable (needs contact→avaliação) | n/a | Written as `a confirmar` with a suggestion to measure |
| Custo atual por contato | 1.500 ÷ 20 | R$ 75 | Yes | Yes ("Anoto como estimativa"), owner said "Pode ser" |
The math is right, shown step by step, confirmed with the owner (R2m3 Q1) and caveated as valid for the treatment mix, not for the implant alone. Gaps in the design rather than in the execution: the template has no field for an intermediate-stage cost (the R$ 588 had to be squeezed into the CPL field), nothing asks for ticket/margin of the priority offer, and there is no feasibility cross-check of the goal against the budget (40 avaliações/month with R$ 2.400 means R$ 60 per avaliação if all came from ads, versus the current R$ 75 per *contact*) — F6, F7.

## 7. FINDINGS (ambiguities, contradictions, guesses, length/confusion)

Severity: H = fix before shipping, M = should fix, L = polish.

**F1 [L] "Resumo de 2 linhas" is not measurable.** Quote (AGENTS.md, Ritmo): "Junte o resumo de 2 linhas da rodada anterior com a primeira pergunta da próxima na mesma mensagem, para não alongar a conversa." Recaps that also carried the "a confirmar" items needed 39–53 words (3–4 lines). Fix: "resumo de até 2 frases (máx. 40 palavras)".

**F2 [M] Timing of the "link não abre" notice.** Quote (1.0): "Se **não conseguir abrir** um link, diga isso a ele (para conferir o endereço) e siga sem a pesquisa." "Conferir o endereço" suggests waiting for a corrected link, "siga" says continue. I merged the notice into the first message of Rodada 1 and did not wait. Fix: "avise na primeira mensagem da Rodada 1, siga sem esperar; se ele corrigir o link depois, tente de novo".

**F3 [M] No fallback when the site/profile cannot be read, and no path for "não tenho site".** Quotes: "Se ele passar links e você conseguir abrir páginas públicas, leia…" and (R4) "Se ele tiver site ou Instagram, use a pesquisa prévia para propor cores, fontes e estilo, e peça confirmação." — R4 becomes contradictory when research failed (he has a site but nothing was read). Fix: add "peça para colar a bio do Instagram e o texto 'Sobre' do site" and "se não tem site, registre 'não tem' e pule".

**F4 [H] Save/resume design vs the "stop after the essentials" promise.** Quotes: "se preferir, paramos depois das essenciais e você completa o resto outro dia" / "Etapa 2 — Crie a pasta `contexto/`… preencha cada seção com as respostas" / "Se o setup foi interrompido no meio (existe a pasta `contexto/` com arquivos preenchidos…)". Files are only written in Etapa 2, after Rodada 7, so nothing is on disk during the ~45-minute interview (a crash or closed window loses everything), and it is unspecified what "paramos" triggers (run Etapas 2–6 right after R5? how does he later "complete o resto"?). Fix: create `contexto/` after Rodada 1 and write each round's file at the end of that round (progressive save); define the essentials-only exit (run Etapas 2–6 with R6–R7 files marked pendente; a phrase such as "complete meu contexto" resumes R6–R7).

**F5 [H] "Parênteses = dicas, apague" collides with the templates.** Quote: "Os textos entre parênteses nos modelos são **dicas**: apague-os ao preencher (inclusive nos campos que ficarem em branco)." In the templates parentheses appear in three roles: trailing hints (`**Onde atende:** (bairro/cidade/região, Brasil todo, online)`), hints *inside* the bold label (`**Margem (% do preço que sobra depois do custo do produto/serviço):**`, `**Custo máximo aceitável por venda (CPA) — ponto de equilíbrio:**`, `**Teto de orçamento que a IA nunca ultrapassa sem me perguntar (R$ por dia / por mês):**`) and inside headings, one of which is a **safety warning** (`## Contas e acessos (nunca registrar senhas ou tokens)`). Literal deletion would remove acronyms the skills search for (CPA, ROAS, GA4) and the warning. I deleted trailing hints and kept parentheses inside labels/headings; my first pass even fused 16 trailing hints into their labels (caught by a diff check against the templates). Fix: standardise the templates (label in bold with no parentheses; hint in an HTML comment `<!-- … -->` or in italics on the next line) and reword the rule to "apague os comentários `<!-- -->`".

**F6 [M] Economics template/formula lack the intermediate stage.** Quotes (AGENTS.md R2): "**custo máximo por lead/contato = custo máximo por venda × taxa de conversão do contato em venda**"; template: "**Custo máximo aceitável por lead/contato (CPL):** (custo máximo por venda × taxa de conversão do contato em venda)". The persona's real goal is "avaliações agendadas", a stage between contact and sale; the only stage rate she knew (avaliação→venda) is not usable by the formula, so the CPL field ended as `a confirmar` and the useful R$ 588 went into the same field. Fix: add "Custo máximo por etapa intermediária (avaliação, proposta, agendamento…)" to `economia.md` and to the R2 formula list.

**F7 [M] Economics of the priority offer, and no goal-vs-budget sanity check.** Quotes: "**oferta prioritária para anunciar agora**" and "**ticket médio**; **margem** aproximada". Ticket/margin came from the *mix* (R$ 4.200) while the priority offer is the implant (from R$ 3.500); AGENTS.md does not tell the AI to ask for the priority offer's ticket/margin, so I only added a caveat. Also nothing says to test the goal against the budget (R$ 2.400 ÷ 40 avaliações = R$ 60 per avaliação vs R$ 75 per contact today), which is the first thing a media planner would check. Fix: "pergunte ticket e margem da oferta prioritária (se só souber a média, registre como média)" and "compare meta × orçamento e mostre o resultado".

**F8 [M] Rules for `a confirmar` vs blank are subjective and incomplete.** Quotes: "Onde ele não souber uma informação que importa, escreva `a confirmar`…"; "Campos que não fizeram parte da conversa ficam simplesmente em branco."; Etapa 2: "Campo sem resposta fica em branco; informação que ele disse não saber e que importa vira `a confirmar`." Unclear: who decides what "importa" (I marked every "não sei" as `a confirmar`, 33 lines, some of low value such as "Palavras que usamos"); partial answers (owner answers half a field: 24 partial fields); asked-but-unanswered vs never-asked; literal backticks or plain text (I used plain text). Fix: "perguntou e ele não soube → sempre `a confirmar`; não perguntou → em branco; resposta parcial → escreva o que ele disse e `a confirmar` no restante"; drop "que importa".

**F9 [M] 16 template fields have no question in any round.** Never asked: "O que faz no dia a dia", "O que faz a pessoa decidir", "Perfil dos melhores clientes", "Retorno desejado (ROAS/CPA-alvo)", "Estoque ou agenda limitada", "Datas e campanhas fixas", "Versões" and "Regras de uso" do logo, "Elementos gráficos recorrentes", "Fonte de texto" (the owner named one font, not split), "Onde estão os arquivos das fontes", "Fotos de produto/serviço", "Material de vendas", "O que queremos mudar", "TikTok Ads / YouTube / LinkedIn", "Cuidados de política que já enfrentamos" (+ "unidades" inside Tamanho, blank at cell level). Several matter downstream (a target ROAS/CPA is the natural input for budget and bidding advice; fixed dates feed seasonal planning) — I did not verify that any installed skill reads these specific fields, only that `skills/ads/SKILL.md` loads `contexto/` as a whole. Fix: add them to the round topic lists (short ones) or delete them from the templates.

**F10 [L] "Um fato, um arquivo" is contradicted by the templates' overlaps.** Quote: "**Um fato, um arquivo:** registre cada informação só no arquivo mais específico; não duplique." Overlaps forced by the structure: proibições (`empresa.md` Restrições, `tom-de-voz.md` Nunca prometemos, `identidade-visual.md` O que nunca fazer, `objetivos.md` O que a IA nunca deve fazer, `provas-e-ativos.md` Antes e depois); região (`empresa.md` Onde atende / `publico-alvo.md` Região prioritária); marca admirada (`tom-de-voz.md` / `identidade-visual.md` Referências visuais); WhatsApp/CRM (`midia-paga.md`) vs "Ferramentas que o negócio já usa (fora da IA)" in `ferramentas.md`; Instagram/site (`empresa.md` vs `midia-paga.md`). I used pointers ("ver `tom-de-voz.md`") in the secondary places. Fix: name the owner file for each recurring fact in AGENTS.md (a 6-line table) and say "nos outros, deixe um ponteiro".

**F11 [H] The same rule is asked four times.** See section 5 #1. Fix: ask "regras e proibições (o que a marca/a IA nunca deve prometer, mostrar ou fazer)" once in R1 (with the regulated-sector question) and let R4/R5 only confirm ("você já disse X; quer acrescentar algo?").

**F12 [M] Duration promise is optimistic.** Quote: "Somando tudo, o setup leva de 30 a 40 minutos; se preferir, paramos depois das essenciais…". Measured load: 16 AI messages, 74 numbered questions (≈92 question marks), 2.334 AI words + 1.104 owner words in the interview alone; my estimate is 50–60 min end to end (35–40 for the essentials path). Fix: "de 40 a 60 minutos" (or cut F11/F9-style duplicates and keep 30–40), and say in Rodada 0 how many messages to expect.

**F13 [M] The "até 6 perguntas" cap can be bypassed with compound items and checklists.** Quote: "até 6 perguntas por mensagem, numeradas". Numbered items stayed ≤ 6, but R4m1 has 9 question marks, R7m1 8, and R7m2's Q2 is a 9-item checklist. Fix: "até 6 respostas esperadas por mensagem (cada item de uma lista conta)".

**F14 [M] The owner's own name/role is never collected.** Quote (R5): "Quem aprova antes de ir ao ar?"; template: "**Quem aprova antes de qualquer campanha ir ao ar:**". No round asks the owner's name or how to address her; `empresa.md` has no "responsável" field. "Dra. Carla (dona)" was written only because the persona volunteered it. The final `AGENTS.md` says "o dono" everywhere. Fix: add "seu nome e como prefere ser chamado" to R1 and a "Responsável / quem aprova" field.

**F15 [L] Etapa 6 when both tools are pending.** Quote: "use no lugar "Conecte o meu Meta Ads" ou "Prepare o editor de vídeo" como um dos exemplos." With both pending, "um dos exemplos" is ambiguous; I used one of the three examples for both. Fix: "se os dois estiverem pendentes, use os dois como 2 dos 3 exemplos".

**F16 [M] Etapa 4 flow has gaps.** Quotes: "**4.1 Editor de vídeo** — leia `.claude/skills/video-use/install.md` e siga."; "Para cada uma, **pergunte se quer fazer agora**"; "**4.2 Meta Ads** … Se ele não usa Meta Ads, não tem portfólio/conta de anúncios ou prefere deixar para depois, pule." (a) To ask honestly what "agora" involves the AI must read `install.md` and the Meta skill *before* asking, but the order is "ask… then read and follow". (b) The owner "acha que tem, mas não sabe" a Business Manager: the branch "não tem" vs "não sabe" is not covered; a helpful step would be to offer to check it together before deciding. Fix: "antes de perguntar, leia os dois guias e resuma em 1 frase o que cada um exige; se ele não souber se tem portfólio/conta de anúncios, ofereça conferir junto no Meta Business Suite".

**F17 [L] Claude-specific sentence in a multi-tool product.** Quote (4.3): "Explique com honestidade que o Claude sozinho **não cria imagens**". README/LEIA-ME says the folder also runs on "Claude Cowork ou Codex". Fix: "que a IA sozinha, sem uma ferramenta de imagem conectada, não cria imagens".

**F18 [M] Materials stay on the owner's computer with unknown paths.** Owner: logo PNG and ~60 photos "numa pasta do computador, mas não lembro o caminho"; recorded as `a confirmar`. Quote (AGENTS-final): "Materiais do negócio (logos, fotos, vídeos brutos): a pasta `materiais/` (criada quando o dono passar os primeiros arquivos)." Nothing in the installer tells the AI to ask the owner to move the logo/photos into `materiais/` (or to create it). Fix: in R6 or Etapa 6, "peça para colocar o logo e as fotos dentro da pasta `materiais/` (eu crio a pasta)" and register the final paths.

**F19 [L] Script side effects and portability.** `install.sh` prints "Abra o Claude Code ou o Cowork NA PASTA "<caminho absoluto>" para usar as skills." and "Para adicionar outro pack depois, rode o instalador de novo." — both wrong after Etapa 5 deletes `_setup/`, and technical (emoji, absolute path); the AI must not relay them (AGENTS.md says "Não mostre comandos nem detalhes técnicos"). The script needs bash (Windows owners fall back to the manual path, which exists) and the exec bit (present in the ZIP; I ran `chmod +x` defensively so I could not verify it survives a GUI extraction). Fix: call it as `bash _setup/scripts/install.sh …` and add `--quiet`/neutral footer, or tell the AI to summarise instead of relaying.

**F20 [L] "historico … começa vazio" vs the template.** Quote: "`historico-de-campanhas.md` (começa vazio; a IA registra aqui cada campanha ou mudança feita)". The template has a header row and an empty row; I kept it unchanged (an empty file would lose the table format). Fix: "começa com o modelo (tabela vazia)".

**F21 [M] Contradiction rule has no branch for "não sei qual é o certo".** Quote: "Números que se contradizem (ex.: "2.800 pacientes" e "mais de 3.000"): pergunte qual usar e de onde vem." The persona could not answer; I wrote `a confirmar` + "não usar em anúncios até confirmar" (a guess: only testimonials/images have an explicit "não usar" wording). Fix: "se ele não souber, registre os dois números com a fonte de cada um, marque `a confirmar` e não use o número em anúncios até confirmar".

**F22 [L] Etapa 2 summary is not "curto" and leaves no owner to-do list.** Quote: "Mostre um resumo curto do que preencheu, destaque **o que ficou em branco ou `a confirmar` e por que importa**, e pergunte se quer ajustar algo." My summary had 367 words (9 bullets of open items); the closing message (Etapa 6) mentions the pending items only generically. Fix: "liste no máximo 5 pendências, cada uma com quem pode resolver (CRO, recepção, agência de anúncios…)" and repeat the top 3 in Etapa 6.

**F23 [M] Questions a lay owner cannot answer.** "promessa central de cada um" (R2) and "palavras que usa e que evita" (R4): the owner answered "não sei dizer" → 5 `a confirmar` cells that the AI could have *proposed* from the diferencial and the sample text and asked to confirm. Fix: for creative-strategy fields, "proponha e peça confirmação" instead of an open question (same pattern AGENTS.md already uses for site-derived inferences).

**F24 [L] Grammar of the final title/intro.** `AGENTS-final.md`: "Esta pasta é a **central de marketing de [NOME DA EMPRESA], operada por IA**" → "central de marketing de Clínica Sorriso Vivo" (should be "da Clínica…"; breaks for any name with an article). Fix: "central de marketing — [NOME DA EMPRESA] — operada por IA" or "da empresa [NOME]".

**F25 [M] Jargon in the instructions, no glossary.** Quote: "Fale **português simples, sem jargão**" vs topic lists with "funil de venda", "ticket médio", "ROAS", "Business Manager", "pixel ou API de Conversões", "GA4/Tag Manager", "CPL". Every AI must improvise glosses; four slipped through unglossed here (conversão, briefings, criativos, plano de mídia) and two more only partly (provedor de imagens, consentimento). Fix: a 10-line glossary in AGENTS.md with the approved plain-language sentence for each term (the same ones the final AGENTS.md promises: "explique em uma frase").

**F26 [L] Consistency checks across rounds are only defined for explicit contradictions.** R5 "hoje são uns 20 [avaliações]" and R7 "uns 20 contatos no WhatsApp por mês" are different stages with the same number; the AI kept both without asking (right call? unknown). Fix: add a short "conferência antes da Etapa 2" (list numbers that look inconsistent across rounds and confirm in one message).

**F27 [info] False alarm for a naive final check.** The final `AGENTS.md` still contains `_setup` and `LEIA-ME` (bullet "Sobras do instalador: se ainda existir `_setup/` ou `LEIA-ME.md` na raiz…") — intentional recovery text, not a leftover. Worth a comment in `gerar-zip.sh`/tests so nobody "fixes" it.

Verified OK (no finding): `install.sh` result matches the manifest exactly (41 skills, 23 agents, 0 missing, 0 extra); 66 relative links in `.claude/CATALOGO.md`, `TERCEIROS.md`, `LICENSE.md` resolve from `.claude/`; all 10 `@contexto/...` imports resolve; 40 of 41 skills carry a LICENSE (the 41st, `meta-ads-mcp`, is the author's own work covered by `LICENSE.md`, consistent with `TERCEIROS.md`); the templates' structure (headings, bold labels) is intact after filling.

## 8. FINAL STATE

| Check | Expected | Found |
|---|---|---|
| Root listing (`ls -A`) | exactly `CLAUDE.md`, `AGENTS.md`, `contexto/`, `.claude/` | `.claude`, `AGENTS.md`, `CLAUDE.md`, `contexto` — **OK** |
| `CLAUDE.md` | unchanged (`@AGENTS.md`) | `@AGENTS.md` — OK |
| `.claude/skills/` | 41 | 41 (each with `SKILL.md`; `ads`, `video-use`, `meta-ads-mcp` present) — OK |
| `.claude/agents/` | 23 | 23 — OK |
| `contexto/` | 11 files | 11 (empresa, ofertas, economia, publico-alvo, tom-de-voz, identidade-visual, provas-e-ativos, midia-paga, objetivos, ferramentas, historico-de-campanhas) — OK |
| `.claude/TERCEIROS.md`, `LICENSE.md`, `CATALOGO.md` | present | present (66 relative links checked, 0 broken) — OK |
| `_setup/` and `LEIA-ME.md` | gone | gone — OK |
| `[NOME DA EMPRESA]` in `AGENTS.md` | 0 | 0 (2 replacements → "Clínica Sorriso Vivo") — OK |
| `@contexto/...` imports in final `AGENTS.md` | all resolve | 10 of 10 resolve (+ 8 backtick references incl. `historico-de-campanhas.md`) — OK |
| Leftover installer text in contexto | none | none (no `[NOME DA EMPRESA]`, no template hints after labels) — OK |
| Sizes | – | `AGENTS.md` 7.7 KB; `contexto/` 16.6 KB (10 imported files ≈ 16 KB read on every task) |
| `a confirmar` | – | 33 lines across 9 files |

## 9. VERDICT

| Dimension | Rating (1–5) | Justification |
|---|---|---|
| Clarity of questions | **4** | Short, numbered, exemplified, each round explained in one sentence; hurt by compound items (up to 9 question marks in one message) and 4 unglossed terms (2 more only partly glossed). |
| Length / fatigue | **3** | 16 messages and 74 numbered questions before any file is written, the same prohibition asked 4 times, ~50–60 min real time against a "30 a 40 minutos" promise; recaps and splitting into rounds help, the essentials-only exit is not operational. |
| Completeness of data collected | **4** | 110 of 138 fields (80%) carry persona-sourced content and all important unknowns became `a confirmar`; but 16 fields were never asked (retorno desejado, datas comerciais, perfil dos melhores clientes…) and the owner's name is missing. |
| Fidelity (no invention) | **4** | 0 major inventions, 1 minor ("/SP"), all derived numbers labeled as estimates and accepted by the owner, no legal rule from memory; the rules did their job, but the `a confirmar`/blank rules are subjective (F8). |
| Suitability for a non-technical owner | **4** | Plain language, no commands or file jargon shown, honest about time and about what the AI cannot do (images, ElevenLabs cost); the owner answered "não sei" ~22 times without the flow breaking; minor deduction for jargon slips and for asking a lay owner to define "promessa central" and "palavras que usa". |

**Overall — works well? YES, with reservations.** The installer ran end to end with a cooperative persona: correct math, correct handling of contradiction/consent/regulated-sector cases, exact final state (41 skills, 23 agents, 11 context files, clean root, no broken links or imports). What keeps it from a clean "yes": nothing is saved until the interview ends (F4), the parentheses-as-hints rule does not match the templates (F5), repeated questions and an optimistic duration (F11, F12), and template/formula gaps on the economics and on never-asked fields (F6, F7, F9).
