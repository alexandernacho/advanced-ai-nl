# Week 7: test van de skill `stuklijst` (3 tests, 1 run per test)

**Skill:** `.claude/skills/stuklijst/SKILL.md` (inhoud geladen als prompt)
**Model:** Opus 5.5, effort medium, nieuwe sessie zonder tools per test
**Inputs:** T01, T04 en T08 uit `build/test-set.md` (bestaande notities en verwachte antwoorden, niet aangepast)
**Ruwe output:** `T01_run1.out`, `T04_run1.out`, `T08_run1.out`

## Uitkomst per test

| Test | Rijen met verwacht antwoord | Juist | Fout |
|---|---|---|---|
| T01 | 9 | 8 | Aansluitpunt voeding: `onbekend, na te vragen` in plaats van `zekeringkast`. De notitie zegt "voeding vanuit kast". Dat betekent bij ons zekeringkast, maar de skill weet dat niet. Dit is dezelfde fout als in week 2 (F3). |
| T04 | 10 | 10 | Geen. |
| T08 | 7 | 5 | (1) Kabelgoot: `4 stuks` in plaats van `3 stuks`. De skill rondde de witte kabelgoot (0,5 m) en de zolderkabelgoot (5 m) apart af, terwijl de regel is: alle meters samen, gedeeld door 2, naar boven afgerond (5,5 m → 3 stuks). Dit is een F6-fout tegen de rekenregel. (2) Condensafvoer type: `onbekend, na te vragen` in plaats van `condensbuis (pompje)`. De skill kent alleen `gravitair naar buiten` en `druk-PVC`. |

**Totaal: 23 van 26 verwachte onderdelen juist (88%).** Over de drie tests: 1 test volledig juist (T04), 2 tests met fouten.

## Wat dit betekent
- De rekenregels voor koelleiding, communicatiekabel, condensafvoer lengte en kabelgoot werken op T01 en T04. Op T08 faalt alleen de kabelgoot-ronding.
- Twee fouten komen uit de skill zelf: het ontbreken van `condensbuis` als condensafvoer-type, en de ontbrekende koppeling "kast = zekeringkast". Die kun je in de skill oplossen.

## Wat niet gedaan is
- Geen herhaalde runs. Elke test is één keer gedraaid.
- Geen aanpassing van de skill na deze test. Dat doe ik pas na jouw akkoord, omdat die wijziging de regels verandert.
- De runs zijn gedaan met `claude -p` in een nieuwe sessie zonder tools. Dat geeft hetzelfde als een sub-agent met een leeg contextvenster, maar het is geen sub-agent in Claude Code.
