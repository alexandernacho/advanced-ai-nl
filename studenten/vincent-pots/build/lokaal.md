# Lokaal: mijn Build op mijn eigen laptop

## Setup
- **Model:** `llama3.2` (lokaal, via Ollama, geen `:cloud`)
- **Geheugen van deze laptop:** 8 GB. Het model mag maximaal een derde gebruiken (≈ 2,7 GB). llama3.2 is de kleinste keuze uit de tabel. Het kan niet denken, dus `think` wordt niet meegestuurd.
- **Laatste cloud-score** (`build/log.md`, 27 oktober, prompt v4, Haiku 5.5): **9 op 20 juist** (set v2, 1 run).
  - Check van de 5 op 10 hieronder: voor T01 tot en met T10 klopt 5 op 10 uit de log, maar die 5 telt T03 mee. T03 telt volgens `test-set.md` niet mee voor nieuwe runs. Zonder T03 is het 4 op 9.

## Verwachting (geschreven vóór de run)

Ik verwacht dat het lokale model lager scoort dan mijn cloud-score: **5 van 10** op T01 tot en met T10 (prompt v4, Haiku 5.5, `build/log.md`, 27 oktober).

Reden: het lokale model heeft minder kennis en minder redeneervermogen dan een model op de servers van Anthropic. Ik verwacht daardoor:
- fouten bij inputs die kennis van het onderwerp vragen;
- fouten bij inputs met meerdere stappen of een strikt formaat;
- dat het model zich minder aan het formaat houdt, bijvoorbeeld met toelichtingen tussen haakjes.

## Zo start je de run

Eerst: zorg dat Ollama draait (open de Ollama-app, of typ `ollama serve` in een terminal). Daarna, vanuit je eigen map:

```bash
cd "/Users/vincentpots/Documents/advanced AI/advanced-ai-nl/studenten/vincent-pots"
python3 build/lokaal-run.py
```

Het script leest `build/lokaal-inputs.json`, stuurt T01 tot en met T10 één voor één naar `http://localhost:11434`, toont elk antwoord op het scherm, en schrijft de tabel hieronder. Opnieuw draaien vervangt de tabel. Eén input draaien kan met bijvoorbeeld `python3 build/lokaal-run.py T01`.

## Resultaten

