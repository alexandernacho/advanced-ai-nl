# Week 7: test van skill v2 `stuklijst-v2` (T01, T04, T08, 1 run per test)

**Skill v2:** `.claude/skills/stuklijst-v2/SKILL.md`. Dezelfde regels als v1, plus drie wijzigingen:
1. "Vanuit kast" of "in de kast" betekent zekeringkast.
2. Condensafvoer kan `condensbuis (pompje)` zijn.
3. Kabelgoot: alle meters van de installatie samen, delen door 2, naar boven afronden. Eén rij, niet per stuk.

**Model:** Opus 5.5, effort medium, nieuwe sessie zonder tools per test. Zelfde inputs en scorecriteria als v1.
**Baseline:** de v1-resultaten staan ongewijzigd in `build/week7-skill-tests/resultaten.md`.
**Ruwe output:** `T01_run1_v2.out`, `T04_run1_v2.out`, `T08_run1_v2.out`

## Vergelijking v1 en v2

| Test | Verwachte onderdelen | v1 juist | v2 juist | Wat veranderde |
|---|---|---|---|---|
| T01 | 9 | 8 | 9 | Aansluitpunt voeding nu `zekeringkast`. |
| T04 | 10 | 10 | 10 | Geen verandering in de verwachte onderdelen. |
| T08 | 7 | 5 | 6 | Kabelgoot nu 3 stuks. Condensbuis herkend. Maar de rij "3 condenspompen" is verdwenen. |
| **Totaal** | **26** | **23 (88%)** | **25 (96%)** | |

## Per test

- **T01:** volledig juist. De rij "Aansluitpunt voeding" staat nu op `zekeringkast`, met bron `notities`.
- **T04:** volledig juist. Kabelgoot 13 stuks. Er is een extra rij `Verloop` op onbekend, dat is niet verwacht maar ook niet fout.
- **T08:** één fout, en dat is een regressie. In v1 stond er een rij "Condenspomp 3 stuks". In v2 staat het pompje alleen als type bij units 2 tot en met 4, zonder aantal. Het verwachte antwoord vraagt om 3 condenspompen. Kabelgoot (3 stuks) en condensbuis zijn nu wel juist.

## Wat nog niet gedaan is
- Geen herhaalde runs. Eén run per test.
- De regressie op T08 (aantal condenspompen) is niet opgelost. Die kan in een volgende versie met een extra regel "Condenspompen (aantal)" in de uitvoertabel.
- v1 is niet overschreven.
