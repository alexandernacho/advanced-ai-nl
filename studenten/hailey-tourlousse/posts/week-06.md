# Week 6: De AI leest Booking, niet onze site

## Mijn live query
Vraag, drie keer letterlijk hetzelfde: "Welk hotel in Nieuwpoort, dicht bij het strand, raad je aan voor een weekend met de hond?"

| | Claude run 1 | Claude run 2 | Google AI-modus |
|---|---|---|---|
| Zoekopdrachten van de AI | niet zichtbaar | niet zichtbaar | niet zichtbaar |
| Pagina's die de AI las | eigen site Dune Hotel (2 pagina's), Booking (Cosmopolite), dekust.be (Sandeshoved), lijst huisdiervriendelijke hotels op Booking | eigen site Dune Hotel, Booking, dekust.be, lijsten op Booking en Expedia | Google-bedrijfsprofielen (Maps) van de hotels |
| Genoemde hotels | Dune Hotel (eerst), Cosmopolite, Sandeshoved, The CORNR | Dune Hotel (eerst), Sandeshoved, The CORNR, Cosmopolite | The CORNR (eerst), Cosmopolite, Sandeshoved, Dunehotel |
| Zou een kenner dezelfde noemen? | Ja | Ja | Ja |
| Wie had er moeten staan? | Niemand ontbreekt | Niemand ontbreekt | Niemand ontbreekt |
| Run 2 en Google: dezelfde? | | Dezelfde vier, andere volgorde | Dezelfde vier, andere eerste keuze |

Alle drie de keren dezelfde vier hotels. Cosmopolite stond er altijd in, maar nooit eerst. Voor Cosmopolite las Claude geen enkele pagina van hotelcosmopolite.be, alleen Booking.

In run 2 schreef Claude "Hotel Cosmopolite (dat ken je natuurlijk al)". Mijn eigen Claude kent mij, dus mijn runs waren niet neutraal. Volgende keer gebruik ik een tijdelijke chat.

Waarom die wel, en die niet? Dune Hotel stond twee keer bovenaan omdat het een eigen pagina "Dog-friendly hotel in Nieuwpoort" heeft, met een FAQ en gestructureerde data, die Claude las. Cosmopolite vermeldt honden pas als vraag 24 van 24 in de FAQ, dus Claude haalde het uit Booking.

## Kan AI dit bedrijf vinden?
GEO-audit van Hotel Cosmopolite.

| # | Criterium | Score en bewijs |
|---|---|---|
| 1 | Gestructureerde data | 0 · https://www.hotelcosmopolite.be/kamertypes: geen items gedetecteerd. Ook de homepage en /faq hebben niets. Ter vergelijking: de hondenpagina van Dune Hotel toont `LodgingBusiness / FaqPage / ItemList` |
| 2 | Leesbaar voor AI | 2 · De FAQ geeft korte antwoorden met feiten (huisdieren €16 per nacht, 180 m van de zee). Geen kamerprijzen op de site, honden alleen onderaan de FAQ |
| 3 | Vermeldingen door anderen | 2 · Op Booking, Expedia, Kayak, momondo, met duizenden reviews. Geen pers of fora gevonden |
| 4 | Echt genoemd in AI-antwoorden | 2 · 3 van 3 keer genoemd, nooit eerst. 0 pagina's van de eigen site gelezen |
| 5 | Autoriteit | 2 · Officieel 4 sterren. Geen eigen cijfers of expertise op de site |
| 6 | Zoeken op de merknaam | 1 · Bij een zoekopdracht op "Hotel Cosmopolite Nieuwpoort" staan Booking, Priceline, Kayak en andere sites bovenaan, de eigen site niet |

**Totaal: 9 op 18, marginaal.** Sterk op wat anderen schrijven, zwak op wat het hotel zelf maakt. Bij Artevelde is het omgekeerd.

Tactiek: een eigen pagina "Hondvriendelijk hotel in Nieuwpoort" met de feiten uit de FAQ (€16 per nacht, ontbijt met je hond in Bar Caprice, 180 m van het strand) en FAQPage-code. Dat is precies wat Dune Hotel heeft en Cosmopolite niet.

## Mijn tool leest een bron
Mijn tool leest nu de FAQ van de website van het hotel (24 vragen). Bij een review met een vraag of klacht geeft hij het feit uit de FAQ dat helpt om te antwoorden, met het nummer van het deel. Zo weet de receptie meteen wat ze kan zeggen.

Score: 5 op 5 juist (n = 5, 1 run, Haiku 5.5). Juist = het juiste deel van de FAQ, en geen feit dat er niet in staat.

Niets ging echt fout, maar twee gevallen zijn minder sterk dan de score zegt. Bij B02 (wellness te duur) gaf de tool de drie formules van twee uur, maar niet de Wellness Suite. Mijn prompt vraagt één feit, dus het tweede viel weg. Bij B03 (parking) was het antwoord woord voor woord het voorbeeld in mijn prompt. Ik weet dus niet of het uit de FAQ kwam of uit het voorbeeld. Het sterkste geval is B05: de vraag over de prijs per verdieping staat niet in de FAQ, en de tool zei dat eerlijk in plaats van iets te verzinnen.
