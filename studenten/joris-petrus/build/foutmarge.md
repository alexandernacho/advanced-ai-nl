# Foutmarge, 2 december 2026

Model: claude-haiku-5-5, via `claude -p --tools ""`. n = 15 reviews, 3 runs per versie. Zelfde 15 reviews voor beide versies. Elke run in een nieuwe sessie, buiten de repo, zonder tools. De verwachte antwoorden zijn niet aan het model gegeven. Datums uit de testset zijn niet meegestuurd, alleen de sterren en de tekst.

Scoring: juist = onderwerp en ja/nee kloppen met `test-set.md`. Bij v1 tellen alleen de regels Onderwerp en Antwoorden, de regel Waarom niet. Bij v2 telt de uitvoer alleen als die precies één regel is; extra tekst is F4.

| Versie | Run 1 | Run 2 | Run 3 | Gemiddeld | Foutmarge (min–max) |
|---|---:|---:|---:|---:|---:|
| v1 (`prompt-v1.md`) | 9/15 | 9/15 | 7/15 | 8,3/15 (56%) | 7–9 |
| v2 (`prompt.md`) | 14/15 | 11/15 | 13/15 | 12,7/15 (84%) | 11–14 |

## Fouten

**v1, run 1**
- T02: prijs · nee (verwacht overig · nee). F1
- T04: stiptheid · ja (verwacht chauffeur · ja). F1
- T05: overig · ja (verwacht chauffeur · ja). F1
- T12: prijs · ja (verwacht prijs · nee). F6
- T14: overig · ja (verwacht app · ja). F1
- T15: chauffeur · ja (verwacht overig · ja). F1

**v1, run 2**
- T02: prijs · nee (verwacht overig · nee). F1
- T04: stiptheid · ja (verwacht chauffeur · ja). F1
- T05: overig · ja (verwacht chauffeur · ja). F1
- T11: prijs · ja (verwacht chauffeur · ja). F6
- T14: overig · ja (verwacht app · ja). F1
- T15: chauffeur · ja (verwacht overig · ja). F1

**v1, run 3**
- T02: prijs · nee (verwacht overig · nee). F1
- T04: stiptheid · ja (verwacht chauffeur · ja). F1
- T05: overig · ja (verwacht chauffeur · ja). F1
- T10: chauffeur · ja (verwacht app · ja). F6
- T11: prijs · ja (verwacht chauffeur · ja). F6
- T12: overig · nee (verwacht prijs · nee). F6
- T14: overig · ja (verwacht app · ja). F1
- T15: chauffeur · ja (verwacht overig · ja). F1

**v2, run 1**
- T12: overig · nee (verwacht prijs · nee). F6

**v2, run 2**
- T08: overig · nee, juist, maar met een extra zin erbij. F4
- T09: eerst prijs · nee, daarna in dezelfde uitvoer app · ja. Niet bruikbaar. F4
- T10: overig · ja (verwacht app · ja). F6
- T12: overig · nee (verwacht prijs · nee). F6

**v2, run 3**
- T08: overig · nee, juist, maar met een extra zin erbij. F4
- T10: overig · ja (verwacht app · ja). F6

## Claim

Mijn claim: "Met de regels voor chauffeur en stiptheid werkt v2 beter dan v1."

De slechtste run van v2 (11 op 15) is beter dan de beste run van v1 (9 op 15), dus het verschil valt buiten de foutmarge. De test is klein, en v2 veranderde ook de voorbeelden en het formaat, dus dit bewijst niet welke regel het verschil maakt.

**Bevestigd**
