# Value chain, 28 oktober 2026

Aangevuld op 13 december 2026: uurkost van €30 naar €10, modellen verduidelijkt en omslagpunt toegevoegd.
Aangevuld op 14 december 2026: de tijd zonder tool is nu gemeten. Alles is daarmee herrekend.

## Meting: tijd zonder tool

Gemeten met een timer op 14 december 2026, n = 3.

| Keer | Tijd | In seconden |
|---|---:|---:|
| 1 | 4 min 15 s | 255 |
| 2 | 5 min 36 s | 336 |
| 3 | 4 min 02 s | 242 |
| **Gemiddeld** | **ongeveer 4 min 38 s** | **277,7** |

## Berekening

| Schakel | Waarde | Bron |
|---|---|---|
| Zonder tool | Ingrediënten zelf bekijken en recepten vergelijken: gemiddeld 277,7 s; bereik 242–336 s | eigen meting, n = 3 |
| Score | 3 op 5; foutmarge 3–3 op 5, n = 5, 3 runs, GPT-6 Instant | `build/foutmarge.md` |
| Met tool | 10 s draaien + 5 s nakijken + 40% fouten × 277,7 s herstellen = 126,1 s, ongeveer 2 min 6 s | 10 s en 5 s: eigen schatting; foutmarge |
| Winst per taak | 277,7 s − 126,1 s = 151,6 s, ongeveer 2 min 32 s | berekening |
| Volume | 3 keer per week × 52 weken = 156 taken per jaar | eigen aanname, niet gemeten |
| Uren gewonnen | 156 × 151,6 s = 6,57 uur per jaar | berekening |
| Uurkost | €10 per uur | eigen aanname; in week 5 was dit €30 |
| Waarde | €65,69 per jaar (6,569 uur × €10) | berekening |
| Kost van de tool | 156 × €0,02496 (afgerond €0,025) = €3,89 per jaar | `build/kosten.md`; GPT-5.6 Terra, medium |
| Netto | €65,69 − €3,89 = €61,80 per jaar | berekening |
| Bereik | €52,53 tot €76,97 per jaar | laagste en hoogste gemeten tijd |
| Zwakste cijfer | De 3 keer per week: nooit gemeten. | zie hieronder |
| Omslagpunt | De tool loont vanaf ongeveer 40 s zonder tool. | zie hieronder |

## Bereik

| Tijd zonder tool | Winst per keer | Waarde per jaar | Netto per jaar |
|---|---:|---:|---:|
| Laagste: 4 min 02 s | 130,2 s | €56,42 | €52,53 |
| Gemiddeld: 4 min 38 s | 151,6 s | €65,69 | €61,80 |
| Hoogste: 5 min 36 s | 186,6 s | €80,86 | €76,97 |
| Helft van het gemiddelde: 2 min 19 s | 68,3 s | €29,60 | €25,70 |

## Zwakste cijfer: 3 keer per week

Dit is een aanname. Ik hield nooit bij hoe vaak ik de tool gebruik.

| Gebruik | Netto per jaar |
|---|---:|
| 1 keer per week | €20,60 |
| 2 keer per week | €41,20 |
| 3 keer per week | €61,80 |

De toolkost is een bedrag per run. Daarom daalt het netto bij minder gebruik, maar wordt het niet negatief.

De score op maar vijf foto's is mijn tweede zwakke cijfer. Die is wel gemeten, drie keer met dezelfde uitkomst. Bij 2 op 5 is het netto €37,73 en bij 4 op 5 €85,86 per jaar.

## Omslagpunt

- De tool spaart 60% van de tijd zonder tool uit, want bij 40% fouten moet ik opnieuw zoeken.
- Daar gaat 15 s af (draaien en nakijken) en 9 s toolkost: €0,025 aan €10 per uur is 9 s werk.
- 0,6 × tijd zonder tool > 24 s, dus tijd zonder tool > 40 s.

Mijn gemiddelde tijd is bijna 7 keer zo lang als dit omslagpunt, mijn laagste tijd 6 keer.

## Twee modellen

De score is gemeten op GPT-6 Instant, de kost op GPT-5.6 Terra, medium. Het netto bedrag combineert dus twee modellen. De kost op GPT-6 Instant is niet gemeten.