<!-- tabel -->

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | - Inlevering eerste wekelijkse post — okt 2 om 23:59 | - Inlevering eerste wekelijkse post — 2 oktober 23:59 | 2.6 | ✓ |
| T02 | - B2K03_S1_Teamcharter — inleverdatum 9 okt om 9:00 (beschikbaar tot 16 okt om 23:59)<br>- B2K04_S1_Teamcharter — inleverdatum 9 okt om 9:00 (beschikbaar tot 16 okt om 23:59)<br>- B2K03_S1_Bundel 1 — inleverdatum 30 okt om 9:00 (beschikbaar tot 6 nov om 23:59)<br>- B2K04_S1_Bundel 1 — inleverdatum 30 okt om 9:00 (beschikbaar tot 6 nov om 23:59)<br>- B2K03_S1 Bundel 2 — inleverdatum 4 dec om 9:00 (beschikbaar tot 11 dec om 23:59)<br>- B2K04_S1 Bundel 2 — inleverdatum 4 dec om 9:00 (beschikbaar tot 11 dec om 23:59)<br>- B2K03_S1_Bundel 3 — inleverdatum 18 dec om 9:00 (beschikbaar tot 25 dec om 23:59)<br>- B2K04_S1_Bundel 3 — inleverdatum 18 dec om 9:00 (beschikbaar tot 25 dec om 23:59)<br>- Opdracht Augustus 2027 - Retake Digital Business Technologies — inleverdatum 18 aug om 9:00 (niet beschikbaar tot 28 jun om 0:00) | - B2K03_S1_Teamcharter — okt 9 om 9:00<br>- B2K04_S1_Teamcharter — okt 9 om 9:00<br>- B2K03_S1_Bundel 1 — okt 30 om 9:00<br>- B2K04_S1_Bundel 1 — okt 30 om 9:00<br>- B2K03_S1_Bundel 2 — dec 4 om 9:00<br>- B2K04_S1_Bundel 2 — dec 4 om 9:00<br>- B2K03_S1_Bundel 3 — dec 18 om 9:00<br>- B2K04_S1_Bundel 3 — dec 18 om 9:00<br>- Augustus 2027 - Retake Digital Business Technologies — aug 18 om 9:00 | 16.32 | ✗ |
| T03 | geen opdrachten gevonden | - Opdracht zoeken — geen duidelijke deadline — zelf controleren<br>- semester 1 2026-27 — geen duidelijke deadline — zelf controleren<br>- Canvas-scores die meetellen als eindcijfer zijn tussentijdse score — geen duidelijke deadline — zelf controleren<br>- Opdracht zoeken — geen duidelijke deadline — zelf controleren | 5.82 |  |
| T04 | - Opladen teamcharter — geen duidelijke deadline — zelf controleren<br>- Indienen idee voor financieel plan — geen duidelijke deadline — zelf controleren<br>- EVALUATIE - Beginbalans en resultatenrekening (excl. omzet) — beschikbaar tot nov 10 om 9:10 (jaar niet vermeld)<br>- Test jezelf Verwerking van kredieten in jaarrekening (self@home) — geen duidelijke deadline — zelf controleren<br>- Financieringsbronnen belastingkrediet of -vermindering (self@home) — geen duidelijke deadline — zelf controleren | - Opladen teamcharter — geene duidelijke deadline — zelf controleren<br>- Indienen idee voor financieel plan — geene duidelijke deadline — zelf controleren<br>- EVALUATIE - Beginbalans en resultatenrekening (excl. omzet) — 11 november om 17:50<br>- Test jezelf Verwerking van kredieten in jaarrekening (self@home 🕐) — geene duidelijke deadline — zelf controleren<br>- 💪 Financieringsbronnen belastingkrediet of -vermindering (self@home 🕐) — geene duidelijke deadline — zelf controleren | 10.69 | ✗ |
| T05 | - L'entreprise de demain : travail en équipe — geen duidelijke deadline — zelf controleren<br>- Postez ici les fiches définitives — geen duidelijke deadline — zelf controleren | - Guide d'étude et planning — gepland<br>- Guide d'étude et planning  — gepland<br>- Terminer tous les éléments — volgende woensdag 10:00<br>- Terminer tous les éléments — volgende donderdag 14:00<br>- Terminer tous les éléments — volgende donderdag 15:00<br>- Comment se déroule l'évaluation et comment recevoir du feedback? — volgende woensdag 12:00<br>- Planning — volgende donderdag 14:00<br>- Comment se déroulent les cours @campus et @home? — volgende donderdag 15:00<br>- Comment et dans quel cas contacter le professeur? — volgende donderdag 16:00 | 13.61 | ✗ |
| T06 | - Groepsopdracht Marketingcommunicatie — 1 december om 9u | - Groepsopdracht Marketingcommunicatie — jan 31 om 23:59, dec 1 om 9:00 | 2.82 | ✗ |
| T07 | - Teamcharter — 5 oktober 23u59 | - Teamcharter — okt 5 om 23:59 | 1.53 | ✓ |
| T08 | - Eerste post — vrijdag 2 oktober, 23:59 (deadline verlengd) | - Discussies — geen duidelijke deadline — zelf controleren<br>- ECTS-fiche — geen duidelijke deadline — zelf controleren<br>- E-syllabus — geen duidelijke deadline — zelf controleren<br>- Formaat, één regel per opdracht: — <br>- IgniteAI Search — geen duidelijke deadline — zelf controleren<br>- Opdracht zoeken — geen duidelijke deadline — zelf controleren<br>- Pagina's — geen duidelijke deadline — zelf controleren<br>- Panopto Video — geen duidelijke deadline — zelf controleren<br>- Personen — geen duidelijke deadline — zelf controleren<br>- Portfolium — geen duidelijke deadline — zelf controleren<br>- Syllabus — geen duidelijke deadline — zelf controleren<br>- StrikePlagiarism Plagiarism Review Submissions — geen duidelijke deadline — zelf controleren<br>- Zoeken... — geen duidelijke deadline — zelf controleren | 16.32 | ✗ |
| T09 | geen opdrachten gevonden | - Training in ODOO: oefeningen — geen duidelijke deadline — zelf controleren<br>- Instructions for students.pdf — geen deadline<br>- LumiCo_Lesson1_StudentInstructions.pdf — geen deadline<br>- Odoo_Customer_Payments_In_Payment_vs_Paid.pdf — geen deadline<br>- LumiCo_Lesson2_StudentInstructions.pdf — geen deadline<br>- LumiCo_Lesson3_StudentInstructions.pdf — geen deadline<br>- Alle items voltooien — volgende woensdag 18:00<br>- Start learning path 1: Introduction to ERP — volgende woensdag 18:00<br>- End of Learning path introduction to ERP — volgende woensdag 18:00<br>- Start learning path 2: Introduction to Sales and CRM — volgende donderdag 10:00<br>- End of Learning path introduction to Sales and CRM — volgende donderdag 10:00<br>- Start learning path 3: Introduction to Procure to pay — volgende zaterdag 14:00<br>- End of Learning path introduction to Procure to Pay — volgende zaterdag 14:00<br>- Start learning path 4: Introduction to Inventory, Planning & Production — volgende zaterdag 14:00<br>- End of Learning path production — volgende zaterdag 14:00<br>- Start learning path 5: scale up Odoo — volgende zaterdag 14:00<br>- End of Learning path Scale-Up — volgende zaterdag 14:00<br>- recording of class 23/09/2026_introduction & creation of database ODOO — volgende donderdag 10:00<br>- recording of class 07/10/2026_order to cash process — volgende donderdag 10:00 | 28.75 | ✗ |
| T10 | - Voorkeur groepsopdracht doorgeven — vrijdag 25/09<br>- Voorkeur alsnog doorgeven voor groepen 9, 12, 21 en 22 — tegen volgende les<br>- Je inschrijven in een groep — asap | - Toewijzing cases — 30 sep 2026, 01:30<br>- Toewijzing cases — 22 sep 2026, 21:20<br>- Definitieve toewijzing cases groepsopdracht MARCOM — 12 okt 2026, 02:04<br>- Voorkeur groepsopdracht — 25 sep 2026, 00:00 | 8.95 | ✗ |

