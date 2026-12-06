# Value chain, week 5 (concept)

Model: Haiku 5.5, medium (setup B). Score: 9/10, foutmarge 9–9 (n = 10, 3 runs). Zie `foutmarge.md` en `modellen.md`.

| Schakel | Waarde | Bron |
|---|---|---|
| 1. Met de hand | 80 s (openen, lezen, zoeken, controleren, invoeren) | eigen schatting, week 4, niet gemeten |
| 2. Met de tool | draaien 10 s + nakijken 25 s + fouten herstellen 10% × 80 s = 8 s · samen **43 s** | draaien: gemeten (API, week 4) · nakijken: schatting · fouten: 1 op 10 (score 9/10) |
| 3. Winst per taak | 80 − 43 = **37 s** | |
| 4. Hoe vaak | 4.000 per maand · **48.000 per jaar** (200 per dag × 20 dagen × 12)¹ | schatting, zie `kosten.md` |
| 5. Uren per jaar | 37 s × 48.000 = 1.776.000 s = **493 uur per jaar** | |
| 6. Uurkost | €19,47 bruto × 1,5 = **€29,21 voor de werkgever** | bruto: Indeed via week 4 · factor 1,5: README week 5 |
| 7. Waarde | 493,3 × €29,21 = **€14.410 per jaar** | |
| 8. Kost van de tool | 48.000 × $0,000341 = $16,37 ≈ **€14,73 per jaar** (Haiku 5.5, 2.400 in + gemiddeld 202 uit) | gemeten output, tabelprijs |
| 9. Netto | €14.410 − €14,73 = **≈ €14.395 per jaar** | |
| 10. Bereik | Score 9/10 is de laagste én de hoogste (foutmarge 9–9): bereik is 0. | foutmarge |

## Zwakste cijfer

De 80 seconden met de hand. Die is geschat, niet gemeten. Met de formule `winst = 0,9 × handtijd − 35 s` ligt de winst al bij 0 als de handtijd onder **39 s** komt:

- Handtijd 80 s: winst 37 s, netto ≈ €14.395 per jaar.
- Handtijd halveren naar 40 s: winst 1 s, netto ≈ €375 per jaar.

De score (9 of 10 juist) verandert het netto veel minder dan de handtijd.

¹ Volume: in je week 4-post staat 52.000 runs per jaar (260 werkdagen). Hier is 48.000 gebruikt, zoals in `kosten.md` (20 werkdagen per maand). Met 52.000 wordt de waarde ongeveer 8% hoger: ongeveer €15.610 per jaar in plaats van €14.410.

## Te kiezen door jou

1. **Handtijd**: gekozen: schatting van 80 s behouden. Staat zo in de post, als zwakste cijfer.
2. **Uurkost**: gekozen: bruto × 1,5, zoals de README voor week 5 vraagt.
