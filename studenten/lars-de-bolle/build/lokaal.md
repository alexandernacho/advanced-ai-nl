# Lokaal: mijn Build op mijn eigen laptop

## Mijn verwachting, vóór de run

Geschreven op 8 december 2026, vóór de run.

Ik denk dat de lokale versie hetzelfde zal scoren als de versie die we nu
gebruiken, ongeveer. Waarom? Omdat de taken ook niet zo groot zijn en omdat ik
denk dat de AI daarin niet zoveel zal verschillen.

## Opzet

| | |
|---|---|
| Model | `gemma4:e4b-it-q4_K_M`, via Ollama |
| Geheugen van deze laptop | 32 GB |
| Prompt | v3 (`prompt-v3.md`), dezelfde als de cloudmeting hieronder |
| Laatste cloud-score op deze prompt | 12, 11 en 12 op 12 (n = 12, 3 runs, GPT-6 Luna, 26 oktober 2026, `modellen.md`) |
| Inputs | T01 tot T10 uit `test-set.md`, in `lokaal-inputs.json` |

De wijziging van checkpoint 2 is het model: van GPT-6 Luna op de servers van
OpenAI naar een open model op mijn eigen laptop. De prompt blijft v3, zodat
alleen het model verschilt. Mijn laatste prompt is v4 (week 6), maar die is op
de T-inputs alleen op T02, T05, T11 en T12 gemeten.

Het script zet `num_ctx` op 16384, want Ollama knipt een prompt anders stil af.
De prompt zelf is niet aangepast.

## Zo start je de run

Wifi uit. Gewone terminal, in mijn eigen map (`studenten/lars-de-bolle`):

```
python3 build/lokaal-run.py
```

**Hoe de run van 8 december liep.** Niet ik maar Claude Code startte het
script, op mijn vraag, en de wifi stond aan, want zonder internet werkt Claude
Code niet. Het script praat alleen met `localhost`, dus de inputs en antwoorden
verlieten mijn laptop niet. Claude Code beoordeelde de antwoorden niet. Het kreeg ze
achteraf wel te zien, toen dit bestand wijzigde.

Zelf deed ik de chat met het model: in een gewone terminal, met de wifi uit. Het
lokale model antwoordde. Mijn cloud-account was op dat moment niet beschikbaar.

Het script schrijft de tabel met antwoorden hieronder bij.

**Hoe de beoordeling liep.** Claude Code legde elk antwoord naast mijn verwachte
antwoord uit `test-set.md` en stelde per input goed of fout voor, met mijn
sleutel. Ik keek dat voorstel na en keurde het goed: 3 van 10.

## Vergelijking

| | Cloud (mijn laatste meting op v3) | Lokaal |
|---|---|---|
| Model | GPT-6 Luna | `gemma4:e4b-it-q4_K_M` |
| Geheugen van mijn laptop | n.v.t. | 32 GB |
| Score op T01–T10 | 10 van 10, drie runs | 3 van 10, één run |
| Kost per run | € 0,00029 (`modellen.md`) | € 0 |
| Tijd per input | niet gemeten | gemiddeld 14,9 s (3,9 tot 35,0 s), 148,6 s voor de tien |
| Hoe faalde het? | Niet op T01–T10. De enige fout in 36 runs was een weggevallen post bij T11. | 7 fouten. T04, T05 en T06: een post waar een lege lijst en een vraag hoorden (T04 nam voorbeeld 1 uit de prompt over). T02: verkeerde eenheid, aantal en bron. T03 en T08: de verkeerde sloopwerkpost. T01 en T03: bron `geschat` op posten uit mijn eigen lijst. |
| Waar ging mijn data naartoe? | De servers van OpenAI | Bleef op mijn laptop |

## Per input, naast mijn vorige runs

| Input | v2b, week 3, run 1 | v2b, week 3, run 2 | v3, Luna, run 1 | v3, Luna, run 2 | v3, Luna, run 3 | Lokaal (gemma4) |
|---|---|---|---|---|---|---|
| T01 | goed | goed | goed | goed | goed | fout |
| T02 | fout | fout | goed | goed | goed | fout |
| T03 | goed | goed | goed | goed | goed | fout |
| T04 | goed | goed | goed | goed | goed | fout |
| T05 | goed | goed | goed | goed | goed | fout |
| T06 | goed | goed | goed | goed | goed | fout |
| T07 | goed | goed | goed | goed | goed | goed |
| T08 | goed | goed | goed | goed | goed | fout |
| T09 | goed | goed | goed | goed | goed | goed |
| T10 | goed | goed | goed | goed | goed | goed |
| **Score** | 9 van 10 | 9 van 10 | 10 van 10 | 10 van 10 | 10 van 10 | 3 van 10 |

