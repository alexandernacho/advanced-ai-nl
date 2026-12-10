param(
    [switch]$Prepare,
    [string]$Only
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$inputPath = Join-Path $PSScriptRoot 'lokaal-inputs.json'
$resultPath = Join-Path $PSScriptRoot 'lokaal.md'
$model = 'llama3.2:1b'

if ($Prepare) {
    $basePrompt = Get-Content -Raw (Join-Path $PSScriptRoot 'prompt.md')
    $sourceDocx = Join-Path $PSScriptRoot 'bronnen\draaiboek-streekbierenavond-sweet-seduction-2026.docx'
    $documentXml = & tar -xOf $sourceDocx word/document.xml
    $sourceText = $documentXml -replace '</w:p>', "`n" -replace '<[^>]+>', ''
    $sourceText = [System.Net.WebUtility]::HtmlDecode($sourceText)
    $sourceText = ($sourceText -replace '[ \t]+\r?\n', "`n" -replace '(\r?\n){3,}', "`n`n").Trim()
    $promptPrefix = $basePrompt -replace '(?s)## Review\s*\r?\n.*$', ''
    $cases = @(
        @{ id = 'T01'; review = 'Leuke sfeer en alles was goed geregeld. We hebben ons de hele avond prima vermaakt.'; expected = 'organisatie, sfeer' },
        @{ id = 'T02'; review = 'Fijn evenement met een goede mix van activiteiten. De wachtrij bij de ingang duurde wel even.'; expected = 'organisatie, wachttijden' },
        @{ id = 'T03'; review = 'Gezellige dag gehad! Vooral de optredens maakten het voor mij de moeite waard.'; expected = 'sfeer' },
        @{ id = 'T04'; review = 'Goed georganiseerd en vriendelijk personeel. Ik kom volgend jaar graag weer.'; expected = 'organisatie' },
        @{ id = 'T05'; review = 'Leuke locatie en genoeg te doen. Het was op sommige momenten wel erg druk.'; expected = 'locatie' },
        @{ id = 'T06'; review = 'Het was… anders dan verwacht.'; expected = 'andere' },
        @{ id = 'T07'; review = 'Top.'; expected = 'andere' },
        @{ id = 'T08'; review = 'Really nice atmosphere, but the sound could have been better.'; expected = 'sfeer' },
        @{ id = 'T09'; review = 'De stoelen waren blauw.'; expected = 'andere' },
        @{ id = 'T10'; review = 'Tijdens het evenement bedacht ik dat ik thuis nog de was in de machine had zitten.'; expected = 'andere' }
    )

    $inputs = foreach ($case in $cases) {
        $prompt = "$promptPrefix`n## Beschikbare bron: draaiboek streekbierenavond Sweet Seduction 2026`n$sourceText`n`n## Review`n$($case.review)"
        [pscustomobject]@{ id = $case.id; prompt = $prompt; expected = $case.expected }
    }
    $inputs | ConvertTo-Json -Depth 4 | Set-Content -Encoding utf8 $inputPath
    Write-Host "Voorbereid: $inputPath"
    exit
}

if (-not (Test-Path $inputPath)) {
    throw 'lokaal-inputs.json ontbreekt. Voer eerst uit: powershell -ExecutionPolicy Bypass -File .\build\lokaal-run.ps1 -Prepare'
}

$rawInputs = Get-Content -Raw $inputPath | ConvertFrom-Json
$inputs = @($rawInputs | ForEach-Object { $_ })
if ($Only) {
    $inputs = @($inputs | Where-Object { $_.id -eq $Only })
}
if ($inputs.Count -eq 0) { throw 'Geen passende testinput gevonden.' }

$results = foreach ($input in $inputs) {
    $body = @{ model = $model; prompt = $input.prompt; stream = $false; think = $false } | ConvertTo-Json -Compress
    $utf8Body = [System.Text.Encoding]::UTF8.GetBytes($body)
    $response = Invoke-RestMethod -Uri 'http://localhost:11434/api/generate' -Method Post -ContentType 'application/json; charset=utf-8' -Body $utf8Body
    $seconds = [math]::Round(($response.total_duration / 1000000000), 2)
    Write-Host "ID: $($input.id)"
    Write-Host "Input: $($input.prompt -replace '\s+', ' ')"
    Write-Host "Antwoord lokaal model: $($response.response)"
    Write-Host "Verwacht antwoord: $($input.expected)"
    Write-Host "Tijd: $seconds seconden`n"
    [pscustomobject]@{ id = $input.id; expected = $input.expected; answer = $response.response.Trim(); seconds = $seconds }
}

$document = Get-Content -Raw $resultPath
$document = $document -replace '(?s)<!-- lokale-resultaten -->.*$', '<!-- lokale-resultaten -->'
$table = "`n`n## Lokale resultaten`n`n| ID | Verwacht antwoord | Antwoord lokaal model | Tijd in seconden | Goed? |`n|---|---|---|---:|---|`n"
foreach ($result in $results) {
    $answer = $result.answer -replace '\|', '\\|'
    $table += "| $($result.id) | $($result.expected) | $answer | $($result.seconds) |  |`n"
}
Set-Content -Encoding utf8 $resultPath ($document + $table)
