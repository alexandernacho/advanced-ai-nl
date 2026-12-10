# Week 8: Mijn tool mag lezen, maar niet versturen

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Google Agenda (Claude-app) | ✔ uitnodigingen van anderen | ✔ mijn afspraken en werkuren | ✔ kan afspraken maken en mensen uitnodigen |
| Web search (Claude-app) | ✔ elke webpagina | ✘ | ✔ een link openen |
| CoinGecko (Claude Code) | ✘ publieke prijzen | ✘ | ✘ |
| Skill /vorm (Claude Code) | ✔ nieuwsartikels | ✘ | ✔ opent webpagina's |
| Claude Code zelf | ✔ wat hij op het web leest | ✔ bestanden op mijn laptop | ✔ kan commando's uitvoeren |

Gevaarlijk is Google Agenda en web search samen in één gesprek: dan heb ik alle drie de benen. Een kwaadaardige webpagina kan Claude dan vragen om mijn afspraken te lezen en ze in een uitnodiging naar een vreemd adres te sturen. Google Agenda is niet nodig om mijn tool te laten werken. Daarom gebruik ik Google Agenda alleen in een gesprek zonder web search. Zo knip ik been 1 weg. Wat ik verlies: ik kan in één vraag mijn agenda en het web niet combineren. In Claude Code kies ik zelf telkens "Yes" voor commando's en webpagina's, zodat ik been 3 controleer.

## De trifecta van mijn capstone-plek

| | Bij Sporza |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ De tool leest nieuwsartikels, maar alleen van betrouwbare bronnen, zoals Sporza, WielerNieuws en Het Nieuwsblad. |
| **2. Privédata** | ✔ De tool leest de prijslijst van de renners vóór die publiek is. Dat is de bedoeling. |
| **3. Weg naar buiten** | ✘ De tool bepaalt de vorm van de renner, maar past geen prijzen aan in de Sporza Wielermanager. |
| **Het been dat ik wegknip** | Been 3: de tool geeft een voorstel, een medewerker beslist. Kost: ± 15 seconden nakijken per renner, voor 950 renners ± 4 uur per jaar. |
| **Shadow AI** | Mogelijk plakken journalisten nu al artikels of interne lijsten in hun eigen ChatGPT. Dat moet ik nog uitzoeken. |
| **Zelfzeker fout** | De tool zegt "goed" bij een geblesseerde renner, waardoor zijn prijs te hoog staat. De spelers merken het als eersten. De medewerker die elk voorstel nakijkt, moet dit opvangen. |

Alleen betrouwbare bronnen gebruiken verkleint been 1, maar haalt het niet helemaal weg: ook in een betrouwbaar artikel kan een citaat of een lezersreactie met verborgen instructies staan. Daarom knip ik been 3 weg. Later, als machine learning vorm en prestaties combineert en de tool zelf prijzen bepaalt, staat been 3 wel aan. Dan moet ik een ander been wegknippen.

## Mijn Build op mijn eigen laptop

Vooraf verwachtte ik dat het lokale model lager zou scoren, 5 of 6 op 10, omdat het veel kleiner is dan Claude en mijn prompt lang is. Dat klopte.

| | Cloud | Lokaal |
|---|---|---|
| Model | Sonnet 5.5, effort medium | gemma4:e2b-it-q4_K_M |
| Geheugen van mijn laptop | niet van toepassing | 15,3 GB |
| Score op T01–T10 | 8 van 10 (3 runs) | 5 van 10 (1 run) |
| Score op T01–T20 | 14 van 20 (3 runs) | 12 van 20 (1 run) |
| Kost per run | € 0,026 | € 0 |
| Tijd per input | ± 7 s | 0,3 tot 0,7 s |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Hoe faalde het lokale model? Het volgt mijn regels minder goed: het gebruikt een uitslag als bewijs (T07), en ziet emotie of stoppen als een lichamelijke toestand (T05, T06). Bij 15 van de 20 antwoorden zette het de JSON in een codeblok, terwijl mijn prompt "één JSON-object en verder niets" vraagt. Maar het had T03 en T19 juist, waar de cloud ze fout had. Twee modellen met een gelijkaardige score falen dus op andere plekken. Zonder internet verzon het niets: op de vraag naar het nieuws van vandaag zei het eerlijk dat het geen toegang heeft tot actuele informatie.

Zou Sporza lokaal kunnen draaien? Technisch wel, maar met dit kleine model maakt de tool meer fouten, en een fout label kan tot een verkeerde prijs leiden. Het verschil in kost is klein: ± € 25 per jaar met Sonnet. Daarom raad ik de cloud aan. Lokaal wordt pas interessant als Sporza de prijslijst vóór publicatie niet naar een externe aanbieder wil sturen. Dan heeft Sporza een krachtiger model of een server nodig.
