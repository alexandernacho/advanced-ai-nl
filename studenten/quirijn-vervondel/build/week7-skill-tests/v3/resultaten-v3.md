# Week 7: test van skill v3 `stuklijst-v3` (T01, T04, T08, 1 nieuwe sessie per test)

**Skill v3:** `.claude/skills/stuklijst-v3/SKILL.md`. Gelijk aan v2, plus één wijziging: een aparte rij `Condenspompen` (stuks). Het aantal is het aantal units dat in de notities een condenspompje heeft. Er zijn geen andere regels veranderd.
**Model:** Opus 5.5, effort medium, nieuwe sessie zonder tools per test. Zelfde inputs en scorecriteria als v1 en v2.
**Baseline:** v1 en v2 staan ongewijzigd in `build/week7-skill-tests/` en `build/week7-skill-tests/v2/`.
**Ruwe output:** `T01_run1_v3.out`, `T04_run1_v3.out`, `T08_run1_v3.out`

## Score per test (scorecriteria ongewijzigd: waarde moet kloppen)

| Test | Verwachte onderdelen | v1 | v2 | v3 |
|---|---|---|---|---|
| T01 | 9 | 8 | 9 | 9 |
| T04 | 10 | 10 | 10 | 10 |
| T08 | 7 | 5 | 6 | 7 |
| **Totaal** | **26** | **23 (88%)** | **25 (96%)** | **26 (100%)** |

Volledig juist (alle verwachte onderdelen goed): v1 1 van 3, v2 2 van 3, v3 3 van 3.

## Wat v3 oploste
- T08: de rij "3 condenspompen" staat er weer, met het juiste aantal (3, bron `notities`).
- T08: de kabelgoot blijft 3 stuks, en de condensbuis (pompje) blijft herkend.

## Nieuwe fouten en beperkingen (eerlijk genoteerd)
- **Bronlabels, geen waardefouten.** In T01 en T04 staat de nieuwe rij `Condenspompen` op `0` met bron `rekenregel`. De waarde 0 klopt met de notities (geen pompje), maar het label `rekenregel` klopt niet: het komt uit de notities. In T08 staat de rij `Condensafvoer type unit 2, 3 en 4` met bron `rekenregel`. Die waarde komt uit de notities (`condenspompje`), dus daar hoort `notities`. Bij een strikte scoring die ook de bron meetelt, telt dat als drie fouten. Ik heb ze in de scoring hierboven niet meegeteld, omdat de criteria alleen de waarde meten.
- **Eén test per input.** Elke test is één keer gedraaid. Dat is geen bewijs van stabiliteit.
- **Geen andere regels aangepast.** Rekenregels en de bestaande testresultaten van v1 en v2 zijn gelijk gebleven.

## Conclusie
v3 haalt 26 van 26 onderdelen op de waarde, de hoogste score tot nu toe. Het bronlabel is nog niet altijd goed, en het is op één run per test gemeten.
