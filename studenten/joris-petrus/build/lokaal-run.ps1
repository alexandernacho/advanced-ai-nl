# Stuurt de inputs uit lokaal-inputs.json naar het lokale model (localhost) en schrijft de tabel in lokaal.md.
# Gebruik: powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
# Eén input testen: powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1 -Ids T01

param([string[]]$Ids = @())

$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
if (-not $dir) { $dir = Split-Path -Parent (Resolve-Path 'build\lokaal-run.ps1').Path }
$model = 'gemma4:e2b-it-q4_K_M'
$inputs = Get-Content -Raw -Encoding UTF8 (Join-Path $dir 'lokaal-inputs.json') | ConvertFrom-Json

$rows = @()
foreach ($item in $inputs) {
    if ($Ids.Count -gt 0 -and -not ($Ids -contains $item.id)) { continue }

    $reviewPart = ($item.prompt -split '## De review')[-1]
    $oneLine = (($reviewPart -replace '<[^>]+>', ' ') -replace '\s+', ' ').Trim()

    $body = @{ model = $model; prompt = $item.prompt; stream = $false; think = $false } | ConvertTo-Json -Compress
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($body)
    $resp = Invoke-RestMethod -Uri 'http://localhost:11434/api/generate' -Method Post -Body $bytes -ContentType 'application/json; charset=utf-8'

    $answer = ($resp.response -replace '\s+', ' ').Trim()
    $seconds = [math]::Round($resp.total_duration / 1e9, 1)

    Write-Host ''
    Write-Host "$($item.id)  input: $oneLine"
    Write-Host "      antwoord lokaal: $answer"
    Write-Host "      verwacht:        $($item.verwacht)"
    Write-Host "      tijd:            $seconds s"

    $safeAnswer = $answer -replace '\|', '/'
    $rows += "| $($item.id) | $($item.verwacht) | $safeAnswer | $seconds | |"
}

$path = Join-Path $dir 'lokaal.md'
$existing = Get-Content -Raw -Encoding UTF8 $path
$marker = "`n## Resultaten"
$cut = $existing.IndexOf($marker)
if ($cut -ge 0) { $existing = $existing.Substring(0, $cut) }

$section = @"

## Resultaten

- Model: $model
- Geheugen van deze laptop: 15,7 GB
- Mijn laptop heeft dus de rij van 16 GB uit de tabel in week-8.
- Mijn laatste cloud-score: 10 op 10 op T01-T10 (uit build/log.md, run 1, v2)

| ID | Verwacht | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
$($rows -join "`n")

## Zo start je de run

Vanuit je eigen map (studenten\joris-petrus):

``````
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
``````
"@

Set-Content -Path $path -Value ($existing.TrimEnd() + "`n" + $section) -Encoding UTF8
Write-Host ''
Write-Host "Tabel geschreven in $path"
