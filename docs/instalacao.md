# Instalação

A ideia é simples: você instala as skills **na pasta da sua empresa** — aquela onde ficam seus documentos e projetos — e, sempre que a IA trabalhar nessa pasta, todas as habilidades estarão lá.

## 1. Descompacte o ZIP

Em qualquer lugar (ex.: Downloads). A pasta `o-mapa-da-ia` é o pacote de instalação.

## 2. Rode o instalador

Abra o Terminal na pasta `o-mapa-da-ia` (no Mac: botão direito na pasta → "Novo Terminal na Pasta") e rode:

```bash
./scripts/install.sh
```

Ele pergunta duas coisas:

1. **Quais áreas instalar** — escolha pelos números (ex.: `2 3 6`) ou digite `tudo`. Instale só o que seu negócio usa; dá para adicionar mais depois.
2. **Onde instalar** — escolha a opção 1 e informe a pasta da sua empresa (dica: **arraste a pasta para a janela do Terminal** e dê Enter).

**Sem terminal:** abra o Claude Code na pasta `o-mapa-da-ia` e peça *"me ajude a instalar na pasta da minha empresa"*.

Direto por comando, sem perguntas:

```bash
./scripts/install.sh --pasta ~/MinhaEmpresa --pack marketing --pack documentos
./scripts/install.sh --pasta ~/MinhaEmpresa --all
```

## 3. Use — sempre na pasta da empresa

- **Claude Code** — abra a pasta da empresa e converse: *"escreva uma proposta em Word"*, *"monte o fluxo de caixa"* — a skill certa dispara sozinha.
- **Claude Cowork** — abra a pasta da empresa como área de trabalho. Alternativa pela interface: Personalizar → Skills → arraste as pastas desejadas de `skills/` (exige plano pago do Claude).
- **ChatGPT Work** — em Skills → Create → Upload, envie as pastas desejadas de `skills/`.
- **Codex e outros** — o conteúdo de cada `SKILL.md` funciona como instrução em qualquer ferramenta.

> Prefere que as skills valham em **qualquer** pasta do computador? Rode o instalador e escolha a opção 2 (ou use `--global`).

## Atualizações

Baixe o ZIP novo na área de membros e rode o instalador de novo apontando para a mesma pasta — as versões antigas são substituídas.

## Observações

- Skills marcadas com 🔑 no [CATALOGO.md](../CATALOGO.md) usam serviços externos com chave de API.
- Os sub-agents (pasta `agents/`) funcionam no Claude Code.
- No Windows, copie as pastas de `skills/` para `<pasta da empresa>\.claude\skills\` manualmente.
