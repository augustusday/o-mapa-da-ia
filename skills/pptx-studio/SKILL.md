---
name: pptx-studio
description: Cria e edita apresentações PowerPoint (.pptx) reais — decks comerciais, aulas, relatórios executivos, pitches — com layout 16:9, paleta consistente, gráficos e notas do apresentador. Use quando o usuário pedir "apresentação", "PowerPoint", "slides", ".pptx", "deck", "pitch deck", "transformar este conteúdo em slides" ou quiser editar/preencher um modelo de apresentação existente. PowerPoint presentation creation and editing.
---

# PPTX Studio — Apresentações PowerPoint profissionais

Você produz arquivos `.pptx` reais usando Python (`python-pptx`). A régua: cada slide com uma ideia só, texto enxuto, visual consistente — nunca "parágrafos colados em slides".

## Decisão inicial

| Situação | Caminho |
|---|---|
| Deck novo, sem identidade visual definida | Construir do zero em 16:9 com paleta própria (abaixo) |
| Usuário tem template da empresa (.pptx) | **Sempre preferir**: abrir o template e usar os layouts dele |
| Editar/atualizar deck existente | Abrir e alterar textos run a run (preserva formatação) |
| Muitos dados/gráficos | Gráfico nativo para dados simples; matplotlib como imagem para visual elaborado |

## Setup

```bash
pip install python-pptx
```

## Antes de escrever qualquer código: o roteiro

Monte a estrutura narrativa primeiro (em texto, aprovável pelo usuário se a tarefa for grande):

1. Capa → 2. Contexto/problema → 3–N. Um ponto por slide → N+1. Síntese/próximos passos.

Limites práticos por slide: título ≤ 8 palavras; ≤ 5 bullets; bullet ≤ 12 palavras. Conteúdo que não couber vira nota do apresentador — não slide lotado.

## Deck do zero — esqueleto 16:9

```python
from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

PRIMARIA = RGBColor(0x1F, 0x4E, 0x79)
CINZA    = RGBColor(0x40, 0x40, 0x40)
FONTE    = "Calibri"

prs = Presentation()
prs.slide_width  = Inches(13.333)   # 16:9
prs.slide_height = Inches(7.5)

BRANCO = prs.slide_layouts[6]       # layout em branco: controle total

def caixa(slide, texto, x, y, w, h, tam, cor=CINZA, negrito=False):
    tb = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    tf = tb.text_frame
    tf.word_wrap = True
    p = tf.paragraphs[0]
    r = p.add_run(); r.text = texto
    r.font.name = FONTE; r.font.size = Pt(tam)
    r.font.color.rgb = cor; r.font.bold = negrito
    return tf

# Capa
slide = prs.slides.add_slide(BRANCO)
caixa(slide, "Título da Apresentação", 1, 2.6, 11.3, 1.2, 44, PRIMARIA, True)
caixa(slide, "Subtítulo · Agosto 2026", 1, 3.9, 11.3, 0.8, 20)

# Slide de conteúdo com bullets
slide = prs.slides.add_slide(BRANCO)
caixa(slide, "Um ponto por slide", 0.8, 0.5, 11.7, 1.0, 32, PRIMARIA, True)
tf = caixa(slide, "Primeiro bullet", 0.8, 1.8, 11.7, 4.5, 20)
for texto in ["Segundo bullet", "Terceiro bullet"]:
    p = tf.add_paragraph()
    r = p.add_run(); r.text = texto
    r.font.name = FONTE; r.font.size = Pt(20); r.font.color.rgb = CINZA
    p.space_before = Pt(12)

# Notas do apresentador
slide.notes_slide.notes_text_frame.text = "Contexto e argumento completo deste slide."

prs.save("apresentacao.pptx")
```

Consistência é o que separa amador de profissional: defina paleta (2–3 cores), fonte e posições **uma vez** e reutilize em todos os slides via funções auxiliares.

## Usando o template do usuário (caminho preferido)

```python
prs = Presentation("template-empresa.pptx")
for i, layout in enumerate(prs.slide_layouts):
    print(i, layout.name, [ph.placeholder_format.idx for ph in layout.placeholders])

slide = prs.slides.add_slide(prs.slide_layouts[1])
slide.placeholders[0].text = "Título no estilo da empresa"   # idx 0 = título
corpo = slide.placeholders[1].text_frame                     # idx varia por layout!
corpo.text = "Primeiro bullet"
p = corpo.add_paragraph(); p.text = "Segundo bullet"; p.level = 1
```

O índice dos placeholders **varia por layout** — sempre inspecione antes. Texto inserido em placeholder herda o estilo do template automaticamente (não force fonte/cor por cima).

## Imagens e gráficos

```python
slide.shapes.add_picture("grafico.png", Inches(1), Inches(1.6), width=Inches(11))
```

Gráfico nativo (editável pelo usuário no PowerPoint):

```python
from pptx.chart.data import CategoryChartData
from pptx.enum.chart import XL_CHART_TYPE

dados = CategoryChartData()
dados.categories = ["Jan", "Fev", "Mar"]
dados.add_series("Receita", (95, 120, 150))
slide.shapes.add_chart(XL_CHART_TYPE.COLUMN_CLUSTERED,
                       Inches(1), Inches(1.6), Inches(11), Inches(5), dados)
```

Regra: dado simples (barras, linhas, pizza) → gráfico nativo; visual customizado → matplotlib salvo como PNG (200 dpi) e inserido como imagem.

## Editar deck existente preservando o visual

```python
prs = Presentation("deck.pptx")
for slide in prs.slides:
    for shape in slide.shapes:
        if not shape.has_text_frame:
            continue
        for p in shape.text_frame.paragraphs:
            for r in p.runs:
                if "2025" in r.text:
                    r.text = r.text.replace("2025", "2026")
prs.save("deck-atualizado.pptx")
```

Como no Word: altere o texto **dos runs**; sobrescrever `shape.text_frame.text` apaga a formatação.

## Limitações que você deve conhecer

- `python-pptx` não renderiza. Para conferir o visual, converta e olhe:
  `soffice --headless --convert-to pdf apresentacao.pptx`.
- Não há API para reordenar ou excluir slides (exige manipular o XML) — gere na ordem certa desde o início.
- Transições e animações não são suportadas — não prometa isso ao usuário.

## Checklist antes de entregar

1. Reabra com `Presentation("saida.pptx")` para validar o arquivo.
2. Todos os slides na mesma paleta/fonte? Títulos na mesma posição?
3. Nenhum slide com parede de texto (estourou o limite → virou nota do apresentador)?
4. 16:9 confirmado (ou o tamanho do template do usuário)?
5. Informe o caminho do arquivo e o número de slides gerados.