## Vergelijking: cloud tegen lokaal

| | Cloud (log, 27 oktober, v4) | Lokaal (llama3.2) |
|---|---|---|
| Model | claude-haiku-5-5 | llama3.2 (2,0 GB) |
| Geheugen van de laptop | n.v.t. (servers van Anthropic) | 8 GB |
| Score T01–T10, zonder T03 | 4 van 9 | 2 van 9 |
| Kost per run | $0,0009 (modellen.md) | € 0 |
| Tijd per input | n.b. | gemiddeld 10,7 s over 10 inputs (1,5 s tot 28,8 s) |
| Hoe faalde het? | Extra opdrachten en toelichtingen tussen haakjes | Extra opdrachten, verkeerde tijden, ontbrekende "beschikbaar tot"-datums; T09 vond 16 items waar er geen waren |
| Waar ging de data naartoe? | De servers van Anthropic | Bleef op de laptop |

## Per input naast je vorige runs

| Input | v2 (13 okt) | v3 (13 okt) | v4 (27 okt, Haiku 5.5) | Lokaal (llama3.2) |
|---|---|---|---|---|
| T01 | n.g. | n.g. | fout | goed |
| T02 | n.g. | n.g. | goed | fout |
| T04 | n.g. | n.g. | goed | fout |
| T05 | n.g. | n.g. | goed | fout |
| T06 | fout | n.g. | fout | fout |
| T07 | goed | n.g. | goed | goed |
| T08 | fout | n.g. | fout | fout |
| T09 | fout | fout | fout | fout |
| T10 | fout | fout | fout | fout |
| **Score** | **1 van 5** (T06–T10) | **0 van 2** (T09, T10) | **4 van 9** | **2 van 9** |

*n.g. = niet gemeten. In v2 draaide ik alleen T06 t/m T10, en in v3 alleen T09 en T10. Dat staat zo in mijn log.*

## Verklaring

Ik had voorspeld dat het lokale model lager zou scoren, omdat het minder kennis heeft en minder goed redeneert. De score volgt die voorspelling: 2 op 9 lokaal tegenover 4 op 9 in de cloud. Het verschil zit in T02, T04 en T05. Daar gaf het cloudmodel de juiste lijst en het lokale model niet. Mogelijk heeft het lokale model meer moeite om het gevraagde formaat te volgen en meerdere items tegelijk te verwerken, maar dat heb ik niet apart getest.

Wat ik niet had verwacht: T01 ging lokaal goed en in de cloud fout. Volgens mij zegt dat ook iets over hoe streng mijn scoreregel is, en niet alleen over de modellen.
