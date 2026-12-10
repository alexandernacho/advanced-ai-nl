# Lokale run

## Verwachting (vóór de run)

Ik denk dat alles nu duidelijk genoeg is en 10/10 haalbaar is, aangezien het model nu ook vragen stelt als hij iets niet weet.

## Opzet

- Lokaal model: `gemma4:e2b-it-q4_K_M` (Ollama)
- Geheugen van deze laptop: 16 GB
- Laatste cloud-score: 9 van 10 (Run 3, 20 oktober 2026, Claude Haiku 5.5, uit `build/log.md`)
- Prompt: de huidige `build/prompt.md` (met legende, bronregels en vraag). Let op: de cloud-score van 9 van 10 is gemeten met een oudere versie, zonder de legende.

## Zo start je de run

Wifi uit. Makkelijkst: dubbelklik `build\lokaal-run.bat` in de Verkenner.

Of open een gewone terminal (PowerShell) in je eigen map (`studenten/tuncay-ozer`) en plak:

```
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
```

## Resultaten 2026-12-08 18:29 (gemma4:e2b-it-q4_K_M)

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | incline dumbbell press \| ? \| 6 \| 36 \| ? \| ? \| ? | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| incline dumbbell press \| 36 \| 6 \| ? \| ? \| ? \| \|<br><br>Bron: inc db, incline dumbbell press | 25.4 | fout: 36 bij sets in plaats van gewicht |
| T02 | lopen \| ? \| ? \| ? \| 5 \| 36 \| ? | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| lopen \| ? \| ? \| ? \| 5 \| 36 \| \|<br><br>Bron: km, lopen is de enige cardio die ik track | 3.6 | goed |
| T03 | ? \| ? \| ? \| ? \| ? \| ? \| chestday niet optimaal | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| inc db \| ? \| ? \| ? \| ? \| ? \| niet optimaal \|<br><br>Bron: inc db, incline dumbbell press | 3.5 | fout: oefening ingevuld, maar het is een gevoel, hoort in notitie |
| T04 | ? \| ? \| ? \| ? \| ? \| ? \| Chestday niet gevoeld. | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| inc db \| ? \| ? \| ? \| ? \| ? \| niet gevoeld \|<br><br>Bron: inc db, incline dumbbell press | 3.2 | fout: zelfde als T03 |
| T05 | rij 1: dumbbell press \| ? \| ? \| ? \| ? \| ? \| ? / rij 2: cardio \| ? \| ? \| ? \| ? \| 30 \| ? | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| db press \| ? \| ? \| ? \| ? \| 30 \| \|<br><br>Bron: db press, dumbbell press | 3.4 | fout: geen 2 rijen |
| T06 | bench \| 3 \| 5 \| 80 \| ? \| ? \| vorige week 77,5 | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| bench press \| 3 \| 5 \| 80 \| ? \| ? \| progressie \|<br><br>Bron: bench, bench press | 4.1 | goed (enkel notitie anders) |
| T07 | deadlift \| ? \| 3 \| 140 \| ? \| ? \| rug deed raar, gestopt | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| deadlift \| 3 \| 140 \| ? \| ? \| ? \| ma rug deed raar dus gestopt. morgen ff rust denk ik \|<br><br>Bron: Benen, deadlift | 4 | fout: sets in plaats van reps, reps in plaats van gewicht |
| T08 | pullups \| ? \| 8 \| ? \| ? \| ? \| begin dit jaar 2 | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| pull ups \| 8 \| ? \| ? \| ? \| ? \| begin dit jaar was da er 2 \|<br><br>Bron: Rug + biceps, pull-ups | 3.9 | fout: reps en sets omgewisseld |
| T09 | lopen \| ? \| ? \| ? \| 5 \| 32 \| laatste 1.5km zwaar | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| lopen \| ? \| ? \| ? \| 5 \| 32 \| laatste 1.5km zwaar \|<br><br>Bron: km, lopen is de enige cardio die ik track | 4.3 | goed |
| T10 | spider curl \| 3 \| 12 \| 12 \| ? \| ? \| ? | \| oefening \| sets \| reps \| gewicht (kg) \| afstand (km) \| tijd (min) \| notitie \|<br>\|---\|---\|---\|---\|---\|---\|---\|<br>\| spidercurl \| 3 \| 12 \| ? \| ? \| ? \| \|<br><br>Bron: Rug + biceps, spider curls | 3.7 | fout: gewicht staat er niet |
**Score lokaal: 3 van 10** (T02, T06, T09 goed).

## Vergelijking

| | Cloud (je laatste meting) | Lokaal |
|---|---|---|
| Model | Claude Haiku 5.5 | gemma4:e2b-it-q4_K_M |
| Geheugen van je laptop | n.v.t. | 16 GB |
| Score op T01–T10 | 9 van 10 | 3 van 10 |
| Kost per run | $0,0061 (week 4) | € 0 |
| Tijd per input | niet gemeten | 3 à 4 s (eerste input 25 s, model laden) |
| Hoe faalde het? | T02: lopen niet herkend | 4× cijfers in de verkeerde kolom (T01, T07, T08, T10), 2× een gevoel als oefening (T03, T04), 1× twee oefeningen in één rij (T05) |
| Waar ging je data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

## Per input, naast mijn vorige runs

| Input | Run 3, week 4 (Haiku 5.5) | Lokaal (gemma4) |
|---|---|---|
| T01 | goed | fout |
| T02 | fout | goed |
| T03 | goed | fout |
| T04 | goed | fout |
| T05 | goed | fout |
| T06 | goed | goed |
| T07 | goed | fout |
| T08 | goed | fout |
| T09 | goed | goed |
| T10 | goed | fout |
| **Score** | 9 van 10 | 3 van 10 |

## Verklaring

Mijn verwachting (10 van 10) klopte niet: het werd 3 van 10. Ik denk dat het model dat niet lokaal was veel meer kon nadenken en redeneren, omdat het op grote servers draait. Ik zou het niet aanraden om het lokaal te gebruiken.

Let op: de cloud-score is gemeten met een oudere prompt (zonder legende en bronregels). Er veranderden dus twee dingen tegelijk: het model en de prompt.