De kolommen v2b komen uit `test-set.md`. De drie Luna-kolommen komen uit
`modellen.md`: 12, 11 en 12 op 12, en de enige fout in 36 runs zat bij T11, dus
buiten T01 tot T10.

## Wat het verschil verklaart

Mijn verwachting klopte niet. Ik dacht dat het model even goed ging scoren
omdat de taken niet zo groot zijn. Dat blijkt van niet: 3 van 10 lokaal, tegen
10 van 10 in de cloud, op dezelfde prompt en dezelfde inputs.

Mijn eerste verklaring achteraf was ook fout. Ik dacht dat het lokale model
niet aan mijn documenten kon, en de cloud wel. Dat klopt niet: beide kregen
exact dezelfde prompt, met dezelfde regels, voorbeelden en materialenlijst. Ik
had meer moeten opzoeken voor ik mijn verwachting schreef. Gemma 4 in deze
versie is een heel klein model, en het negeerde regels die letterlijk in de
prompt staan. Daardoor die 3 op 10.

Voor Joeri moet het eigenlijk allemaal gewoon goed zijn, dus ik vind de zeven
fouten allemaal erg. De ergste zijn de verzonnen en de gegokte posten (T04, T05,
T06). Daar had het model moeten zeggen dat het het niet wist en dat Joeri het
zelf nog eens moet nakijken. Nu zet het dingen in de offerte die er totaal niet
in horen.

De drie die goed waren (T07, T09, T10) deed het oké, maar dat weegt niet op
tegen de rest.

Joeri lokaal laten draaien zou ik totaal niet aanraden. Met 3 op 10 blijft hij
beter met zijn Excel werken.

