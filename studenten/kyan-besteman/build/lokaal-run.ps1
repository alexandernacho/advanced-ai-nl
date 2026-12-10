# Lokale testrun van de reactie-classificeerder met Ollama.
# Gebruikt alleen http://localhost:11434, geen internet.
# Start (vanuit studenten/kyan-besteman):
#   powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
# Alleen bepaalde inputs:  ... -File build\lokaal-run.ps1 -Ids T01,T02

param(
  [string[]]$Ids = @()
)

$ErrorActionPreference = 'Stop'
$Model  = 'gemma4:e2b-it-q4_K_M'
$Ollama = 'http://localhost:11434'
$utf8   = New-Object System.Text.UTF8Encoding($false)
$inputsPad = Join-Path $PSScriptRoot 'lokaal-inputs.json'
$mdPad     = Join-Path $PSScriptRoot 'lokaal.md'
$Marker    = '<!-- RESULTATEN: het script schrijft alles hieronder opnieuw. Niet bewerken. -->'

# Stuurt JSON naar Ollama en leest het antwoord als UTF-8 (anders gaan é en ç fout).
function Send-Ollama([string]$pad, $body) {
  $json  = ConvertTo-Json -InputObject $body -Depth 5 -Compress
  $bytes = $utf8.GetBytes($json)
  $resp  = Invoke-WebRequest -Uri "$Ollama$pad" -Method Post -Body $bytes `
             -ContentType 'application/json; charset=utf-8' -UseBasicParsing -TimeoutSec 900
  return ($utf8.GetString($resp.RawContentStream.ToArray()) | ConvertFrom-Json)
}

# 1. Draait Ollama?
try { Invoke-WebRequest -Uri "$Ollama/api/version" -UseBasicParsing -TimeoutSec 5 | Out-Null }
catch { Write-Host "Ollama draait niet. Open de Ollama-app en probeer opnieuw."; exit 1 }

# 2. Kan het model denken? Dan sturen we "think": false.
$show = Send-Ollama '/api/show' @{ model = $Model }
$kanDenken = @($show.capabilities) -contains 'thinking'

# 3. Inputs lezen
$items = [IO.File]::ReadAllText($inputsPad, $utf8) | ConvertFrom-Json
if ($Ids.Count -gt 0) { $items = @($items | Where-Object { $Ids -contains $_.id }) }

Write-Host "Model: $Model  (think uit: $kanDenken)  Inputs: $(@($items).Count)"
Write-Host ''

$rijen = @()
foreach ($it in $items) {
  # Alleen de prompt gaat mee. Het verwachte antwoord nooit.
  $body = [ordered]@{ model = $Model; prompt = $it.prompt; stream = $false }
  if ($kanDenken) { $body.think = $false }

  $r   = Send-Ollama '/api/generate' $body
  $sec = [math]::Round($r.total_duration / 1e9, 1)
  $antwoord = ([string]$r.response).Trim()

  Write-Host "=== $($it.id) ===" -ForegroundColor Cyan
  Write-Host ("Input:    " + ($it.input -replace '\s+', ' '))
  Write-Host 'Antwoord lokaal model:' -ForegroundColor Yellow
  Write-Host $antwoord
  Write-Host ("Verwacht: " + $it.verwacht) -ForegroundColor Green
  Write-Host ("Tijd:     $sec s")
  Write-Host ''

  # Voor de tabel: alles op één regel, | mag niet in een cel
  # Backticks escapen, anders breekt ``` de tabelopmaak.
  $cel = ($antwoord -replace '\|', '/' -replace '`', '\`' -replace '\r?\n', '<br>')
  $rijen += "| $($it.id) | $($it.verwacht -replace '\|','/') | $cel | $sec | |"
}

# 4. Tabel onder in lokaal.md (vervangt een vorige tabel onder de marker)
$md = [IO.File]::ReadAllText($mdPad, $utf8)
$pos = $md.IndexOf($Marker)
if ($pos -lt 0) { $md = $md.TrimEnd() + "`n`n" + $Marker } else { $md = $md.Substring(0, $pos + $Marker.Length) }

$tabel = @(
  ''
  ''
  "## Resultaten ($(Get-Date -Format 'yyyy-MM-dd HH:mm'), $Model, 1 run)"
  ''
  '| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |'
  '|---|---|---|---|---|'
) + $rijen
[IO.File]::WriteAllText($mdPad, $md + ($tabel -join "`n") + "`n", $utf8)

Write-Host "Klaar. Tabel staat in $mdPad"
