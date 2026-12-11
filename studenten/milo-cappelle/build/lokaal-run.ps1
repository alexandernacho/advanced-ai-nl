# Lokale testrun van de Build met Ollama. Alleen localhost, geen internet.
# Gebruik: powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
# Test-optie (alleen één input, geen tabel schrijven): -Id T01 -GeenTabel

param(
  [string]$Id = '',
  [string]$Model = 'llama3.2',
  [switch]$GeenTabel
)

$ErrorActionPreference = 'Stop'

if ($Model -match ':cloud$') { throw 'Cloudmodellen zijn niet toegestaan. Kies een lokaal model.' }

$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$inputs = [IO.File]::ReadAllText((Join-Path $base 'lokaal-inputs.json'), $utf8) | ConvertFrom-Json
$items = @($inputs.items)
if ($Id) { $items = @($items | Where-Object { $_.id -eq $Id }) }
if ($items.Count -eq 0) { throw "Geen input gevonden voor '$Id'." }

$url = 'http://localhost:11434/api/generate'
$rijen = @()

foreach ($item in $items) {
  # Alleen de prompt met de input gaat naar het model. Het verwachte antwoord blijft hier.
  $body = @{ model = $Model; prompt = $item.prompt; stream = $false } | ConvertTo-Json -Compress
  try {
    $resp = Invoke-WebRequest -Uri $url -Method Post -Body $utf8.GetBytes($body) -ContentType 'application/json; charset=utf-8' -UseBasicParsing
  } catch {
    throw "Geen antwoord van Ollama op $url. Staat Ollama aan? Fout: $($_.Exception.Message)"
  }
  $data = $utf8.GetString($resp.RawContentStream.ToArray()) | ConvertFrom-Json

  $antwoord = ([string]$data.response).Trim()
  $seconden = [math]::Round([double]$data.total_duration / 1e9, 2)
  $inputEenRegel = ($item.input -replace '\s+', ' ')
  $verwacht = "$($item.verwacht.interessant), $($item.verwacht.soort_werk)"

  Write-Host ''
  Write-Host "[$($item.id)] input: $inputEenRegel"
  Write-Host 'antwoord lokaal model:'
  Write-Host $antwoord
  Write-Host "verwacht: $verwacht"
  Write-Host "tijd: $seconden s"

  $rijen += [pscustomobject]@{ id = $item.id; verwacht = $verwacht; antwoord = $antwoord; tijd = $seconden }
}

if ($GeenTabel) { Write-Host ''; Write-Host 'Klaar (geen tabel geschreven, testmodus).'; exit 0 }

function Maak-Cel([string]$t) { return (($t -replace '\r?\n', ' ') -replace '\|', '\|').Trim() }

$tabel = @()
$tabel += '| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |'
$tabel += '|---|---|---|---:|---|'
foreach ($r in $rijen) {
  $tabel += "| $($r.id) | $(Maak-Cel $r.verwacht) | $(Maak-Cel $r.antwoord) | $($r.tijd) | |"
}

$pad = Join-Path $base 'lokaal.md'
$tekst = [IO.File]::ReadAllText($pad, $utf8)
$kop = "## Resultaten"
$pos = $tekst.IndexOf($kop)
if ($pos -lt 0) { $voor = $tekst.TrimEnd() + "`r`n`r`n" } else { $voor = $tekst.Substring(0, $pos) }
$nieuw = $voor + $kop + "`r`n`r`n" + "Gedraaid op $(Get-Date -Format 'd MMMM yyyy HH:mm') met model $Model.`r`n`r`n" + ($tabel -join "`r`n") + "`r`n"
[IO.File]::WriteAllText($pad, $nieuw, $utf8)
Write-Host ''
Write-Host "Tabel geschreven in $pad"
