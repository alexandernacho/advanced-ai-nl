# Lokaal model, week 8

## Mijn verwachting (vóór de run)

Mijn cloud-baseline is 10/10 op "interessant" en 9/10 op "soort werk". Mijn verwachting: het lokale model scoort lager op beide, onder 10/10 op "interessant" en onder 9/10 op "soort werk".

Waarom: Kleinere modellen scoorden eerder lager. In week 5 scoorde Haiku 5.5 lager dan Sonnet 5.5 (10/14 en 12/14, tegen 14/14 en 14/14). Gemma4 is kleiner dan Sonnet, dus ik verwacht ook een lagere score.

*Achteraf: mijn laptop heeft 8 GB, dus het werd llama3.2 (3B). Dat is nog kleiner dan gemma4.*

## Cloud-baseline
- Model: Sonnet 5.5, setup A (medium), prompt v2.
- Bron: `build/modellen.md`, week 5 (27 oktober 2026). Eén run.
- Score op T01–T14 (week 5): 14/14 "interessant", 14/14 "soort werk".
- Opnieuw gemeten op T01–T10, 1 run, prompt v2, zelfde model. Ruwe antwoorden: `build/runs-sonnet-v2-t01-t10.txt`.
- Score T01–T10 (vergeleken met `test-set.md`): **10 van 10** "interessant", **9 van 10** "soort werk". Enige fout: T03, het model zegt "afbraak", het juiste antwoord is "beide".

## Setup
- Model: `llama3.2` (3B, lokaal via Ollama). Gekozen uit de tabel voor 8 GB RAM.
- Geheugen van deze laptop: 7,8 GB RAM (8 GB-rij).
- Cloud-baseline: Sonnet 5.5, 10/10 "interessant" en 9/10 "soort werk" op T01–T10 (zie hierboven).

## Zo start je de run
Vanuit je eigen map (`studenten/milo-cappelle`), met Ollama aan en het model gedownload:

```powershell
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
```

Het script stuurt elke input (T01 t/m T10) apart naar `http://localhost:11434`. Daarna schrijft het de tabel hieronder.

## Resultaten

Gedraaid op 7 december 2026 18:52 met model llama3.2.

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? (interessant / soort werk) |
|---|---|---|---:|---|
| T01 | ja, grondwerk | {"interessant": "onzeker", "soort_werk": "geen", "reden": "Er is geen afbraak of grondwerk beschreven"} | 36.75 | fout / fout |
| T02 | onzeker, grondwerk | {"interessant": "onzeker", "soort_werk": "geen", "reden": "nivellering is geen afbraak of grondwerk"} | 8.17 | goed / fout |
| T03 | ja, beide | {"interessant": "onzeker", "soort_werk": "geen", "reden": "niet genoeg informatie over de soort werk"} | 7.98 | fout / fout |
| T04 | ja, beide | {"interessant": "onzeker", "soort_werk": "geen", "reden": "geen specifics over afbraak of grondwerk"} | 9.71 | fout / fout |
| T05 | ja, grondwerk | {"interessant": "ja", "soort_werk": "beide", "reden": "Er is afbraak (bijvoorbe. stal, voedersilo's) en grondwerk (bijv. kelders, verharding)"} | 12.71 | goed / fout |
| T06 | ja, beide | {"interessant": "ja", "soort_werk": "beide", "reden": "Er zijn zowel afbraak- als grondwerken, waaronder het slopen van varkensstallen en het aanleggen van verhardingen."} | 13.46 | goed / goed |
| T07 | ja, grondwerk | {"interessant": "onzeker", "soort_werk": "geen", "reden": "Er is geen afbraak of grondwerk beschreven."} | 9.47 | fout / fout |
| T08 | nee, geen | {"interessant": "onzeker", "soort_werk": "geen", "reden": "Er is geen afbraak of grondwerk beschreven"} | 8.64 | fout / goed |
| T09 | ja, grondwerk | {"interessant": "onzeker", "soort_werk": "geen", "reden": "er geen afbraak of grondwerk wordt beschreven"} | 9.14 | fout / fout |
| T10 | nee, geen | {"interessant": "nee", "soort_werk": "geen", "reden": "Kort omschreven: inrichten van praktijkruimte (pedicure) in woning, deze aanvraag is niet direct gerelateerd aan afbraak of grondwerk."} | 13.16 | goed / goed |

Mijn verwachting klopte, het lokale model scoort lager op beide vragen. Maar het verschil is veel groter dan ik zelf had gedacht. Haiku 5.5 had in week 5 nog een score van 10 op 14 en 12 op 14. llama3.2 haalt maar een score van 4 op 10 en 3 op 10.

Het model antwoordt bijna altijd "onzeker, geen" op elke input, met als reden "geen afbraak of grondwerk beschreven". Dat zegt het ook als er duidelijk afbraak of grondwerk staat, zoals de keermuren en reliëfwijziging bij T01. Bij T05 noemt het de stal en de voedersilo's afbraak, terwijl die gebouwd worden
Snelheid: 8 tot 13,5 seconden per input. T01 duurde 36,75 seconden, omdat het model toen nog moest laden. In totaal ongeveer 129 seconden voor 10 inputs.

Voor Deprez is dit lokale model dus niet bruikbaar. Het mist de meeste interessante aanvragen, en net die wil Deprez vinden.