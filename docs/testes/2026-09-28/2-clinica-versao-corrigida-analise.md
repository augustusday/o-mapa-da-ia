# Análise A2 — reteste da entrevista (persona Dra. Carla Mendes, Clínica Sorriso Vivo)

Análise produzida pelo agente que executou o teste (o arquivo não pôde ser gravado por ele; o conteúdo foi transcrito aqui). A transcrição literal está em `2-clinica-versao-corrigida-transcricao.md`. Versão testada: a corrigida após o primeiro teste (antes dos ajustes finais listados no relatório).

Convenção de contagem de "respostas esperadas": pergunta única com alternativas ou exemplos = 1; dois assuntos ligados por "e" = 2.

## 1. Métricas

| Rodada | Msgs IA | Respostas esperadas (por msg) | Perguntas numeradas | Palavras IA | Turnos dona |
|---|---|---|---|---|---|
| 0 pesquisa prévia | 1 | 4 (4) | 4 | 188 | 1 |
| 1 Empresa | 3 | 17 (6+5+6) | 15 | 373 | 3 |
| 2 Ofertas e economia | 4 | 24 (6+6+6+6) | 21 | 513 | 4 |
| 3 Público | 3 | 17 (6+6+5) | 16 | 425 | 3 |
| 4 Marca e tom | 3 | 18 (6+6+6) | 18 | 382 | 3 |
| 5 Objetivos | 2 | 12 (6+6) | 11 | 326 | 2 |
| 6 Provas e materiais | 2 | 12 (6+6) | 12 | 269 | 2 |
| 7 Mídia paga | 4 | 21 (6+6+6+3) | 21 | 497 | 4 |
| **Total entrevista (R0–R7)** | **22** | **125** | **118** | **2.973** | **22** (dona: 1.221 palavras) |
| Etapa 2 (fechamento) | 1 | 5 | 5 | 288 | 1 |
| Etapa 4 (ferramentas) | 2 | 4 | 4 | 289 | 2 |
| Etapa 6 (encerramento) | 1 | 0 | 0 | 261 | 1 |
| **Total do fluxo** | **26** | **134** | **127** | **3.811** | **26** (dona: 1.294 palavras) |

Resumos de abertura: todos ≤ 40 palavras (máx. 37). Tempo estimado do fluxo todo: 55 a 65 min (R0–R5 ≈ 37 min; R6–R7 ≈ 14 min; Etapas 2 a 6 com instalação ≈ 10 min).

## 2. Verificação das correções

- (a) **PASS.** `_setup/progresso.md` criado logo após a primeira resposta e reescrito a cada rodada; snapshot de disco por rodada mostra os arquivos certos (R1 empresa; R2 +ofertas, economia; R3 +publico-alvo; R4 +tom-de-voz, identidade-visual; R5 +objetivos; R6 +provas-e-ativos e `materiais/`; R7 +midia-paga; Etapa 2 = 11 arquivos).
- (b) **PASS.** Diff real dos modelos ANTES de apagar `_setup/`: 184 linhas conferidas, 0 perdas. Nenhum `<!--` restante. Íntegros: "(CPA)", "Contas e acessos (nunca registrar senhas ou tokens)", "Margem (% do preço que sobra…)".
- (c) **PASS (3 ressalvas leves).** Proibições perguntadas só na R1; depois só confirmações. Conteúdo só em `empresa.md`; os demais apontam para lá. Ressalva: uma regra nova dita na R5 ("nunca usar imagem de paciente") colidiu com a da R1 — tratada na conferência da Etapa 2.
- (d) **PASS.** Perguntou e não soube = `a confirmar` em texto simples, sem crases; em branco só o que não foi perguntado.
- (e) **PASS.** "Promessa central", "palavras que usa" e "marca em 3 palavras": a IA propôs opções A/B/C e a dona escolheu/corrigiu; nenhuma pergunta aberta repetida.
- (f) **PASS parcial.** Glossário aplicado (ticket médio, margem, ponto de equilíbrio, ROAS, funil, conversão, pixel/API, Business Manager, campanha pausada). Sem glosa: "hex", "Meta Business Suite", "briefings", "mix de tratamentos".
- (g) **PASS (com convenção).** Máximo 6 respostas esperadas em todas as 26 mensagens; em leitura estrita, três mensagens estourariam (listas de itens dentro de uma pergunta).
- (h) **PASS (1 ressalva).** Meta × orçamento na R5 (R$ 2.400 ÷ 40 = R$ 60 por avaliação, abaixo do limite de R$ 588); resultado atual × ponto de equilíbrio na R7 (R$ 75 por contato); nome e tratamento da dona na R1.
- (i) **PASS.** 2.800 × 3.000: perguntou qual vale e de onde vem; ela não soube; os dois foram registrados com a fonte, `a confirmar`, "não usar em anúncios até a confirmação".
- (j) **PASS.** Conferência entre rodadas em uma única mensagem na Etapa 2 (4 itens + 5 pendências com quem resolve).
- (k) **PASS.** Guias lidos antes de perguntar; ao ouvir "acho que tenho um Business Manager, mas não sei", ofereceu conferir junto; ela adiou; registrado em Pendentes.
- (l) **PASS.** Pasta `materiais/` oferecida, aceita e criada.
- (m) **PASS.** Etapa 6 repete as 3 pendências principais com quem resolve cada uma.
- (n) **PASS.** Saída técnica do script não foi repassada à dona.
- (o) **PASS.** Raiz: `.claude`, `AGENTS.md`, `CLAUDE.md`, `contexto`, `materiais`. 41 skills, 23 agents, 11 arquivos de contexto; TERCEIROS+LICENSE+CATALOGO em `.claude/` (66 links, 0 quebrados); nenhum `[NOME…]` restante; 10 imports `@contexto/...` resolvem.

