<#
.SYNOPSIS
  O Mapa da IA - instalador de skills e agents para Windows (PowerShell).
  Equivalente ao install.sh (macOS/Linux): mesma lista (manifest.tsv), mesmo resultado.

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File _setup\scripts\install.ps1 -Pasta "C:\Users\Maria\Empresa" -Todos
  Instala tudo em <pasta>\.claude

.EXAMPLE
  ...\install.ps1 -Pasta "C:\Users\Maria\Empresa" -Pack ads,video
  Instala so os packs escolhidos (ads, marketing, video, conexoes).

.EXAMPLE
  ...\install.ps1 -Global -Todos
  Instala no computador todo (%USERPROFILE%\.claude).

.EXAMPLE
  ...\install.ps1 -Listar [-Pack ads]
  So lista, nao instala.

  O arquivo e propositalmente so ASCII (o PowerShell 5.1 le .ps1 sem BOM como ANSI);
  o manifest.tsv e lido como UTF-8 e as categorias sao comparadas sem acento.
#>
[CmdletBinding()]
param(
  [string]$Pasta = "",
  [string[]]$Pack = @(),
  [Alias('All', 'Tudo')][switch]$Todos,
  [switch]$Projeto,
  [switch]$Global,
  [switch]$Listar
)

$ErrorActionPreference = 'Stop'

$RepoDir  = Split-Path -Parent $PSScriptRoot
$Manifest = Join-Path $RepoDir 'scripts\manifest.tsv'
$TodosPacks = @('ads', 'marketing', 'video', 'conexoes')

function Get-Slug([string]$categoria) {
  # "Trafego Pago" -> ads (compara sem acento e sem maiusculas)
  $n  = $categoria.Normalize([Text.NormalizationForm]::FormD)
  $sb = New-Object System.Text.StringBuilder
  foreach ($ch in $n.ToCharArray()) {
    if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($ch) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
      [void]$sb.Append($ch)
    }
  }
  switch ($sb.ToString().Trim().ToLowerInvariant()) {
    'trafego pago' { return 'ads' }
    'marketing'    { return 'marketing' }
    'video'        { return 'video' }
    'conexoes'     { return 'conexoes' }
    default        { return 'outros' }
  }
}

