# Logboek

Elke run, elk resultaat, elke wijziging. Wis nooit een fout.

| Datum | Versie | Wat ik deed | Resultaat | Fout of opvallend | Volgende stap |
|---|---|---|---|---|---|
| 2 december 2026 | v1 | Sterren gecorrigeerd in de testset: T01 van 2★ naar 1★, T05 ("vorige was beter") van 1★ naar 2★. | Run 1 en Run 2 van T01 en T05 gewist, want gedraaid met de verkeerde sterren. Oude resultaten: T01 chauffeur · ja (2x), T05 overig · ja (2x). | De sterren waren fout overgenomen van Trustpilot. | T01 en T05 opnieuw draaien met de juiste sterren. |
| 2 december 2026 | v2 | Prompt herschreven met alle zes bouwstenen: rol en doel, regels met waarom (chauffeur, stiptheid, sterren), drie voorbeelden, uitweg (twijfel onderwerp → overig, twijfel ja/nee → ja), review tussen `<review>`-tags. Uitvoer nu `onderwerp · ja/nee`, zonder zin waarom. v1 bewaard in `prompt-v1.md`. | Nog niet gedraaid. | | T01–T10 draaien met v2. |
| 2 december 2026 | v1 | Run 1 en Run 2 van T02–T04 uit de testset overgezet naar dit logboek, voor ze gewist worden. | T02 overig · nee (2x), T03 app · ja (2x), T04 stiptheid · ja (2x). | T04: stiptheid, terwijl mijn antwoord chauffeur is. | Alle tien opnieuw draaien met v2. |
| 2 december 2026 | v2 | Run 1: T01–T10 elk één keer gedraaid met `prompt.md` v2, elk in een nieuw gesprek in een lege map. | 10 op 10 juist (n = 10, 1 run). | Geen fouten. T04 en T05, fout in v1, nu juist. | Run 2 van alle tien. Lastigere inputs zoeken: 10 op 10 betekent dat de testset te makkelijk is. |
| 2 december 2026 | v2 | Run 2: T01–T10 elk een tweede keer gedraaid met `prompt.md` v2, elk in een nieuw gesprek in een lege map. | 19 op 20 juist (n = 10, 2 runs). | T05 ("vorige was beter", 2★): Run 1 chauffeur, Run 2 overig. F6 wisselend. | |
| 2 december 2026 | v2 | Testset uitgebreid van 10 naar 15 inputs: T11–T15 toegevoegd (lastige reviews: twee onderwerpen, 5★ met opmerking over de prijs, kritiek bij 4★, Engels, een chauffeur als schrijver). | Nog niet gedraaid. | | T11–T15 draaien. |
| 2 december 2026 | v2 | T11–T15 elk twee keer gedraaid met `prompt.md` v2, elk in een nieuw gesprek in een lege map. | T11–T15: 6 op 10 juist. Totaal: 25 op 30 juist (n = 15, 2 runs). | T12: twee keer ja in plaats van nee (F1), Run 1 ook ander onderwerp (F6). T14 Run 1: overig in plaats van app (F6). T15 Run 1: uitleg vóór het antwoord (F4). Plus T05 Run 2 (F6) van eerder. | |
