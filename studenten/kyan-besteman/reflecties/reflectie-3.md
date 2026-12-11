# Reflectie 3

## Wat kan mijn tool nu?

Mijn tool kan een klantenreactie lezen en er het juiste label aan toekennen. Met Opus haalde hij 25 op 30 testgevallen juist. Haiku 5.5, een goedkoper cloudmodel, haalde 8 op 10, maar dat heb ik alleen getest op T01–T10. Ongeveer één op de zes labels is dus verkeerd.

## Wat kan hij niet?

De tool kan nog niet goed omgaan met korte, vage reacties waarvoor kennis uit de praktijk nodig is. Bij T04 ("Ik heb boete gekregen, ik heb ticket in trein gekocht") is het juiste label "ticket te laat gekocht", maar elk model gaf "onzeker" of een fout label. De regel "in de trein gekocht = te laat" stond nooit in de prompt: hij was gepland voor versie 3, maar die versie is er nooit gekomen. Vier van mijn vijf labelfouten gaan over deze soort reactie. Eén extra regel in de prompt zou dit kunnen oplossen, maar dat heb ik niet getest.

## Welk cijfer bewijst dat?

Het cijfer dat mijn advies het meest draagt, is de opzoekwinst van 2,4 minuten per reactie. Die heb ik op gevoel geschat, uit eigen ervaring, en nooit geklokt. Mijn zekerheid is middel: mijn ervaring is goed genoeg om op reacties te anticiperen, maar soms haal ik hulp bij de medewerkers. Halveert die winst, dan daalt het netto voordeel van ± € 660.600 naar ± € 43.600 per jaar. Zeker weten kan ik het door een week te klokken bij enkele medewerkers.

## Wat veranderde er aan mijn mening?

In reflectie 2 raadde ik een mix aan: lokaal voor de privégegevens, cloud voor het label. Wat ik leerde over beveiliging woog het zwaarst: met een filter voor gezondheidsgegevens en beperkte toegang tot SAP kan ik ook bij een cloudmodel de gevoeligste gegevens weghouden en de rest beperken tot één klant. Het lokale model koos bovendien zonder twijfel een fout label, terwijl Haiku eerlijk "onzeker" zei.
