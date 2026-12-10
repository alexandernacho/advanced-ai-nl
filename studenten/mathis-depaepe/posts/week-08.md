# Week 8: 85 vs 97, cloud blijft beter dan lokaal

## De trifecta van mijn AI

Ik keek naar alles wat mijn AI kan in Claude Code. Dit zijn de belangrijkste rijen uit mijn tabel (`build/trifecta.md`):

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails | ✔ `send_message`, `reply`, `forward` |
| Google Drive | ✔ bestanden die anderen met mij delen | ✔ al mijn bestanden, ook mijn sheet | ✔ `share_file` deelt een bestand |
| Skill `/horloge` (WebFetch) | ✔ een advertentiepagina van een vreemde | ✘ de skill zelf leest geen privédata | ✔ een link openen: wat in de URL zit, gaat mee naar die server |
| Bash/PowerShell | ✔ als het iets downloadt (bv. een installatiescript) | ✔ alle bestanden op mijn laptop | ✔ alles, bv. `curl` naar een website |

De gevaarlijke combinatie is `/horloge` met een link, samen met Gmail en Drive in één gesprek in Claude Code. Dan heb ik alle drie de benen.

Het been dat ik wegknip: ik koppel Gmail en Drive los in Claude Code. Ik krijg geen horlogemails en ik vul mijn sheet in de Claude-app. Ik verlies er dus bijna niets mee. Ook Equibles, Shopify, Unsplash en Claude Docs staan uit, want die gebruik ik niet.

Wat overblijft: onbetrouwbare inhoud (advertenties) en een weg naar buiten (WebFetch, Bash). Privédata is kleiner: alleen nog mijn lokale bestanden. Daarom zet ik auto mode uit met Shift+Tab voor ik `/horloge` met een link draai. Zo moet ik eerst ja zeggen.

Dat ja zeggen deed ik deze week ook bij de installatie van Ollama. Ik liet het installatiescript eerst downloaden en lezen. Pas daarna liet ik die gelezen kopie uitvoeren, niet een nieuwe download van hetzelfde adres.

## De trifecta van mijn capstone-plek

| | Bij mij (horlogedeals) |
|---|---|
| 1. Onbetrouwbare inhoud | ✔ Elke verkoper schrijft zijn eigen advertentie, en /horloge leest die |
| 2. Privédata | ✔ Mijn sheet Horlogedeals in Drive, mijn mails, mijn lokale bestanden |
| 3. Weg naar buiten | ✔ Een link openen (WebFetch), Drive kan delen, Gmail kan mailen |
| Het been dat ik wegknip | In Claude Code maak ik been 2 en 3 kleiner: Gmail, Drive en de andere connectors staan uit, en ik gebruik geen auto mode bij /horloge met een link. Helemaal weg zijn ze niet (lokale bestanden, WebFetch, Bash). In de Claude-app, waar Drive wel aan staat, plak ik nooit een advertentie, alleen de JSON die /horloge maakte. Zo komt er bijna geen tekst van een verkoper bij Drive. Alleen vrije velden zoals servicegeschiedenis kunnen nog tekst van de verkoper bevatten. Kost: bijna niets. |
| Shadow AI | Ik gebruik Claude en ChatGPT nu al los van mijn tool, bijvoorbeeld voor prijzen. Ik maakte ook al eens een eigen Claude-tool die een investeringsscore berekent. Die is niet getest met een testset |
| Zelfzeker fout | Ik kijk alleen naar de perfecte deals die binnenkomen, en die controleer ik volledig zelf voor ik koop. Ik merk een verzonnen bouwjaar of full set dus voor ik betaal. Maar een fout die een goede deal slechter doet lijken, zie ik nooit, want die deal komt niet bij me binnen. In mijn lokale run kreeg T08 'geen' in plaats van 'enkel papieren'. Zo kan ik een echte deal missen. |

## Mijn Build op mijn eigen laptop

Mijn verwachting vooraf: "Ik verwacht dat het lokale model lager scoort dan mijn cloud-score met Sonnet (567 op 600), omdat het een veel kleiner model is. De meeste fouten verwacht ik bij het bouwjaar, omdat dat zelfs bij Sonnet al het moeilijkste veld was (aankoopjaar of servicejaar in plaats van bouwjaar)."

