# Lokaal model

## Mijn verwachting (vóór de run)

Ik verwacht een lagere score dan in de cloud (10 op 10 op T01–T10), omdat een klein model op mijn laptop minder slim is dan Haiku.

## Resultaten

- Model: gemma4:e2b-it-q4_K_M
- Geheugen van deze laptop: 15,7 GB
- Mijn laptop heeft dus de rij van 16 GB uit de tabel in week-8.
- Mijn laatste cloud-score: 10 op 10 op T01-T10 (uit build/log.md, run 1, v2)

| ID | Verwacht | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | chauffeur · ja | chauffeur · ja | 0.4 | ja |
| T02 | overig · nee | overig · nee | 0.9 | ja |
| T03 | app · ja | app · ja | 0.8 | ja |
| T04 | chauffeur · ja | chauffeur · ja | 0.8 | ja |
| T05 | chauffeur · ja | chauffeur · ja | 0.8 | ja |
| T06 | prijs · ja | prijs · ja | 0.7 | ja |
| T07 | app · ja | app · ja | 0.8 | ja |
| T08 | overig · nee | overig · nee | 0.8 | ja |
| T09 | app · ja | app · ja | 0.7 | ja |
| T10 | app · ja | app · ja | 0.8 | ja |

## Vergelijking cloud tegen lokaal

| | Cloud (je laatste meting) | Lokaal |
|---|---|---|
| Model | claude-haiku-5-5, via `claude -p` (volgens foutmarge.md, 2 december) | gemma4:e2b-it-q4_K_M |
| Geheugen van je laptop | n.v.t., draait op de servers van de aanbieder | 15,7 GB |
| Score op T01–T10 | 10 van 10 (run 1) | 10 van 10 |
| Kost per run | € 0,0077 (uit week 4, schatting op basis van Haiku 4.5-prijzen) | € 0 |
| Tijd per input | Niet per input gemeten. Week 4: draaien 4 s (gemeten met /cost, één review) | 0,7 tot 0,9 s |
| Hoe faalde het? | Run 1: geen fout. Run 2: T05 één keer fout (overig in plaats van chauffeur, F6) | Geen fout op T01–T10 |
| Waar ging je data naartoe? | De servers van de aanbieder | Bleef op je laptop |

## Per input naast mijn vorige runs

| Input | Verwacht | v2, run 1 (cloud) | v2, run 2 (cloud) | Lokaal (gemma4) |
|---|---|---|---|---|
| T01 | chauffeur · ja | goed | goed | goed |
| T02 | overig · nee | goed | goed | goed |
| T03 | app · ja | goed | goed | goed |
| T04 | chauffeur · ja | goed | goed | goed |
| T05 | chauffeur · ja | goed | fout (overig · ja, F6) | goed |
| T06 | prijs · ja | goed | goed | goed |
| T07 | app · ja | goed | goed | goed |
| T08 | overig · nee | goed | goed | goed |
| T09 | app · ja | goed | goed | goed |
| T10 | app · ja | goed | goed | goed |
| **Score** | 10 van 10 | 10 van 10 | 9 van 10 | 10 van 10 |

## Lokaal chatten (stap 2, zonder internet)

- **Rit-vraag:** het model gaf een algemene checklist, geen antwoord op mijn concrete rit.
- **Nieuws-vraag ("Wat is het nieuws van vandaag?"):** het model zei dat het geen live nieuws heeft, en dat zijn kennis tot januari 2025 gaat.

## Zo start je de run

Vanuit je eigen map (studenten\joris-petrus):

```
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
```
