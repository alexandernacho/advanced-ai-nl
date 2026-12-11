# Lokale run van mijn Build: stuurt T01-T10 naar Ollama op deze laptop (alleen localhost).
# Start vanuit mijn eigen map:  powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
# Alleen T01 testen:            powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1 -Alleen T01

param(
    [string]$Model = "gemma4:e2b-it-q4_K_M",
    [string]$Alleen = ""
)

$ErrorActionPreference = "Stop"
$utf8 = New-Object System.Text.UTF8Encoding $false
$map = Split-Path -Parent $MyInvocation.MyCommand.Path
$inputs = [IO.File]::ReadAllText("$map\lokaal-inputs.json", $utf8) | ConvertFrom-Json
if ($Alleen) { $inputs = @($inputs | Where-Object { $_.id -eq $Alleen }) }

function Vraag-Ollama($prompt, $think) {
    $body = @{ model = $Model; prompt = $prompt; stream = $false }
    if ($think -ne $null) { $body.think = $think }
    $bytes = $utf8.GetBytes(($body | ConvertTo-Json -Depth 3))
    $r = Invoke-WebRequest -Uri "http://localhost:11434/api/generate" -Method Post -Body $bytes `
         -ContentType "application/json; charset=utf-8" -UseBasicParsing -TimeoutSec 600
    $tekst = $utf8.GetString($r.RawContentStream.ToArray())
    return $tekst | ConvertFrom-Json
}

function Maak-Cel($s) { return (($s -replace '\|', '\|') -replace "\r?\n", '<br>').Trim() }

$rijen = @()
foreach ($t in $inputs) {
    try { $res = Vraag-Ollama $t.prompt $false }
    catch { $res = Vraag-Ollama $t.prompt $null }   # model kan niet denken: zonder "think"
    $sec = [math]::Round($res.total_duration / 1e9, 1)

    Write-Host "=== $($t.id) ===" -ForegroundColor Cyan
    Write-Host "Input:    $($t.input)"
    Write-Host "Antwoord:"
    Write-Host $res.response.Trim()
    Write-Host "Verwacht: $($t.verwacht)"
    Write-Host "Tijd:     $sec s"
    Write-Host ""

    $rijen += "| $($t.id) | $(Maak-Cel $t.verwacht) | $(Maak-Cel $res.response) | $sec | |"
}

if ($Alleen) { Write-Host "Test: niets geschreven in lokaal.md" -ForegroundColor Yellow; return }

$tabel = @(
    "",
    "## Resultaten $(Get-Date -Format 'yyyy-MM-dd HH:mm') ($Model)$(if ($Alleen) { " - test $Alleen" })",
    "",
    "| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |",
    "|---|---|---|---|---|"
) + $rijen
[IO.File]::AppendAllText("$map\lokaal.md", (($tabel -join "`n") + "`n"), $utf8)
Write-Host "Tabel toegevoegd aan build\lokaal.md" -ForegroundColor Green