## 3. Cobertura (contagens)

144 unidades (campos com rótulo, seções livres, células) em 9 arquivos: 91 preenchidas; 27 com dado parcial + `a confirmar`; 23 que a dona não soube (`a confirmar`); 3 nunca perguntadas (em branco). `provas-e-ativos.md` é o mais incompleto; `objetivos.md`, `tom-de-voz.md` e `ofertas.md` ficaram praticamente completos.

Nenhum fato inventado. Itens a vigiar: (1) "O que a IA nunca deve fazer em contas…" redigido por síntese; (2) ordem de prioridade das plataformas = ordem em que foram citadas; (3) "Poppins" marcado `a confirmar` (a dona disse "acho que é"); (4) "Pacientes: não aparecem" inferido da falta de autorização; (5) nota "(sem promessa de resultado clínico)" acrescentada pela IA; (6) "Onde somos melhores" repetido nas 3 linhas. Números calculados pela IA sempre marcados como estimativa.

## 4. Achados novos (15) e tratamento

1. Orçamento de mensagens: prometia "15 a 20", real 22 → **corrigido** (promessa "20 a 25"; rodada pode ter 2 a 4 mensagens).
2. Sem espaço para confirmar contas no limite de 6 → **corrigido** (confirmações de cálculo e avisos não contam).
3. Conferência da R5 dependia do teto perguntado depois → **corrigido** (orçamento e teto agora na R5, conferência só depois deles).
4. Limite do resumo × avisos obrigatórios → **corrigido** (limite vale só para o parágrafo de resumo).
5. Regra de contradição só cobria números → **corrigido** ("números ou regras que se contradizem": vale a mais restritiva até confirmar).
6. Dois lugares para o mesmo fato (site/WhatsApp; orçamento × teto) → **corrigido** (quadro "onde cada fato mora" e modelos ajustados).
7. AGENTS-final com gênero fixo ("trate-o") → **corrigido** (texto neutro).
8. Glossário incompleto/em conflito ("briefings") → **corrigido** (hex, Meta Business Suite, Google Ads, GA4 e 4.3 reescrito).
9. Item de lista não citado virava `a confirmar` → **corrigido** ("não citou").
10. "materiais/ apenas se o dono pediu" → **corrigido** ("aceitou ou pediu").
11. Comentário HTML permanecia em `ferramentas.md` → **corrigido** (apagar ao copiar cada modelo).
12. "Primeira resposta" ambíguo → **corrigido**.
13. Contagem de respostas indefinida → **corrigido** (alternativas = 1; assuntos distintos = 2+).
14. Faltava comparar custo atual × custo exigido pela meta → **corrigido** (R7).
15. Oferta duplicada de conferir o Business Manager → **corrigido** (R7 só anota; Etapa 4.2 oferece).

## 5. Veredito do agente

Notas (1–5): clareza 4; tamanho e cansaço 3; completude 5; fidelidade 4; adequação a dono leigo 4. Funciona bem? **Sim, com ressalvas de tamanho**: fluxo seguido do começo ao fim sem impasse e entrega final aprovada em todas as verificações. O cansaço vem do número de mensagens (22 contra as "15 a 20" prometidas) e das rodadas 2, 3 e 7.
