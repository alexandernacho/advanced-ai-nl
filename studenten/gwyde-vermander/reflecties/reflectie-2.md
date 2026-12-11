# Reflectie 2

## Wat kan mijn tool nu?
Mijn tool bepaalt uit nieuwsberichten de fysieke toestand van een renner met één label. Met mijn skill /vorm zoekt hij die berichten nu zelf op het web bij allerlei verschillende betrouwbare bronnen. Duidelijke gevallen zoals: een breuk of een renner die weer traint kan hij goed herkennen. Ik kan hem ook op mijn eigen laptop laten draaien zonder het internet door een open model genaamd Gemma 4 via Ollama.

## Wat kan hij niet?
Lokaal volgt het model mijn regels minder goed. Het gebruikt een uitslag als bewijs voor vorm (T07). Dit is iets wat hij voor nu nog niet hoeft te kunnen. Daarnaast ziet de tool emotie of stoppen als een lichamelijke toestand (T05 en T06). Het zet zijn antwoord ook vaak in een codeblok terwijl mijn prompt alleen het JSON-object (= een verzameling naam-waardeparen (sleutel-waardeparen) in het JSON-formaat, geschreven tussen accolades { }) vraagt. In de cloud is mijn tool dan weer te voorzichtig bij gemengde signalen.

## Welk cijfer bewijst dat?
In de cloud haalt mijn tool 14 van 20 (Sonnet 5.5, 3 runs) en lokaal 12 van 20 (Gemma 4, 1 run). Op T01 tot T10 is dat 8 van 10 tegenover 5 van 10. Dus prijsgericht bekeken kost een run lokaal € 0 en in de cloud € 0,026.

## Wat zegt dat over mijn advies aan Sporza?
Voor Sporza blijf ik de cloud aanraden. Het verschil in kost is klein: ± € 25 per jaar met Sonnet. Het verschil in kwaliteit is groter. Lokaal maakt het model meer fouten en een fout label kan tot een verkeerde prijs leiden. Lokaal is wel interessant als Sporza geheime gegevens zoals de prijslijst vóór publicatie niet extern wil sturen. Dan moet Sporza wel een krachtiger model of een server gebruiken.
