# Lokaal model — Build-checkpoint 2

## Mijn verwachting (vooraf)

Ik verwacht dat het lokale model lager scoort dan mijn cloud-score met Sonnet (567 op 600), omdat het een veel kleiner model is. De meeste fouten verwacht ik bij het bouwjaar, omdat dat zelfs bij Sonnet al het moeilijkste veld was (aankoopjaar of servicejaar in plaats van bouwjaar).

## Opstelling

- Model: `gemma4:e2b-it-q4_K_M` in Ollama 0.40.21, op deze laptop. Denken uit (`"think": false`).
- Geheugen van deze laptop: 15,8 GB RAM. GPU: NVIDIA GeForce RTX 3050 Ti Laptop (4 GB).
- Laatste cloud-score (`log.md`): 567 op 600 velden juist (n = 30, 2 runs, v5, Sonnet 5.5, effort medium).
- Prompt: v5 uit `prompt.md` met de bron, niet aangepast. Inputs T01–T10 in `lokaal-inputs.json`: per input exact dezelfde tekst als Sonnet kreeg in `runs-v5-sonnet/`.
- Script: `lokaal-run.mjs` (Node). Elke input apart naar `http://localhost:11434/api/generate`, `"stream": false`. Geen internet, het verwachte antwoord gaat niet mee.

## Zo start je de run

Wifi uit. Open een gewone terminal (niet Claude Code), ga naar je eigen map en plak:

```
cd "C:\Users\mathi\advanced-ai-nl\studenten\mathis-depaepe"
node build/lokaal-run.mjs
```

Het script toont per input het antwoord zodra het binnen is, en zet daarna de tabel hieronder.

