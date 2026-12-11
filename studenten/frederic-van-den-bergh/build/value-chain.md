# Value chain, 11 december 2026 (bijgewerkt na de meting)

Taak: een melding van een chauffeur ordenen (soort en dringendheid). Netto per jaar voor het transportbedrijf van mijn vader.

De tijd van de chauffeur (2 min) is in beide gevallen gelijk. Die telt daarom niet mee in het verschil. Alleen de tijd van mijn vader telt.

| Schakel | Waarde | Bron |
|---|---|---|
| 1. Met de hand (vader) | 1 min per melding | gemeten: 10 meldingen getimed bij mijn vader, allemaal rond 1 min |
| 2. Met de tool (vader) | 0,5 min openen en draaien + 1 min nakijken + herstel | openen en nakijken: schatting; herstel: fout-deel × 2 min |
| Herstel | 1,0 min (score 5/10) · 0,8 min (score 6/10) | fout-deel uit de score × 2 min per fout: schatting |
| 3. Verschil per melding | tool − hand: **−1,5 min** (5/10) · **−1,3 min** (6/10) | |
| 4. Volume | 4 à 5 per week, 240 per jaar | bevestigd door mijn vader |
| 5. Uren per jaar | verschil × 240: **−6 u** (5/10) · **−5,2 u** (6/10) | |
| 6. Uurkost | **150 euro** = bruto uurloon 100 euro × 1,5 | uurloon bevestigd door mijn vader; factor 1,5 volgens de cursusregel |
| 7. Kost van de tool (tokens) | ± €0,09 tot €0,13 per jaar | gemeten: €0,09 in `kosten.md` (1 run, bovengrens), €0,13 in `modellen.md` (andere run); prijs Haiku 5.5 |
| 8. Netto per jaar | uren × 150 − kost van de tool: **± −€900** (5/10) · **± −€780** (6/10) | |

## Bereik (score v2: 5 tot 6 op 10)

| | Score 5/10 (50% fout) | Score 6/10 (40% fout) |
|---|---:|---:|
| Herstel per melding | 1,0 min | 0,8 min |
| Met de tool per melding (0,5 + 1 + herstel) | 2,5 min | 2,3 min |
| Verschil met de hand (1 min) | −1,5 min | −1,3 min |
| Uren per jaar | −6 u | −5,2 u |
| **Netto per jaar** | **± −€900** | **± −€780** |

Bereik: **de tool kost ± €780 tot €900 per jaar aan tijd**, bij 240 meldingen per jaar. Bij 4 meldingen per week (208 per jaar) en score 5/10 is het ± −€780. Bij 5 per week (260 per jaar) en score 5/10 is het ± −€975.

## Zwakste cijfer

- De tijd met de tool (0,5 min openen, 1 min nakijken, herstel) is een schatting, niet gemeten.
- Het kantelpunt: de tool wint pas tijd als openen, nakijken en herstel samen onder 1 minuut blijven. Nu zit het op 2,3 tot 2,5 minuut.
- Het volume (4 à 5 per week) is een bevestiging van mijn vader, niet gemeten.

## Let op

- De score komt van mijn testset (tien moeilijke berichten, bewust gekozen). Het echte aandeel fouten kan lager of hoger zijn.
- Het herstel van 2 minuten per fout gaat uit van één foute melding die je vader zelf moet herdoen. Het is een schatting.

## Nog niet gemeten

- De tijd met de tool, van begin tot eind, met de hand en met de tool bij mijn vader.
- Het aandeel fouten op echte meldingen (nu alleen de testset).
- De factor 1,5 voor de werkgeverskost van een bestuurder: bron en bevestiging nog nodig.
