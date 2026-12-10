# Week 8: lokale server tov claude

## De trifecta van mijn AI

De twee benen die mijn Build heeft: er staan privégegevens in, en hij kan onbetrouwbare info lezen. Het derde been valt weg omdat er geen weg naar buiten is: AI kan zelf geen dingen verzenden, een mens moet altijd een bevestiging geven of op iets klikken.

Bij het bouwen van de AI is bewust gekozen om de chauffeur zelf de melding te laten versturen. Mijn vader vergelijkt elke melding met het oorspronkelijke bericht. Zo blijft er menselijke controle en wordt de kans op foutieve meldingen kleiner.

Het gevaar is dat AI zelf dingen gaat beginnen versturen zonder dat er effectief iets is, zoals verkeerde meldingen die er niet zijn.

Ik heb 10 meldingen getimed bij mijn vader en dat was rond de 1minuut.

Wat het vangnet niet vangt: bij een volledige platte band kan de AI "kan wachten" aangeven, terwijl het direct stilleggen moet zijn.

Gmail: het kan lezen en versturen in Gmail. Alle drie de benen zijn toegepast op Gmail. Het derde been knip ik weg, door alleen concepten te laten maken.

Google Drive: hier zijn ook alle drie de benen van toepassing. De AI kan bestanden eruit halen, lezen en terug inzetten. Het derde been knip ik weg: de AI maakt een nieuw bestand, dat ik zelf deel.

Notion: ik gebruik deze koppeling nooit, dus ik zet hem uit.
Microsoft 365: het derde been knip ik weg door concepten te laten maken. De koppeling in deze chat kan een concept-mail maken zonder die te verzenden. Alle drie de benen zitten erin.

S&P-plugin: die gebruik ik nooit, dus ik zet hem uit.
## De trifecta van mijn capstone-plek

Privédata: in de app zitten dus alle nummerplaten en namen van de chauffeurs. Dit is nodig om te weten wie de melding ingeeft en voor welke vrachtwagen. Klantgegevens en facturen hebben niets te maken met deze app: het gaat echt over de problemen met de vrachtwagens.

Onbetrouwbare inhoud: de chauffeur typt zijn melding in de app, en de AI toont de melding met drie velden: voertuig, soort probleem en dringendheid.

Weg naar buiten: doordat de chauffeur zelf op verzenden moet klikken, stuurt de AI nooit zelf een bericht. Na dat de chauffeur op verzenden heeft geklikt komt de melding bij mijn vader binnen die kijkt het na en die drukt op de knop bevestigen zodat alles goed is verlopen.
Shadow AI: doordat ze op kantoor soms veel mails binnenkrijgen laten ze dan soms de belangrijke mails er uithalen en er ook al een samenvatting van genereren zodat de bureaumensen sneller te werk kunnen gaan. Het gaat vooral om e-mailadressen, namen en btw-nummers van klanten, en die gegevens gaan naar een externe dienst.

Het been dat ik wegknip: het verzenden door de AI. Wat dat kost: de extra klik van de chauffeur en de controle van mijn vader.

Zelfzeker fout: dit gaat over het feit dat er op kantoor al AI gebruikt wordt. Als de medewerkers aan de AI vragen om bijvoorbeeld een mail na te kijken, en de AI geeft een verkeerd getal, dan kunnen er grote fouten gebeuren. Daarom raadt mijn vader altijd aan om het werk van de AI te controleren voordat het bij de bureaumensen terechtkomt.

## Mijn Build op mijn eigen laptop

Ik heb Ollama geïnstalleerd op mijn computer, zodat we een klein model lokaal konden draaien. Nu bleek dat dit model het eigenlijk niet zo goed had gedaan en maar 3/10 had. Dit geeft me wel duidelijkheid dat dit model voor deze tool niet bruikbaar is.

| | Cloud (je laatste meting) | Lokaal |
|---|---|---|
| Model | claude-haiku-5-5 (via de cloud) | gemma4:e2b-it-q4_K_M (Ollama) |
| Geheugen van je laptop | n.v.t. | 15,3 GB RAM |
| Score op T01–T10 | 7 van 10 (set v2, 27 oktober, 1 run) | 3 van 10 (goed: T07, T09, T10) |
| Kost per run | ± € 0,00038 (bovengrens) | € 0 |
| Tijd per input | niet gemeten | 2,0 tot 2,6 s (T01: 14,1 s) |
| Hoe faalde het? | Fout bij T01, T03 en T06 | Dringendheid te hoog: T01, T03, T04. Te voorzichtig: T02, T08. Te laag: T06. Soort verkeerd: T02, T04, T05. |
| Waar ging de data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Hoe het model faalde verraste me wel een beetje. Ik dacht dat het accurater zou zijn. De cloud-tijd heb ik niet gemeten.

Ik had niet echt een verwachting vastgelegd vóór de run, maar ik hoopte dat het lokale model vergelijkbaar of beter zou zijn. Dat is niet uitgekomen: 3 van 10, tegenover 7 van 10 in de cloud. Daarom raad ik aan om de tool bij een cloud-model te houden. Let op: ik heb één run per model gedaan, en het model antwoordde niet altijd hetzelfde.

Eén eerlijke noot bij de cloud-score: de sleutel van T05 is twee keer aangepast nadat ik de output had gezien. Daardoor is T05 minder sterk als meetpunt.

