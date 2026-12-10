# Draait de testinputs op een lokaal model via Ollama (localhost). Geen internet.
# Gebruik vanuit je eigen map:  .\build\lokaal-run.ps1            (alle inputs)
#                               .\build\lokaal-run.ps1 -Id T01    (één input)
param(
    [string]$Id = ""
)

$ErrorActionPreference = "Stop"
$model = "gemma4:e2b-it-q4_K_M"
$base = "http://localhost:11434"
$buildDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$inputsPath = Join-Path $buildDir "lokaal-inputs.json"
$lokaalPath = Join-Path $buildDir "lokaal.md"
$utf8 = New-Object System.Text.UTF8Encoding $false

try {
    Invoke-RestMethod -Uri "$base/api/tags" -Method Get | Out-Null
} catch {
    Write-Host "Ollama draait niet. Start het met: ollama serve (of open de Ollama-app)." -ForegroundColor Red
    exit 1
}

# Kan dit model denken? Dan sturen we "think": false mee.
$canThink = $false
try {
    $show = Invoke-RestMethod -Uri "$base/api/show" -Method Post -ContentType "application/json; charset=utf-8" -Body (@{ model = $model } | ConvertTo-Json)
    if ($show.capabilities -contains "thinking") { $canThink = $true }
} catch { }

$items = Get-Content $inputsPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($Id -ne "") { $items = $items | Where-Object { $_.id -eq $Id } }

$rows = @()
foreach ($it in $items) {
    # num_ctx: de v4-prompt met het Vinted-document is ~73.000 tekens. Standaard past dat niet.
    $req = @{ model = $model; prompt = $it.prompt; stream = $false; options = @{ num_ctx = 32768 } }
    if ($canThink) { $req["think"] = $false }
    $body = $req | ConvertTo-Json -Depth 4

    $res = Invoke-RestMethod -Uri "$base/api/generate" -Method Post -ContentType "application/json; charset=utf-8" -Body ([System.Text.Encoding]::UTF8.GetBytes($body))
    $sec = [math]::Round($res.total_duration / 1e9, 1)

    $page = ($it.prompt -split "## Productpagina")[1]
    $oneLine = (($page -replace "\s+", " ").Trim())

    Write-Host ""
    Write-Host "$($it.id)  ($sec s)" -ForegroundColor Cyan
    Write-Host "Input:    $oneLine"
    Write-Host "Model:    $($res.response.Trim())"
    Write-Host "Verwacht: $($it.verwacht)"

    # ``` en enters worden een spatie, zodat de tabel niet breekt. De inhoud blijft gelijk.
    $antwoord = (($res.response -replace '```', ' ') -replace '\s*\r?\n\s*', ' ' -replace '\s{2,}', ' ').Trim() -replace '\|', '\|'
    $rows += "| $($it.id) | $($it.verwacht) | $antwoord | $sec | |"
}

# Tabel onderaan lokaal.md: het oude resultaatgedeelte wordt vervangen.
$lokaal = [System.IO.File]::ReadAllText($lokaalPath, $utf8)
$marker = "## Resultaten"
$kop = $lokaal.IndexOf($marker)
if ($kop -ge 0) { $lokaal = $lokaal.Substring(0, $kop).TrimEnd() + "`n`n" }
else { $lokaal = $lokaal.TrimEnd() + "`n`n" }

$tabel = "$marker (automatisch)`n`n| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |`n|---|---|---|---|---|`n" + ($rows -join "`n") + "`n"
[System.IO.File]::WriteAllText($lokaalPath, $lokaal + $tabel, $utf8)

Write-Host ""
Write-Host "Klaar. Tabel geschreven in build/lokaal.md." -ForegroundColor Green
