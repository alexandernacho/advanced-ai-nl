# Week 8: Wat lekt er uit mijn AI, en wat draait er op mijn laptop?

## De trifecta van mijn AI

Mijn AI heeft alle drie de benen. Gmail en Google Agenda staan in claude.ai, en hun write-tools staan op "Needs approval". In Auto mode kan Claude die toch gebruiken. In week 7 dacht ik dat ik alleen leesrechten had. Dat klopte niet.

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ Iedereen kan me mailen | ✔ Al mijn mails | ✔ Verzend-, doorstuur- en conceptwerk, "Needs approval" |
| Google Agenda | ✔ Uitnodigingen van anderen | ✔ Mijn ritten, adressen, tijden | ✔ Afspraak maken, "Needs approval" |
| CoinGecko | ✘ Prijsdata uit een API | ✘ Publieke prijzen | ✘ Geen netwerk buiten de SDK |
| Ritvoorbereiding | ✔ Zoekt op het web | ✔ Adres, automodel en ophaaltijd van de klant | ~ Zoekopdrachten sturen het adres naar een zoekmachine |
| Build | ✔ Reviews van vreemden | ✘ Alleen publieke reviews | ✘ Schrijft een ja/nee naar een bestand |

Gmail en Agenda hebben alle drie de benen. Dat is de gevaarlijkste combinatie: een mail van een vreemde kan Claude laten handelen in mijn mailbox en agenda. Ik knip been 3 weg. Ik verlies daar niets mee, want ik gebruikte Claude alleen om mails te lezen en samen te vatten.

## De trifecta van mijn capstone-plek

Mijn capstone gaat over GetDriven, het bedrijf waar ik als jobstudent chauffeur ben. Mijn review-tool sorteert publieke Trustpilot-reviews op onderwerp en beslist of er een antwoord komt. Zo zou het bedrijf hem gebruiken:

| | Bij GetDriven |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Iedereen kan een review plaatsen, ook tekst die de tool probeert te sturen |
| **2. Privédata** | ✔ Reviews bevatten namen, en klanten beschrijven soms hun rit, adres of betaling |
| **3. Weg naar buiten** | ✘ Zoals mijn tool nu werkt. ✔ Als het bedrijf antwoorden automatisch laat plaatsen. Weet ik niet |
| **Het been dat ik wegknip** | 3: een mens plaatst het antwoord. Kost: het plaatsen en schrijven blijft handwerk. Hoeveel tijd dat is, weet ik niet, want ik heb het niet gemeten |
| **Shadow AI** | Weet ik niet. Wat collega's of de planning nu met hun eigen AI doen, heb ik niet nagevraagd |
| **Zelfzeker fout** | Een foute "nee" laat een klacht onbeantwoord, en de klant ziet dat op Trustpilot. In week 4 zag mijn tool twee keer een klacht in "niet goedkoop maar wel heel comfortabel", met 5 sterren. Niemand controleert dat nu |

## Mijn Build op mijn eigen laptop

Ik draaide mijn Build lokaal, met het model gemma4:e2b-it-q4_K_M, op een laptop van 15,7 GB geheugen. Vooraf schreef ik mijn verwachting: een lagere score dan in de cloud, omdat een klein model minder slim is dan Haiku. Dat klopte niet.

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Haiku 5.5 | gemma4:e2b-it-q4_K_M |
| Geheugen van mijn laptop | n.v.t. | 15,7 GB |
| Score op T01 tot T10 | 10 van 10 (run 1) | 10 van 10 |
| Kost per run | € 0,0077 (week 4, schatting) | € 0 |
| Tijd per input | Niet per input gemeten | 0,7 tot 0,9 s |
| Hoe faalde het? | Run 2: T05 één keer fout | Geen fout |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Per input, naast mijn vorige runs:

| Input | v2, run 1 (cloud) | v2, run 2 (cloud) | Lokaal |
|---|---|---|---|
| T01 tot T04 | goed | goed | goed |
| T05 | goed | fout | goed |
| T06 tot T10 | goed | goed | goed |
| **Score** | 10 van 10 | 9 van 10 | 10 van 10 |

Mijn verklaring is dat mijn taak eenvoudig is: zes labels en ja/nee, met duidelijke regels in de prompt. Dat heb ik niet getest. Bij het lokaal chatten gaf het model op mijn ritvraag een algemene checklist. Op de vraag naar het nieuws zei het dat het geen live nieuws heeft, en dat zijn kennis tot januari 2025 gaat.

Get Driven zou dit lokaal kunnen draaien. Het werkt even goed, en de reviews blijven binnen het bedrijf. Trustpilot toont maar 1 à 2 reviews per jaar (in week 4 telde ik er 2, nu zie ik er 1). Bij zo weinig reviews loont het de moeite niet. Dit is gebaseerd op tien inputs en één run.
