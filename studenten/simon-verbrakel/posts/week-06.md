# Week 6: Waarom de AI Bolero noemt en Belfius niet

## Mijn live query

Mijn vraag: "Waar kan ik als Belgische belegger betrouwbaar nieuws en analyses volgen over Europese defensieaandelen?"

| Run | Zocht op het web? | Pagina's gelezen | Genoemd (een selectie) |
|---|---|---|---|
| Claude 1 | Ja, twee zoekopdrachten | test-aankoop (2x), vrt, thefinancialexpress, morningstar, vaneck | De Tijd, Test Aankoop Invest, Morningstar, VFB, VRT NWS, Reuters, FT, Bloomberg |
| Claude 2 | Nee | 0 | De Tijd, Trends/Inside Beleggen, VFB, Reuters, Bloomberg, FT, Belfius, KBC/Bolero, Morningstar |
| Google AI-modus | Ja | Trends, Testaankoop, Bolero, Saxo, LYNX, Morningstar, MarketScreener | De Tijd/L'Echo, Trends, Testaankoop Invest, Bolero (KBC), Saxo Bank, LYNX, Morningstar Benelux, MarketScreener |

Een kenner zou dezelfde bronnen noemen. Wie ontbreekt: YouTube-video's van experts (die gebruik ik zelf, al zijn ze minder betrouwbaar), en Belfius. Belfius stond niet bij Claude 1 en Google.

Waarom Bolero wel en Belfius niet: Bolero wordt wel genoemd omdat het veel openbare artikels over defensieaandelen publiceert en op elke vergelijkingssite staat. Belfius ontbreekt omdat het bijna niets openbaars over defensieaandelen schrijft, de sector jarenlang vermeed, en zijn platform Re=Bel alleen voor eigen klanten is.

## Kan AI dit bedrijf vinden?

Ik testte Belfius, het bedrijf dat ontbrak in mijn live query.

| Criterium | Score | Bewijs |
|---|---|---|
| Gestructureerde data | 0 | Geen JSON-LD, microdata of RDFa op de pagina "beginnende belegger". Geen types. |
| Leesbaar voor AI | 1 | Algemene pagina, geen kort antwoord over defensieaandelen, geen prijzen. "Defensief" betekent daar voorzichtig beleggen. |
| Vermeldingen door anderen | 1 | Wel op Curvo en Test-Aankoop, maar bijna geen pers over Belfius en defensieaandelen. |
| Echt genoemd door AI | 1 | Alleen in 1 van 3 runs, zonder webzoekopdracht. |
| Autoriteit | 2 | Grote bank met een eigen Investment Strategy-team, maar de defensiesector jarenlang vermeden. |
| Zoeken op merknaam | 3 | Iedereen in België vindt Belfius als je de naam typt. |

Totaal: 8 op 18, marginaal.

Tactiek: Belfius moet eerst één openbare, citeerbare pagina over Europese defensieaandelen publiceren, met cijfers en een duidelijke mening. Dan kunnen kranten en vergelijkingssites ernaar verwijzen. Bolero doet dat al.

## Mijn tool leest een bron

Ik koos het NAVO-document over defensie-uitgaven. In week 5 zei mijn tool "onzeker" zodra er geen budget in een bericht stond. Een document met cijfers over budgetten past daar goed bij.

Score: 5 op 5 (n = 5, 1 run, Haiku 5.5). Er ging geen geval fout.

Bij B05 vroeg ik iets dat niet in het document staat: hoeveel procent van zijn bbp België uitgeeft aan defensie. De tool zei eerlijk dat België er niet in staat. Hij gaf wel een cijfer dat er wel in staat: 2,3%, voor de Europese bondgenoten en Canada samen. Dat cijfer vond ik met Cmd+F terug in het document.

Mijn vragen waren wel makkelijk. De antwoorden stonden letterlijk in de tekst, met cijfers. Dit zegt dus nog weinig over lastigere vragen.
