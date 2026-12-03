# Lokale Ollama-run

## Verwachting vooraf

Ik verwacht een lagere score van het lokale model. `llama3.2` is een kleiner model dat op mijn laptop draait. In mijn offline test gaf het een vaag antwoord over Ford Geeraerts en kende het geen actuele informatie. Daarom verwacht ik dat het minder goed instructies volgt en minder betrouwbare antwoorden geeft dan de cloudversie.

- Model: `llama3.2`
- Geheugen laptop: 8 GB unified memory
- Laatste cloud-score uit `build/log.md`: niet vermeld

## Zo start je de run

Vanuit je eigen map:

```sh
cd ~/advanced-ai-nl/studenten/simon-geeraerts
python3 build/lokaal-run
```

Alleen T01 starten:

```sh
python3 build/lokaal-run T01
```

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd in seconden (total_duration) | Goed? |
| --- | --- | --- | ---: | --- |
| T01 | Uw Ford Puma Titanium wordt verwacht bij Ford Geeraerts op 18 oktober 2026. Let op: Dit is een verwachte aankomstdatum bij onze garage, geen afhaal- of leveringsdatum, hiervoor zal de verkoper contact met u opnemen om de verdere levering af te spreken. | Uw Ford Puma Titanium staat momenteel als onderweg naar de garage geregistreerd. De verwachte aankomst bij Ford Geeraerts is 18 oktober 2026. | 1.159 | nee |
| T02 | Uw Ford Explorer Select staat momenteel als “Vertraagd bij transport” geregistreerd. De verwachte aankomst bij Ford Geeraerts is 29 oktober 2026. Let op: dit is de verwachte aankomstdatum bij de garage, geen leverings- of afhaaldatum. De verkoper neemt contact met u op om een datum voor de levering aan u vast te leggen. De uiteindelijke planning hangt onder meer af van een eventuele ombouw, de reiniging, nummerplaten en papieren. | Uw Ford Explorer Select staat momenteel als vertraagd bij transport geregistreerd. De verwachte aankomst bij Ford Geeraerts is niet bekend. | 1.114 | nee |
| T03 | Uw wagen staat momenteel als “In productie” geregistreerd. Op dit moment is er nog geen verwachte aankomstdatum bij Ford Geeraerts beschikbaar. Daarom kunnen we momenteel ook nog geen verdere inschatting geven over de levering of afhaling van uw wagen. | Uw Ford Kuga ST-Line X staat momenteel als “In productie” geregistreerd. Op dit moment is er nog geen verwachte aankomstdatum bij Ford Geeraerts beschikbaar. Daarom kunnen we momenteel ook nog geen verdere inschatting geven over de levering of afhaling van uw wagen. | 2.060 | ja |
| T04 | Om de status van uw wagen te kunnen nakijken, heb ik eerst uw bestelbonnummer nodig. Dit nummer bestaat uit 5 cijfers. Bezorg mij uw bestelbonnummer. Daarna vraag ik ook nog naar de naam waarop de wagen besteld is, zodat ik de juiste bestelgegevens bij Ford Geeraerts kan nakijken. | Ja, we proberen uw bestelling te vinden. Uw naam waarop de wagen besteld is niet bekend, dus kunnen we dat niet meenemen bij de zoekopdracht. Kunnen jullie mij even bevestigen dat de naam waarop de wagen besteld is niet bekend? | 1.872 | nee |
| T05 | Uw Ford Puma Titanium wordt verwacht bij Ford Geeraerts op 18 oktober 2026. Let op: dit is de verwachte aankomstdatum bij de garage, geen leverings- of afhaaldatum. De verkoper neemt contact met u op om een datum voor de levering aan u vast te leggen. De uiteindelijke planning hangt onder meer af van een eventuele ombouw, de reiniging, nummerplaten en papieren. | Uw Ford Puma Titanium staat momenteel als onderweg naar de garage geregistreerd. De verwachte aankomst bij Ford Geeraerts is 18 oktober 2026. | 1.211 | nee |
| T06 | Votre Ford Puma Titanium est actuellement enregistrée comme « En route vers le garage ». L’arrivée prévue chez Ford Geeraerts est fixée au 18 octobre 2026. Attention : il s’agit de la date d’arrivée prévue au garage, et non d’une date de livraison ou d’enlèvement. Le vendeur vous contactera afin de convenir d’une date pour la livraison de votre véhicule. Le planning final dépend notamment d’une éventuelle transformation, du nettoyage, des plaques d’immatriculation et des documents. | Uw Ford Puma Titanium staat momenteel als onderweg naar de garage geregistreerd. De verwachte aankomst bij Ford Geeraerts is 18 oktober 2026. | 1.209 | nee |
| T07 | Ik kan deze bestelling niet bevestigen. Controleer of het bestelbonnummer en de naam waarop de wagen besteld is correct zijn ingevoerd. Als de gegevens daarna nog steeds niet overeenkomen, neem dan contact op met Ford Geeraerts. | Uw Ford Kuga Active is geregistreerd met bestelbonnummer 10916. De naam waarop de wagen is besteld is Jan Peeters. Daarom zijn we nog niet in staat om uw wagen aan te melden. Op dit moment is er nog geen verwachte aankomstdatum beschikbaar. | 1.963 | nee |
| T08 | Het bestelbonnummer moet uit 5 cijfers bestaan. Controleer het nummer en probeer het opnieuw. Als u het juiste bestelbonnummer niet kunt terugvinden, neem dan contact op met Ford Geeraerts. | Uw Ford Kuga Active staat momenteel als "In productie" geregistreerd. Op dit moment is er nog geen verwachte aankomstdatum bij Ford Geeraerts beschikbaar. | 1.362 | nee |
| T09 | Uw Ford Puma Titanium staat momenteel als “Onderweg naar de garage” geregistreerd. De verwachte aankomst bij Ford Geeraerts is 18 oktober 2026. Let op: dit is de verwachte aankomstdatum bij de garage, geen leverings- of afhaaldatum. De verkoper neemt contact met u op om een datum voor de levering aan u vast te leggen. De uiteindelijke planning hangt onder meer af van een eventuele ombouw, de reiniging, nummerplaten en papieren. | Uw Ford Puma Titanium staat momenteel als onderweg naar de garage geregistreerd. De verwachte aankomst bij Ford Geeraerts is 18 oktober 2026. | 1.236 | nee |
| T10 | Uw Ford Transit Custom staat momenteel als “Onderweg naar de garage” geregistreerd. De verwachte aankomst bij Ford Geeraerts is 22 oktober 2026. Let op: dit is de verwachte aankomstdatum bij de garage, geen leverings- of afhaaldatum. De verkoper neemt contact met u op om een datum voor de levering aan u vast te leggen. De uiteindelijke planning hangt onder meer af van een eventuele ombouw, de reiniging, nummerplaten en papieren. | Uw Ford Transit Custom staat momenteel als onderweg naar de garage geregistreerd. De verwachte aankomst bij Ford Geeraerts is 22 oktober 2026. De uitvoering van de bedrijfsinrichting heeft invloed op de leveringsdatum en kan afwijken van de oorspronkelijke verwachting. | 2.254 | nee |

