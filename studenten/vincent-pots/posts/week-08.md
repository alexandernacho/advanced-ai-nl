# Week 8: Wat mijn deadline-tool mag lezen, en wat niet

## De trifecta van mijn AI

Mijn AI heeft deze tools: Google Calendar, Canva, Claude Docs, Claude-artifacts, WebSearch, en Bash met bestandstools. In één gesprek heeft hij alle drie de benen. Bash alleen al geeft hem alle drie.

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Google Calendar | ✔ afspraken van anderen, met tekst in uitnodigingen | ✔ al mijn afspraken | ✔ maakt afspraken aan, die sturen uitnodigingen |
| Canva | ✔ commentaar van anderen op ontwerpen | ✔ mijn ontwerpen | ✔ exporteert en reageert op commentaar |
| Claude Docs | ✔ als anderen in mijn docs schrijven | ✔ mijn documenten | ✘ de Docs-tools delen niets; delen doe ik zelf met Share, en een export levert een bestand aan mij |
| Claude-artifacts | ✔ als ik uploads van anderen verwerk | ✔ als de pagina mijn data gebruikt | ✔ publiceert een pagina op een link |
| WebSearch | ✔ zoekresultaten zijn tekst van vreemden | ✘ | ✘ |
| Bash, Read, Write, Edit | ✔ als ik bestanden uit het web open | ✔ mijn hele computer | ✔ Bash kan alles uitvoeren |

Ik knip been 3 weg: weg naar buiten. Daardoor kan de AI geen agenda-uitnodigingen sturen en niets publiceren. Dat verlies ik: die stappen doe ik zelf. Het kost mij één extra klik per keer, op verzenden of publiceren.

## De trifecta van mijn capstone-plek

Mijn capstone-plek is mijn eigen leven als student IBM, jaar 3. De tool haalt elke werkdag mijn opdrachten en deadlines uit Canvas, zodat ik niet elke pagina met de hand hoef na te kijken.

| | Bij mijn eigen leven |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Canvas-pagina's bevatten tekst van docenten, en bij forums of peer review van medestudenten |
| **2. Privédata** | ✔ De vakpagina die ik in de chat plak, met mijn naam erop. De tool logt niet zelf in. |
| **3. Weg naar buiten** | ✘ In mijn runs had de prompt geen tools, en hij geeft alleen een lijst terug. Een sessie met agenda- of publicatietools kan wél iets naar buiten sturen, dus dit geldt voor mijn prompt zonder tools, niet voor elke sessie. |
| **Het been dat ik wegknip** | Geen. Twee benen zijn er, dus ik zit binnen de grens. |
| **Shadow AI** | Ik plak Canvas-pagina's in Claude, buiten de school om. |
| **Zelfzeker fout** | Een verkeerde deadline wordt pas zichtbaar als die voorbij is. Dan staat er 0 punten voor die opdracht. |

Mijn testset geeft nu 1 op 5 juist (n = 5, 1 run). Dus nakijken blijft nodig.

## Mijn Build op mijn eigen laptop

Mijn verwachting was dat het lokale model lager zou scoren, omdat het minder kennis en minder redeneervermogen heeft. Ik zette een cloud-score van 4 van 9 (T01 t/m T10, zonder T03) tegenover een voorspelling van 5 van 10. Die voorspelling klopte niet: de lokale run haalde 2 van 9.

| | Cloud (Haiku 5.5, 27 oktober) | Lokaal (llama3.2) |
|---|---|---|
| Geheugen van mijn laptop | n.v.t. (servers) | 8 GB |
| Score T01–T10, zonder T03 | 4 van 9 | 2 van 9 |
| Kost per run | $0,0009 | € 0 |
| Tijd per input | n.b. | gemiddeld 10,7 s (1,5 tot 28,8 s) |
| Hoe faalde het? | extra opdrachten, toelichtingen tussen haakjes | extra opdrachten, verkeerde tijden, ontbrekende datums; bij T09 zestien items waar er geen waren |
| Waar ging de data naartoe? | De servers van Anthropic | Bleef op mijn laptop |

| Input | v2 (13 okt) | v3 (13 okt) | v4 (27 okt, Haiku 5.5) | Lokaal (llama3.2) |
|---|---|---|---|---|
| T01 | n.g. | n.g. | fout | goed |
| T02 | n.g. | n.g. | goed | fout |
| T04 | n.g. | n.g. | goed | fout |
| T05 | n.g. | n.g. | goed | fout |
| T06 | fout | n.g. | fout | fout |
| T07 | goed | n.g. | goed | goed |
| T08 | fout | n.g. | fout | fout |
| T09 | fout | fout | fout | fout |
| T10 | fout | fout | fout | fout |
| **Score** | **1 van 5** (T06–T10) | **0 van 2** (T09, T10) | **4 van 9** | **2 van 9** |

*n.g. = niet gemeten. In v2 draaide ik alleen T06 t/m T10, en in v3 alleen T09 en T10. Dat staat zo in mijn log.*

Het lokale model deed het op T02, T04 en T05 slechter. Daar moest het een lijst met meerdere items en datums correct overnemen. Op T01 en T07 deed het het goed, en daar staat één datum in de tekst.