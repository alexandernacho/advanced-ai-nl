# Week 8: Mijn lokaal model haalde 0 van 10, ik blijf bij de cloud

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| CoinGecko (MCP-server) | ✔ iedereen kan een coin met tekst aanmaken | ✘ geen toegang tot mijn eigen data | ? code via `execute` kan mogelijk verzoeken sturen; de documentatie zegt het niet |
| Skill `/simpel` | ✔ documenten van profs, maar ook van buiten (verborgen tekst mogelijk) | ✔ mijn mapbestanden en e-mailadres | ✘ geknipt (zacht): regel in `SKILL.md`, geen versturen of openen |
| Build (KID's van ETF's) | ✔ KID's komen van uitgevers, kleine kans; pdf's van buiten kunnen alles bevatten | ✘ geen sleutels of geheimen in mijn map, enkel schoolwerk | ✘ geknipt (hard): bij tests `--tools ""`; handmatig enkel tekst terug zonder connectors |
| Claude met web zoeken + CoinGecko | ✔ zoekresultaten en coins van vreemden | ✔ klein: mijn mapbestanden, geheugen en e-mailadres | ✔ geknipt (half): elke actie vraagt eerst mijn ja |

Mijn buur las de tabel na en vond niets dat ontbrak.

Claude met web zoeken en CoinGecko heeft alle drie de benen. Het slechtste geval: iemand maakt een coin aan met in de beschrijving een verborgen opdracht. Mijn AI leest die tekst zonder dat ik iets aanklik, en kan dan mijn bestanden of e-mailadres via een zoekopdracht naar buiten sturen, zonder dat ik het merk.

Ik knip been 3: mijn tool voert niets meer uit zonder dat ik zelf "ja" typ. Het nadeel is dat ik elke keer zelf ja moet typen. Ook op een dag dat ik haast heb, neem ik nog even de tijd om snel te checken wat mijn tool wil doen, en pas dan zeg ik ja. Zo verlaag ik het risico dat ik gehacked word.

## De trifecta van mijn capstone-plek
| | Bij mij (belegger, eigen leven) |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ klein: ik plak meerdere KID's in de AI, en die worden door uitgevers geschreven, niet door mij |
| **2. Privédata** | ✘ ik plak alleen een losse KID, nooit mijn portefeuille, bedragen of rekeningnummer |
| **3. Weg naar buiten** | ✘ de AI is niet gekoppeld aan mijn broker, TikTok of Instagram |
| **Het been dat ik wegknip** | 3: de AI geeft per KID de output, ik leg ze zelf naast elkaar, vorm mijn eigen mening en plaats zelf mijn order. Kost: de vergelijking en de order doe ik zelf. |
| **Shadow AI** | Ik plak geen beleggingsgegevens in een gewone chat. |
| **Zelfzeker fout** | De AI kan het ongunstige scenario verkeerd lezen. Ik lees dat altijd zelf na. |

## Mijn Build op mijn eigen laptop
### Chat-test (met wifi aan)
Ik stelde aan llama3.2 (lokaal) en aan Claude dezelfde vraag: "Wat is het verschil tussen een ETF die uitkeert en een ETF die accumuleert?"

- **llama3.2** antwoordde fout. Het zei dat een uitkerende ETF aandelen en obligaties verkoopt en een accumulerende ETF ze koopt. De vraag ging over wat er met de dividenden gebeurt, en dat staat er niet in. Het klonk wel zeker, met kopjes en opsommingen.
- **Claude** antwoordde juist: uitkerend betaalt de dividenden aan mij uit, accumulerend herbelegt ze in het fonds. Claude zocht ook bronnen op. Het "betrouwbaarheidsniveau ±90%" dat Claude erbij zette, komt nergens vandaan, dus ik gebruik dat niet.
- Ik controleerde de beurstaks voor ETF's op de pagina van Test-Aankoop, en die klopte.