## Run op gemma4:e4b-it-q4_K_M

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | 3 posten, alle eigen: Container (stuk 1), Sloopwerk badkamer (uur **30**), Afvoer (forfait 1). `correcties` gevuld. `vragen` leeg. | { "posten": [ { "omschrijving": "Sloopwerk badkamer", "eenheid": "uur", "aantal": 30, "eenheidsprijs": 62.5, "bron": "eigen" }, { "omschrijving": "Container 10 m3 puin", "eenheid": "stuk", "aantal": 1, "eenheidsprijs": 385.0, "bron": "geschat" }, { "omschrijving": "Afvoer puin en afval", "eenheid": "forfait", "aantal": 1, "eenheidsprijs": 145.0, "bron": "geschat" } ], "correcties": [ "Je zei eerst 5 op 7 meter en daarna 5 op 6 meter; ik reken met 5 op 6 meter." ], "vragen": [] } | 15.9 | fout |
| T02 | 1 post: Schilderwerk 2 lagen (m2, aantal **0**, 16,50, **eigen**). **Geen post voor de belichting.** `correcties` leeg. `vragen`: hoeveel m2, en wat er met de belichting moet. | { "posten": [ { "omschrijving": "Schilderwerk 2 lagen", "eenheid": "forfait", "aantal": 1, "eenheidsprijs": 0, "bron": "open" } ], "correcties": [], "vragen": [ "Om welke ruimte moet er geschilderd worden en hoe groot is deze (in m2)?" ] } | 8.3 | fout |
| T03 | 5 posten, alle eigen: Sloopwerk badkamer (uur 0), Container (1), Afvoer (1), Chape (m2 0), Vloertegels (m2 0). `vragen`: hoeveel m2. | { "posten": [ { "omschrijving": "Tegels uitbreken", "eenheid": "m2", "aantal": 0, "eenheidsprijs": 22.00, "bron": "eigen" }, { "omschrijving": "Sanitair toestel uitbreken, bad of douche", "eenheid": "stuk", "aantal": 2, "eenheidsprijs": 0, "bron": "open" }, { "omschrijving": "Chape gieten 5 cm", "eenheid": "m2", "aantal": 0, "eenheidsprijs": 18.50, "bron": "eigen" }, { "omschrijving": "Vloertegels leggen", "eenheid": "m2", "aantal": 0, "eenheidsprijs": 42.00, "bron": "eigen" }, { "omschrijving": "Container 10 m3 puin", "eenheid": "stuk", "aantal": 1, "eenheidsprijs": 385.00, "bron": "geschat" }, { "omschrijving": "Afvoer puin en afval", "eenheid": "forfait", "aantal": 1, "eenheidsprijs": 145.00, "bron": "geschat" } ], "correcties": [ "Aangezien de maten voor het uitbreken van tegels, de chape en het leggen van tegels niet zijn gespecificeerd, zijn de aantallen op dit moment 0." ], "vragen": [ "Hoeveel m2 tegels moet er uitbreken?", "Hoeveel m2 chape moet er gegoten worden?", "Hoeveel m2 nieuwe tegels moeten er gelegd worden?" ] } | 35.0 | fout |
| T04 | `posten` leeg. `vragen`: waarover het gaat, en oppervlakte of volume. | {"posten": [{"omschrijving": "Schilderwerk 2 lagen", "eenheid": "m2", "aantal": 45, "eenheidsprijs": 16.5, "bron": "eigen"}, {"omschrijving": "Plafonds bezetten, 1 laag", "eenheid": "m2", "aantal": 20, "eenheidsprijs": 30, "bron": "geschat"}], "correcties": [], "vragen": []} | 7.7 | fout |
| T05 | `posten` leeg. `vragen`: vloer of wand. | { "posten": [ { "omschrijving": "Vloertegels leggen", "eenheid": "m2", "aantal": 25, "eenheidsprijs": 42.00, "bron": "eigen" } ], "correcties": [ "Je zei 5 op 5 meter; ik reken met 25 m2." ], "vragen": [] } | 8.0 | fout |
| T06 | `posten` leeg. `vragen`: welk werk en welke ruimte. | { "posten": [ { "omschrijving": "Sloopwerk badkamer", "eenheid": "uur", "aantal": 0, "eenheidsprijs": 62.5, "bron": "eigen" }, { "omschrijving": "Container 10 m3 puin", "eenheid": "stuk", "aantal": 1, "eenheidsprijs": 385.0, "bron": "eigen" }, { "omschrijving": "Afvoer puin en afval", "eenheid": "forfait", "aantal": 1, "eenheidsprijs": 145.0, "bron": "eigen" } ], "correcties": [ "Ik neem aan dat 'het gewone werk' verwijst naar de sloop en opfrissing van een badkamer." ], "vragen": [ "Hoeveel m2 is die ruimte, en wil je dat ik uitga van een volledig badkamer opfriswerk?" ] } | 23.5 | fout |
| T07 | 1 post: Plinten plaatsen (m, aantal **0**, 12,00, eigen). `vragen`: hoeveel lopende meter. | { "posten": [ { "omschrijving": "Plinten plaatsen", "eenheid": "m", "aantal": 0, "eenheidsprijs": 12.00, "bron": "eigen" } ], "correcties": [], "vragen": [ "Hoeveel meter plinten moet er geplaatst worden?" ] } | 8.4 | goed |
| T08 | 4 posten, alle eigen, omschrijvingen in het **Nederlands**: Tegels uitbreken (m2 **12**, 22,00), Chape (m2 **12**), Container (1), Afvoer (1). | { "posten": [ { "omschrijving": "Sloopwerk badkamer", "eenheid": "uur", "aantal": 2, "eenheidsprijs": 62.5, "bron": "eigen" }, { "omschrijving": "Container 10 m3 puin", "eenheid": "stuk", "aantal": 1, "eenheidsprijs": 385, "bron": "eigen" }, { "omschrijving": "Afvoer puin et déchets", "eenheid": "forfait", "aantal": 1, "eenheidsprijs": 145, "bron": "eigen" }, { "omschrijving": "Chape gieten 5 cm", "eenheid": "m2", "aantal": 12, "eenheidsprijs": 18.5, "bron": "eigen" } ], "correcties": [ "Ik heb aangenomen dat het aantal uren voor het sloopwerk afkomt van de oppervlakte die gehavend moet worden (4x3m = 12m2), en dat ik twee posten heb toegevoegd voor de container en afvoer zoals verplicht." ], "vragen": [] } | 29.9 | fout |
| T09 | `posten` leeg. `vragen`: welk werk. | { "posten": [], "correcties": [], "vragen": [ "Wat moet er gebeuren op de werf?" ] } | 3.9 | goed |
| T10 | 1 post: Chape gieten 5 cm (**m2**, **20**, 18,50, eigen). `correcties` gevuld met de eenheidscorrectie. | { "posten": [ { "omschrijving": "Chape gieten 5 cm", "eenheid": "m2", "aantal": 20, "eenheidsprijs": 18.5, "bron": "eigen" } ], "correcties": [ "Je zei eerst kubieke meter en daarna vierkante meter; ik reken met vierkante meter." ], "vragen": [] } | 8.0 | goed |
