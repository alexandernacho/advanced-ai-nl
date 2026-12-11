# Lokaal model: voorspelling en resultaten

Datum voorspelling: 2026-12-11 (voor ik iets lokaal draaide)

## Voorspelling (vooraf geschreven)

Een klein lokaal model haalt waarschijnlijk slechter dan Haiku. Mijn cijfer: **4 op 10** (beide labels juist, T01 tot T10), tegenover 6 op 10 voor Haiku (v2).

Reden: een klein lokaal model weet minder en maakt sneller fouten bij moeilijkere vragen dan Haiku.

## Setup

- Tool: Ollama
- Model: llama3.2:3b (ongeveer 3 miljard parameters, ongeveer 2 GB)
- Laptop: MacBook Air van Hailey
- Prompt: `build/prompt.md` (v2), ongewijzigd
- Aantal runs per review: 2

## Resultaten per review

Juist = topic en reply allebei juist, volgens mijn antwoord in `test-set.md`.

| Review | Lokaal run 1 | Lokaal run 2 | Juist? | Foutklasse (F1 tot F6) | Haiku v2 |
|---|---|---|---|---|---|
| T01 | General / no reply | General / no reply | nee, nee | F1, F1 (juist: Room / this week) | |
| T02 | General / no reply | General / no reply | nee, nee | F1, F1 (juist: Price and value / this week) | |
| T03 | Room / 24 hours | Room / 24 hours | nee, nee | F1, F1 (topic Room i.p.v. Price and value) | |
| T04 | Service and staff / 24 hours | Service and staff / 24 hours | ja, ja |  | |
| T05 | Room / 24 hours | Noise / 24 hours | nee, ja | F1 en F6 (wisselend) | |
| T06 | Room / 24 hours | Room / 24 hours | nee, nee | F1, F1 (topic Room i.p.v. Cleanliness) | |
| T07 | General / no reply | General / no reply | ja, ja |  | |
| T08 | Cleanliness / this week | Room / no reply | nee, nee | F1 en F6 (wisselend) | |
| T09 | General / no reply | Price and value / this week | nee, ja | F1 en F6 (wisselend) | |
| T10 | General / 24 hours | General / no reply | nee, nee | F1, F1 en F6 (wisselend) | |

## Totaal

- Lokaal: 6 van 20 runs juist (n = 10, 2 runs), dus 3 op 10. Alleen topic: 6 van 20. Alleen reply: 12 van 20. Juist in beide runs: 2 reviews (T04, T07)
- Haiku v2: 6 op 10
- Voorspelling 4 op 10 (slechter dan Haiku): de richting klopte, het model deed het nog iets slechter dan ik dacht: 3 op 10.

## Wat viel op

- Voorlopige beoordeling door Claude volgens jouw antwoorden in test-set.md. Controleer ze zelf.
- Snelheid: ongeveer 1,3 tot 6,8 seconden per run op de MacBook Air, zonder internet en zonder kosten per run.
- 4 reviews gaven een ander antwoord bij dezelfde input (T05, T08, T09, T10): F6.
