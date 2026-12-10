# Lokale testrun — Ollama

Dezelfde prompt, maar op een klein model dat op mijn eigen laptop draait, zonder internet.

## Mijn verwachting (vooraf, 2026-12-08)

Lager dan mijn cloud-score: ik denk ongeveer 6 op 10 (cloud: 8 op 10). Het lokale model is veel kleiner dan Claude, dus het zal minder slim zijn en meer fouten maken.

| | |
|---|---|
| Model | `gemma4:e2b-it-q4_K_M` (Ollama 0.40.19, lokaal, 4,6 GB) |
| Geheugen laptop | 16 GB RAM (15,7 GB bruikbaar). Het model gebruikt minder dan een derde (5,2 GB). |
| Prompt | `prompt-v2.md`, niet aangepast |
| Inputs | T01–T10 uit `test-set.md` (set v2), in `lokaal-inputs.json` |
| Instellingen | `stream: false`, `think: false` als het model kan denken, 1 run per input |
| Laatste cloud-score (zelfde prompt en inputs) | Label juist 8 op 10 voor T01–T10 (2026-11-05, `prompt-v2.md`, set v2, 1 run, `claude-opus-5-5`). Op de hele set: 25 op 30. |
| Laatste rij in `log.md` | 2026-11-26, `prompt-bron.md`: bron juist gebruikt 4 op 5 (B01–B05). Andere prompt en andere testset, dus niet vergelijkbaar met deze run. |

## Chat zonder internet (stap 2)

Ik stelde twee vragen aan Ollama (lokaal, wifi uit) en aan Claude (cloud). Claude werkt alleen via internet, dus daarvoor zette ik mijn wifi weer aan. Bij de boetevraag gaf Ollama een algemene brief en verzon het zelf een storing. Claude liet eerst het dossier checken en kende de regels van de NMBS. Het nieuws van vandaag kon Ollama niet geven, Claude zocht het op het internet op. Claude is dus beter, al ligt dat bij het nieuws vooral aan de internettoegang. Ollama werkt wel zonder internet, is gratis, en de gegevens blijven op je laptop.

## Zo start je de run

Open PowerShell in je eigen map (`studenten/kyan-besteman`), zorg dat de Ollama-app draait, en typ:

```
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
```

Waarom `-ExecutionPolicy Bypass`: Windows blokkeert standaard scripts die je zelf maakt. Zo mag dit ene script één keer draaien, zonder dat je een instelling verandert.

Het script toont elk antwoord meteen op het scherm, en schrijft onderaan dit bestand een tabel. De kolom "goed?" vul je zelf in.

Let op: de eerste input duurt langer, want dan laadt Ollama het model in het geheugen. Die laadtijd zit in de tijd van die input.

## Vergelijking cloud tegen lokaal

| | Cloud (laatste meting) | Lokaal |
|---|---|---|
| Model | `claude-opus-5-5` | `gemma4:e2b-it-q4_K_M` |
| Geheugen van mijn laptop | niet van toepassing (draait op de servers van Anthropic) | 16 GB RAM, model gebruikt 5,2 GB |
| Score op T01–T10 (label juist) | 8 van 10 (2026-11-05, 1 run) | 5 van 10 (2026-12-08, 1 run) |
| Kost per run | € 0,0258 (Opus 5.5, berekend in `kosten.md`, week 4) | € 0 |
| Tijd per input | niet gemeten | gemiddeld 6,2 s (4,8 s zonder T01, waar het model eerst laadde) |
| Hoe faalde het? | T04: `onzeker` in plaats van `ticket te laat gekocht`. T08: `abonnement vervallen` in plaats van `no cash aan boord`. | Het koos bij een fout meestal `geen geldig vervoersbewijs` (4 van de 5 fouten). Het koos nooit `onzeker`, ook niet bij T06 en T07, waar dat het juiste antwoord is. |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

## Verklaring

Mijn verwachting klopte bijna: ik dacht 6 op 10, het werd 5 op 10 (cloud: 8 op 10). Ik vermoed dat het lokale model gokt en Claude niet. Daarom kiest het lokale model voor `geen geldig vervoersbewijs` in plaats van `onzeker`.

<!-- RESULTATEN: het script schrijft alles hieronder opnieuw. Niet bewerken. -->

