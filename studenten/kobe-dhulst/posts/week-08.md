# Week 8: Mijn lokaal model faalt

## De trifecta van mijn AI

In de Claude-app staan vier connectors aan: Gmail, Google Drive, Microsoft 365 en Claude in Chrome. Welke tools ze hebben, heb ik door de app zelf laten oplijsten.

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails | ✔ `send_message`, `forward` |
| Google Drive | ✔ anderen kunnen bestanden met me delen | ✔ schoolwerk, documenten | ✔ `share_file` |
| Microsoft 365 | ✔ iedereen kan naar mijn schoolmail sturen | ✔ schoolmail, agenda, namen op school | ✔ `outlook_send_mail`, `forward` |
| Claude in Chrome | ✔ elke webpagina | ✔ ik ben ingelogd op Canvas, Gmail… | ✔ `navigate`, `form_input` |
| CoinGecko | ✘ publieke prijzen | ✘ | ✘ alleen een prijs opvragen |
| Skill `/les` | ✘ slides van de docent | ✘ lesmateriaal, niet geheim | ✘ de skill zelf verstuurt niets |
| Build (zonder tools) | ✔ mails van vreemden | ✔ de inhoud van mijn mails | ✘ hij kan niets versturen |

De vier connectors staan in elk gesprek tegelijk aan, en elk heeft op zich al alle drie de benen. Mijn Build zelf heeft er maar twee, omdat hij zonder tools draait.

Ik knip been 3 weg: ik moet dan zelf op verzenden klikken. In de app stel ik per tool in dat Claude altijd eerst toestemming vraagt om te versturen, te delen of een link te openen. Zo kan ik alles blijven gebruiken. Het werkt wel alleen als ik echt lees wat ik goedkeur.

## De trifecta van mijn capstone-plek

Het "bedrijf" ben ik. Mijn advies uit pitch 1: AI sorteert mijn schoolmails automatisch in mijn mailbox, met Claude en de Microsoft 365-connector.

| | Bij mij |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Iedereen kan naar mijn schoolmail sturen. |
| **2. Privédata** | ✔ Schoolmail, agenda, namen op school. |
| **3. Weg naar buiten** | ✔ Versturen en doorsturen staan standaard aan. |
| **Het been dat ik wegknip** | 3: versturen heeft de tool niet nodig om te sorteren. Kost: 0 seconden per mail. Wel één keer instellen in de app. |
| **Shadow AI** | Ik plakte mijn 30 testmails in Claude. De namen heb ik pas erna vervangen, in mijn testset. |
| **Zelfzeker fout** | Het ergste: een taak met een deadline belandt bij `negeren`. Ik zou het niet merken. In mijn test van 30 mails gebeurde het niet. Daarom kijk ik elke dag even in `negeren`. Dat kost wel tijd van mijn winst. |

## Mijn Build op mijn eigen laptop

Vooraf verwachtte ik: lager dan mijn cloud-score, want het is een kleiner model.

Ik draaide T01–T10 met `llama3.2` via Ollama op mijn laptop, met de wifi uit. Mijn prompt v2 heb ik niet aangepast.

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Haiku 5.5 | llama3.2 (2,0 GB) |
| Geheugen van mijn laptop | niet van toepassing | 8 GB |
| Score op T01–T10 | 8 van 10 (1 run, foutmarge 8–9) | **0 van 10** (1 run) |
| Kost per run | ± € 0,00023 | € 0 |
| Tijd per input | niet per input gemeten | gemiddeld 5,5 s |
| Hoe faalde het? | T01 en T07 fout | kopieert de reden uit de voorbeelden van mijn prompt |
| Waar ging mijn data naartoe? | De servers van Anthropic | Bleef op mijn laptop |

| Input | Opus 5.5, run 1 | Opus 5.5, run 2 | Haiku 5.5 | Lokaal, llama3.2 |
|---|---|---|---|---|
| T01 | goed | goed | fout | fout |
| T02 | goed | goed | goed | fout |
| T03 | goed | goed | goed | fout |
| T04 | goed | goed | goed | fout |
| T05 | goed | goed | goed | fout |
| T06 | goed | goed | goed | fout |
| T07 | fout | fout | fout | fout |
| T08 | goed | goed | goed | fout |
| T09 | goed | goed | goed | fout |
| T10 | goed | goed | goed | fout |
| **Score** | 9 van 10 | 9 van 10 | 8 van 10 | 0 van 10 |

Het lokale model kopieert de zin uit het voorbeeld. Bij de Phished-mail (T06) schreef het letterlijk de reden van voorbeeld 2: "met tijd, plaats en deelnemers". Maar in die mail staan geen tijd, geen plaats en geen deelnemers. Bij T01 nam het de reden van voorbeeld 1 over. Het gebruikte alleen `dringend` en `info`, nooit `later`, `negeren` of `onzeker`. Bij T04 en T07 stond er een taak in, en het model zei `info`. Dat is de fout die ik het ergst vind.

Ik had zeker lager en minder goed verwacht, maar geen 0 op 10. Dat is wel echt niets.

Eén ding deed het lokale model wel goed. Op "Wat is het nieuws van vandaag?" zei het eerlijk dat het geen toegang heeft tot het nieuws (training tot december 2023). Het verzon niets.

Zou ik mijn schoolmails lokaal laten sorteren? Zeker niet, want het is allemaal fout.
