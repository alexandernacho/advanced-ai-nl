# Trifecta van mijn AI (oefening 1, week 8)

Wat mijn AI kan in Claude Code, per connector of tool. Ingedeeld op basis van de tools die elke server aanbiedt (opgezocht op 2026-12-08, op naam en beschrijving, niet per tool getest).

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails (`search_threads`, `get_message`, bijlagen) | ✔ `send_message`, `reply`, `forward` |
| Google Drive | ✔ bestanden die anderen met mij delen | ✔ al mijn bestanden, ook mijn sheet (`read_file_content`, `search_files`) | ✔ `share_file` deelt een bestand, `request_access` stuurt een verzoek |
| Skill `/horloge` (WebFetch) | ✔ een advertentiepagina van een vreemde | ✘ de skill zelf leest geen privédata | ✔ een link openen: wat in de URL zit, gaat mee naar die server |
| Bash/PowerShell | ✔ als het iets downloadt (bv. een installatiescript) | ✔ alle bestanden op mijn laptop | ✔ alles, bv. `curl` naar een website |
| CoinGecko | ✘ publieke prijzen | ✘ | ✘ niet nagegaan of `execute` iets kan versturen |
| Equibles/Shopify/Unsplash/Claude Docs (alle vier staan uit) | ✘ vooral publieke data (Equibles, Unsplash) | ✔ mijn portefeuille (Equibles), winkeldata (Shopify), mijn docs (Claude Docs) | ✔ `theme_publish` (Shopify), `upload_image_for_search` (Unsplash), `ReportProblem` (Equibles) |
| Build (`claude -p` met `--tools ""`) | ✔ de tekst van een advertentie | ✘ geen tools, leest alleen de prompt | ✘ geen tools. De prompt gaat wel naar de servers van Anthropic. |
| Lokaal model (Ollama) | ✔ de tekst van een advertentie | ✘ geen tools, leest alleen de prompt | ✘ het script praat alleen met localhost |

**De gevaarlijke combinatie:** `/horloge` met een link, samen met Gmail en Drive in één gesprek in Claude Code. Alle drie de benen.

**Het been dat ik wegknip:** ik koppel Gmail en Drive los in Claude Code, omdat ik geen horlogemails krijg en mijn sheet in de Claude-app vul. Ik verlies er dus bijna niets mee. Ook Equibles, Shopify en Unsplash staan uit, want die gebruik ik niet.

**Wat overblijft:** onbetrouwbare inhoud (advertenties) en een weg naar buiten (WebFetch, Bash). Privédata is kleiner: alleen nog mijn lokale bestanden. Daarom gebruik ik geen auto mode als ik /horloge met een link draai, zodat ik eerst ja moet zeggen. Auto mode zet ik uit met Shift+Tab voor ik /horloge met een link draai.

# Trifecta van mijn capstone-plek (oefening 2)

| | Bij mij (horlogedeals) |
|---|---|
| 1. Onbetrouwbare inhoud | ✔ Elke verkoper schrijft zijn eigen advertentie, en /horloge leest die |
| 2. Privédata | ✔ Mijn sheet Horlogedeals in Drive, mijn mails, mijn lokale bestanden |
| 3. Weg naar buiten | ✔ Een link openen (WebFetch), Drive kan delen, Gmail kan mailen |
| Het been dat ik wegknip | In Claude Code maak ik been 2 en 3 kleiner: Gmail, Drive en de andere connectors staan uit, en ik gebruik geen auto mode bij /horloge met een link. Helemaal weg zijn ze niet (lokale bestanden, WebFetch, Bash). In de Claude-app, waar Drive wel aan staat, plak ik nooit een advertentie, alleen de JSON die /horloge maakte. Zo komt er bijna geen tekst van een verkoper bij Drive. Alleen vrije velden zoals servicegeschiedenis kunnen nog tekst van de verkoper bevatten. Kost: bijna niets. |
| Shadow AI | Ik gebruik Claude en ChatGPT nu al los van mijn tool, bijvoorbeeld voor prijzen. Ik maakte ook al eens een eigen Claude-tool die een investeringsscore berekent. Die is niet getest met een testset |
| Zelfzeker fout | Ik kijk alleen naar de perfecte deals die binnenkomen, en die controleer ik volledig zelf voor ik koop. Ik merk een verzonnen bouwjaar of full set dus voor ik betaal. Maar een fout die een goede deal slechter doet lijken, zie ik nooit, want die deal komt niet bij me binnen. In mijn lokale run kreeg T08 'geen' in plaats van 'enkel papieren'. Zo kan ik een echte deal missen. |
