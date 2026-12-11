# Mijn Build op een lokaal model

## Mijn verwachting (vooraf)

Geschreven op 8 december 2026, vóór de run.

Ik denk dat het lokale model lager zal scoren dan 17 op 20, ongeveer 12 à 14. Het is een veel kleiner, gecomprimeerd model (gemma4 e2b, 4,6 GB) dan het cloudmodel, dus ik verwacht meer fouten bij de moeilijkere inputs. Het krijgt de ingrediënten wel als tekst in plaats van als foto, en dat kan een paar fouten voorkomen.

## Zo start je de run

Zet eerst je wifi uit. Open een gewone terminal (PowerShell), ga naar je eigen map en plak:

```
cd "C:\Users\Gebruiker\Documents\advanced-ai-nl\studenten\mohamed-camara"
powershell -ExecutionPolicy Bypass -File build\lokaal-run.ps1
```

## Opzet

- Model: `gemma4:e2b-it-q4_K_M` (download 4,6 GB), via Ollama.
- Gedraaid op: mijn vaste computer, niet op mijn laptop. Geheugen: 16 GB.
- Laatste cloud-score uit `build/log.md`: v2 op GPT-5.6 Terra, 10 op 10 (T01–T10, 1 run). Run 1 met v1 haalde 7 op 10.
- Prompt: `build/prompt.md` (v2), niet aangepast.
- Let op: in de cloud gaf ik een foto mee. Hier krijgt het model de ingrediënten als tekst (`Foto toont: ...`), zoals in de voorbeelden van mijn prompt. Bij T02 staat de beschrijving van de wazige foto als tekst. De foto's staan op mijn laptop, en die lag plat toen ik deze opdracht maakte.

## Resultaten lokale run

Model: gemma4:e2b-it-q4_K_M. Gedraaid op 8 december 2026, 18:36.

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---:|---|
| T01 | Volledig mogelijk: Mac & cheese. Bijna mogelijk: Croque monsieur — ontbreekt: brood. | VOLLEDIG MOGELIJK<br>- Mac & cheese<br><br>BIJNA MOGELIJK<br>- (geen) | 7,5 | fout |
| T02 | onzeker: controleer deze ingrediënten — macaroni, boter, bloem, melk, geraspte kaas, zout, peper. | VOLLEDIG MOGELIJK<br>- Mac & cheese<br><br>BIJNA MOGELIJK<br>- (geen) | 1,8 | fout: de tekst zei zelf "wazige foto", toch antwoordde het model zeker in plaats van "onzeker" |
| T03 | Volledig mogelijk: Spaghetti met kip en tomatensaus. | VOLLEDIG MOGELIJK<br>- Spaghetti met kip en tomatensaus | 1,3 | goed |
| T04 | Bijna mogelijk: Bagel met hummus en omelet — ontbreekt: bagel, hummus. | VOLLEDIG MOGELIJK<br>- Bagel met hummus en omelet | 1,3 | fout |
| T05 | Volledig mogelijk: Aardappelsalade met ei. | VOLLEDIG MOGELIJK<br>- Aardappelsalade met ei | 1,3 | goed |
| T06 | Bijna mogelijk: Cheeseburger met frietjes — ontbreekt: rundergehakt. | VOLLEDIG MOGELIJK<br>- Cheeseburger met frietjes | 1,5 | fout |
| T07 | VOLLEDIG MOGELIJK: (geen). BIJNA MOGELIJK: (geen). | VOLLEDIG MOGELIJK<br>- (geen)<br><br>BIJNA MOGELIJK<br>- (geen) — ontbreekt: bagel, hummus, eieren, tomaat, olie of boter, zout, peper, paprikapoeder | 4 | goed: de inhoud klopt (niets mogelijk), maar er staat een vreemde ontbreekt-lijst bij met ingrediënten uit een ander voorbeeld |
| T08 | Bijna mogelijk: Mac & cheese — ontbreekt: macaroni; Eenvoudige lasagne — ontbreekt: rundergehakt. | VOLLEDIG MOGELIJK<br>- Eenvoudige lasagne | 1,4 | fout |
| T09 | VOLLEDIG MOGELIJK: (geen). BIJNA MOGELIJK: (geen). | VOLLEDIG MOGELIJK<br>- (geen) | 1 | goed: de inhoud klopt (niets mogelijk), alleen het lege deel BIJNA MOGELIJK ontbreekt |
| T10 | VOLLEDIG MOGELIJK: (geen). BIJNA MOGELIJK: (geen). | onzeker: controleer deze ingrediënten — Delinut hazelnoot-chocoladepasta | 1,5 | fout: verwacht was (geen), het model zei "onzeker" |

**Score lokaal: 4 van 10** (T01-T10, 1 run, met tekst in plaats van foto). Beoordeeld door mezelf op 8 december 2026.

## Per input, naast mijn vorige runs

| Input | Run 1: v1, GPT-5.6 Terra | Run 2: v2, GPT-5.6 Terra | Lokaal: v2, gemma4 (tekst) |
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

## Cloud tegen lokaal

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | GPT-5.6 Terra, prompt v2 | gemma4:e2b-it-q4_K_M, prompt v2 |
| Geheugen | niet van toepassing (servers van OpenAI) | 16 GB, mijn vaste computer |
| Score op T01–T10 | 10 van 10 | 4 van 10 |
| Kost per run | € 0,025 (uit `kosten.md`, week 5) | € 0 |
| Tijd per input | Niet gemeten, geschat ongeveer 10 s per foto | 1 tot 7,5 s, meestal ongeveer 1,5 s |
| Hoe faalde het? | Run 1 met v1: bij T05 nam het ontbrekende ingrediënten aan (F2). Opgelost in v2 met de regel over zichtbare ingrediënten. Run 2 met v2: geen fouten. | Bij T04, T06 en T08 zei het telkens "volledig mogelijk", terwijl er een hoofdingrediënt ontbrak. Het vult "bijna mogelijk" bijna nooit in (T01, T08). Bij T02 antwoordde het zeker in plaats van "onzeker". Het volgt de regel uit v2 niet, ook al staat ze in de prompt. |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn computer |

## Klopte mijn verwachting?

Nee, het werd 4 op 10 in plaats van 6 à 7. Tekst in plaats van een foto voorkwam geen fouten, want de fouten gingen niet over wat het model "zag". Ze gingen over redeneren: nagaan wat ontbreekt en de regels van mijn prompt volgen. Een klein model van 4,6 GB kan lange regels en uitzonderingen slechter volgen dan een groot cloudmodel. Het is wel veel sneller, gratis, en mijn data blijft op mijn computer.

Hoe het lokale model faalde: bij T04, T06 en T08 zei het telkens "volledig mogelijk", terwijl er een hoofdingrediënt ontbrak (bagel en hummus, rundergehakt, gehakt). Het controleert dus niet wat er ontbreekt en doet alsof alles er is. Het vak "bijna mogelijk" vult het bijna nooit in: bij T01 liet het de croque monsieur weg, bij T08 de mac & cheese. De cloud maakte in Run 1 met v1 deels dezelfde soort fout: bij T05 nam het ontbrekende ingrediënten aan (F2). Dat heb ik in v2 opgelost met de regel over zichtbare ingrediënten.
