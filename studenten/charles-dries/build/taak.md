# Taak — eventreactiesorteerder

Bezoekers van Bambata kunnen via een geplande chatbot reacties, vragen en verbeterpunten doorgeven. De tool sorteert de berichten op onderwerp. De eventverantwoordelijke controleert de labels en bekijkt de vragen. De chatbot meldt bij de start dat bezoekers met AI communiceren en vraagt hen geen namen of andere herkenbare gegevens te delen. Hij geeft geen inhoudelijk antwoord op vragen.

## Input

Eén bericht van een bezoeker. De bestaande tests gebruiken bezoekersreacties; de chatbot en het verzamelen van vragen zijn nog niet getest. Geen naam vragen maakt berichten niet automatisch anoniem: bezoekers kunnen zelf herkenbare gegevens delen en een dienst kan technische gegevens bewaren.

## Uitvoer

De beoogde nieuwe versie geeft een onderwerplabel en een soortlabel met een korte reden. De bestaande tests gebruiken alleen de oorspronkelijke onderwerplabels.

| Label | Betekenis |
|---|---|
| `locatie/bereikbaarheid` | Een verbeterpunt over de eventlocatie, aanduiding, route, werken of bereikbaarheid. |
| `programma` | Een verbeterpunt over optredens, stages of het programma. |
| `catering` | Een verbeterpunt over eten of drinken. |
| `prijs` | Een verbeterpunt over de kostprijs, tickets of consumpties. |
| `personeel` | Een verbeterpunt over medewerkers, vrijwilligers of security. |
| `veiligheid` | Een verbeterpunt over veiligheid, onveilig gedrag of drugs. |
| `geen verbeterpunt` | De reactie is uitsluitend positief of neutraal en bevat geen verbeterpunt. |
| `onzeker/anders` | De reactie is onduidelijk, bevat meerdere onderwerpen of past in geen label. |

Daarna kan de organisator de labels tellen om de drie meest voorkomende verbeterpunten te zien.

## Soort bericht

- `vraag`: het bericht bevat een vraag.
- `opmerking`: het bericht bevat een reactie of verbeterpunt zonder vraag.
- `vraag en opmerking`: het bericht bevat beide.

Een vraag over overnachting krijgt voorlopig `onzeker/anders` als onderwerp en `vraag` als soort. Deze nieuwe indeling moet nog worden getest. Tel vragen niet automatisch mee als verbeterpunten.

## Controle

Voor elk testbericht leg ik vooraf zelf de juiste labels vast. Bij twijfel over het onderwerp kiest de tool `onzeker/anders` in plaats van te gokken. De eventverantwoordelijke controleert de labels. Voor vragen moet nog worden nagegaan of de onderwerplabels geschikt zijn.
