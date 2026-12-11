# Week 7: Mijn tool leest elke site, maar alleen als ik de tekst plak

## Mijn skill

Vroeger kopieerde ik elke keer mijn hele prompt uit `prompt.md` in ChatGPT en plakte ik er een advertentie onder. Nu typ ik `/horloge` en plak ik de advertentie of de link.

Ik testte hem twee keer, elke test in een eigen sub-agent:

- **Met een link: 1 van 3 opgehaald** (n = 3, 1 run). Chrono24 en Subito blokkeren (HTTP 403). De skill verzon dan niets en vroeg om de tekst, dat is goed.
- **Met tekst: 1 van 3 helemaal juist** (n = 3, 1 run). Bij de Tudor en de Omega was de fout telkens het bouwjaar: hij nam een aankoopjaar ("aus 05/2022", "aus 2020") als bouwjaar.

De fout met het bouwjaar is dezelfde als T17 in mijn testset, dus het ligt aan mijn tool, niet aan de skill.

## Mijn connector

**Google Drive, in de Claude-app.** Ik plakte de Tudor, de Rolex en de Omega uit de teksttest, met mijn verbeterde antwoorden (bouwjaar onbekend, staat zeer goed), niet de fouten van de skill. Claude maakte er de sheet [Horlogedeals](https://docs.google.com/spreadsheets/d/1mQJ-XqjAGbc20UFH5hJWhf5X7_wur9ChLsM0_OS8a2A/edit?usp=sharing) van. De sheet klopte, ik moest niets corrigeren. Wel opvallend: bij bouwjaar en referentienummer staan getallen en "onbekend" door elkaar, dus sorteren gaat niet goed.

Dit was het nuttigste moment: in één vraag stonden mijn drie horloges in een lijst in mijn Drive.

CoinGecko in Claude Code gaf de bitcoinkoers van 09:44 (€ 55.650, +2,16 % op 24 uur). Live data, maar niet nuttig voor mijn horloges.

## Build, Connect, Buy

|  | Voor mij (horlogedeals zoeken) | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn skill `/horloge`: één bestand. Haalt 10 velden uit een advertentie. Kost ± € 49 per jaar. | Bijna niets. Het bestand is van mij. |
| **Connect** | Claude-app + Google Drive: de sheet "Horlogedeals". De skill doet dat nog niet zelf. | MCP is een open standaard. De Drive-koppeling werkte in de Claude-app en in Claude Code, met een andere AI niet getest. De sheet blijft in mijn Drive. |
| **Buy** | EveryWatch: $15/maand (Titanium) of $26 (Gold, promo, $59 doorstreept). WatchCharts: $39/maand (App Store, hun site blokkeerde). WatchQuant: gratis tot $59/maand. Alle prijzen op 1 december 2026. | Mijn lijsten en alerts zitten in hun systeem. Bij WatchQuant zitten alerts pas in het plan van $59. |

**Mijn advies:** Connect. Bij 600 advertenties per maand kost hij ongeveer € 49 per jaar. Met Google Drive gekoppeld kan ik ze in één lijst bijhouden, en zo bouw ik data op. Kopen is op dit moment nog te duur voor mij: $15 tot $39 per maand is ongeveer € 162 tot € 421 per jaar (1 dollar = 0,90 euro, aanname van de cursus), en ik koop nu nog geen horloges.

**Wat me van mening doet veranderen:** als ik een echte deal zie en die wil bemachtigen. Dan moet ik zeker weten dat de prijs goed is, en dat kan mijn tool niet: hij kent de marktprijs niet. Dan zou ik EveryWatch Titanium ($15 per maand) erbij nemen, of Gold ($26 in promo) als het horloge meer dan $25.000 kost.
