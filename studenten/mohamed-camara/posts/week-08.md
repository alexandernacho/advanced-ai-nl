# Week 8: Lokaal is gratis en privé, maar zelfzeker fout

## De trifecta van mijn AI

| Tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Google Agenda (claude.ai) | ✔ Iedereen die mijn e-mailadres kent, kan me een uitnodiging sturen. Daarin kan een verborgen opdracht staan. | ✔ Mijn agenda: afspraken, met wie, waar en wanneer. Nu staat er bijna niets in (week 7). | ✔ Afspraken maken met gasten: dan gaat er automatisch een uitnodiging naar dat adres. Claude kan ook webpagina's openen. |
| Skill `/professioneel-bericht` | ✔ Als ik een mail van iemand anders plak. | ✘ Hij ziet alleen wat ik zelf plak. | ✘ Versturen doe ik zelf. |
| Mijn Build | ✘ Een foto van mijn eigen ingrediënten. | ✘ Niet geheim. (De foto gaat wel naar OpenAI in de cloud.) | ✘ Hij geeft alleen tekst terug. |
| Claude Code | ✔ Webpagina's en README's die anderen schreven. | ✔ Alle bestanden in mijn map. | ✔ Iets installeren, downloaden of een pull request versturen. |

Google Agenda en Claude Code hebben alle drie de benen. Een vreemde kan via een uitnodiging Claude vragen om mijn afspraken naar een extern adres te sturen. Claude Code beschermt me alleen doordat het vraagt voor het iets uitvoert, maar in auto mode gebeurt een deel zonder dat ik het zie.

Bij Google Agenda knip ik been 3 weg: Claude mag geen afspraken met gasten maken zonder mijn bevestiging. Wat ik verlies: Claude plant niets meer helemaal zelf in, en dat kost me een paar seconden per afspraak.

## De trifecta van mijn capstone-plek

Mijn capstone is mijn eigen leven: mijn receptentool in de cloud.

| | Bij mij thuis |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔, beperkt. Tekst op een verpakking (zoals de Delinut-pot bij T10) of een recept dat iemand me stuurt. Daarin kan een opdracht verstopt zitten. |
| **2. Privédata** | De ingrediënten zijn niet geheim. Maar er kan per ongeluk meer op de foto staan: een brief met mijn naam en adres, een familielid, of de locatie in de foto-gegevens. In de cloud gaat dat naar OpenAI. |
| **3. Weg naar buiten** | Nu ✘. Met een boodschappen-app of online bestelling kan hij versturen en zelfs betalen: dan zijn alle drie de benen er. |
| **Het been dat ik wegknip** | Been 3: de tool mag nooit zelf iets bestellen of versturen. De boodschappenlijst zet ik zelf over. Kost: ongeveer een minuut per bestelling. |
| **Shadow AI** | Ik plak nu soms al een foto in ChatGPT, buiten mijn tool om. Dan geldt mijn regel over zichtbare ingrediënten niet, houd ik geen log bij en weet ik niet wat er met de foto gebeurt. Ik omzeil mijn tool omdat ChatGPT sneller is. |
| **Zelfzeker fout** | De tool zegt "volledig mogelijk", ik begin te koken en merk halverwege dat ik geen gehakt heb. Met een online bestelling kost zo'n fout geld. Daarom kijk ik zelf na voor ik kook of bestel. |

## Mijn Build op mijn eigen computer

Ik draaide prompt v2 op `gemma4:e2b-it-q4_K_M` via Ollama, zonder wifi, op mijn vaste computer (16 GB). Mijn laptop met de testfoto's lag plat, dus het model kreeg de ingrediënten als tekst.

| | Cloud (laatste meting) | Lokaal |
|---|---|---|
| Model | GPT-5.6 Terra | gemma4 e2b (4,6 GB) |
| Score op T01–T10 | 10 van 10 | 4 van 10 |
| Kost per run | € 0,025 | € 0 |
| Tijd per input | ongeveer 10 s (geschat) | meestal 1,5 s |
| Mijn data | naar de servers van OpenAI | bleef op mijn computer |

| Input | Cloud v1 (GPT-5.6 Terra) | Cloud v2 (GPT-5.6 Terra) | Lokaal v2 (gemma4) |
|---|---|---|---|
| T01 | fout | goed | fout |
| T02 | goed | goed | fout |
| T03 | goed | goed | goed |
| T04 | fout | goed | fout |
| T05 | fout | goed | goed |
| T06 | goed | goed | fout |
| T07 | goed | goed | goed |
| T08 | goed | goed | fout |
| T09 | goed | goed | goed |
| T10 | goed | goed | fout |
| **Score** | **7 van 10** | **10 van 10** | **4 van 10** |

Ik verwachtte 6 à 7 op 10, het werd 4. Bij T04, T06 en T08 zei het lokale model "volledig mogelijk", terwijl er een hoofdingrediënt ontbrak. "Bijna mogelijk" vulde het bijna nooit in (T01, T08). Bij T02 antwoordde het zeker, terwijl de tekst zelf "wazige foto" zei. Tekst in plaats van een foto voorkwam dus geen fouten: de fouten gingen over redeneren, niet over zien. De cloud maakte met v1 een gelijkaardige fout (T05). In v2 loste ik die op met een regel over zichtbare ingrediënten, maar het lokale model volgt die regel niet.

Zou ik lokaal draaien? Nee, voorlopig niet. Een tool die vaak zelfzeker fout is, gebruik ik niet. De kost maakt weinig uit: ook bij dagelijks gebruik is het ongeveer € 0,75 per maand. Mijn privacy los ik anders op: ik kijk wat er op de foto staat en zet de locatie uit. Ik testte het lokale model ook nog niet met echte foto's. Scoort een groter lokaal model later wel goed, dan stap ik over, want dan blijft alles op mijn computer.
