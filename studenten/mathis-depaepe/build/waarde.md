# Value chain, 27 oktober 2026

Model: Sonnet 5.5 (`claude-sonnet-5-5`), effort medium, prompt v4. Basis: de value chain uit `posts/week-04.md`, aangevuld met fouten herstellen, de foutmarge en de prijs van Sonnet.

| Schakel | Waarde | Bron |
|---|---|---|
| Met de hand | Lezen 8 min · velden opzoeken 3 min · prijzen vergelijken 5 min · handelaar bekijken 3 min = **19 min**. De tool vervangt lezen en velden opzoeken: **11 min** | geschat (week 4) |
| Score | 97,7 op 100 velden gemiddeld (foutmarge 97–98, n = 10, 3 runs) | gemeten (`foutmarge.md`) |
| Met de tool | Draaien 6 s · nakijken 3 min · fouten herstellen 10 velden × 2,3% fout × 120 s = 28 s · samen **3,57 min**. Vergelijken en handelaar blijven met de hand. | draaien gemeten (Sonnet, gemiddeld 5,9 s, n = 30), nakijken geschat (week 4), 120 s per fout veld geschat |
| Winst per advertentie | 11 − 3,57 = **7,43 min** | |
| Volume | 20 per dag · 140 per week · 600 per maand · 7.200 per jaar | geschat, 7 dagen per week |
| Uren gewonnen | 2,5 u per dag · 17,3 u per week · 74 u per maand · **892 u per jaar** | |
| Uurkost | **€ 15**. Ik gebruik de tool voor mezelf, er is geen werkgever. Voor een werkgever zou het € 22,50 zijn (€ 15 × 1,5). | aanname: mijn uurloon in de beachbar |
| Waarde | 892 × 15 = **€ 13.381 per jaar** | |
| Kost van de tool | 7.200 × € 0,00677 = **± € 49 per jaar** (Sonnet 5.5, mijn deel: 1.631 tokens in, 426 uit) | gemeten (`modellen.md`) |
| Netto | **± € 13.332 per jaar** | |
| Bereik | Bij 97 op 100: ± € 13.091 · bij 98 op 100: ± € 13.451 | foutmarge |
| Met uurkost werkgever (€ 22,50) | ± € 20.023 per jaar | ter vergelijking |
| Zwakste cijfer | 20 advertenties per dag: geschat. Bij 10 per dag blijft er ± € 6.666 per jaar over. | |

De foutmarge verschuift het netto met ± € 180. Het volume (20 of 10 per dag) verschuift het met ± € 6.666. Mijn zwakste cijfer is dus het volume, niet de score.

Nakijken duurt tussen de 2 en 3 minuten. Ik reken met 3 minuten, het voorzichtige cijfer. Met 2 minuten: met de tool 2,57 min, winst 8,43 min, 1.012 u per jaar, netto ± € 15.125 per jaar.

Met Haiku 5.5 (94–95 op 100) zou herstellen 60–72 s per advertentie kosten in plaats van 28 s.

## Update 11 december (v5)

Herrekend met de v5-score, zodat dit bestand en mijn memo overeenkomen. Model: Sonnet 5.5, effort medium, prompt v5.

| Schakel | Waarde | Bron |
|---|---|---|
| Score | 567 van 600 velden juist: 33 fout = **5,5 %** (n = 30, 2 runs) | gemeten (`log.md`, 30 november) |
| Fouten herstellen | 10 velden × 5,5 % × 2 min = **1,1 min** | 2 min per fout veld geschat |
| Met de tool | 0,1 + 3 + 1,1 = **4,2 min** | draaien gemeten, nakijken geschat |
| Winst per advertentie | 11 − 4,2 = **6,8 min** | handtijd geschat |
| Uren gewonnen | 6,8 × 7.200 / 60 = **816 u per jaar** | volume geschat |
| Netto | 816 × € 15 − € 49 = **± € 12.191 per jaar** | kost gemeten met prompt v4 |
| Break-even | Duurt het met de hand minder dan **4,2 min**, dan verlies ik tijd met de tool. | |
| Bij 5,5 min met de hand | 1,3 min winst, **± € 2.291 netto** per jaar | |

Zwakste cijfer nu: de handtijd van 11 minuten, geschat, niet gemeten. Het volume verandert hoeveel ik win, niet of het antwoord ja is.
