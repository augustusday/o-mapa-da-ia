# Instalação manual

O caminho recomendado é o **setup guiado por IA** (abrir a pasta na IA e dizer "Instale meu setup"). Este documento cobre a instalação manual — para quem prefere instalar as skills por conta própria, sem a entrevista e sem os arquivos de contexto.

A ideia é simples: você instala as skills **na pasta da sua empresa** — aquela onde ficam seus documentos e projetos — e, sempre que a IA trabalhar nessa pasta, todas as habilidades estarão lá.

## 1. Descompacte o ZIP

Em qualquer lugar (ex.: Downloads). A pasta `o-mapa-da-ia` é o pacote de instalação (as skills ficam dentro de `_setup/`).

## 2. Rode o instalador

**macOS / Linux** — abra o Terminal na pasta `o-mapa-da-ia/_setup` (no Mac: botão direito na pasta → "Novo Terminal na Pasta") e rode:

```bash
./scripts/install.sh
```

**Windows** — abra o PowerShell na pasta `o-mapa-da-ia\_setup` (na pasta: Shift + botão direito → "Abrir janela do PowerShell aqui") e rode:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

Ele pergunta duas coisas:

1. **Quais áreas instalar** — `ads` (tráfego pago, com os 23 sub-agents), `marketing` (apoio: copy, redes sociais, pesquisa, conversão), `video` (editor de vídeo) e `conexoes` (guia do Meta Ads). Escolha pelos números (ex.: `1 2`) ou digite `tudo`.
2. **Onde instalar** — escolha a opção 1 e informe a pasta da sua empresa (dica: **arraste a pasta para a janela do Terminal** e dê Enter).

Direto por comando, sem perguntas:

```bash
./scripts/install.sh --pasta ~/MinhaEmpresa --all
./scripts/install.sh --pasta ~/MinhaEmpresa --pack ads --pack conexoes
```

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Pasta "C:\Users\Maria\MinhaEmpresa" -Todos
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Pasta "C:\Users\Maria\MinhaEmpresa" -Pack ads,conexoes
```

## 3. Prepare as ferramentas

- **Editor de vídeo (`video-use`):** precisa de Python (via `uv`), `ffmpeg` completo (com suporte a legendas) e uma chave do ElevenLabs. Peça à IA: *"prepare o editor de vídeo"* — ela segue `.claude/skills/video-use/install.md`.
- **Meta Ads:** peça à IA: *"conecte o meu Meta Ads"* — ela segue a skill `meta-ads-mcp` (adicionar o conector `https://mcp.facebook.com/ads`, fazer o login e definir as regras de segurança na Meta).

## 4. Use — sempre na pasta da empresa

- **Claude Code** — abra a pasta da empresa e converse: *"faça um diagnóstico da minha conta de anúncios"*, *"edite esses vídeos em um anúncio vertical"* — a skill certa dispara sozinha.
- **Claude Cowork** — abra a pasta da empresa como área de trabalho. Alternativa pela interface: Personalizar → Skills → arraste as pastas desejadas de `skills/` (exige plano pago do Claude). O editor de vídeo precisa executar programas no computador; use o Claude Code para essa parte.
- **Codex e outros** — o conteúdo de cada `SKILL.md` funciona como instrução em qualquer ferramenta.

> Prefere que as skills valham em **qualquer** pasta do computador? Rode o instalador e escolha a opção 2 (ou use `--global`, no Windows `-Global`).

## Atualizações

Baixe o ZIP novo na área de membros e rode o instalador de novo apontando para a mesma pasta — as versões antigas são substituídas. Isso não apaga o seu `contexto/`, e o instalador preserva a chave (`.env`) e o ambiente Python (`.venv`) que já estiverem dentro da pasta da skill `video-use`.

## Observações

- Skills marcadas com 🔑 no [CATALOGO.md](../CATALOGO.md) precisam de uma conta, chave ou conexão externa.
- Os sub-agents (pasta `agents/`) funcionam no Claude Code.
- No Windows, use o setup guiado por IA; se for manual, copie as pastas de `skills/` para `<pasta da empresa>\.claude\skills\` (inclusive arquivos ocultos).