function Limpar-Caminho([string]$c) {
  # remove aspas e espacos que vem ao arrastar a pasta para a janela
  $c = $c.Trim().Trim('"').Trim("'").Trim()
  if ($c -eq '~' -or $c.StartsWith('~\') -or $c.StartsWith('~/')) {
    $c = (Join-Path ([Environment]::GetFolderPath('UserProfile')) $c.Substring(1).TrimStart('\', '/'))
  }
  if ($c.Length -gt 3) { $c = $c.TrimEnd('\', '/') }
  return $c
}

if (-not (Test-Path -LiteralPath $Manifest)) {
  Write-Host "ERRO: nao achei $Manifest. Rode este script de dentro da pasta do pacote (_setup\scripts)."
  exit 1
}

# ---- Le o manifest (UTF-8) -------------------------------------------------
$itens = @()
foreach ($linha in [IO.File]::ReadAllLines($Manifest, [Text.Encoding]::UTF8)) {
  if ([string]::IsNullOrWhiteSpace($linha) -or $linha.TrimStart().StartsWith('#')) { continue }
  $c = $linha.Split("`t")
  if ($c.Count -lt 3) { continue }
  $itens += [pscustomobject]@{ Slug = (Get-Slug $c[0]); Tipo = $c[1].Trim(); Nome = $c[2].Trim() }
}

# ---- Packs -----------------------------------------------------------------
$packs = @()
if ($Todos) { $packs = $TodosPacks }
foreach ($p in $Pack) {
  if ($TodosPacks -notcontains $p) {
    Write-Host "Pack desconhecido: '$p'. Disponiveis: $($TodosPacks -join ', ')"
    exit 1
  }
  if ($packs -notcontains $p) { $packs += $p }
}

$interativo = [Environment]::UserInteractive -and -not [Console]::IsInputRedirected

if ($packs.Count -eq 0) {
  $i = 1
  foreach ($p in $TodosPacks) {
    $ns = @($itens | Where-Object { $_.Slug -eq $p -and $_.Tipo -eq 'skill' }).Count
    $na = @($itens | Where-Object { $_.Slug -eq $p -and $_.Tipo -eq 'agent' }).Count
    Write-Host ("  {0}) {1,-10} {2,2} skills, {3} sub-agents" -f $i, $p, $ns, $na)
    $i++
  }
  Write-Host ''
  if ($Listar) { exit 0 }
  if (-not $interativo) {
    Write-Host 'Escolha os packs com -Pack <nome> (lista separada por virgula: -Pack ads,video) ou -Todos, e a pasta com -Pasta <caminho>.'
    exit 1
  }
  $resp = Read-Host 'Quais areas instalar? (numeros ou nomes separados por espaco, ou "tudo")'
  foreach ($e in ($resp -split '\s+' | Where-Object { $_ })) {
    if ($e -eq 'tudo' -or $e -eq 'all') { $packs = $TodosPacks; continue }
    $n = 0
    if ([int]::TryParse($e, [ref]$n) -and $n -ge 1 -and $n -le $TodosPacks.Count) { $e = $TodosPacks[$n - 1] }
    if ($TodosPacks -notcontains $e) { Write-Host "Opcao invalida: $e"; exit 1 }
    if ($packs -notcontains $e) { $packs += $e }
  }
}

# ---- Destino ---------------------------------------------------------------
$destino = ''
$pastaEmpresa = ''
if ($Global) {
  $destino = Join-Path ([Environment]::GetFolderPath('UserProfile')) '.claude'
}
elseif ($Projeto) {
  $pastaEmpresa = (Get-Location).Path
}
elseif ($Pasta) {
  $pastaEmpresa = Limpar-Caminho $Pasta
}
elseif (-not $Listar) {
  if (-not $interativo) { Write-Host 'Indique onde instalar: -Pasta <pasta da empresa> ou -Global'; exit 1 }
  $pastaEmpresa = Limpar-Caminho (Read-Host 'Caminho da pasta da empresa (dica: arraste a pasta para esta janela e de Enter)')
}
if ($pastaEmpresa) {
  if (-not (Test-Path -LiteralPath $pastaEmpresa -PathType Container)) {
    Write-Host "ERRO: pasta nao encontrada: $pastaEmpresa"
    exit 1
  }
  $pastaEmpresa = (Resolve-Path -LiteralPath $pastaEmpresa).ProviderPath
  $destino = Join-Path $pastaEmpresa '.claude'
}

Write-Host 'O Mapa da IA'
if (-not $Listar) { Write-Host "Destino: $destino"; Write-Host '' }

# ---- Instalacao ------------------------------------------------------------
$instalados = 0
foreach ($it in $itens) {
  if ($packs -notcontains $it.Slug) { continue }

  if ($it.Tipo -eq 'skill') {
    $origem = Join-Path $RepoDir "skills\$($it.Nome)"
    if (-not (Test-Path -LiteralPath $origem -PathType Container)) { Write-Host "  AVISO: pasta ausente no pacote: $($it.Nome)"; continue }
    if ($Listar) { Write-Host "  [skill - $($it.Slug)] $($it.Nome)" }
    else {
      $skillsDir = Join-Path $destino 'skills'
      New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
      $dst = Join-Path $skillsDir $it.Nome
      # Ao reinstalar, preserva o que e do comprador dentro da skill: .env (chave da API) e .venv.
      # O guarda fica ao lado, no mesmo disco, para o Move-Item ser instantaneo.
      $guarda = Join-Path $skillsDir ('.guardado-' + $it.Nome)
      if (Test-Path -LiteralPath $dst) {
        foreach ($item in @('.env', '.venv')) {
          $alvo = Join-Path $dst $item
          if (Test-Path -LiteralPath $alvo) {
            New-Item -ItemType Directory -Path $guarda -Force | Out-Null
            Move-Item -LiteralPath $alvo -Destination (Join-Path $guarda $item) -Force
          }
        }
        Remove-Item -LiteralPath $dst -Recurse -Force
      }
      Copy-Item -LiteralPath $origem -Destination $dst -Recurse -Force
      if (Test-Path -LiteralPath $guarda) {
        foreach ($item in @('.env', '.venv')) {
          $volta = Join-Path $guarda $item
          if (Test-Path -LiteralPath $volta) { Move-Item -LiteralPath $volta -Destination (Join-Path $dst $item) -Force }
        }
        Remove-Item -LiteralPath $guarda -Recurse -Force
      }
      Write-Host "  OK skill: $($it.Nome)"
    }
  }
  else {
    $origem = Join-Path $RepoDir "agents\$($it.Nome).md"
    if (-not (Test-Path -LiteralPath $origem -PathType Leaf)) { Write-Host "  AVISO: agent ausente no pacote: $($it.Nome)"; continue }
    if ($Listar) { Write-Host "  [agent - $($it.Slug)] $($it.Nome)" }
    else {
      $agentsDir = Join-Path $destino 'agents'
      New-Item -ItemType Directory -Path $agentsDir -Force | Out-Null
      Copy-Item -LiteralPath $origem -Destination (Join-Path $agentsDir "$($it.Nome).md") -Force
      Write-Host "  OK agent: $($it.Nome)"
    }
  }
  $instalados++
}

Write-Host ''
if ($instalados -eq 0) { Write-Host 'Nada instalado - confira os packs escolhidos.'; exit 1 }
elseif ($Listar) { Write-Host "$instalados item(ns) no(s) pack(s): $($packs -join ' ')" }
else {
  Write-Host "Pronto: $instalados item(ns) instalado(s) em $destino"
  if ($pastaEmpresa) { Write-Host "Abra o Claude Code, o Cowork ou o Codex NA PASTA `"$pastaEmpresa`" para usar as skills." }
  else { Write-Host 'Abra uma nova sessao do Claude Code para usar.' }
}
