# Week 8: mijn review-sorteerder veilig en lokaal getest

## De trifecta van mijn AI

Vorige week gebruikte ik in ChatGPT de connectors Google Calendar en Canva. Deze week bekeek ik welke combinatie van mogelijkheden risico kan geven wanneer een AI onbetrouwbare inhoud, privédata en een weg naar buiten tegelijk kan gebruiken.

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Google Calendar | ✔ uitnodigingen en gedeelde agenda-items kunnen door anderen gemaakt zijn | ✔ mijn afspraken en gedeelde agenda's | ✔ afspraken maken, wijzigen of verwijderen en gasten verwittigen | 
| Canva | ✔ gedeelde ontwerpen of ingevoegde externe inhoud | ✔ mijn ontwerpen en geüploade bestanden | ✔ een deelbare link naar een ontwerp maken | 

In één gesprek kunnen deze mogelijkheden samen de drie benen van de lethal trifecta vormen. Ik knip daarom het derde been weg wanneer ik onbetrouwbare inhoud moet bekijken: ik gebruik de connectors dan alleen om te lezen of te analyseren en laat geen afspraak, ontwerp of link automatisch aanpassen of delen. Het nadeel is dat ik zelf nog een actie moet uitvoeren, maar ik behoud zo de controle over wat er naar anderen gaat.

## De trifecta van mijn capstone-plek

Mijn capstone is een tool die festivalreviews sorteert in categorieën, zoals organisatie, sfeer, wachttijden en veiligheid. Een organisator kan zo sneller terugkerende thema's in bezoekersfeedback zien.

| | Bij de festivalorganisator |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Bezoekers kunnen vrije tekst in een review schrijven. |
| **2. Privédata** | ✔ Reviews kunnen namen, contactgegevens of persoonlijke ervaringen bevatten. |
| **3. Weg naar buiten** | ✘ De tool verstuurt niets en wijzigt geen gegevens automatisch. |
| **Het been dat ik wegknip** | Ik knip been 3 weg: de organisator leest en gebruikt de uitkomst zelf. Dat kost tijd, maar voorkomt dat de AI zelf een antwoord, bericht of wijziging uitvoert. |
| **Shadow AI** | Een medewerker zou reviews met persoonsgegevens in een eigen AI-chat kunnen plakken. Daarom moeten reviews waar mogelijk geanonimiseerd worden. |
| **Zelfzeker fout** | De AI kan een label verkeerd kiezen. De organisator controleert de uitkomst, vooral bij veiligheid of twijfelgevallen. |

Deze keuze past bij mijn tool: ze helpt bij het eerste sorteerwerk, maar ze neemt geen contact met bezoekers over en maakt geen beslissingen in hun plaats.

## Mijn Build op mijn eigen laptop

Ik testte dezelfde tien reviews zowel met mijn cloudmodel als met een lokaal model op mijn laptop. Voor de lokale test gebruikte ik `llama3.2:1b` met 16 GB RAM. Het model draaide via Ollama zonder internetverbinding.

Ook bij de installatie van Ollama zag ik een veiligheidsrisico. De AI mocht webdocumentatie lezen en een installatiecommando voorstellen, maar ik voerde niets automatisch uit. Ik las het commando eerst en gaf pas daarna toestemming. Zo hield ik zelf de controle over de uitvoerende stap op mijn laptop.

| | Cloud (laatste meting) | Lokaal |
|---|---|---|
| Model | cloudmodel voor mijn Build | `llama3.2:1b` |
| Geheugen van mijn laptop | 16 GB | 16 GB |
| Score op T01–T10 | 8 van 10 | 0 van 10 |
| Kost per review | € 0,00162 | € 0, afgezien van elektriciteit |
| Tijd per input | ongeveer 20 seconden, inclusief nakijken en overnemen | gemiddeld ongeveer 49 seconden |
| Hoe faalde het? | Twee reviews kregen een extra label. | Het model volgde het JSON-formaat niet en gaf irrelevante samenvattingen van het draaiboek in plaats van labels. |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Mijn verwachting was dat het lokale model lager zou scoren dan de cloudversie. Die verwachting klopte: het lokale model behaalde 0 op 10 en was dus niet bruikbaar voor deze taak. Het privacyvoordeel en het ontbreken van kosten per aanvraag wegen voor mij niet op tegen de onbetrouwbare uitvoer. Voor deze Build kies ik daarom de cloudversie, met menselijke controle voordat een organisator de labels gebruikt. Vooral reviews over veiligheid of twijfelgevallen moeten altijd nagekeken worden.

<!-- Voeg hier nog eigen observaties toe tot de post tussen 500 en 800 woorden telt. -->
