# Week 8: Een lokaal model houdt data thuis, maar mist te veel

(EERSTE VOORZET. Alles tussen [haakjes] moet jij controleren of invullen. Daarna 500 tot 800 woorden, nu zit je er rond de 600.)

## Mijn AI en de trifecta
Een AI kan data lekken als drie dingen samenkomen: hij leest onbetrouwbare inhoud, hij heeft toegang tot privé data, en hij kan iets naar buiten sturen. Haal je één van de drie weg, dan lukt de aanval niet. Ik ging na wat dat betekent voor mijn eigen opstelling.

| | Onbetrouwbare inhoud | Privé data | Naar buiten sturen | Alle drie? |
|---|---|---|---|---|
| **Canva-connector** | Ja: sjablonen en teksten van anderen | Mijn eigen ontwerpen en uploads | Ja: Claude kan ontwerpen delen of publiceren | **Ja, alle drie** |
| **Notion-connector** | Nee, alleen mijn eigen pagina's [nagaan] | Ja: mijn notities en schoolwerk | Nee, tenzij Claude pagina's kan delen [nagaan] | Nee |
| **Skill `/reviewantwoord`** | Ja: gastenreviews zijn tekst van vreemden | De FAQ van het hotel | Nee: ik plak het antwoord zelf op Booking | **Nee, want een mens verstuurt** |
| **Mijn Build (sorteerder)** | Ja: gastenreviews | Nee: namen zijn weggehaald | Nee: de uitvoer is één regel JSON | Nee |
| **Zoeken op het web** | Ja | Mijn gesprek | Ja, via de zoekopdracht | [Mogelijk, nagaan] |

Mijn eigen les: bij Canva zijn alle drie aanwezig. Een ontwerp met een verborgen instructie zou in theorie door Claude gedeeld of gepubliceerd kunnen worden, dus dat is de connector waar ik het meest op moet letten. Bij de skill en de Build ontbreekt telkens het "naar buiten sturen". Dat komt doordat ik elk antwoord zelf lees en plak. Zodra ik dat automatiseer, bijvoorbeeld met een connector die zelf op Booking antwoordt, zijn alle drie er. Een review met een verborgen instructie zou het antwoord dan kunnen sturen. Ook staat mijn map in een publieke repo, dus alles in een skill leest iedereen. [Wat zag mijn klasgenoot dat ik miste? Invullen na de peer review.]

## Hotel Cosmopolite en de trifecta
Voor de receptie neem ik dezelfde drie vragen.

| | Hoe | Risico |
|---|---|---|
| **Onbetrouwbare inhoud** | Reviews op Booking en Google, mails van gasten | Een gast kan een instructie in een review zetten |
| **Privé data** | Namen, boekingen, e-mailadressen van gasten | Staat in het reserveringssysteem en de mail van de receptie |
| **Naar buiten sturen** | Antwoorden op reviews, mails aan gasten | Wat de AI schrijft, gaat naar iemand buiten het hotel |

De receptie lijkt veilig zolang de receptionist elke review zelf leest en elk antwoord zelf verstuurt. Het risico begint bij gemak. Als een receptionist een gastenmail met naam en boeking in een persoonlijke chatbot plakt om sneller te antwoorden, is dat "shadow AI": het hotel weet het niet, en de data zit bij een externe aanbieder. [Heb ik dit bij het hotel gezien, of is dit een risico dat ik verwacht? Invullen.] Ook kan een AI met zelfvertrouwen fout antwoorden. Mijn Build zat bij Haiku in 4 van de 10 reviews fout.

## Mijn Build lokaal
Ik voorspelde vooraf: **4 op 10**, slechter dan Haiku (6 op 10), omdat een klein model minder weet en sneller fouten maakt bij moeilijkere vragen. Ik draaide mijn prompt v2 op `llama3.2:3b` via Ollama, op mijn MacBook Air, zonder internet, op T01 tot T10, twee keer per review.

**Resultaat: 6 van 20 runs juist, dus 3 op 10.** Het topic klopte 6 van 20 keer, het reply-label 12 van 20 keer. Alleen T04 en T07 waren beide keren juist. De fouten: T01 en T02 kregen "No reply needed" en "General", terwijl ik "Reply this week" wilde. Bij T03 en T06 koos het model "Room" in plaats van "Price and value" en "Cleanliness". En bij T05, T08, T09 en T10 gaf dezelfde input een ander antwoord (F6). Wat het wel goed deed: het kostte niets per run en duurde 1 tot 7 seconden.

Het resultaat verbaast me niet helemaal, maar 3 op 10 vind ik vrij laag. Het voordeel van lokaal is dat gastengegevens binnen het eigen systeem blijven en niet via het internet naar externe diensten gaan. Dat is interessant voor een hotel. Maar de nauwkeurigheid moet beter voor het op de receptie kan. Mijn advies voor het hotel: gebruik voorlopig geen klein lokaal model voor belangrijke receptietaken, want 3 op 10 is te laag. Een cloudmodel zoals Haiku presteert nu beter (6 op 10), maar dan moet het hotel extra letten op de privacy van gastgegevens. Op termijn is een lokaal model interessant, zodra de kwaliteit voldoende verbetert.
