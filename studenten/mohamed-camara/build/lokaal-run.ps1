# Lokale testrun van mijn Build: T01 tot T10 naar Ollama op deze laptop.
# Gebruikt geen internet: alleen http://localhost:11434.
# Start vanuit je eigen map:
#   powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
# Alleen T01 testen:
#   powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1 -Alleen T01

param(
  [string]$Model = 'gemma4:e2b-it-q4_K_M',
  [string]$Alleen = ''
)

$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
[Console]::OutputEncoding = $utf8
$map = Split-Path -Parent $MyInvocation.MyCommand.Path
$inputsPad = Join-Path $map 'lokaal-inputs.json'
$lokaalPad = Join-Path $map 'lokaal.md'
$url = 'http://localhost:11434'

function Invoke-Ollama([string]$pad, $data) {
  $bytes = $utf8.GetBytes(($data | ConvertTo-Json -Depth 5 -Compress))
  $antw = Invoke-WebRequest -Uri "$url$pad" -Method Post -Body $bytes -ContentType 'application/json; charset=utf-8' -UseBasicParsing -TimeoutSec 900
  return ($utf8.GetString($antw.RawContentStream.ToArray()) | ConvertFrom-Json)
}

function Format-Cel([string]$t) {
  return ($t.Trim() -replace '\r?\n', '<br>' -replace '\|', '\|')
}

# Kan het model denken? Dan zetten we denken uit.
$info = Invoke-Ollama '/api/show' @{ model = $Model }
$kanDenken = @($info.capabilities) -contains 'thinking'

$inputs = [IO.File]::ReadAllText($inputsPad, $utf8) | ConvertFrom-Json
if ($Alleen) { $inputs = @($inputs | Where-Object { $_.id -eq $Alleen }) }

$rijen = @()
foreach ($i in $inputs) {
  $data = @{ model = $Model; prompt = $i.prompt; stream = $false }
  if ($kanDenken) { $data.think = $false }
  $r = Invoke-Ollama '/api/generate' $data
  $sec = [Math]::Round($r.total_duration / 1e9, 1)

  Write-Host "=== $($i.id) ===" -ForegroundColor Cyan
  Write-Host "Input:    $($i.input)"
  Write-Host "Lokaal model:" -ForegroundColor Yellow
  Write-Host $r.response.Trim()
  Write-Host "Verwacht: $($i.verwacht)" -ForegroundColor Green
  Write-Host "Tijd:     $sec s"
  Write-Host ''

  $rijen += "| $($i.id) | $(Format-Cel $i.verwacht) | $(Format-Cel $r.response) | $(($sec.ToString()).Replace('.', ',')) |  |"
}

# Tabel onderaan build/lokaal.md zetten (een oude tabel wordt vervangen).
$kop = '## Resultaten lokale run'
$tabel = @(
  $kop, '',
  "Model: $Model. Gedraaid op $(Get-Date -Format 'd MMMM yyyy, HH:mm').", '',
  '| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |',
  '|---|---|---|---:|---|'
) + $rijen
$tekst = ''
if (Test-Path $lokaalPad) { $tekst = [IO.File]::ReadAllText($lokaalPad, $utf8) }
$pos = $tekst.IndexOf($kop)
if ($pos -ge 0) { $tekst = $tekst.Substring(0, $pos) }
$tekst = $tekst.TrimEnd() + "`r`n`r`n" + ($tabel -join "`r`n") + "`r`n"
[IO.File]::WriteAllText($lokaalPad, $tekst, $utf8)
Write-Host "Klaar. De tabel staat onderaan build\lokaal.md." -ForegroundColor Cyan