## Resultaat lokale run (2026-12-08, gemma4:e2b-it-q4_K_M)

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | merk: Rolex<br>model: Datejust<br>referentienummer: 1603<br>bouwjaar: 1970<br>staat: zeer goed<br>doos_papieren: geen<br>vraagprijs: 4195<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | {"merk": "Rolex", "model": "Datejust", "referentienummer": "1603", "bouwjaar": 1970, "staat": "zeer goed", "doos_papieren": "geen", "vraagprijs": 4195, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Lichte gebruikssporen van het dragen.", "staat_bron": "Very Good", "staat_bron_deel": "Very Good - Light to normal wear by a careful owner."} | 2.9 | 9/10: servicegeschiedenis fout (gebruikssporen in plaats van "onbekend"). |
| T02 | merk: Omega<br>model: Seamaster Dynamic<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: onbekend<br>vraagprijs: 650<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | ```json {   "merk": "Omega",   "model": "Seamaster Dynamic vintage",   "referentienummer": "1430",   "bouwjaar": "onbekend",   "staat": "gedragen",   "doos_papieren": "onbekend",   "vraagprijs": 650,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "onbekend",   "staat_bron": "Good",   "staat_bron_deel": "Good - This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet. However, it remains in proper working order and retains its original integrity. A great choice for someone who values function and history over purely aesthetic appeal." } ``` | 3.0 | 9/10: referentienummer fout (kaliber 1430 in plaats van "onbekend"). |
| T03 | merk: Rolex<br>model: Datejust 41<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 10500<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: onbekend | {"merk": "Rolex", "model": "Datejust 41", "referentienummer": "onbekend", "bouwjaar": 2025, "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 10500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good"} | 1.9 | 9/10: bouwjaar fout (2025 uit "Baujahr / Kaufdatum" in plaats van "onbekend"). |
| T04 | merk: Audemars Piguet<br>model: Royal Oak Offshore<br>referentienummer: 26020ST.OO.D091CR.01<br>bouwjaar: 2012<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 16995<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: laatste revisie 8 mei 2026 (interne revisie) | {"merk": "Audemars Piguet", "model": "Royal Oak Offshore", "referentienummer": "26020ST.OO.D091CR.01", "bouwjaar": 2012, "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": 16995, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "8 mei 2026 Interne revisie", "staat_bron": "Very Good", "staat_bron_deel": "Very Good - Light to normal wear by a careful owner."} | 2.5 | 9/10: doos_papieren fout ("full set" in plaats van "enkel doos"). |
| T05 | merk: Tudor<br>model: Black Bay Chrono<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 3999<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | ```json {   "merk": "Tudor",   "model": "Black Bay Chrono - Panda",   "referentienummer": "onbekend",   "bouwjaar": "onbekend",   "staat": "zeer goed",   "doos_papieren": "onbekend",   "vraagprijs": 3999,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "onbekend",   "staat_bron": "Excellent",   "staat_bron_deel": "Excellent - A watch in this condition will show very slight signs of wear." } ``` | 2.5 | 10/10: geen velden fout. |
| T06 | merk: Omega<br>model: Seamaster Planet Ocean<br>referentienummer: 21530442103001<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 3999<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | ```json {   "merk": "OMEGA",   "model": "SEAMASTER PLANET OCEAN 43 MM",   "referentienummer": "21530442103001",   "bouwjaar": 2020,   "staat": "zeer goed",   "doos_papieren": "full set",   "vraagprijs": 3999,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "Full-Set aus 2020 vom offiziellen Konzessionär!",   "staat_bron": "Very Good",   "staat_bron_deel": "Very Good - Light to normal wear by a careful owner." } ``` | 2.9 | 7/10: bouwjaar (2020), doos_papieren ("full set") en servicegeschiedenis (tekst in plaats van "onbekend") fout. |
| T07 | merk: Omega<br>model: Seamaster Planet Ocean 600m<br>referentienummer: 23230422101003<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 3650<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: revisie bij Omega in 03.2026 | ```json {   "merk": "Omega",   "model": "Seamaster Planet Ocean 600m",   "referentienummer": "23230422101003",   "bouwjaar": "onbekend",   "staat": "zeer goed",   "doos_papieren": "full set",   "vraagprijs": 3650,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "Letzte Revision: 03.2026 bei Omega - Rechnung wird mitgeliefert",   "staat_bron": "Sehr Gut",   "staat_bron_deel": "Zustand: Sehr Gut" } ``` | 3.3 | 9/10: doos_papieren fout ("full set" in plaats van "enkel doos"). |
| T08 | merk: Omega<br>model: Seamaster Professional Diver 300M<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: enkel papieren<br>vraagprijs: 2450<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: batterij vervangen op 15.01.2024 | ```json {   "merk": "Omega",   "model": "Seamaster Professional 300 Bond Version",   "referentienummer": "196 1504",   "bouwjaar": 2024,   "staat": "gedragen",   "doos_papieren": "geen",   "vraagprijs": 2450,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "41mm Quarzwerk Eta 1538 Giuchiert/Batterie 395 oder 399 oder 371 am15.01.2024 gewechselt",   "staat_bron": "Good",   "staat_bron_deel": "Good - This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet. However, it remains in proper working order and retains its original integrity." } ``` | 3.7 | 7/10: referentienummer ("196 1504"), bouwjaar (2024, het jaar van de batterijwissel) en doos_papieren ("geen" in plaats van "enkel papieren") fout. |
| T09 | merk: Tudor<br>model: Black Bay 58<br>referentienummer: 79030B<br>bouwjaar: 2021<br>staat: zeer goed<br>doos_papieren: full set<br>vraagprijs: onbekend<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | ```json {   "merk": "Tudor",   "model": "Black Bay 58 Blue",   "referentienummer": "79030B",   "bouwjaar": 2021,   "staat": "zeer goed",   "doos_papieren": "full set",   "vraagprijs": 3200,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "Worn with care and in excellent condition.",   "staat_bron": "Excellent",   "staat_bron_deel": "Excellent - A watch in this condition will show very slight signs of wear." } ``` | 2.6 | 8/10: vraagprijs (3200 in plaats van "onbekend") en servicegeschiedenis (tekst over de staat in plaats van "onbekend") fout. |
| T10 | merk: onbekend<br>model: onbekend<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: onbekend<br>doos_papieren: onbekend<br>vraagprijs: onbekend<br>munt: onbekend<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | {"merk": "Rolex", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"} | 1.9 | 8/10: merk ("Rolex") en verkoper ("particulier") fout. |

Totaal: 85 van 100 velden juist (n = 10, 1 run, v5, gemma4:e2b-it-q4_K_M, lokaal).

Opvallend: bij 6 van de 10 antwoorden (T02, T05, T06, T07, T08, T09) stond ```json rond het JSON-object, terwijl de prompt "verder niets" vraagt. Ik scoor alleen de velden, niet het formaat.

## Mijn resultaten naast mijn vorige runs

Velden juist van 10, per run uit `log.md` en `test-set.md`. "—" = input niet gedraaid in die versie.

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
| **Score** | **49 van 50** (T01–T05) | **44 van 50** (T06–T10) | **28 van 30** (T06, T08, T09) | **94 van 100** | **97 van 100** | **97 van 100** | **85 van 100** |

- v1 en v4 draaiden elk 2 keer, met telkens dezelfde fouten in beide runs. De kolom geldt voor elke run: v1 98 van 100 en v4 188 van 200 in totaal.
- v4 is nagekeken met het oude verwachte bouwjaar van T03 (2025), zoals in `log.md` staat. Met "onbekend" was T03 bij v4 10 van 10.
- Niet in de tabel: de foutmargetest (v3: 94, 96, 97; v4: 94, 95, 94) en de modeltest (Sonnet 98, 98, 97; Haiku 94; Opus 97). Die staan in `log.md` alleen als totaalscore, op prompt v4 of v3.

## Cloud tegen lokaal

| | Cloud (je laatste meting) | Lokaal |
|---|---|---|
| Model | Sonnet 5.5 (`claude-sonnet-5-5`), effort medium, prompt v5 | `gemma4:e2b-it-q4_K_M` in Ollama, denken uit, prompt v5 |
| Geheugen van je laptop | Niet van toepassing: draait op de servers van Anthropic | 15,8 GB RAM, GPU RTX 3050 Ti (4 GB) |
| Score op T01–T10 | 97 van 100 velden (run 1) en 97 van 100 (run 2) | 85 van 100 velden (1 run) |
| Kost per run | € 0,0068 (Sonnet, uit `modellen.md`, prompt v4) | € 0 |
| Tijd per input | Gemiddeld 6,7 s (3,7 tot 13,6 s), 20 runs in `runs-v5-sonnet/` | Gemiddeld 2,7 s (1,9 tot 3,7 s) |
| Hoe faalde het? | 3 fouten per run (6 in 2 runs), verspreid over bouwjaar (T01, T09), doos_papieren (T08) en vraagprijs (T07). Altijd geldige JSON, zonder extra tekst. | 15 fouten. Bij 12 daarvan vulde het model iets in waar "onbekend" juist was (een bouwjaar, een referentienummer, een tekst bij servicegeschiedenis): het verzint liever dan toe te geven dat het iets niet weet. De andere 3 zijn een verkeerde keuze bij doos_papieren (T04, T07, T08). Daarnaast zette het 6 keer ```json rond het antwoord, terwijl de prompt "verder niets" vraagt. |
| Waar ging je data naartoe? | De servers van de aanbieder | Bleef op je laptop |

- Kost: `kosten.md` heeft alleen Haiku 5.5 (€ 0,00069 per run, week 4). De Sonnet-kost komt uit de modeltest in `modellen.md`, met prompt v4 zonder bron. Prompt v5 heeft de bron erbij, dus meer input: de echte kost per run ligt waarschijnlijk hoger. Wat Claude Code zelf rekende voor de v5-runs op T01–T10, met systeemprompt en cache: gemiddeld $ 0,020 per run.
- Tijd: bij Sonnet is het de volledige `claude -p`-aanroep (`duration_ms`), met opstarten en netwerk. Bij lokaal is het `total_duration` van Ollama. Niet precies hetzelfde gemeten.