Ik vroeg ook "Wat is het nieuws vandaag?". llama3.2 antwoordde: "Ik kan je niet helpen bij het vinden van nieuws." Claude zocht het op het web. llama3.2 kan geen nieuws opzoeken, want het heeft geen internet. Claude kan het wel, maar daardoor leest hij tekst van vreemden (been 1) en stuurt hij mijn zoekopdracht naar buiten (been 3). Het lokale model mist die twee benen, en dat is een voordeel voor veiligheid en een nadeel voor wat het kan.

### Build-run (lokaal model)
Bij de eerste inputs stond mijn wifi nog aan, omdat ik in Claude wilde vragen of de run wel werkte. Daarna zette ik hem uit. Het script stuurde de KID's alleen naar het model op mijn eigen laptop (localhost).

| | Cloud (21 oktober) | Lokaal (2 december) |
|---|---|---|
| Model | Sonnet 5.5 | llama3.2 |
| Geheugen laptop | n.v.t. | 15,7 GB |
| Inputs volledig juist (T01–T10) | 10 van 10 | 0 van 10 |
| Velden juist | 80 van 80 | 49 van 80 |
| Kost per KID | ± € 0,036 | € 0 |
| Tijd per input | niet gemeten | gemiddeld 380 s (257 tot 518 s) |
| Hoe faalde het? | geen fouten | vooral de naam van een ander fonds en het ongunstige scenario |
| Waar ging mijn data naartoe? | servers van de aanbieder | bleef op mijn laptop |

Juist per veld (lokaal, op 10): risico 5, bewaartermijn 10, lopende kosten 0, instapkosten 10, uitstapkosten 10, index 4, uitkering 10, ongunstig scenario 0.

Per input, naast mijn vorige runs (goed = 8 van 8 velden juist):

| Input | v1, week 2 | v1 + voorbeelden en regels, 9 okt (Sonnet 5.5) | v1.2, 21 okt (Sonnet 5.5) | Lokaal, 2 dec (llama3.2) |
|---|---|---|---|---|
| T01 | goed | goed | goed | fout |
| T02 | fout | goed | goed | fout |
| T03 | fout | goed | goed | fout |
| T04 | fout | fout | goed | fout |
| T05 | goed | goed | goed | fout |
| T06 | niet gedraaid | goed | goed | fout |
| T07 | niet gedraaid | goed | goed | fout |
| T08 | niet gedraaid | goed | goed | fout |
| T09 | niet gedraaid | goed | goed | fout |
| T10 | niet gedraaid | goed | goed | fout |
| **Score** | 2 van 5 | 9 van 10 | 10 van 10 | 0 van 10 |

In week 2 draaide ik elke input twee keer, de andere kolommen zijn één run. In een aparte test op 21 oktober haalde v1.2 in drie runs 10, 10 en 9 van 10.

Het lokale model deed het op alle 10 inputs anders: bij het ongunstige scenario gaf het telkens cijfers uit de voorbeelden in mijn prompt, en bij 8 van de 10 ook de lopende kosten van 0,58%. Voor mij als belegger betekent dat: het lokale model is niet betrouwbaar.

Vooraf schreef ik dat ik 7 van 10 verwachtte. Daarmee bedoelde ik ongeveer 70% van de testset juist, niet 7 volledig juiste KID's. Gemeten waren het 49 van 80 velden (61%) en 0 van 10 volledig juiste KID's.

Ik verwachtte ook dat het vooral zou falen bij het ongunstige scenario, door de verkeerde kolom. Dat het vooral daar faalde, klopte volgens mij: 0 van 10 juist. Maar ook de lopende kosten waren 0 van 10. Of het door de verkeerde kolom kwam, weet ik niet. Bij T05 (VanEck Semiconductor) gaf het model 8.300 USD en -3,66%, hetzelfde scenario als in het voorbeeld VanEck Defense in mijn prompt.

Zou ik lokaal werken? Nee, ik blijf bij de cloud, want die levert betere resultaten.
