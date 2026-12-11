# Week 8

## De trifecta van mijn AI

| Tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
| --- | --- | --- | --- |
| Gmail | ✔ Vreemde mails kunnen misleidende instructies bevatten. | ✔ Mijn volledige mailbox, na toestemming. | ✘ De AI maakt hoogstens een concept; ik verstuur zelf. |
| Canva | ✔ Tekst, beelden of gedeelde ontwerpen van klanten kunnen onbetrouwbaar zijn. | ✔ Toekomstige ontwerpen en affiches kunnen klant- of bedrijfsgegevens bevatten. | ✘ De AI maakt of bewerkt een ontwerp; ik deel of publiceer zelf. |

Ik haal bij beide tools de weg naar buiten weg. Dat kost wel tijd: ik moet naar de app gaan, alles controleren en daarna zelf verzenden, delen of publiceren. Als de AI die laatste stap automatisch zou doen, bespaar ik tijd. Ik kies toch voor die controle, omdat ik wil vermijden dat de AI informatie naar de verkeerde persoon stuurt of openbaar maakt.

## De trifecta van mijn capstone-plek

| | Bij Ford Geeraerts |
| --- | --- |
| **1. Onbetrouwbare inhoud** | ✔ Klanten typen zelf vragen in de chat. |
| **2. Privédata** | ✘ Het taalmodel krijgt geen toegang tot het Excelbestand, namen of bestelbonnummers. De server controleert deze gegevens lokaal en maakt zelf een vast antwoord. |
| **3. Weg naar buiten** | ✔ De assistent toont een antwoord rechtstreeks in de chat aan de klant. |
| **Het been dat ik wegknip** | 2: het taalmodel leest geen klantgegevens. Kost: de antwoorden zijn minder vrij geformuleerd, omdat ze uit vaste zinnen komen. |
| **Shadow AI** | Een medewerker zou klant- of bestelgegevens in een persoonlijke AI-chat kunnen plakken. Dat mag niet; gebruik alleen de afgesproken assistent. |
| **Zelfzeker fout** | Een fout Excelbestand kan een verkeerde status of datum tonen. De garage controleert het bestand wekelijks en de assistent zegt duidelijk dat een datum slechts een verwachting is. |

## Mijn Build op mijn eigen laptop

| | Cloud | Lokaal |
| --- | --- | --- |
| Model | `gpt-6-luna` | `llama3.2` |
| Score op T01–T10 | 10/10 | 1/10 |
| Kost per run | €0,0000514 | €0 |
| Tijd per input | Niet gemeten | Gemiddeld 1,54 seconden |
| Waar ging je data naartoe? | Naar de servers van de aanbieder | Bleef op mijn laptop |

Ik raad Ford Geeraerts niet aan om het lokale model voor klantantwoorden te gebruiken. Het antwoord was te oppervlakkig. Soms waren de wagen en aankomstdatum juist, maar ontbrak de verplichte uitleg dat dit geen afhaal- of leveringsdatum is. Bij de Franse vraag antwoordde het model in het Nederlands. Bij andere vragen gaf het zelfs informatie terwijl de naam of het bestelbonnummer niet klopte.

Dat is te riskant voor Ford Geeraerts. Klanten wachten op een wagen en moeten zich mogelijk verplaatsen naar de garage. De informatie heeft dus een grote invloed op hun klanttevredenheid. De communicatie moet vlot verlopen, zonder fouten of dubbelzinnige zinnen. Het lokale model heeft wel voordelen: er is geen API-kost per run en de gegevens blijven op de laptop. Toch wegen die voordelen voor mij niet op tegen de onbetrouwbare antwoorden. Een lokale oplossing is ook niet volledig gratis, omdat een bedrijf een geschikte laptop of server, elektriciteit en onderhoud nodig heeft.