Ik draaide prompt v5 op T01–T10 met `gemma4:e2b-it-q4_K_M` in Ollama, zonder wifi. Het model kreeg exact dezelfde inputs als Sonnet. Een script stuurde elke advertentie apart naar het model op mijn laptop, alleen via localhost. Het verwachte antwoord ging nooit mee. Daarna beoordeelde ik zelf elk antwoord, met dezelfde regels als altijd.

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Sonnet 5.5, effort medium, prompt v5 | `gemma4:e2b-it-q4_K_M` in Ollama, prompt v5 |
| Geheugen van mijn laptop | Niet van toepassing: servers van Anthropic | 15,8 GB RAM, GPU RTX 3050 Ti (4 GB) |
| Score op T01–T10 | 97 van 100 velden (run 1) en 97 van 100 (run 2) | 85 van 100 velden (1 run) |
| Kost per run | € 0,0068 (uit `modellen.md`, prompt v4) | € 0 |
| Tijd per input | Gemiddeld 6,7 s | Gemiddeld 2,7 s |
| Hoe faalde het? | 3 fouten per run, verspreid over bouwjaar, doos_papieren en vraagprijs. Altijd geldige JSON. | 15 fouten, waarvan 12 keer iets ingevuld waar "onbekend" juist was. 6 keer ```json rond het antwoord. |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Ik scoor per veld, met 10 velden per advertentie. Daarom staat er x van 10 en niet goed of fout.

| Input | v1 (ChatGPT) | v2 (ChatGPT) | v3 (ChatGPT) | v4 (Haiku 5.5) | v5 run 1 (Sonnet 5.5) | v5 run 2 (Sonnet 5.5) | Lokaal (gemma4:e2b) |
|---|---|---|---|---|---|---|---|
| T01 | 10 | — | — | 10 | 9 | 9 | 9 |
| T02 | 10 | — | — | 10 | 10 | 10 | 9 |
| T03 | 10 | — | — | 9 | 10 | 10 | 9 |
| T04 | 9 | — | — | 10 | 10 | 10 | 9 |
| T05 | 10 | — | — | 9 | 10 | 10 | 10 |
| T06 | — | 9 | 9 | 10 | 10 | 10 | 7 |
| T07 | — | 9 | — | 9 | 10 | 9 | 9 |
| T08 | — | 9 | 9 | 9 | 9 | 9 | 7 |
| T09 | — | 9 | 10 | 10 | 9 | 10 | 8 |
| T10 | — | 8 | — | 8 | 10 | 10 | 8 |
| **Score** | **49 van 50** | **44 van 50** | **28 van 30** | **94 van 100** | **97 van 100** | **97 van 100** | **85 van 100** |

Hoe faalde het? De twee modellen falen in een andere richting. Sonnet zegt soms te snel "onbekend". Het lokale model verzint liever: 12 van de 15 fouten zijn een waarde waar "onbekend" juist was. Bijvoorbeeld een bouwjaar, een referentienummer of een tekst bij servicegeschiedenis. Bij T03 werd "Baujahr / Kaufdatum: 2025" een bouwjaar 2025. Bij T08 werd 2024 het bouwjaar, maar dat was het jaar van de batterijwissel. Bij T10 verkoopt niemand een horloge, het is een opkoper, en toch vulde het model "Rolex" en "particulier" in. De andere 3 fouten zijn een verkeerde keuze bij doos_papieren (T04, T07, T08). Daarnaast zette het model 6 keer ```json rond het antwoord, terwijl de prompt "verder niets" vraagt. Ik scoor alleen de velden, niet het formaat.

Wat me het meest verraste: bouwjaar was niet de grootste fout. Het lokale model verzon vooral dingen. Mijn verwachting klopte dus half. Lager, ja, maar om een andere reden.

Zonder wifi deed ik ook een chat-experiment. Ik vroeg wat een Submariner 16610 waard is. Gemma schatte €10.000 tot €25.000+. ChatGPT gaf met wifi €7.500 tot €9.500. Zonder wifi zei ChatGPT: "Geen antwoord van ChatGPT. Controleer je verbinding." Mijn eigen inschatting is ongeveer €9.000 tot iets meer dan €10.000. Het lokale model zat dus veel te hoog.

Zou ik lokaal draaien? Nee, ik blijf bij de cloud, anders mis ik te veel deals. Een fout kan een goede deal ook slechter doen lijken. Bij T08 maakte het lokale model van 'enkel papieren' 'geen'. Zo'n deal zou ik nooit zien. Het lokale model haalt 85 van 100, Sonnet 97 van 100, en het lokale model verzint waarden. Advertenties zijn al publiek, dus de privacy van lokaal heb ik niet echt nodig.
