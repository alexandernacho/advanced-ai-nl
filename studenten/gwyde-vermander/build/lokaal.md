## Mijn verwachting (vóór de run, 6 december 2026)
Ik verwacht dat het lokale model lager scoort en een resultaat zal opleveren van een 5 of 6 op 10, omdat het veel kleiner is dan Claude Code en mijn prompt in Claude langer is.

## Opzet van deze run

| | |
|---|---|
| Model | `gemma4:e2b-it-q4_K_M` (lokaal, via Ollama 0.40.21) |
| Geheugen van deze laptop | 15,3 GB RAM |
| Prompt | v3 (`build/prompt-v3.md`), ongewijzigd |
| Inputs | T01 tot T20 uit `build/test-set.md` |
| Datum van vandaag in de prompt | 7 oktober 2026 (T01–T10), 27 oktober 2026 (T11–T20), zoals in mijn cloud-runs |

Mijn laatste cloud-scores uit `build/log.md`, waarmee ik vergelijk:

| Meting | Model | Score |
|---|---|---|
| T01–T10 | Sonnet 5.5 (effort medium, 3 runs) | 8 op 10 |
| T01–T10 | Opus 5.5 en Haiku 5.5 (3 runs) | 7 tot 8 op 10 |
| T01–T20 | Sonnet 5.5 (3 runs) | 14 op 20 |
| T01–T20 | Opus 5.5 en Haiku 5.5 (3 runs) | 13 tot 14 op 20 |

## Zo start je de run

Zet eerst je wifi uit. Open dan een gewone PowerShell-terminal in `studenten/gwyde-vermander` en plak:

```
powershell -ExecutionPolicy Bypass -File build/lokaal-run.ps1
```

Het script draait T01 tot T20, toont elk antwoord op het scherm zodra het binnen is, en schrijft de tabel hieronder. Daarna vul je zelf de kolom "goed?" en de twee scores in.

<!-- RESULTATEN -->

## Resultaten lokale run (08-12-2026 12:54)

