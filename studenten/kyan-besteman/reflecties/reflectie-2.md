# Reflectie 2

## Wat kan mijn tool nu?

In de cloud (Claude Opus 5.5) geeft mijn tool bij 8 op 10 inputs het juiste label. Op een klein model op mijn eigen laptop (gemma4, zonder internet) is dat 5 op 10. Lokaal kost een run niets en blijven de gegevens op mijn laptop. In de cloud kost een run € 0,0258 en gaan de gegevens naar de servers van de aanbieder.

## Wat kan hij niet?

Het lokale model gokt. Bij 4 van de 5 fouten koos het `geen geldig vervoersbewijs`, en het koos nooit `onzeker`, ook niet bij T06 en T07, waar dat het juiste antwoord is. De cloud zei bij twijfel wel `onzeker` (T04). Een model dat zeker klinkt maar fout is, is gevaarlijk bij de NMBS: dan wordt een boete onterecht geannuleerd, of net niet. Wat ik nog niet getest heb: of het lokale model klantgegevens kan opzoeken in SAP en anonimiseren.

## Welk cijfer bewijst dat?

5 op 10 lokaal tegenover 8 op 10 in de cloud (T01–T10, prompt v2, 1 run). Daarom raad ik de NMBS een mix aan: het lokale model voor de privégegevens, zodat die bij de NMBS blijven, en de cloud voor het label, omdat die beter scoort. Een medewerker blijft elke brief zelf nakijken en versturen.
