# Week 5: <titel in je eigen woorden>

## Mijn foutmarge
Er is één versie van de prompt (v1), dus er is geen vergelijking tussen versies en geen claim over verbetering. Alle resultaten gelden voor die ene prompt.

Ik heb de prompt drie keer gedraaid op dezelfde tien inputs. Elke run scoorde 9/10, dus het bereik is 9–9. Input 9 (bench) was in alle drie de runs de enige fout: de uitkomsten "rond de 100 kg" en "niet vermeld" wijken af. Drie runs op tien inputs is weinig bewijs.
## Model en effort
Haiku 5.5 haalde 9/10 in elke van de drie runs van de foutmargetest. In de modeltest haalden Sonnet en Opus 10/10 en Haiku 9/10, alle drie op medium effort, met één run per setup. De fout zit steeds op input 9, dus het is een systematische miss en geen ruis. Of één verschil binnen een foutmarge van 9–9 valt, is de verkeerde vraag: met tien inputs is één verschil statistisch nauwelijks te onderscheiden, maar het is wel dezelfde input in elke run. Kosten per jaar: Sonnet € 240,62, Haiku € 14,73, Opus € 532,22. Haiku is dus veel goedkoper. Ik kies Haiku, maar input 9 zou ik nog bekijken: is "rond de 100 kg" of "niet vermeld" de juiste uitkomst? Het antwoord bepaalt wat de tool na afloop betrouwbaar doet.

## Mijn value chain, met de foutmarge erin
Handmatig kost een taak 80 s (schatting). Met de tool is het 43 s: 10 s draaien, 25 s nakijken, 8 s herstellen. De winst is 37 s per taak. Bij 48.000 runs per jaar is dat 493 uur, gewaardeerd op € 14.410 (bruto × 1,5), netto ongeveer € 14.395.
De zwakke schakel is de handtijd. De tool loont alleen als het handwerk langer dan ongeveer 39 s duurt. Bij een handtijd van 40 s is de tool 1 s sneller (39 s tegenover 40 s), en het netto is dan ongeveer € 375 per jaar. Ook de aftrek van € 14,73 in de netto-regel staat niet uitgelegd. Ik zou de handtijd meten voordat ik het netto-bedrag presenteer.

## Mijn dashboard
Eerst zie je dat mijn tool het goedkoopste model gebruikt, Haiku 5.5, zodat de gebruiker betaalbaar gebruik kan maken van het product.

Link: https://claude.ai/artifact/G5u8ifApiDW3ogZd7CYg5k

## Mijn AI-ismen
Week 4: "Een praktijktest kan helpen om de aannames te controleren en de werkelijke impact nauwkeuriger te bepalen."
Herschreven: "Mijn 37 seconden tijdswinst per taak is een schatting; met de helft ervan blijft er nog ongeveer €7.190 netto per jaar over, dus een meting op de werkvloer moet bevestigen welk getal klopt."

Week 4: "Vrijgekomen tijd betekent ook niet automatisch dat hetzelfde bedrag in geld wordt bespaard."
Herschreven: "De 493 uur die ik per jaar vrijmaak zijn €14.410 waard voor de werkgever, maar die uren zijn pas geld als ze ook echt anders worden ingezet."

Week 4: "de tool wordt bijgestuurd indien mogelijk."
Herschreven: "In week 4 waren de moeilijkste inputs nog niet getest, dus ik wilde de tool bijsturen waar die tests iets aantonen."

Week 3: "Er mogen geen fouten in het programma sluipen."
Herschreven: "Mijn test gaf 0 fouten in zes klassen, maar met 10 inputs kan ik nog niets zeggen over een grotere testset."

Week 3: "Aangezien de inputs zelf gegenereerd zijn, is de 20 op 20 een goede start."
Herschreven: "De 20 op 20 is een begin, maar omdat ik de inputs zelf heb gegenereerd, bewijst het nog niet dat de tool echte powerlifterberichten goed verwerkt."
