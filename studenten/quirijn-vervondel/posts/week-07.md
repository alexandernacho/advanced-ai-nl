# Week 7: Een skill, een connector, en de vraag wat ik zelf bouw

## Mijn skill
Elke keer dat ik een plaatsbezoek heb, typ ik de notities in en vraag ik om een stuklijst. Dezelfde regels, dezelfde uitleg. Daarom heb ik ze in een skill gezet: `.claude/skills/stuklijst/SKILL.md` (v1) en `.claude/skills/stuklijst-v2/SKILL.md` (v2).

Ik heb elke versie getest op drie echte notities uit mijn testset (T01, T04 en T08). Elke test draaide één keer, in een nieuwe sessie zonder eerdere context, met Opus 5.5 en effort medium.

| | Volledig juist | Onderdelen juist |
|---|---|---|
| v1 (baseline) | 1 van 3 (T04) | 23 van 26 (88%) |
| v2 (na drie aanpassingen) | 2 van 3 (T01, T04) | 25 van 26 (96%) |
| v3 (v2 plus een aparte rij condenspompen) | 3 van 3 | 26 van 26 (100%) |

Wat v2 oploste: het aansluitpunt staat nu op zekeringkast als de notitie "vanuit kast" zegt. Condensbuis (pompje) is een eigen type. En de kabelgoot telt ik per installatie samen, delen door twee, naar boven afgerond. Op T08 gaf v1 4 stuks, v2 geeft 3.

Wat v3 oploste: in v2 was de rij "3 condenspompen" verdwenen. v3 zet die terug, met het aantal uit de notities.

Eerlijke beperkingen: elke versie is één keer per test gedraaid, dus dit is geen bewijs van stabiliteit. In v3 staat bij drie rijen het bronlabel fout: `Condenspompen` op 0 bij T01 en T04 (label `rekenregel`), en `Condensafvoer type` bij T08 (label `rekenregel`, maar de waarde komt uit de notities). De waarden kloppen wel. De scoring hierboven meet alleen de waarde. Ik heb de tests niet als sub-agents in Claude Code gedraaid, maar elke test in een nieuwe sessie zonder eerdere context.

Ruwe outputs en de scoring staan in `build/week7-skill-tests/`, `build/week7-skill-tests/v2/` en `build/week7-skill-tests/v3/`.

## Mijn connector
Ik heb Google Sheets gekozen, omdat de stuklijst een tabel is die iemand moet nakijken.

- **Wat ik deed:** ik maakte een testspreadsheet met de naam "TEST stuklijst (fictieve gegevens)" in mijn Google Drive. Daarin schreef ik zes fictieve regels uit een testnotitie en las ik ze terug. Er staan geen klantgegevens in.
- **Resultaat:** schrijven en teruglezen werkten. De cellen kwamen terug zoals ik ze had ingevoerd. Ik heb het lezen later nog eens herhaald, en dat werkte ook.
- **Beperking:** de test is gedaan met de Google Sheets-connector die in mijn Claude Code-sessie beschikbaar is. Ik heb de Claude-desktopapp niet zelf geopend, dus dat staat niet als gelukt in deze post. Ik heb ook geen aparte MCP-server ingesteld.
- **Nuttig of niet:** voor nu wel. De tabel kan ik direct naar een sheet schrijven voor controle. Maar ik heb dit nog niet met een echte notitie van een plaatsbezoek gedaan.

## Build, Connect, Buy
Dit is de vergelijking voor JAVE Klimatech.

| | Wat | Wat zit er vast als de prijs verdubbelt? |
|---|---|---|
| **Build** | Mijn eigen skill en het stuklijst-bestand. Eén bestand van mij, dat Claude en Codex allebei lezen. | Weinig. Maar ik moet de skill zelf bijhouden, en de testresultaten zijn nog maar drie. |
| **Connect** | De skill plus Google Sheets als opslag. Via de connector schrijf ik de tabel naar een sheet voor controle. | Weinig. Het sheet blijft van JAVE. De koppeling is een open standaard. |
| **Buy** | Een kant-en-klaar HVAC-offertetool, zoals Climatools of Cafca. Prijzen uit zoekresultaten, niet op de site gecontroleerd (controledatum 1 december 2026). | Veel. De offertes en klantgegevens zitten dan in hun systeem. |

**Buy-prijzen, zoals gevonden:**
- Climatools: vanaf €49 per maand, vlak tarief, volgens Capterra (https://www.capterra.com/p/10008128/Climatools/).
- Cafca Software: €50 per maand per module, excl. btw, volgens Capterra UK (https://www.capterra.com/p/10032395/Cafca-Software).
- STACK: prijs op aanvraag. Die tool heeft volgens het overzicht van The Digital Project Manager een functie die onderdelen telt en aan de materiaallijst toevoegt (https://thedigitalprojectmanager.com/nl/tools/beste-software-voor-hvac-ramingen/).

Deze prijzen zijn uit zoekresultaten gehaald. Ik heb de leveranciers niet zelf geopend, en de prijzen gelden mogelijk niet in België.

**Mijn advies: JA, de AI-tool, maar alleen met menselijke controle.** De tool kan tijd besparen, maar is nog niet betrouwbaar genoeg om zelfstandig een definitieve materiaallijst te maken.

**Wat dit advies zou veranderen:**
- Als de handtijd zonder tool lager is dan verwacht, daalt de waarde. Mijn huidige schatting van 2 uur per plaatsbezoek is niet gemeten.
- Als bij echte plaatsbezoeken de foutenkans hoger ligt dan de 18 procent uit week 5, verlies ik de tijdswinst aan nakijken.
- Als een Buy-tool dezelfde stuklijst met minder nakijkwerk maakt tegen een lagere prijs, kies ik die.

## Peer review
Ik heb de peer review geplaatst op PR #178 (https://github.com/alexandernacho/advanced-ai-nl/pull/178):

> Sterk: je connectorverhaal is concreet. Je geeft de exacte vraag, de twee mails die de AI miste en de fout dat hij letterlijk overnam in plaats van samen te vatten. Verbetering: in je connectorparagraaf staat dat je je eigen Gmail koppelde, maar in het Build, Connect, Buy-blok staat dat je geen toegang hebt tot de mailbox van de opdrachtgever. Maak helder wiens mailbox het is, want dat bepaalt of Connect haalbaar is.

## Wat ik nog niet weet
- De geschatte jaarlijkse arbeidswaarde van € 5.568 (week 5) rekent met een uurtarief van € 30, een aanname, en 120 plaatsbezoeken per jaar.
- De tijdswinst van 93 minuten per plaatsbezoek is geschat. Ik heb de handtijd nog niet gemeten op echte plaatsbezoeken.
- De kosten per run (€0,026 met Opus 5.5) zijn berekend, niet gemeten bij JAVE.
- De prijzen van de Buy-tools zijn niet geverifieerd bij de leverancier.
