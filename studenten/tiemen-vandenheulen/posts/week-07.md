# Week 7: Skills en connectors

## Mijn connector

Ik koppelde Google Calendar aan ChatGPT. Eerst keek ChatGPT enkel in mijn primaire agenda en zei het foutief dat ik geen afspraken had. Toen ik dat aangaf, controleerde het ook mijn gedeelde agenda's en vond het wel mijn afspraken voor die week. Dit toont dat de connector nuttig is om mijn planning snel samen te vatten, maar dat ik altijd moet controleren welke agenda's de AI werkelijk raadpleegt.

## Mijn skill

Mijn skill heet **Koelkast-kookhulp**. Hij bedenkt meerdere haalbare gerechten met ingrediënten die iemand al in huis heeft. Wanneer de ingrediënten al genoemd zijn maar het aantal personen ontbreekt, vraagt hij eerst voor hoeveel personen er gekookt wordt. Daarna geeft hij gerechtideeën met een geschatte bereidingstijd en werkt hij een gekozen gerecht uit tot een recept met hoeveelheden en stappen.

De inhoud werkte goed: de skill vroeg naar het aantal personen en kon een gekozen gerecht verder uitwerken. De vaste opmaak met een afbeelding bij elk afzonderlijk gerecht werkte nog niet altijd betrouwbaar. In mijn drie tests lukte dat bij 2 van de 3 keer. Ik heb de instructies aangescherpt zodat elk gerecht als één blok met afbeelding en bijbehorende informatie moet verschijnen.

## Build, Connect, Buy

|  | Voor mijn toekomstig muziekfestival | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn eigen review-sorteerder deelt bezoekersreviews in volgens `organisatie`, `prijs`, `sfeer`, `locatie`, `wachttijden`, `catering` en `veiligheid`. | Bijna niets: de prompt, testset en labels zijn van mij. |
| **Connect** | Via een Google Sheets-connector of MCP kan de AI nieuwe feedback uit een spreadsheet ophalen en die met mijn eigen sorteertool categoriseren. | Google Sheets en de koppeling blijven nodig, maar MCP is een open standaard en mijn eigen labels en tool blijven van mij. |
| **Buy** | Survicate verzamelt feedback via enquêtes en analyseert open antwoorden met AI. Het Growth-abonnement start vanaf $114 per maand, jaarlijks gefactureerd (prijs gecontroleerd op 25 november 2026). | De enquêtes, dashboards en AI-analyse zitten in het platform van Survicate. Bij een prijsstijging of overstap moet ik nagaan of ik de data en resultaten eenvoudig kan exporteren. |

**Mijn advies: Connect.** Mijn eigen review-sorteerder sluit precies aan bij de categorieën die ik voor een festival nodig heb. Met een koppeling naar Google Sheets kan ik nieuwe feedback sneller verwerken, zonder meteen een volledig feedbackplatform te kopen. Ik zou mijn mening herzien als een betaalde tool aantoonbaar beter werkt op mijn eigen testset, gemakkelijk exporteerbare data biedt en goedkoper blijft dan de tijd die ik zelf aan de koppeling besteed.
