# Lokaal model

## Mijn verwachting (vooraf)

Lager dan mijn cloud-score, want het is een kleiner model.

## Opstelling

- Lokaal model: `llama3.2` (2,0 GB), via Ollama 0.40.21
- Laptop: MacBook (Apple silicon, arm64), 8 GB geheugen
- Prompt: `build/prompt.md` (v2), niet aangepast
- Inputs: T01–T10 in `build/lokaal-inputs.json`. Het verwachte antwoord gaat niet mee naar het model.
- Mijn laatste cloud-score (uit `build/log.md`, 27 oktober 2026): **8 op 10** op T01–T10 met Haiku 5.5 (set v2, 1 run). Foutmarge Haiku 5.5: 8–9 (3 runs).

## Zo start je de run

Zet eerst je wifi uit. Open een gewone terminal in je eigen map (`studenten/kobe-dhulst`) en plak:

```
python3 build/lokaal-run
```

Het script schrijft zelf een tabel onderaan dit bestand.


## Run: llama3.2

| ID | Verwacht | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---:|---|
| T01 | info | {"label": "dringend", "reden": "De student moet een keuze doorgeven en de deadline is de dag van ontvangst."} | 12.7 | fout |
| T02 | negeren | {"label": "info", "reden": "Een promotioneel bericht met een mailadres, maar geen taak of deadline."} | 4.1 | fout |
| T03 | later | {"label": "dringend", "reden": "De student moet een taak uitvoeren die een deadline heeft en moet dit vóóropvend zeker weten dat hij de taak op tijd kan uitvoeren."} | 8.8 | fout |
| T04 | later | {"label": "info", "reden": "Een bevestiging met details over een evenement of een locatie die de student later nog nodig heeft."} | 5.1 | fout |
| T05 | negeren | {"label": "info", "reden": "Een bevestiging zonder taak, maar met tijd en bedrag dat de student later nog nodig heeft."} | 3.9 | fout |
| T06 | negeren | {"label": "info", "reden": "Een bevestiging zonder taak, maar met tijd, plaats en deelnemers die de student later nog nodig heeft."} | 4.1 | fout |
| T07 | dringend | {"label": "info", "reden": "Een bevestiging zonder taak, maar met tijd en instructies die de student later nog nodig heeft."} | 4.1 | fout |
| T08 | later | {"label": "dringend", "reden": "De student moet een opdracht aanmaken en de deadline is de dag van ontvangst."} | 3.9 | fout |
| T09 | onzeker | {"label": "dringend", "reden": "De student moet een document bij een deadline inleveren."} | 2.5 | fout |
| T10 | negeren | {"label": "info", "reden": "Een uitnodiging voor een training, maar geen taak of deadline die de student moet innemen."} | 5.7 | fout |

**Score: 0 op 10** (llama3.2, n = 10, 1 run, 8 december 2026, wifi uit).

## Cloud tegen lokaal

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Haiku 5.5 | llama3.2 (2,0 GB) |
| Geheugen van mijn laptop | niet van toepassing (servers van Anthropic) | 8 GB |
| Score op T01–T10 | 8 van 10 (27 oktober, 1 run; foutmarge 8–9) | 0 van 10 |
| Kost per run | ± € 0,00023 (`build/kosten.md`) | € 0 |
| Tijd per input | niet per input gemeten | gemiddeld 5,5 s (2,5 tot 12,7 s) |
| Hoe faalde het? | T01 en T07 fout, met een eigen reden | kopieert de reden uit de voorbeelden van mijn prompt (T01 = voorbeeld 1, T06 = voorbeeld 2). Gebruikt alleen `dringend` en `info`, nooit `later`, `negeren` of `onzeker`. Taken (T04, T07) worden `info`. |
| Waar ging mijn data naartoe? | De servers van Anthropic | Bleef op mijn laptop |

## Per input, naast mijn vorige runs

| Input | v2, Opus 5.5, run 1 (13 okt) | v2, Opus 5.5, run 2 (20 okt) | v2, Haiku 5.5 (27 okt) | Lokaal, llama3.2 (8 dec) |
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

## Mijn verwachting klopte?

Ja, ik had zeker lager en minder goed verwacht, maar geen 0 op 10. Dat is wel echt niets. Het model kopieert de zinnen uit de voorbeelden van mijn prompt, in plaats van de mail te lezen.

**Lokaal sorteren?** Ik zou zeker niet hierdoor laten sorteren, want het is allemaal fout.
