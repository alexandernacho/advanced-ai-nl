# Week 8: Lokaal of cloud?

## De trifecta van mijn AI

Ik heb Google Drive en Spotify gekoppeld aan mijn AI. In mijn Google Drive staan privégegevens. Er zijn ook documenten die andere mensen met mij delen of kunnen bewerken. Via Spotify kan de AI afspeellijsten maken en aanpassen die zichtbaar zijn voor andere mensen.

| Onderdeel | Mijn situatie |
|---|---|
| Onbetrouwbare inhoud | Documenten in Drive die anderen delen of bewerken. |
| Privédata | Privégegevens in mijn Google Drive. |
| Weg naar buiten | De AI kan zichtbare Spotify-afspeellijsten aanpassen. |

Ik wil de toegang tot privébestanden beperken. Daardoor verklein ik het risico dat privégegevens via een zichtbare afspeellijst naar buiten komen. Of dat echt kan, hangt af van de precieze toegangsrechten en mogelijkheden van de koppelingen. Het nadeel is dat de AI die privébestanden dan minder gemakkelijk kan samenvatten of voor mij terugvinden.

## De trifecta van Bambata Open Air en Scouts Gooik

Ik zie mogelijkheden om AI te gebruiken voor communicatie, planning, taken verdelen en mails sorteren. In een mailbox kunnen contactgegevens van sponsors en ouders van leden staan. Een binnenkomende mail van buiten de organisatie kan ook instructies bevatten die de AI proberen af te leiden.

| Onderdeel | Mogelijke situatie |
|---|---|
| Onbetrouwbare inhoud | Binnenkomende mails van buiten de organisatie. |
| Privédata | Contactgegevens van sponsors en ouders in de mailbox. |
| Weg naar buiten | Een AI die ook mails kan versturen. |

Mijn maatregel is dat een persoon elke mail controleert en de laatste bevestiging geeft. Ikzelf als hoofdleider, de financieel verantwoordelijke of een ander lid van de leiding dat ik daarvoor vraag, kan de mail controleren en versturen.

Voor zover ik weet, gebruiken leiding en vrijwilligers nog geen AI voor deze taken. Shadow AI is dus een mogelijk risico, geen vastgesteld probleem. Een ander risico is dat AI zelfzeker een fout maakt: bij een planning kunnen leveringsdata verkeerd staan, waardoor we niet kunnen werken aan wat gepland was. De ongeveer drie verantwoordelijken voor Bambata controleren daarom de leveringsdata aan de hand van de mails met de afgesproken data.

## Mijn Build op mijn eigen laptop

Voor mijn test verwachtte ik dat het lokale model lager zou scoren dan het cloudmodel, omdat het kleiner moet zijn om op mijn laptop te passen en mogelijk meer moeite heeft met de opdracht. Ik testte lokaal met `gemma4:e2b-it-q4_K_M` op een laptop met ongeveer 16 GB geheugen.

| | Eerdere cloudtest | Lokale test |
|---|---|---|
| Model | Niet vastgelegd; ik denk Luna | Gemma 4 E2B |
| Score | 10 op 10 | 2 op 10 |
| Kost | Voor deze specifieke test niet vastgelegd | €0 aan modelkosten per run, zonder stroom of aankoop laptop |
| Tijd per input | Niet bijgehouden | Volgens mij kwamen de antwoorden snel binnen |
| Waar gingen de gegevens naartoe? | Naar de aanbieder | Ze bleven op mijn laptop |

Een latere modeltest met GPT-6 Luna medium scoorde 9 op 10. De geschatte kost voor die setup was €0,000056 per reactie. Die kost kan ik niet zomaar koppelen aan de eerdere test van 10 op 10.

| Input | Cloudrun 1 | Cloudrun 2 | Lokaal |
|---|---|---|---|
| T01 | goed | goed | fout |
| T02 | goed | goed | goed |
| T03 | goed | goed | fout |
| T04 | goed | goed | fout |
| T05 | goed | goed | fout |
| T06 | goed | goed | goed |
| T07 | goed | goed | fout |
| T08 | goed | goed | fout |
| T09 | goed | goed | fout |
| T10 | goed | goed | fout |
| **Score** | **10 op 10** | **10 op 10** | **2 op 10** |

Mijn verwachting klopte: het lokale model scoorde lager. Wat mij vooral opviel, is dat het model vaak iets volledig anders lijkt te lezen. Bij T04 en T10 behandelde het een andere reactie dan de input. Ik zou deze lokale versie daarom niet vertrouwen om bezoekersreacties automatisch te sorteren. We zouden alsnog alles moeten dubbelchecken, wat weer veel tijd kost.

Ik vind het goed voor de privacy dat de gegevens lokaal op mijn laptop blijven, maar deze versie is voor mij niet bruikbaar of tijdbesparend. Voor Bambata zou ik voorlopig de cloudversie gebruiken, omdat die in mijn eerdere tests 9 of 10 op 10 scoorde. Ik moet daarbij wel bewust kiezen welke privégegevens ik naar een aanbieder stuur.