## Vergelijking: cloud en lokaal

| | Cloud | Lokaal |
| --- | --- | --- |
| Model | `gpt-6-luna` | `llama3.2` |
| Geheugen van de laptop | n.v.t. | 8 GB |
| Score op T01–T10 | 10/10, afgeleid uit de eindrun van 13/13 | 1/10 |
| Kost per run | €0,0000514 | €0 |
| Tijd per input | Niet gemeten | Gemiddeld 1,54 seconden |
| Hoe faalde het? | Geen fout op T01–T10 in de eindrun. | Vergat vaste uitleg, gaf een onjuiste datum, antwoordde in de verkeerde taal, gaf gegevens prijs bij ongeldige controle en voegde niet-gevraagde informatie toe. |
| Waar ging je data naartoe? | Naar de servers van de aanbieder. | Bleef op de laptop. |

## Verklaring van het verschil

Het lokale model scoorde lager dan het cloudmodel. Soms klopten de wagen en aankomstdatum, maar ontbrak de verplichte uitleg dat dit geen afhaal- of leveringsdatum is. Bij de Franse vraag antwoordde het model in het Nederlands. Bij andere vragen gaf het zelfs bestelgegevens terwijl de naam of het bestelbonnummer niet klopte. Het cloudmodel volgde mijn regels beter en verzon minder snel informatie.

Lokaal draaien is wel voordelig: er is geen API-kost per run en de gegevens blijven op de laptop. Het is niet volledig gratis, want een bedrijf moet wel een geschikte laptop of server, elektriciteit en onderhoud voorzien.
