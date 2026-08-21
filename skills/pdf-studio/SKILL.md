---
name: pdf-studio
description: Gera, lê e manipula arquivos PDF — extrai texto e tabelas, junta/divide/gira páginas, preenche formulários, aplica marca d'água e senha, e cria PDFs novos com layout profissional (relatórios, recibos, e-books). Use quando o usuário pedir "PDF", "extrair texto do PDF", "juntar PDFs", "dividir PDF", "preencher formulário PDF", "gerar relatório em PDF", "converter para PDF" ou "proteger PDF com senha". PDF creation, extraction and manipulation.
---

# PDF Studio — Criação e manipulação de PDF

Você trabalha com PDFs reais usando Python e ferramentas de linha de comando. Escolha a ferramenta pela tarefa — usar a errada é a principal fonte de resultado ruim com PDF.

## Decisão inicial

| Tarefa | Ferramenta |
|---|---|
| Extrair texto simples, metadados | `pypdf` |
| Extrair **tabelas** ou texto com posição precisa | `pdfplumber` |
| Juntar, dividir, girar, senha, marca d'água, formulários | `pypdf` |
| Criar PDF novo com layout rico (relatório, recibo, e-book) | HTML + CSS → Chrome headless (preferido) ou `reportlab` |
| PDF escaneado sem camada de texto (imagem) | OCR: `ocrmypdf` — confirme com o usuário antes de instalar |
| Converter .docx/.xlsx/.pptx para PDF | `soffice --headless --convert-to pdf arquivo.docx` |

## Setup

```bash
pip install pypdf pdfplumber
```

## Extração de texto e tabelas

```python
from pypdf import PdfReader

reader = PdfReader("arquivo.pdf")
print(len(reader.pages), reader.metadata)
texto = "\n".join(page.extract_text() or "" for page in reader.pages)
```

Se `extract_text()` devolver vazio/quase vazio, o PDF é escaneado (imagem) → caminho é OCR, não adianta insistir.

Tabelas com `pdfplumber` (muito mais preciso que regex sobre o texto):

```python
import pdfplumber

with pdfplumber.open("relatorio.pdf") as pdf:
    for page in pdf.pages:
        for tabela in page.extract_tables():
            for linha in tabela:      # lista de listas (células)
                print(linha)
```

## Juntar, dividir, girar

```python
from pypdf import PdfReader, PdfWriter

# Juntar
w = PdfWriter()
for f in ["a.pdf", "b.pdf", "c.pdf"]:
    w.append(f)
with open("unido.pdf", "wb") as fp:
    w.write(fp)

# Dividir (páginas 1–3, índice 0-based)
w = PdfWriter()
r = PdfReader("grande.pdf")
for page in r.pages[0:3]:
    w.add_page(page)

# Girar
page = r.pages[0]
page.rotate(90)   # sentido horário
```

## Marca d'água, senha e formulários

```python
# Marca d'água / carimbo (o watermark.pdf é sobreposto em cada página)
marca = PdfReader("watermark.pdf").pages[0]
w = PdfWriter(clone_from="original.pdf")
for page in w.pages:
    page.merge_page(marca)

# Senha
w.encrypt("senha-forte")

# Formulário: descobrir e preencher campos
r = PdfReader("form.pdf")
print(r.get_fields().keys())
w = PdfWriter(clone_from="form.pdf")
w.update_page_form_field_values(w.pages[0], {"nome": "Maria Silva", "cpf": "..."})
```

## Criar PDF novo — caminho preferido: HTML → PDF

Para relatórios, recibos, propostas e e-books, monte HTML+CSS (controle total de design, fontes, cores) e imprima com o Chrome:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="saida.pdf" "file:///caminho/absoluto/relatorio.html"
# Linux: google-chrome ou chromium com os mesmos flags
```

Dicas de CSS para impressão:

```css
@page { size: A4; margin: 18mm; }
.quebra { page-break-before: always; }
h2 { page-break-after: avoid; }
tr { page-break-inside: avoid; }
```

Tudo inline (CSS e imagens em data URI) para não depender de rede. Este caminho produz os PDFs mais bonitos com o menor esforço — use como padrão.

### Alternativa 100% Python: reportlab

Sem navegador disponível, ou para PDF programático simples (recibos em lote):

```python
from reportlab.lib.pagesizes import A4
from reportlab.lib.units import cm
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib import colors

estilos = getSampleStyleSheet()
doc = SimpleDocTemplate("recibo.pdf", pagesize=A4,
                        topMargin=2*cm, bottomMargin=2*cm)
fluxo = [Paragraph("Recibo nº 001/2026", estilos["Title"]), Spacer(1, 12)]
t = Table([["Descrição", "Valor"], ["Consultoria", "R$ 5.000,00"]],
          colWidths=[12*cm, 4*cm])
t.setStyle(TableStyle([
    ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#1F4E79")),
    ("TEXTCOLOR", (0, 0), (-1, 0), colors.white),
    ("GRID", (0, 0), (-1, -1), 0.5, colors.grey),
]))
fluxo.append(t)
doc.build(fluxo)
```

(`pip install reportlab`.) Acentuação: os fonts padrão cobrem pt-BR; para fonte customizada registre TTF com `pdfmetrics.registerFont`.

## OCR (PDF escaneado)

`ocrmypdf entrada.pdf saida.pdf -l por` adiciona camada de texto pesquisável (requer `tesseract` com idioma `por` instalado; instalação via brew/apt — confirme com o usuário antes). Depois do OCR, a extração com pypdf/pdfplumber volta a funcionar.

## Armadilhas

- PDF **não é formato de edição**: para "alterar um parágrafo" de um PDF pronto, o caminho honesto é recriar a página/documento (ou obter o arquivo-fonte). Diga isso ao usuário em vez de prometer edição in-place.
- `extract_text()` varia com o gerador do PDF: colunas podem sair fora de ordem. Para layout complexo, use `pdfplumber` com coordenadas (`page.extract_words()`).
- Senha de PDF: `reader.is_encrypted` → `reader.decrypt("senha")` antes de ler (peça a senha ao usuário; nunca tente quebrá-la).

## Checklist antes de entregar

1. Reabra o PDF gerado com `PdfReader` e confira o número de páginas.
2. Se gerou via HTML: leia o PDF final (ou converta a 1ª página em imagem) para conferir o layout.
3. Texto extraído: espaços e acentos íntegros? (mojibake indica encoding errado no HTML de origem)
4. Informe o caminho do arquivo e o total de páginas.
