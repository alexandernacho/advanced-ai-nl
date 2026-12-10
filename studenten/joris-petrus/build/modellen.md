# Modeltest, week 5

Gok, geschreven vóór de runs:

Ik denk dat C (Opus) het best scoort. B (Haiku) is goed genoeg voor mijn echte taak, omdat een review labelen een eenvoudige taak is.

## Setups

| Setup | Tool | Model | Effort |
|---|---|---|---|
| A | Claude | Sonnet 5.5 | medium |
| B | Claude | Haiku 5.5 | standaard |
| C | Claude | Opus 5.5 | standaard |

Prompt: `prompt.md` (v2). Inputs: T01 tot T15 uit `test-set.md`, 1 run per setup, zonder tools, elke run in een nieuwe sessie buiten de repo.

## Resultaten

Gedraaid op 10 december 2026. n = 15 (T01 tot T15), 1 run per setup, prompt v2 (`prompt.md`), zonder tools, elke run in een nieuwe sessie. De verwachte antwoorden zijn niet aangepast. Uitvoer staat in `runs/modellen/out/`.

Juist = onderwerp en ja/nee kloppen met `test-set.md`. Extra tekst naast het antwoord telt als fout (F4), zoals in `foutmarge.md`.

| Setup | Model | Effort | Score (n = 15) | Binnen foutmarge (11–14 van 15)? | Output-tokens per run | Kost per run | Per jaar |
|---|---|---|---:|---|---|---|---|
| A | Sonnet 5.5 | medium | 14/15 | ja | 131 | $0,00211 (± €0,0019) | ± €0,09 |
| B | Haiku 5.5 | standaard | 12/15 | ja | 118 | $0,00013 (± €0,0001) | ± €0,006 |
| C | Opus 5.5 | standaard | 12/15 | ja | 58 | $0,00277 (± €0,0025) | ± €0,12 |

**Fouten**

- A: T12 overig · ja (verwacht prijs · nee).
- B: T04 extra zin vóór het antwoord (F4). T10 overig · ja (verwacht app · ja). T12 overig · ja (verwacht prijs · nee).
- C: T05 overig · ja (verwacht chauffeur · ja). T12 prijs · ja (verwacht prijs · nee). T14 overig · ja (verwacht app · ja).

**Vergelijking met mijn gok**

- Deel 1, "C scoort het best": niet bevestigd. A scoort het hoogst (14/15), B en C scoren gelijk (12/15). Alle drie vallen binnen de foutmarge van 11 tot 14, dus op score zijn ze niet te onderscheiden.
- Deel 2, "B is goed genoeg": bevestigd op score. B haalt 12/15, binnen de foutmarge.

**Kostenmeting** (`--output-format json`, 45 nieuwe calls, dezelfde 15 inputs). Gemiddeld per run, over 15 inputs:

| Setup | Input (niet gecachet) | Cache schrijven | Cache lezen | Output | Kost per run |
|---|---:|---:|---:|---:|---:|
| A · Sonnet 5.5 medium | 2 | 105 | 3.753 | 131 | $0,00211 |
| B · Haiku 5.5 | 2 | 106 | 4.577 | 118 | $0,00013 |
| C · Opus 5.5 | 2 | 105 | 3.826 | 58 | $0,00277 |

Kost per run = tokens × de prijs per miljoen uit de cursustabel (Sonnet 2/10, Haiku 0,10/0,50, Opus 4/20; cache schrijven tegen de hoogste prijs, cache lezen tegen de lage prijs). Dollar × 0,92 = euro. Per jaar reken ik met 48 runs per jaar: je volume uit `kosten.md` (± 4 per maand). Dat getal is een aanname.

Opmerking: de `total_cost_usd` uit de JSON komt overeen met mijn berekening, ook voor Haiku. Dat strookt niet met de waarschuwing uit de cursus over /cost. Ik heb het niet verder onderzocht.

**Conclusie:** op score geen verschil tussen de drie setups, binnen de foutmarge. Haiku 5.5 kost ongeveer 16 keer minder dan Sonnet en 21 keer minder dan Opus per run. Ik kies dus B (Haiku 5.5), zoals mijn gok zei.

De kostenmeting draaide met dezelfde inputs maar als tweede run. De scores daarvan telde ik niet mee (zie `log.md`). De scores in de tabel hierboven zijn van de eerste run.
