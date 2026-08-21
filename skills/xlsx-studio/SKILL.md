---
name: xlsx-studio
description: Cria e edita planilhas Excel (.xlsx) reais — relatórios financeiros, dashboards, controles, orçamentos — com fórmulas, formatação condicional, gráficos, filtros e congelamento de painéis. Use quando o usuário pedir "planilha", "Excel", ".xlsx", "spreadsheet", "orçamento", "controle financeiro", "exportar dados para Excel", "ler uma planilha" ou "juntar/analisar planilhas". Excel spreadsheet creation and editing.
---

# XLSX Studio — Planilhas Excel profissionais

Você produz arquivos `.xlsx` reais usando Python. A régua de qualidade: a planilha entregue deve parecer feita por um analista experiente — formatada, com fórmulas vivas, pronta para uso — e não um despejo de dados.

## Decisão inicial

| Situação | Caminho |
|---|---|
| Planilha nova (relatório, controle, orçamento) | `openpyxl` (receitas abaixo) |
| Dados tabulares vindos de análise/CSV/API | `pandas` + `to_excel`, depois `openpyxl` para formatar |
| Ler/editar planilha existente | `openpyxl.load_workbook` |
| Volume muito grande (centenas de milhares de linhas) | `openpyxl` em `write_only=True` ou pandas |

## Setup

```bash
pip install openpyxl pandas
```

## Princípios de uma planilha bem-feita

1. **Fórmulas vivas, não valores calculados.** Se o usuário vai mexer nos dados, totais devem ser `=SUM(...)`, não números fixos calculados em Python.
2. **Cabeçalho formatado + painel congelado + filtro.** Toda tabela de dados merece os três.
3. **Formato de número certo por coluna**: moeda, percentual, data. Nunca texto que parece número.
4. **Uma aba por assunto**, nomes de aba claros (`Resumo`, `Lançamentos`, `Parâmetros`).

## Esqueleto padrão

```python
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

wb = Workbook()
ws = wb.active
ws.title = "Lançamentos"

colunas = ["Data", "Descrição", "Categoria", "Valor"]
ws.append(colunas)

# Cabeçalho: negrito branco sobre fundo escuro
fundo = PatternFill("solid", fgColor="1F4E79")
for cel in ws[1]:
    cel.font = Font(bold=True, color="FFFFFF")
    cel.fill = fundo
    cel.alignment = Alignment(horizontal="center")

for linha in dados:            # ex.: [date(2026,8,1), "Servidor", "Infra", 1234.56]
    ws.append(linha)

# Formatos por coluna (moeda brasileira e data)
for cel in ws["D"][1:]:
    cel.number_format = 'R$ #,##0.00'
for cel in ws["A"][1:]:
    cel.number_format = "DD/MM/YYYY"

# Total com fórmula viva
ultima = ws.max_row
ws.cell(row=ultima + 1, column=3, value="Total").font = Font(bold=True)
ws.cell(row=ultima + 1, column=4, value=f"=SUM(D2:D{ultima})").font = Font(bold=True)
ws.cell(row=ultima + 1, column=4).number_format = 'R$ #,##0.00'

# Painel congelado, filtro e larguras
ws.freeze_panes = "A2"
ws.auto_filter.ref = ws.dimensions
for i, largura in enumerate([12, 40, 18, 14], start=1):
    ws.column_dimensions[get_column_letter(i)].width = largura

wb.save("controle.xlsx")
```

Detalhes que importam:
- Células são 1-indexadas: `ws.cell(row=1, column=1)` é A1.
- Datas: grave `datetime`/`date` reais + `number_format` — nunca strings "01/08/2026".
- Fórmulas são strings começando com `=`, sempre com nomes de função em inglês e A1 (`=SUM`, `=IF`, `=VLOOKUP`); o Excel exibe traduzido.

## Formatação condicional

```python
from openpyxl.formatting.rule import ColorScaleRule, CellIsRule

# Escala de cor (verde → vermelho) numa faixa
ws.conditional_formatting.add(
    f"D2:D{ultima}",
    ColorScaleRule(start_type="min", start_color="63BE7B",
                   end_type="max", end_color="F8696B"))

# Destacar negativos
ws.conditional_formatting.add(
    f"D2:D{ultima}",
    CellIsRule(operator="lessThan", formula=["0"],
               font=Font(color="9C0006"), fill=PatternFill("solid", fgColor="FFC7CE")))
```

## Tabela nomeada (visual de "tabela do Excel")

```python
from openpyxl.worksheet.table import Table, TableStyleInfo

tab = Table(displayName="Lancamentos", ref=f"A1:D{ultima}")
tab.tableStyleInfo = TableStyleInfo(name="TableStyleMedium9", showRowStripes=True)
ws.add_table(tab)
```

`displayName` não pode ter espaço nem repetir no arquivo. Não aplique tabela e auto_filter na mesma faixa (a tabela já tem filtro).

## Gráficos

```python
from openpyxl.chart import BarChart, LineChart, PieChart, Reference

graf = BarChart()
graf.title = "Gastos por mês"
graf.y_axis.title = "R$"
dados_ref = Reference(ws, min_col=4, min_row=1, max_row=ultima)   # inclui cabeçalho
cats = Reference(ws, min_col=1, min_row=2, max_row=ultima)
graf.add_data(dados_ref, titles_from_data=True)
graf.set_categories(cats)
ws.add_chart(graf, "F2")   # célula-âncora
```

## Ler planilha existente

```python
from openpyxl import load_workbook

wb = load_workbook("dados.xlsx", data_only=True)   # data_only: valores em vez de fórmulas
ws = wb["Lançamentos"]
for linha in ws.iter_rows(min_row=2, values_only=True):
    ...
```

Armadilha clássica: `data_only=True` só devolve o valor da fórmula se o arquivo foi salvo por Excel/LibreOffice antes (o valor fica em cache). Arquivo recém-gerado por openpyxl devolve `None` nas células de fórmula. openpyxl **não calcula fórmulas** — quem calcula é o Excel ao abrir.

Editar preservando o resto: abra **sem** `data_only` (senão as fórmulas viram valores ao salvar), altere e salve. Imagens e gráficos existentes podem se perder ao regravar — avise o usuário quando o arquivo original tiver elementos gráficos.

## Verificação antes de entregar

1. Reabra com `load_workbook` — se corromper, lança exceção.
2. Confira `ws.max_row`/`ws.max_column` contra o esperado.
3. Nada de "number stored as text": valores numéricos gravados como número.
4. Informe o caminho do arquivo e diga que os valores de fórmulas aparecem ao abrir no Excel/LibreOffice.