## Resultaten (2026-12-08 21:06, gemma4:e2b-it-q4_K_M, 1 run)

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | online ticket niet getoond | \`\`\`<br>Label: online ticket niet getoond<br>Naam: niet vermeld<br>Abonnement: nee<br>Online aankoop: ja<br>Datum rit: niet vermeld<br>Waarom: De klant schrijft dat de batterij van de gsm plat ging, waardoor hij het ticket niet kon tonen.<br>\`\`\` | 19.2 | ✔ |
| T02 | abonnement vergeten (datum rit: niet vermeld) | \`\`\`<br>Label: abonnement vergeten<br>Naam: niet vermeld<br>Abonnement: ja<br>Online aankoop: nee<br>Datum rit: vandaag<br>Waarom: De klant schrijft dat hij het abonnement thuis vergeten was, wat past bij het label 'abonnement vergeten'.<br>\`\`\` | 4.6 | ✔ |
| T03 | andere | \`\`\`<br>Label: online ticket niet getoond<br>Naam: niet vermeld<br>Abonnement: nee<br>Online aankoop: ja<br>Datum rit: niet vermeld<br>Waarom: De klant schrijft dat hij een online ticket had gekocht, maar kon dit niet tonen.<br>\`\`\` | 3.3 | ✘ koos "online ticket niet getoond" in plaats van "andere" |
| T04 | ticket te laat gekocht | Label: geen geldig vervoersbewijs<br>Naam: niet vermeld<br>Abonnement: niet vermeld<br>Online aankoop: niet vermeld<br>Datum rit: niet vermeld<br>Waarom: De klant schrijft dat hij een ticket in de trein heeft gekocht, wat niet duidelijk is of geldig is. | 3.8 | ✘ koos "geen geldig vervoersbewijs" in plaats van "ticket te laat gekocht" |
| T05 | geen geldig vervoersbewijs | \`\`\`<br>Label: geen geldig vervoersbewijs<br>Naam: niet vermeld<br>Abonnement: nee<br>Online aankoop: nee<br>Datum rit: niet vermeld<br>Waarom: De klant schrijft dat hij geen ticket had en vraagt of hij tarief aan boord mag betalen.<br>\`\`\` | 3.5 | ✔ |
| T06 | onzeker (datum rit: 13 oktober) | \`\`\`<br>Label: geen geldig vervoersbewijs<br>Naam: niet vermeld<br>Abonnement: niet vermeld<br>Online aankoop: nee<br>Datum rit: 13 oktober<br>Waarom: De klant schrijft dat hij een boete kreeg terwijl hij in orde was, wat duidt op een probleem met het vervoersbewijs.<br>\`\`\` | 4.5 | ✘ koos "geen geldig vervoersbewijs" in plaats van "onzeker" |
| T07 | onzeker (abonnement: ja, datum rit: 7/09/2026) | \`\`\`<br>Label: geen geldig vervoersbewijs<br>Naam: niet vermeld<br>Abonnement: ja<br>Online aankoop: nee<br>Datum rit: 7/09/2026<br>Waarom: De klant vraagt waarom hij een boete krijgt voor de rit terwijl hij een abonnement had.<br>\`\`\` | 4 | ✘ koos "geen geldig vervoersbewijs" in plaats van "onzeker" |
| T08 | no cash aan boord (abonnement: ja, datum rit: 14/05/2026) | \`\`\`<br>Label: geen geldig vervoersbewijs<br>Naam: niet vermeld<br>Abonnement: nee<br>Online aankoop: nee<br>Datum rit: 14/05/2026<br>Waarom: De klant schrijft dat het traject niet gedekt was door het abonnement en dat hij geen contant geld had om het aan boord te betalen.<br>\`\`\` | 7.3 | ✘ koos "geen geldig vervoersbewijs" in plaats van "no cash aan boord" |
| T09 | kortingskaart vergeten (datum rit: 17/08/2026) | \`\`\`<br>Label: kortingskaart vergeten<br>Naam: niet vermeld<br>Abonnement: nee<br>Online aankoop: ja<br>Datum rit: 17/08/2026<br>Waarom: De klant schrijft dat hij het ticket niet kon bewijzen omdat hij het niet op zak had, wat wijst op het vergeten van een kortingskaart of ander bewijs.<br>\`\`\` | 6.4 | ✔ |
| T10 | abonnement vervallen (naam: Bert Van Den Broeck, abonnement: ja, datum rit: 16/10/2026) | \`\`\`<br>Label: abonnement vervallen<br>Naam: Bert Van Den Broeck<br>Abonnement: ja<br>Online aankoop: nee<br>Datum rit: 16/10/2026<br>Waarom: De klant schrijft dat de treinbegeleider zei dat het abonnement niet meer geldig was, dus de klant had het abonnement bij maar het was niet geldig.<br>\`\`\` | 5.4 | ✔ |
