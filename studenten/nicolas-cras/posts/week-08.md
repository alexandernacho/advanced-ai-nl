# Week 8: Lokaal model + reflectie op mijn eigen model

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ wie mij mailt, kan er onbetrouwbare inhoud in zetten | ✔ hij ziet wat er in mijn mails staat | ✔ hij kan versturen, na mijn toestemming |
| CoinGecko (MCP) | ✘ de prijzen komen van CoinGecko, een vreemde kan niets sturen | ✘ enkel publieke prijzen, niets van mij | ✘ via deze koppeling kan de AI niets versturen of delen |
| Skill `viral-short` | ✔ hij zoekt informatie op het web, en iedereen kan daar iets schrijven | ✔ de AI kan bij mijn privé-repo en YouTube-kanaal | ✔ hij pusht en plant op YouTube zonder toestemming |
| Build | ✘ ik heb de testnotities zelf verzonnen | ✘ alles is verzonnen, geen gegevens van echte personen | ✘ enkel tekst terug |

Gmail en `viral-short` hebben alle drie de benen.

- **Gmail:** ik heb been 3 weggeknipt. De verzendknop staat uit, de AI maakt enkel drafts. Wat ik verlies: ik moet zelf nog op verzenden klikken.
- **`viral-short`:** ik knip been 3 weg: ik kijk eerst voor hij publiceert. Wat ik verlies: ongeveer 3 minuten per video (getimed).

## De trifecta van mijn capstone-plek

| | Bij Level UP |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ De sporters schrijven de notities |
| **2. Privédata** | ✔ De AI leest hun trainingsnotities, waar privégegevens zoals locaties of gezondheidsgegevens in kunnen staan. Hij analyseert de sporters elk apart, op dezelfde dag |
| **3. Weg naar buiten** | ✘ De AI kan zelf niets versturen, de coach doet dat |
| **Het been dat ik wegknip** | 3: de coach leest het advies en stuurt het door. Kost: naar schatting 5 minuten per sporter voor notitie en advies samen, voor 25 sporters (eigen schatting) ongeveer 2 uur per week |
| **Shadow AI** | Ik vermoed dat de mensen bij Level UP nu niets met AI doen. Ik heb dat niet nagevraagd |
| **Zelfzeker fout** | De AI kent een woord niet of ziet het niet als "zwaar", denkt dat de training niet zwaar was en stelt een zware trainingsweek voor in plaats van een lichtere of dezelfde belasting. De sporter wordt misleid, krijgt slechte trainingen of kan een blessure oplopen. De coach moet daarom de notitie lezen naast het advies. Voorbeeld uit mijn test (T36, Franse notities): ik verwachtte belasting "zwaar", de AI zei in 2 van 3 runs "normaal", omdat hij de loop en het zwemmen niet als hard telde |

## Mijn Build op mijn eigen laptop

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Opus 5.5, prompt v7 | llama3.2, prompt v7 |
| Geheugen van mijn laptop | n.v.t. | 8 GB (Apple M3) |
| Score op T01–T10 | 9, 9, 9 van 10 (3 runs) | 1 van 10 (1 run) |
| Kost per run | ongeveer € 0,024 ($ 0,0271 gemeten, Opus 5.5, v7, T01–T10, 3 runs; koers 0,90 aangenomen) | € 0 |
| Tijd per input | niet gemeten | gemiddeld ongeveer 10,5 s, mediaan ongeveer 5,8 s |
| Hoe faalde het? | Op T01–T10 alleen T04: herstel "voldoende" i.p.v. "onzeker" (3 van 3 runs) | Het zei bij T04, T08 en T10, waar ik "onzeker" verwachtte, 0 van 3 keer "onzeker", en schatte verkeerd in |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Op nieuwe inputs (T31–T40) haalde de cloud maar 6, 6 en 5 op 10 (Opus 5.5, prompt v7, 3 runs). Lokaal heb ik die inputs niet gemeten.

Het verwachte antwoord van T04 is na de cloud-run herzien.

**Mijn verwachting:** lokaal scoort lager dan de cloud, omdat het model kleiner is. Ik heb ze opgeschreven na de run. Lokaal scoorde inderdaad lager.

**Hoe faalde het?** Het zei bij T04, T08 en T10, waar ik "onzeker" verwachtte, 0 van 3 keer "onzeker", en het schatte verkeerd in.

**Zou Level UP lokaal kunnen draaien?** Onder voorwaarden: het lokale model moet 9 van 10 halen om het te kunnen gebruiken, dan is het goed genoeg. Nu haalt het 1 van 10, dus nog niet. Het voordeel van lokaal is dat de privégegevens op de laptop blijven.
