---
name: video-use-install
description: First-time setup of video-use inside the O Mapa da IA folder — Python deps, ffmpeg and the ElevenLabs API key. Read only when something is missing; daily editing is in SKILL.md.
---

# video-use — setup (O Mapa da IA)

> Adapted from the upstream `install.md` (browser-use/video-use, MIT). Upstream clones the repo to `~/Developer` and symlinks it; in this distribution the skill already lives in the buyer's own folder, so those steps were removed.

Use this file only for the first setup or when a check from `SKILL.md § Setup` fails. For daily editing, read `SKILL.md`, and always read `helpers/` — that is where the scripts live.

## Who you are talking to

The user is a business owner, usually not technical. Speak simple Portuguese, no jargon. Do everything yourself; only stop for things you cannot do:

- a command that needs the user's computer password or admin rights (tell them exactly what will be asked and why);
- the ElevenLabs API key (they must create it and paste it);
- installing Homebrew / winget when the machine has neither.

Never show raw commands unless the user asks. Never echo the API key back.

## What must exist

1. **Python environment** with the helpers' dependencies (`requests`, `pillow`, `numpy`), created by `uv` inside this skill folder.
2. **`ffmpeg` and `ffprobe`** on the PATH, with the `subtitles` filter (libass — burns the captions) and the `zscale` filter (converts HDR iPhone clips to normal colours). The regular Homebrew `ffmpeg` has neither; step 4 says what to install and step 6 checks it.
3. **An ElevenLabs API key** in `.env` at the root of this skill folder (transcription — Scribe — runs on ElevenLabs).
4. *(Optional, only when an animation needs it)* Node.js 22+ for HyperFrames, and `yt-dlp` to pull footage from a URL.

`<skill dir>` below means the folder that contains this file (`<company folder>/.claude/skills/video-use/`).

## Steps

### 1. Detect the system

Detect the system from your own environment: macOS (`uname -s` = `Darwin`), Windows (PowerShell: `$env:OS` = `Windows_NT`; this skill works the same on both) or Linux. On Windows use PowerShell and `winget`; every command below has a Windows variant. Check what is already installed before installing anything: `uv --version`, `ffmpeg -version`, `ffprobe -version`.

**Windows — PATH after `winget`:** a program installed by `winget` only appears on the PATH of *new* terminal windows, so in the shell you are already using `uv` or `ffmpeg` will still look missing. Refresh the PATH in place before checking again:

```powershell
$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
```

(If it is still not found, ask the user to open a new window and say "continue".)

### 2. Install `uv` (if missing)

`uv` is the tool that creates the Python environment. Never use `curl … | sh` style installers — use a package manager:

```bash
# macOS
brew install uv
# Windows (PowerShell)
winget install --id=astral-sh.uv -e
# Linux — Debian / Ubuntu (pipx from apt; do not use `pip install --user`, recent releases block it)
sudo apt-get update && sudo apt-get install -y pipx && pipx ensurepath && pipx install uv
# Linux — other distros: the distro package if there is one (Fedora: sudo dnf install uv, Arch: sudo pacman -S uv), else pipx
```

On Debian/Ubuntu, `pip install --user` fails with "externally-managed-environment" (PEP 668) — that is why pipx is used. After `pipx ensurepath`, a new terminal may be needed for `uv` to be found.

If the machine has no Homebrew (macOS) or no winget (Windows), ask the user to install it from the official site (brew.sh / Microsoft Store "App Installer") and wait.

### 3. Create the Python environment

```bash
uv sync --project "<skill dir>"
```

`uv` picks a suitable Python (3.10 or newer) and downloads one by itself if the machine has none. `uv.lock` in this folder pins the exact package versions that were tested, and every dependency ships as a ready-made wheel, so nothing has to be compiled. If `uv sync` fails anyway, say so and try `uv sync --python 3.12`.

From now on, run every helper through this environment:

```bash
uv run --project "<skill dir>" python "<skill dir>/helpers/<name>.py" ...
```

### 4. Install ffmpeg (if missing)

```bash
# macOS — the FULL build (not plain `ffmpeg`, see below)
brew install ffmpeg-full
brew unlink ffmpeg 2>/dev/null; brew link --force ffmpeg-full
# Windows (PowerShell) — Gyan.FFmpeg is the full build; do not use the "Essentials" package
winget install --id=Gyan.FFmpeg -e
# Debian / Ubuntu
sudo apt-get update && sudo apt-get install -y ffmpeg
```

Why `ffmpeg-full` on macOS: the regular Homebrew `ffmpeg` is a slim build without libass (no `subtitles` filter, so every captioned render fails) and without zimg (no `zscale` filter, so HDR clips — iPhones record HDR by default — fail). `ffmpeg-full` is a separate, bigger formula (a few minutes to install) and is keg-only, which is why it is force-linked. Tell the user it may take a while.

`sudo`/admin prompts: tell the user the exact command and wait; never invent a password. Any modern ffmpeg (≥ 4.x) works as long as it passes the filter check in step 6. `yt-dlp` is optional — install it lazily the first time the user asks to pull footage from a link.

### 5. ElevenLabs API key

Scribe (ElevenLabs) does all the transcription. Without a key nothing transcribes. **Transcription consumes credits from the user's ElevenLabs account** — say this in one plain sentence before the first transcription, never during setup verification.

