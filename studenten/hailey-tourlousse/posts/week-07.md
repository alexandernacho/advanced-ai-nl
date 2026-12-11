# Week 7: Kopen kost meer dan het oplevert

## Mijn skill
Wat ik vaak aan AI vraag: een antwoord op een gastenreview van Hotel Cosmopolite. Elke keer moest ik opnieuw uitleggen hoe: in de taal van de gast, kort, geen emoji's, niets beloven. Nu staat dat in de skill `/reviewantwoord`. Hij krijgt één review, leest de FAQ van het hotel en schrijft een antwoord namens het team.

Ik testte hem 3 keer op echte reviews: T05 (Nederlands, lawaai), T04 (Frans) en T08 (Duits). **1 van de 3 was goed:** het Duitse antwoord zou ik zo op Booking zetten. De andere twee legden de situatie opnieuw uit, terwijl de gast die al kent. Het Franse antwoord vertelde de hele avond van de gemiste reservatie na. Bij T05 herhaalde het antwoord de klacht over het uitzicht op de machines en zei het "wij geven het door aan ons team". Maar dat uitzicht kunnen we niet veranderen, dus dat is een lege belofte. Ik voegde twee regels toe: hou het kort en leg de situatie niet opnieuw uit, en beloof niets wat het hotel niet kan veranderen. Daarna draaide ik T05 en T04 opnieuw: beide goed, op één ding na. De ondertekening stond altijd in het Nederlands, ook onder een Frans antwoord. Nu ondertekent de skill in de taal van de review.

## Mijn connector
Canva, in de Claude-app. Die gebruik ik het meest: posts voor Instagram, uitnodigingen, moodboards, presentaties. Een nuttig moment: flyers voor het Instagramverhaal van Hotel Cosmopolite. Claude maakt het ontwerp rechtstreeks in mijn Canva, en ik pas het daar zelf verder aan. De Notion-connector heb ik ook, maar die gebruik ik bijna niet.

## Build, Connect, Buy
Voor de receptie van Hotel Cosmopolite: gastenreviews sorteren op onderwerp en dringendheid.

| | Voor de receptie van Hotel Cosmopolite | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn prompt v2 als skill: één bestand, Haiku 5.5, 6 op 10 juist, €0,14 per jaar. De receptionist zoekt elke review zelf op Booking en plakt hem erin. | Bijna niets: het bestand is van mij, en Codex leest het ook. Maar het zoeken van 40 s per review blijft. |
| **Connect** | Claude met een connector die de nieuwe reviews van Booking en Google ophaalt, zodat de skill ze zelf sorteert. | MCP is een open standaard: andere AI, zelfde connector. Maar een connector voor Booking-reviews heb ik nog niet gevonden. |
| **Buy** | Een reviewtool voor hotels zoals MARA: €160 per maand per hotel, jaarlijks betaald, 150 AI-antwoorden per maand inbegrepen (prijs van hun site, 1 december 2026). Dat is €1.920 per jaar. | De reviews en antwoorden zitten in hun systeem. Of ik ze kan exporteren, heb ik nog niet nagekeken. |

**Mijn advies:** Connect, maar alleen als er een koppeling met Booking bestaat. Build alleen kost de receptie tijd: zonder koppeling is het netto −€16,70 per jaar. Buy kost €1.920 per jaar voor een taak die hoogstens €137 per jaar oplevert.

**Wat me van mening doet veranderen:** als de receptie veel tijd kwijt is aan antwoorden schrijven, niet alleen aan sorteren. Dan doet een tool zoals MARA twee taken, en kan hij wel lonen. Dat heb ik nog niet gemeten.