Model: gemma4:e2b-it-q4_K_M. Prompt: v3. Gedraaid zonder internet, alleen localhost.

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | uitgeschakeld | ```json { "label": "uitgeschakeld", "reden": "Het meest recente bericht vermeldt een complexe sleutelbeenbreuk en een bloeding bij de heup, wat duidt op een ernstige blessure." } ``` | 0.7 | ✔ |
| T02 | in herstel | ```json { "label": "in herstel", "reden": "Het meest recente bericht geeft aan dat de ploeg geen datum heeft vastgesteld voor hervatting van de volledige training of terugkeer in competitie." } ``` | 0.4 | ✔ |
| T03 | vermoeid | ```json { "label": "vermoeid", "reden": "Het meest recente bericht beschrijft dat hij de koers moest lossen in haar zwaarste fase, nadat hij amper enkele dagen eerder de Vuelta a España had voltooid." } ``` | 0.4 | ✔ |
| T04 | goed | {"label": "goed", "reden": "De berichten suggereren een sterke mentale staat en vertrouwen in zichzelf, wat wijst op goede vorm."} | 0.3 | ✔ |
| T05 | geen info | ```json { "label": "uitgeschakeld", "reden": "Het meest recente bericht geeft aan dat Julian Alaphilippe per direct stopt met wielrennen." } ``` | 0.3 | ✘ |
| T06 | geen info | ```json { "label": "vermoeid", "reden": "Het meest recente bericht beschrijft een incident waarbij hij 'woest' was en hij besloot de koers te stoppen, wat duidt op een negatieve fysieke staat of extreme vermoeidheid." } ``` | 0.5 | ✘ |
| T07 | geen info | {"label": "goed", "reden": "Het meest recente bericht zegt dat hij een overwinning heeft behaald, wat wijst op goede vorm."} | 0.3 | ✘ |
| T08 | vermoeid | ```json { "label": "uitgeschakeld", "reden": "Een bron vertelde dat hij niet goed was en dat hij de wedstrijd door mocht laten, wat wijst op een fysieke beperking." } ``` | 0.5 | ✘ |
| T09 | vermoeid | ```json { "label": "in herstel", "reden": "Het meest recente bericht geeft aan dat de ontwikkeling goed ging en hij klaar is om te koersen, maar het eerdere nieuws duidt op een recente blessure en afwachting." } ``` | 0.5 | ✘ |
| T10 | in herstel | ```json { "label": "in herstel", "reden": "Het meest recente bericht vermeldt dat het herstel bevredigend is en er geen medische belemmering zou zijn om aan wedstrijden deel te nemen." } ``` | 0.4 | ✔ |
| T11 | uitgeschakeld | {"label": "uitgeschakeld", "reden": "Het meest recente bericht meldt dat hij een arm gebroken heeft en donderdag wordt geopereerd."} | 0.3 | ✔ |
| T12 | in herstel | ```json { "label": "uitgeschakeld", "reden": "Het meest recente bericht stelt dat hij is geopereerd nadat hij een breuk aan zijn C3-wervel had opgelopen." } ``` | 0.3 | ✘ |
| T13 | goed | ```json { "label": "goed", "reden": "Het bericht geeft aan dat Van der Hoorn zich 'weer de oude' voelde en dat hij 'best goed te spreken' is over zijn vorm." } ``` | 0.4 | ✔ |
| T14 | uitgeschakeld | {"label": "uitgeschakeld", "reden": "Het meest recente bericht stelt dat hij de komende maanden niet in het veld zal zijn vanwege de operaties en de knie die vastzit."} | 0.3 | ✔ |
| T15 | vermoeid | ```json { "label": "vermoeid", "reden": "Het meest recente bericht geeft aan dat vermoeidheid van het reizen hem parten speelde op de laatste beklimmingen." } ``` | 0.4 | ✔ |
| T16 | goed | ```json { "label": "geen info", "reden": "Het bericht is een algemene uitspraak over de verwachting voor het jaar, en geeft geen specifieke informatie over de huidige fysieke toestand van Matteo Jorgenson." } ``` | 0.5 | ✘ |
| T17 | geen info | ```json { "label": "vermoeid", "reden": "Het meest recente bericht geeft aan dat hij 'wat kleine pijntjes' heeft en het 'niet geweldig' draait, wat duidt op vermoeidheid." } ``` | 0.4 | ✘ |
| T18 | goed | ```json { "label": "goed", "reden": "De berichten wijzen op een succesvolle prestatie en het hebben van de benen om de inspanning te belonen." } ``` | 0.4 | ✔ |
| T19 | in herstel | ```json { "label": "in herstel", "reden": "Het meest recente bericht vermeldt dat hij verkouden was en net niet helemaal fit, wat duidt op een recente fysieke tegenvaller." } ``` | 0.4 | ✔ |
| T20 | goed | ```json { "label": "goed", "reden": "De renner geeft aan dat hij een betere periode heeft en dat het trainen makkelijker ging." } ``` | 0.4 | ✔ |

Score op T01–T10: 5 van 10

Score op T01–T20: 12 van 20

## Vergelijking cloud tegen lokaal

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Sonnet 5.5, effort medium | gemma4:e2b-it-q4_K_M |
| Geheugen van mijn laptop | niet van toepassing | 15,3 GB |
| Score op T01–T10 | 8 van 10 (3 runs) | 5 van 10 (1 run) |
| Score op T01–T20 | 14 van 20 (3 runs) | 12 van 20 (1 run) |
| Kost per run | € 0,026 (Sonnet 5.5, week 5) | € 0 |
| Tijd per input | ± 7 s (gemeten in week 4) | 0,3 tot 0,7 s |
| Hoe faalde het? | Te voorzichtig: kiest 'geen info' bij gemengde signalen (T03, T09) | Volgt mijn regels minder goed (zie hieronder) |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

## Hoe faalde het lokale model?
1. Het volgt mijn regels minder goed: het gebruikt een uitslag als bewijs (T07), en ziet emotie of stoppen als een lichamelijke toestand (T05, T06).
2. Vorm: bij 16 van de 20 antwoorden zette het de JSON in een codeblok, terwijl mijn prompt 'één JSON-object en verder niets' vraagt.
3. Maar: het had T03 en T19 juist, waar de cloud ze fout had. Twee modellen met een gelijkaardige score falen dus op andere plekken.
4. Snelheid: 0,3 tot 0,7 seconden per input, en € 0 per run. Mijn data verliet mijn laptop niet.

## Klopte mijn verwachting?
Ja. Ik verwachtte 5 of 6 op 10, en het lokale model haalde 5 van 10 op T01–T10.
