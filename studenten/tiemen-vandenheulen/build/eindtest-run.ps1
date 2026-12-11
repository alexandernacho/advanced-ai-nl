param(
    [ValidateRange(1, 10)]
    [int]$Runs = 3
)

$ErrorActionPreference = 'Stop'

# De verwachte labels blijven alleen in dit script: ze gaan nooit naar Codex.
$tests = @(
    @{ Id = 'T01'; Review = 'Leuke sfeer en alles was goed geregeld. We hebben ons de hele avond prima vermaakt.'; Expected = @('organisatie', 'sfeer') },
    @{ Id = 'T02'; Review = 'Fijn evenement met een goede mix van activiteiten. De wachtrij bij de ingang duurde wel even.'; Expected = @('organisatie', 'wachttijden') },
    @{ Id = 'T03'; Review = 'Gezellige dag gehad! Vooral de optredens maakten het voor mij de moeite waard.'; Expected = @('sfeer') },
    @{ Id = 'T04'; Review = 'Goed georganiseerd en vriendelijk personeel. Ik kom volgend jaar graag weer.'; Expected = @('organisatie') },
    @{ Id = 'T05'; Review = 'Leuke locatie en genoeg te doen. Het was op sommige momenten wel erg druk.'; Expected = @('locatie') },
    @{ Id = 'T06'; Review = 'Het was… anders dan verwacht.'; Expected = @('andere') },
    @{ Id = 'T07'; Review = 'Top.'; Expected = @('andere') },
    @{ Id = 'T08'; Review = 'Really nice atmosphere, but the sound could have been better.'; Expected = @('sfeer') },
    @{ Id = 'T09'; Review = 'De stoelen waren blauw.'; Expected = @('andere') },
    @{ Id = 'T10'; Review = 'Tijdens het evenement bedacht ik dat ik thuis nog de was in de machine had zitten.'; Expected = @('andere') }
)

$basePrompt = Get-Content -Raw (Join-Path $PSScriptRoot 'prompt.md')
$templateReview = 'Leuke locatie en genoeg te doen. Het was op sommige momenten wel erg druk.'
$codex = Join-Path $env:APPDATA 'npm\codex.cmd'
$tempDir = Join-Path $env:TEMP 'review-sorteerder-eindtest'
$resultPath = Join-Path $PSScriptRoot 'eindtest-resultaten.json'

New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
$results = @()

foreach ($run in 1..$Runs) {
    foreach ($test in $tests) {
        $prompt = $basePrompt.Replace($templateReview, $test.Review) + "`nBeantwoord uitsluitend de bezoekersreview die onderaan staat. Gebruik geen bestanden of hulpmiddelen."
        $promptPath = Join-Path $tempDir 'prompt.txt'
        [System.IO.File]::WriteAllText($promptPath, $prompt, [System.Text.UTF8Encoding]::new($false))

        $raw = Get-Content -Raw $promptPath | & $codex exec --ephemeral --skip-git-repo-check -C $tempDir -m gpt-6.1-sol -c 'model_reasoning_effort="low"' -
        $jsonMatches = [regex]::Matches(($raw -join "`n"), '\{\s*"labels"\s*:\s*\[[\s\S]*?\]\s*,\s*"reden"\s*:\s*"[\s\S]*?"\s*\}')
        $labels = @()
        if ($jsonMatches.Count -gt 0) {
            try { $labels = @($jsonMatches[$jsonMatches.Count - 1].Value | ConvertFrom-Json | Select-Object -ExpandProperty labels) } catch {}
        }

        $correct = ($labels.Count -eq $test.Expected.Count) -and (@(Compare-Object $labels $test.Expected).Count -eq 0)
        $results += [pscustomobject]@{
            Run = $run
            Id = $test.Id
            Expected = $test.Expected
            Labels = $labels
            Correct = $correct
            Raw = ($raw -join "`n")
        }
        Write-Host "Run $run $($test.Id): $($labels -join ', ') | goed: $correct"
    }
}

$results | ConvertTo-Json -Depth 5 | Set-Content -Encoding utf8 $resultPath
$results | Group-Object Run | ForEach-Object {
    $score = @($_.Group | Where-Object Correct).Count
    Write-Host "Score run $($_.Name): $score/10"
}
