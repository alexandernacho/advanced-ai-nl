param([switch]$Smoke)
$ErrorActionPreference = 'Stop'
$studentRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$privateRoot = Join-Path $studentRoot 'Bachelorproef/controles/week-08-lokaal'
$utf8 = [Text.UTF8Encoding]::new($false)
$config = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'lokaal-inputs.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($config.model -ne 'gemma4:e2b-it-q4_K_M') { throw 'Onverwacht model: eerst modelkeuze opnieuw vastleggen.' }
if ($config.cases.Count -ne 10) { throw 'Exact tien gevallen vereist.' }
$ids = @($config.cases | ForEach-Object id)
if (($ids -join ',') -ne 'T01,T02,T03,T04,T05,T06,T07,T08,T09,T10') { throw 'Onjuiste volgorde of dubbele ID.' }
$expectationPath = Join-Path $PSScriptRoot 'lokaal.md'
if (!(Test-Path -LiteralPath $expectationPath)) { throw 'Leg eerst je verwachting vast in lokaal.md.' }
function Sha-Text([string]$value) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($utf8.GetBytes($value)))).Replace('-','').ToLowerInvariant() }
    finally { $sha.Dispose() }
}
function Safe-Private([string]$relative) {
    $p = [IO.Path]::GetFullPath((Join-Path $studentRoot $relative))
    if (!$p.StartsWith($privateRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw 'Bron buiten private testmap.' }
    return $p
}
function Cell([string]$value) {
    return ($value.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;').Replace('|','&#124;').Replace("`r",'').Replace("`n",'<br>'))
}
# Alle bestanden en hashes vóór de eerste aanvraag controleren.
$prepared = foreach ($case in $config.cases) {
    $privatePath = if ($case.model_text_file) { Safe-Private $case.model_text_file } else { $null }
    if ($privatePath -and (Test-Path -LiteralPath $privatePath)) {
        $payload = [IO.File]::ReadAllText($privatePath)
        $expectedHash = if ($case.model_text_original_sha256) { $case.model_text_original_sha256 } else { $case.model_text_sha256 }
        $sourceKind = 'historische-originele-invoer'
    } else {
        $payload = [string]$case.model_text
        $expectedHash = $case.model_text_sha256
        $sourceKind = if ($case.publication_anonymized) { 'achteraf-geanonimiseerde-publicatieversie' } else { 'historische-originele-invoer' }
    }
    if (!$payload -or (Sha-Text $payload) -ne $expectedHash) { throw "Invoer gewijzigd: $($case.id)" }
    [pscustomobject]@{case=$case;payload=$payload;sourceKind=$sourceKind;actualHash=$expectedHash}
}
$null = New-Item -ItemType Directory -Force -Path $privateRoot
$runId = [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssfffZ')
$runFolder = Join-Path $privateRoot $(if ($Smoke) { 'technische-proef-' + $runId } else { 'run-' + $runId })
$null = New-Item -ItemType Directory -Path $runFolder
if ($Smoke) { $prepared = @($prepared[0]) }
$table = New-Object 'Collections.Generic.List[string]'
$privateTable = New-Object 'Collections.Generic.List[string]'
$header = @('| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (seconden) | goed? |','|---|---|---|---:|---|')
foreach ($line in $header) { $table.Add($line); $privateTable.Add($line) }
$runMeta = [ordered]@{run_id=$runId;model=$config.model;smoke=[bool]$Smoke;prompt_version='v7';num_ctx=32768;think=$false;stream=$false;started_utc=[DateTime]::UtcNow.ToString('o');cases=@()}
$publicPath = Join-Path $PSScriptRoot ('lokaal-resultaten-' + $runId + '.md')
$privatePath = Join-Path $runFolder 'lokaal-volledig.md'
$publicIntro = "# Lokale run $runId`n`nModel: $($config.model). RAM: circa 16 GB. Cloudbaseline op dezelfde T01-T10: 4/10.`n`nT09 en T10: volledige broninvoer en antwoorden blijven in het private bachelorproefdossier. Verwachte antwoorden gaan niet naar het model. Geen automatische beoordeling.`n`n"
foreach ($entry in $prepared) {
    $case = $entry.case
    if (!$Smoke) { Write-Host ("Start {0}: {1}" -f $case.id,$case.input_summary) }
    # Alleen deze velden gaan naar localhost. Geen antwoordsleutel of eerdere resultaten.
    $request = [ordered]@{model=$config.model;prompt=$entry.payload;stream=$false;think=$false;keep_alive='5m';options=@{num_ctx=32768;num_predict=4096}}
    $body = $utf8.GetBytes(($request | ConvertTo-Json -Depth 6))
    $timer = [Diagnostics.Stopwatch]::StartNew()
    try {
        $result = Invoke-RestMethod -Uri 'http://localhost:11434/api/generate' -Method Post -ContentType 'application/json; charset=utf-8' -Body $body -TimeoutSec 1800
    } catch {
        $failure = [ordered]@{id=$case.id;technical_error=$_.Exception.Message;elapsed_seconds=$timer.Elapsed.TotalSeconds;started_utc=$runMeta.started_utc}
        [IO.File]::WriteAllText((Join-Path $runFolder ($case.id + '-fout.json')),($failure | ConvertTo-Json),$utf8)
        throw "Technische fout bij $($case.id); eerdere resultaten blijven bewaard in $runFolder. $($_.Exception.Message)"
    }
    $timer.Stop()
    [IO.File]::WriteAllText((Join-Path $runFolder ($case.id + '.json')),($result | ConvertTo-Json -Depth 15),$utf8)
    if (!$result.done -or $null -eq $result.response) { throw 'Onvolledig API-resultaat; ruwe reactie is privé bewaard.' }
    $seconds = [double]$result.total_duration / 1000000000
    $measurement = [ordered]@{id=$case.id;seconds_total_duration=$seconds;wall_seconds=$timer.Elapsed.TotalSeconds;prompt_eval_count=$result.prompt_eval_count;eval_count=$result.eval_count;done_reason=$result.done_reason;model_text_sha256=$entry.actualHash;input_version=$entry.sourceKind}
    $runMeta.cases += $measurement
    [IO.File]::WriteAllText((Join-Path $runFolder 'metadata.json'),($runMeta | ConvertTo-Json -Depth 8),$utf8)
    if ($Smoke) {
        # Geen antwoord naar stdout of de openbare resultatentabel; geen beoordeling.
        Write-Output ("T01 technische proef afgerond; done={0}; reden={1}; tijd={2:N2}s; inputtokens={3}; antwoord privé bewaard en niet getoond." -f $result.done,$result.done_reason,$seconds,$result.prompt_eval_count)
        continue
    }
    $inputText = ($entry.payload -split '## Ingevulde Input voor deze run',2)[1]
    $inputText = ($inputText -split 'Beantwoord alleen deze input\. Gebruik geen tools, bestanden of internet\.',2)[0]
    Write-Host ("{0} | Input: {1}" -f $case.id,($inputText -replace '\s+',' ').Trim())
    Write-Host 'Antwoord lokaal model:'
    Write-Host ([string]$result.response)
    Write-Host 'Verwacht antwoord (niet meegestuurd):'
    Write-Host ([string]$case.expected)
    Write-Host ("Tijd: {0:N2} seconden (total_duration)" -f $seconds)
    if ($result.done_reason -eq 'length') { Write-Host 'Let op: de ingestelde uitvoerlimiet is bereikt; noteer dit bij de beoordeling.' }
    Write-Host ''
    $fullRow = '| ' + $case.id + ' | ' + (Cell $case.expected) + ' | ' + (Cell $result.response) + ' | ' + $seconds.ToString('F3',[Globalization.CultureInfo]::InvariantCulture) + ' | |'
    $privateTable.Add($fullRow)
    if ($case.private_source) {
        $table.Add('| ' + $case.id + ' | ' + (Cell $case.expected) + ' | Volledig antwoord privé bewaard; door Bastiaan te beoordelen. | ' + $seconds.ToString('F3',[Globalization.CultureInfo]::InvariantCulture) + ' | |')
    } else { $table.Add($fullRow) }
    [IO.File]::WriteAllText($privatePath,($publicIntro + ($privateTable -join "`n") + "`n"),$utf8)
    [IO.File]::WriteAllText($publicPath,($publicIntro + ($table -join "`n") + "`n"),$utf8)
    # Bij onderbreking is elke afgeronde rij bewaard. Oudere runs worden niet vervangen.
}
if (!$Smoke) {
    $append = "`n`n## Uitgevoerde lokale run $runId`n`n" + $publicIntro + ($table -join "`n") + "`n`nVolledige private tabel: Bachelorproef/controles/week-08-lokaal/run-$runId/lokaal-volledig.md. Vul zelf de kolom goed? in. Een privacygeschikte inzendversie van T09/T10 moet nog worden voorbereid; ruwe bedrijfsinhoud hoort niet in Git.`n"
    [IO.File]::AppendAllText($expectationPath,$append,$utf8)
    Write-Output "Tien antwoorden opgeslagen. Beoordeel zelf de tabel in $expectationPath; volledige private antwoorden in $privatePath."
}