1. Check, in this order, and stop at the first hit:

    ```bash
    [ -n "$ELEVENLABS_API_KEY" ] && echo "env"
    grep -q '^ELEVENLABS_API_KEY=..' "<skill dir>/.env" 2>/dev/null && echo "dotenv"
    ```

    PowerShell (Windows):

    ```powershell
    if ($env:ELEVENLABS_API_KEY) { "env" }
    if (Select-String -Path "<skill dir>\.env" -Pattern '^ELEVENLABS_API_KEY=..' -Quiet -ErrorAction SilentlyContinue) { "dotenv" }
    ```

2. If neither is set, ask exactly once, in Portuguese:

    > Para transcrever a fala dos seus vídeos eu uso o ElevenLabs. Crie uma conta em elevenlabs.io, vá em Configurações → Chaves de API, crie uma chave e cole aqui. (A transcrição gasta créditos da sua conta ElevenLabs.) Eu guardo a chave só no seu computador, dentro da pasta desta skill.

    When the user pastes it, write it to `<skill dir>/.env` without printing it back:

    ```bash
    printf 'ELEVENLABS_API_KEY=%s\n' "$KEY" > "<skill dir>/.env"
    chmod 600 "<skill dir>/.env"
    ```

    PowerShell (Windows) — written as UTF-8 without BOM, readable only by the current user:

    ```powershell
    [System.IO.File]::WriteAllText("<skill dir>\.env", "ELEVENLABS_API_KEY=$KEY`n", (New-Object System.Text.UTF8Encoding $false))
    icacls "<skill dir>\.env" /inheritance:r /grant:r "$($env:USERNAME):(R,W)" | Out-Null
    ```

    Never put the key in the company context files, in `ferramentas.md`, or in any chat summary. If the user's key is restricted by scope, it needs the speech-to-text permission enabled.

3. Cheap sanity check (does not spend credits):

    ```bash
    curl -s -o /dev/null -w '%{http_code}\n' \
      -H "xi-api-key: $(sed -n 's/^ELEVENLABS_API_KEY=//p' "<skill dir>/.env")" \
      https://api.elevenlabs.io/v1/user
    ```

    PowerShell (Windows) — `curl.exe`, not `curl` (in Windows PowerShell 5.1 `curl` is an alias of another command):

    ```powershell
    $k = (Get-Content "<skill dir>\.env" | Where-Object { $_ -like 'ELEVENLABS_API_KEY=*' }) -replace '^ELEVENLABS_API_KEY=',''
    curl.exe -s -o NUL -w '%{http_code}\n' -H "xi-api-key: $k" https://api.elevenlabs.io/v1/user
    ```

    `200` = works. `401` = wrong/expired key (or a restricted key without user-read permission): ask once more and stop. Anything else (network, 5xx): move on and verify during the first real transcription.

### 6. Verify end to end

Run one real thing that proves the pipeline is wired without spending credits:

```bash
uv run --project "<skill dir>" python "<skill dir>/helpers/timeline_view.py" --help >/dev/null && echo "helpers OK"
ffprobe -version | head -1
ffmpeg -hide_banner -filters | grep -E "^ [T.][S.][C.] (subtitles|zscale) "
```

The last command must print **two** lines (one for `subtitles`, one for `zscale`). PowerShell equivalents:

```powershell
uv run --project "<skill dir>" python "<skill dir>/helpers/timeline_view.py" --help | Out-Null; if ($LASTEXITCODE -eq 0) { "helpers OK" }
ffprobe -version | Select-Object -First 1
ffmpeg -hide_banner -filters | Select-String -Pattern '^ [T.][S.][C.] (subtitles|zscale) '
```

If fewer than two lines appear, this ffmpeg is the slim build: captions and HDR clips would fail. Do not go on. macOS: install `ffmpeg-full` and force-link it as in step 4 (open a new terminal, or run `hash -r`, and check again). Windows: make sure the package is `Gyan.FFmpeg` (full), not `Gyan.FFmpeg.Essentials` or another slim build, and open a new PowerShell window. Linux: install the distro's `ffmpeg` package (Debian/Ubuntu's has both filters) instead of a static or minimal build. If it still fails after that, say so plainly: the video editor works for cuts and grading without captions (`--no-subtitles`), but not for captions or HDR clips.

The helpers force UTF-8 for their output and for every file they read or write, so `PYTHONUTF8=1` is not needed on Windows.

Do **not** transcribe anything as part of setup verification.

### 7. Hand off

Tell the user, in three short lines: the video editor is ready; to use it, put the raw videos in a folder and ask (for example) *"edite esses vídeos em um anúncio vertical de 30 segundos"*; everything produced lands in an `edit/` subfolder next to the videos, and the originals are never touched.

## Optional engines (install only on first use)

- **HyperFrames** (animated overlays, captions, motion graphics): needs Node.js 22+ and runs through `npx --yes hyperframes …` inside the animation's own folder. Read the `hyperframes` skill first.
- **Remotion**: only if the user or an existing brand system asks for React compositions.
- **PIL + ffmpeg**: simple overlay cards; no extra install.

## Cold-start reminders

- If `.env` exists but the key is empty, treat it as missing.
- Keep `SKILL.md` and `helpers/` as siblings — helpers resolve `.env` relative to this folder.
- Static ffmpeg builds work fine, but only if they pass the step 6 filter check (`subtitles` and `zscale`).
- If the user is on Linux without a package manager you recognize, print the manual ffmpeg install URL (ffmpeg.org/download.html) and wait rather than guessing.
- Never run transcription as part of setup verification — Scribe costs real money.
