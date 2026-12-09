# Build lokaal (week 8)

## Mijn verwachting (vooraf, vóór de run)

Ik verwacht dat het lokale model iets lager scoort dan mijn cloud-score (10 van 10), omdat het een kleiner model is dan het cloudmodel. Ik denk wel dat het zeker niet slecht zal zijn. (Geschreven op 9 december 2026, vóór de volledige run; T01 was al getest om het script te controleren.)

## Opzet

- Model: llama3.2 (via Ollama, lokaal)
- Geheugen van deze laptop: 8 GB
- Laatste cloud-score op T01–T10: 10 van 10 (week 5, prompt v3, Haiku 5.5, set v2, 1 run; uit build/log.md)
- Prompt: dezelfde als de laatste cloudmeting (de ingevulde prompts uit build/runs/T01–T10.txt), niet aangepast
- Inputs: build/lokaal-inputs.json · script: build/lokaal-run

## Zo start je de run

Wifi uit. Open een gewone Terminal (niet Claude Code) en plak:

```
cd ~/Documents/"Business AI"/advanced-ai-nl/studenten/simon-verbrakel && python3 build/lokaal-run
```

## Resultaten lokale run

Model: llama3.2 · run op 2026-12-09 10:03

| ID | Verwacht | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | onzeker | Label: positief Reden: Rutte kan terugkijken op een geslaagde NAVO-top, wat aansluit op een positieve ontwikkeling voor defensiebedrijven. | 2.9 || fout |
| T02 | negatief | Label: positief Reden: Het staakt-het-vuren wordt verlengd, wat kan leiden tot meer militaire activiteiten en een verhoging van de vraag naar defensiebedrijven. | 3.8 || fout |
| T03 | neutraal | Label: positief Reden: Een CEO wordt benoemd in een defensiebedrijf. | 2.1 || fout |
| T04 | niet over defensie | Label: niet over defensie Reden: Het bericht heeft niets met defensie te maken. | 2.6 || goed |
| T05 | positief | Label: positief Reden: een regering zoekt bijkomende besparingen, maar ziet ook ruimte bij de kinderbijslag, wat kan aansluiten bij extra uitgaven voor defensiebedrijven. | 4.6 || goed |
| T06 | positief | Label: positief Reden: België bestelt extra wapens, dus meer vraag naar defensiebedrijven. | 2.9 || goed |
| T07 | niet over defensie | Label: niet over defensie Reden: Het bericht gaat over een video game, Battlefield 6, en niet over defensiebedrijven. | 2.8 || goed |
| T08 | onzeker | Label: niet over defensie Reden: Het bericht heeft niets met defensie te maken. | 1.8 || fout |
| T09 | positief | Label: positief Reden: Rheinmetall begint bouw van nieuwe wapenfabriek, wat aannemelijk maakt dat de vraag naar defensiebedrijven verhoogt. | 3.6 || goed |
| T10 | niet over defensie | Label: neutraal Reden: Het bericht gaat over een EU-sommeet, maar er wordt niets gezegd over een verandering in de vraag naar defensiebedrijven. | 3.6 || fout |

**Score lokaal: 5 van 10** (goed: T04, T05, T06, T07, T09 · fout: T01, T02, T03, T08, T10)
