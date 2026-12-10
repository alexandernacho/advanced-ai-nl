# Reflectie 2

## Wat kan mijn tool nu?

Ik heb mijn Trainingsnotities met dezelfde tien notities op mijn Mac getest. Het lokale model kon korte, duidelijke notities omzetten naar een oefening, gewicht, sets en herhalingen. Het herkende ook sommige verkeerd gespelde oefeningnamen. Zo maakte het van `lat puldwon` de oefening `lat pulldown`.

## Wat kan hij niet?

Ik verwachtte vooraf dat het lokale model soms typfouten zou missen. Dat zag ik bij `cable kickbaks`, dat het ongewijzigd overnam. Bij de dumbbell pullover maakte het drie sets per gewicht, terwijl ik drie sets in totaal bedoelde. Bij de facepulls ging alleen mijn laatste set tot failure. Het model maakte dat onderscheid niet duidelijk. Als ik zo’n antwoord opsla, kan ik bij mijn volgende training een verkeerd beeld krijgen van wat ik vorige keer deed.

## Welk cijfer bewijst dat?

Het lokale model `llama3.2` haalde **6 op 10** en mijn laatste cloudtest haalde **10 op 10**. Mijn verwachting dat het lokale model lager zou scoren kwam uit. Voor mijn trainingslogboek zou ik lokaal werken als ik mijn notities op mijn laptop wil houden. Op basis van deze test zou ik de oefeningnaam en de details per set controleren voordat ik het resultaat opsla, vooral bij notities met wisselende gewichten of een set tot failure.
