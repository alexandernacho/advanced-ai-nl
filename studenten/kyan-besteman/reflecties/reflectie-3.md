# Reflectie 3

## Wat kan mijn tool nu?

Mijn tool kan een klantenreactie lezen en er het juiste label aan toekennen. Met Opus haalde hij 25 op 30 testgevallen juist. Haiku 5.5, een kleiner en goedkoper cloudmodel, haalde 8 op 10, maar dat model heb ik alleen getest op T01–T10. Het eerste deel van de tool werkt dus, maar nog niet foutloos: ongeveer één op de zes labels is verkeerd.

## Wat kan hij niet?

De tool kan nog niet goed omgaan met korte, vage reacties waarvoor kennis uit de praktijk nodig is. Een goed voorbeeld is T04: "Ik heb boete gekregen, ik heb ticket in trein gekocht." Het juiste label is "ticket te laat gekocht", want het ticket werd pas na het instappen gekocht, en dat mag niet. De zin kan wel twee dingen betekenen: de klant kocht het ticket online terwijl hij al in de trein zat, of hij kocht het bij de treinbegeleider aan boord. Dat wist ik uit mijn job, maar de tool niet. De regel "in de trein gekocht = te laat" stond nooit in de prompt: hij was gepland voor versie 3, maar die versie is er nooit gekomen. Daardoor gaven v1, v2, Opus en Haiku telkens "onzeker" als antwoord. Sonnet en mijn lokale model kozen zelfs het foute label "geen geldig vervoersbewijs". Hetzelfde patroon zag ik bij T12 en T26, ook gevallen van "ticket te laat gekocht". Vier van mijn vijf labelfouten gaan over deze ene soort reactie. Het probleem ligt dus niet bij het model, maar bij ontbrekende kennis in de prompt, en dat zou met één extra regel op te lossen zijn, maar dat heb ik niet getest.

## Welk cijfer bewijst dat?

Het cijfer dat mijn advies het meest draagt, is de opzoekwinst van 2,4 minuten per reactie. Die heb ik op gevoel geschat, uit eigen ervaring, en nooit geklokt. Mijn zekerheid is middel: mijn ervaring is goed genoeg om op reacties te anticiperen, maar soms haal ik hulp bij de medewerkers. Halveert die winst, dan daalt het netto voordeel van ± € 660.600 naar ± € 43.600 per jaar. Zeker weten kan ik het door een week te klokken bij enkele medewerkers.

## Wat veranderde er aan mijn mening?

In reflectie 2 raadde ik een mix aan: lokaal voor de privégegevens, cloud voor het label. Wat het zwaarst woog, was wat ik leerde over beveiliging: met een filter voor gezondheidsgegevens en beperkte toegang tot SAP kan ik de privégegevens ook bij een cloudmodel beschermen, waardoor de belangrijkste reden voor een lokaal model wegviel. Het lokale model op mijn laptop vond ik voor het labelen niet meer bruikbaar, omdat het bij T04 zonder twijfel het foute label koos, terwijl Haiku eerlijk "onzeker" zei. Toch was het nuttig als test, want zo zag ik wat de cloud beter doet.
