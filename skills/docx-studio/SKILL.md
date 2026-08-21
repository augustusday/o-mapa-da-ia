---
name: docx-studio
description: Cria e edita documentos Word (.docx) de verdade — relatórios, contratos, propostas, ofícios, currículos — com formatação profissional, tabelas, imagens, cabeçalhos e sumário. Use quando o usuário pedir um "documento Word", ".docx", "relatório em Word", "contrato", "proposta comercial", "preencher modelo/template de documento", "converter markdown para Word" ou quiser extrair texto de um .docx existente. Word document creation and editing.
---

# DOCX Studio — Documentos Word profissionais

Você produz arquivos `.docx` reais usando Python. Nunca entregue "o texto para o usuário colar no Word": gere o arquivo pronto.

## Decisão inicial

| Situação | Caminho |
|---|---|
| Documento novo, estrutura livre | `python-docx` do zero (receitas abaixo) |
| Documento novo com identidade visual do usuário | Peça um .docx modelo e construa sobre ele (herda estilos) |
| Preencher modelo repetível (contrato, proposta com variáveis) | `docxtpl` (template Jinja2 dentro do Word) |
| Converter markdown/HTML já pronto em .docx | `pandoc arquivo.md -o saida.docx` |
| Ler/extrair texto de .docx existente | `python-docx` (parágrafos + tabelas) |
| Edição pesada preservando 100% da formatação | Editar o XML: .docx é um ZIP com `word/document.xml` |

## Setup

```bash
pip install python-docx docxtpl
```

## Documento novo — esqueleto padrão

```python
from docx import Document
from docx.shared import Pt, Cm, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH

doc = Document()

# Fonte-base do documento inteiro (estilo Normal)
normal = doc.styles["Normal"]
normal.font.name = "Calibri"
normal.font.size = Pt(11)

doc.add_heading("Título do Documento", level=0)
doc.add_heading("1. Introdução", level=1)
p = doc.add_paragraph("Texto corrido. ")
p.add_run("Trecho em negrito.").bold = True
p.add_run(" Trecho em itálico.").italic = True

doc.add_page_break()
doc.save("documento.docx")
```

Regras de qualidade:
- Use `add_heading` com níveis consistentes (0 = título da capa; 1, 2, 3 = seções) — é isso que gera navegação e sumário funcionais.
- Nunca "desenhe" formatação com espaços ou linhas vazias repetidas; use estilos, quebras de página e espaçamento de parágrafo (`p.paragraph_format.space_after = Pt(12)`).
- Datas, moeda e números no padrão brasileiro quando o documento for em pt-BR (R$ 1.234,56 · 21/08/2026).

## Tabelas

```python
tabela = doc.add_table(rows=1, cols=3, style="Light Grid Accent 1")
cab = tabela.rows[0].cells
for i, titulo in enumerate(["Item", "Qtd", "Valor"]):
    cab[i].text = titulo
    cab[i].paragraphs[0].runs[0].bold = True

for item, qtd, valor in dados:
    linha = tabela.add_row().cells
    linha[0].text = item
    linha[1].text = str(qtd)
    linha[2].text = f"R$ {valor:,.2f}".replace(",", "X").replace(".", ",").replace("X", ".")
```

Estilos de tabela embutidos úteis: `Table Grid` (bordas simples), `Light Grid Accent 1`, `Light List Accent 1`. O nome precisa existir no documento — em modelo do usuário, liste com `[s.name for s in doc.styles]`.

## Imagens, cabeçalho e rodapé

```python
from docx.shared import Inches

doc.add_picture("logo.png", width=Inches(2))

section = doc.sections[0]
section.header.paragraphs[0].text = "Empresa X — Confidencial"
section.footer.paragraphs[0].text = "www.empresa.com.br"
section.footer.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER
```

Orientação paisagem (o par largura/altura precisa ser trocado manualmente):

```python
from docx.enum.section import WD_ORIENT
section.orientation = WD_ORIENT.LANDSCAPE
section.page_width, section.page_height = section.page_height, section.page_width
```

## Sumário (Table of Contents)

`python-docx` não tem API de sumário; insira o campo TOC e o Word calcula ao abrir:

```python
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

par = doc.add_paragraph()
run = par.add_run()
fld = OxmlElement("w:fldSimple")
fld.set(qn("w:instr"), r'TOC \o "1-3" \h \z \u')
run._r.addnext(fld)
```

Avise o usuário: ao abrir, o Word pede para atualizar campos (F9) — é esperado.

## Modelos com variáveis (docxtpl)

No Word, escreva `{{ cliente }}`, `{{ valor_total }}`, `{% for item in itens %}` nas posições desejadas. Depois:

```python
from docxtpl import DocxTemplate
tpl = DocxTemplate("modelo.docx")
tpl.render({"cliente": "ACME Ltda", "valor_total": "R$ 12.000,00",
            "itens": [{"nome": "Consultoria", "qtd": 10}]})
tpl.save("contrato-acme.docx")
```

É o caminho certo para contratos e propostas em série: o modelo mantém a formatação do usuário intacta.

## Ler e editar documento existente

```python
doc = Document("existente.docx")
texto = "\n".join(p.text for p in doc.paragraphs)
for t in doc.tables:
    for linha in t.rows:
        print([c.text for c in linha.cells])

# Substituição preservando o estilo: altere o texto dos runs, não do parágrafo
for p in doc.paragraphs:
    for r in p.runs:
        if "{{ANO}}" in r.text:
            r.text = r.text.replace("{{ANO}}", "2026")
doc.save("existente-editado.docx")
```

Atenção: `p.text = "..."` apaga a formatação dos runs. Substitua run a run. Se o marcador estiver dividido entre runs (o Word fragmenta), normalize antes juntando os textos do parágrafo.

## Limitações que você deve conhecer

- `python-docx` **não renderiza** o documento: não há como "ver" o resultado por ele. Para conferir, converta para PDF e leia o PDF:
  `soffice --headless --convert-to pdf documento.docx` (LibreOffice).
- Gráficos nativos do Word não são suportados — gere o gráfico como imagem (matplotlib) e insira com `add_picture`.
- Controle de alterações (track changes) e comentários não são editáveis pela biblioteca.

## Checklist antes de entregar

1. O arquivo abre sem erro? (reabra com `Document("saida.docx")` — se corromper, lança exceção)
2. Títulos com níveis coerentes e sem pulos (1 → 3)?
3. Números/datas no padrão do idioma do documento?
4. Se pediu identidade visual: veio de modelo do usuário, não de estilo genérico?
5. Informe ao usuário o caminho do arquivo salvo e o que ele deve revisar (ex.: atualizar sumário com F9).
