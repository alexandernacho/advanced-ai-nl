# Lokale run van mijn Build op een model op mijn eigen laptop.
# Alleen localhost, geen internet. Starten vanuit studenten/gwyde-vermander:
#   powershell -ExecutionPolicy Bypass -File build/lokaal-run.ps1

# -Alleen draait maar een deel van de inputs, bijvoorbeeld: -Alleen T01,T05
# Let op: dan staat ook maar dat deel in de tabel. Voor de echte run laat je -Alleen weg.
param([string[]]$Alleen)

$ErrorActionPreference = 'Stop'

$model     = 'gemma4:e2b-it-q4_K_M'
$apiGen    = 'http://localhost:11434/api/generate'
$apiShow   = 'http://localhost:11434/api/show'
$keepAlive = '30m'

$here      = Split-Path -Parent $MyInvocation.MyCommand.Path
$inputPath = Join-Path $here 'lokaal-inputs.json'
$mdPath    = Join-Path $here 'lokaal.md'

$bs     = [string][char]92
$pipe   = $bs + '|'
$marker = '<!-- RESULTATEN -->'

function Send-Json($uri, $obj, $sec) {
  $json  = $obj | ConvertTo-Json -Depth 6 -Compress
  $bytes = [System.Text.Encoding]::UTF8.GetBytes($json)
  return Invoke-RestMethod -Method Post -Uri $uri -ContentType 'application/json; charset=utf-8' -Body $bytes -TimeoutSec $sec
}

# Kan dit model denken? Dan zetten we het denken uit.
$kanDenken = $false
try {
  $show = Send-Json $apiShow @{ model = $model } 120
  if ($show.capabilities -contains 'thinking') { $kanDenken = $true }
} catch {
  Write-Host "Kon /api/show niet lezen, ik stuur geen think-veld mee."
}

if (-not (Test-Path $inputPath)) { throw "lokaal-inputs.json niet gevonden op $inputPath" }
$items = Get-Content $inputPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($Alleen) {
  $items = @($items | Where-Object { $Alleen -contains $_.id })
  if ($items.Count -eq 0) { throw "geen inputs gevonden voor: $($Alleen -join ', ')" }
}

Write-Host ""
Write-Host "Model: $model   denken uit: $kanDenken   inputs: $($items.Count)"
Write-Host "Alles gaat naar $apiGen (localhost). Geen internet nodig."
Write-Host ""

$rijen = @()

foreach ($it in $items) {

  # De input in een regel: alleen het stuk na "Nu de echte input:".
  $k = $it.prompt.LastIndexOf('Nu de echte input:')
  $kort = $it.prompt.Substring($k + 'Nu de echte input:'.Length)
  $kort = ($kort -replace "`r", '') -replace "`n", ' / '
  $kort = ($kort -replace ' +', ' ') -replace '( / )+', ' / '
  $kort = $kort.Trim(' ', '/').Trim()
  if ($kort.Length -gt 200) { $kort = $kort.Substring(0, 200) + '...' }

  $body = @{ model = $model; prompt = $it.prompt; stream = $false; keep_alive = $keepAlive }
  if ($kanDenken) { $body['think'] = $false }

  $antwoord = ''
  $sec      = ''
  try {
    $r = Send-Json $apiGen $body 1800
    $antwoord = [string]$r.response
    if ($r.total_duration) { $sec = [math]::Round($r.total_duration / 1e9, 1) }
  } catch {
    $antwoord = 'FOUT: ' + $_.Exception.Message
  }

  $antwoord = $antwoord.Trim()

  Write-Host "$($it.id)"
  Write-Host "  input:        $kort"
  Write-Host "  lokaal model: $antwoord"
  Write-Host "  verwacht:     $($it.verwacht)"
  Write-Host "  tijd:         $sec s"
  Write-Host ""

  # Een regel van een markdowntabel maken: geen nieuwe regels, pijpjes ontsnappen.
  $cel = ($antwoord -replace "`r", '') -replace "`n", ' '
  $cel = ($cel -replace ' +', ' ').Replace('|', $pipe)

  $rijen += "| $($it.id) | $($it.verwacht) | $cel | $sec |  |"
}

# Tabel onder in lokaal.md zetten. Alles boven de marker blijft staan.
$oud = ''
if (Test-Path $mdPath) { $oud = [System.IO.File]::ReadAllText($mdPath) }
$i = $oud.IndexOf($marker)
if ($i -ge 0) { $kop = $oud.Substring(0, $i) } else { $kop = $oud.TrimEnd() + "`n`n" }

$nu = Get-Date -Format 'dd-MM-yyyy HH:mm'

$tabel  = $marker + "`n`n"
$tabel += "## Resultaten lokale run ($nu)" + "`n`n"
$tabel += "Model: $model. Prompt: v3. Gedraaid zonder internet, alleen localhost." + "`n`n"
$tabel += "| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |" + "`n"
$tabel += "|---|---|---|---|---|" + "`n"
$tabel += ($rijen -join "`n") + "`n`n"
$tabel += "Score op T01" + [char]0x2013 + "T10: __ van 10" + "`n`n"
$tabel += "Score op T01" + [char]0x2013 + "T20: __ van 20" + "`n"

$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($mdPath, ($kop + $tabel), $utf8NoBom)

Write-Host "Klaar. De tabel staat in build/lokaal.md. Vul zelf de kolom 'goed?' en de twee scores in."
