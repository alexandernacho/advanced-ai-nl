# Week 7: Een skill voor mijn ritten, een connector die faalde

## Mijn skill

Vroeger vroeg ik voor elke Get Driven-rit opnieuw waar het adres ligt, hoe de auto eruitziet en hoe laat ik moet vertrekken met file. Nu doet `/ritvoorbereiding` dat in één keer.

2 op 3 goed: test 3 (vrijdag 17:30 Antwerpen) gaf vertrek 15:50, ik zou om 15:20 vertrekken. Na aanpassing van de spitsmarge: 15:35. Korter gemaakt: vertrektijd staat nu bovenaan.

## Mijn connector

Google Agenda in de Claude-app werkte technisch, maar hielp niet: mijn ritten staan in de Get Driven-app, en die heeft geen connector. Gmail wel: Claude vatte de mail over de nieuwe Single Ride meteen samen. Ik gaf enkel leesrechten.

In Claude Code: CoinGecko. Zonder: "dat weet ik niet". Met: €44.073 op 10 december 2026, 22:40.

## Build, Connect, Buy voor de reviewsorteerder van Get Driven

| | Voor Get Driven | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn reviewsorteer-prompt als skill, met een score van 12 op 15 (n = 15, 1 run, Haiku 5.5; foutmarge 11 tot 14 volgens week 5). | Bijna niets. Het bestand is van mij. |
| **Connect** | Claude met een connector die Trustpilot- of Google-reviews ophaalt. Er is nog geen officiële, dus nu plak ik ze zelf. | MCP is een open standaard. |
| **Buy** | Een kant-en-klare tool. | Mijn reviews zitten in hun systeem. Thematic heeft CSV-export. Bij Chattermill heb ik geen export gevonden op hun site. Birdeye geeft alleen Excel. |

Prijzen: Thematic publiceert een jaarprijs: $25.000 per jaar (Foundation-plan). Chattermill werkt op aanvraag. De prijs van Birdeye ($299-449 per locatie per maand) komt van derden.

Mijn advies: Build, want mijn tool kost centen per maand, en het goedkoopste Buy-plan met een prijs is veel duurder. Wat me van mening doet veranderen: een tool onder €100 per maand met CSV-export die Google- en Trustpilot-reviews zelf ophaalt.
