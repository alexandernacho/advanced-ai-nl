# Week 2: Een taalmodel leest wat sterren niet zeggen

## Wat bouw ik?
Een tool die publieke Trustpilot-reviews van GetDriven sorteert. Erin gaan de tekst van een review en het aantal sterren. Eruit komen het onderwerp (chauffeur, prijs, app, stiptheid, schade of overig), of GetDriven moet antwoorden (ja of nee) en één korte zin waarom.

## Waarom een taalmodel?
Een vaste regel op het aantal sterren werkt niet. Ook een review met 4 of 5 sterren kan een klacht of vraag bevatten, en een review kan over iets heel anders gaan. De tool moet de tekst dus echt lezen en begrijpen, en dat kan een taalmodel. Het sorteren zelf blijft wel controleerbaar: per review is het antwoord juist of fout.

## Eén testinput
"vorige was beter" (1 ster). Mijn juiste antwoord: chauffeur, ja. Als chauffeur bij GetDriven weet ik dat de klant de vorige chauffeur bedoelt. De tool zei twee keer: overig, ja. Het ja/nee klopte, maar het onderwerp niet. Uit drie woorden kan de tool niet afleiden dat het over de chauffeur gaat. Die context heeft alleen iemand die het bedrijf kent.
