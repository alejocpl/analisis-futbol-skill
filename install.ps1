<#
.SYNOPSIS
    Instalador global de la skill "analisis-futbol" para múltiples agentes de IA en Windows.
.EXAMPLE
    .\install.ps1 -Agent all
    .\install.ps1 -Agent claude
    .\install.ps1 -Agent codex
    .\install.ps1 -Agent cursor
    .\install.ps1 -Agent gemini
    .\install.ps1 -Agent antigravity
    .\install.ps1 -Agent openclaw
    .\install.ps1 -Agent kiro
    .\install.ps1 -Agent snowflake
#>
param(
    [ValidateSet("all", "universal", "claude", "codex", "cursor", "gemini", "antigravity", "openclaw", "kiro", "snowflake")]
    [string]$Agent = "all"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceDir = Join-Path $RepoRoot "skills\analisis-futbol"

if (-not (Test-Path $SourceDir)) {
    Write-Error "No se encontró la carpeta fuente en: $SourceDir"
    exit 1
}

$HomeDir = $env:USERPROFILE
$Targets = @{
    "universal"   = Join-Path $HomeDir ".agents\skills\analisis-futbol"
    "claude"      = Join-Path $HomeDir ".claude\skills\analisis-futbol"
    "codex"       = Join-Path $HomeDir ".codex\skills\analisis-futbol"
    "cursor"      = Join-Path $HomeDir ".cursor\skills\analisis-futbol"
    "gemini"      = Join-Path $HomeDir ".gemini\skills\analisis-futbol"
    "antigravity" = Join-Path $HomeDir ".gemini\config\skills\analisis-futbol"
    "openclaw"    = Join-Path $HomeDir ".openclaw\skills\analisis-futbol"
    "kiro"        = Join-Path $HomeDir ".kiro\skills\analisis-futbol"
    "snowflake"   = Join-Path $HomeDir ".snowflake\cortex\skills\analisis-futbol"
}

$Selected = if ($Agent -eq "all") { $Targets.Keys } else { @($Agent) }

foreach ($key in $Selected) {
    $dest = $Targets[$key]
    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item -Path "$SourceDir\*" -Destination $dest -Recurse -Force
    Write-Host "[OK] Instalada en ($key): $dest" -ForegroundColor Green
}

if ($Agent -eq "all" -or $Agent -eq "kiro") {
    $kiroSteering = Join-Path $HomeDir ".kiro\steering"
    New-Item -ItemType Directory -Path $kiroSteering -Force | Out-Null
    Copy-Item -Path (Join-Path $RepoRoot ".kiro\steering\analisis-futbol.md") -Destination $kiroSteering -Force
    Write-Host "[OK] Steering de Kiro instalado en: $kiroSteering" -ForegroundColor Green
}

Write-Host "`nListo. Reinicia o abre tu agente y pide: 'Analiza el partido Equipo A vs Equipo B'." -ForegroundColor Cyan
