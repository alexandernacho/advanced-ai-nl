# Logboek

| Versie | Datum | Wat veranderde | Waarom | Resultaat |
|---|---|---|---|---|
| v1 | 7 oktober 2026 | Eerste prompt gemaakt | Eerste versie van de tool | Nog niet getest |
| v1 | 7 oktober 2026 | Vaste lijst met 10 recepten toegevoegd | De tool mag alleen deze recepten vergelijken | Nog niet getest |
| v1 | 7 oktober 2026 | Grens voor bijna mogelijk en twee voorbeelden toegevoegd | Maximaal twee ontbrekende ingrediënten houdt de uitvoer bruikbaar | Nog niet getest |
| v1 | 7 oktober 2026 | Voorbeeld met onduidelijke foto toegevoegd | De tool moet onzekerheid aangeven in plaats van raden | Nog niet getest |
| v1 | 13 oktober 2026 | Croque monsieur en kippenbout aangepast | De receptenlijst moet overeenkomen met de testset | Nog niet getest |
| v1 | 13 oktober 2026 | Kipfilet verwijderd uit vier recepten | De receptenlijst moet overeenkomen met beschikbare ingrediënten | Nog niet getest |
| v1 | 13 oktober 2026 | Eerste vijf foto-tests uitgevoerd | 3 op 5 juist (n = 5, 1 run); fouten: F2 en F3 | F2 en F3 gevonden |
| v2 | 13 oktober 2026 | Regel over zichtbare ingrediënten toegevoegd | F2 bij T05: de tool mag geen ontbrekende ingrediënten aannemen | T05 opnieuw juist |
| v2 | 13 oktober 2026 | Alle tien foto-tests een tweede keer uitgevoerd | Betrouwbaarheid van v2 controleren | 17 op 20 juist (n = 10, 2 runs) |
| correctie | 8 december 2026 | Regel hierboven rechtgezet | De 17 op 20 zijn twee verschillende versies, niet twee keer v2: Run 1 was v1 (7 op 10, fouten T01, T04, T05), Run 2 was v2 (10 op 10). Zie de kolommen Run 1 en Run 2 in `test-set.md`. Model: GPT-5.6 Terra. | Laatste cloud-meting: v2, 10 op 10 (n = 10, 1 run) |
| lokaal | 8 december 2026 | Prompt v2 op gemma4:e2b-it-q4_K_M, lokaal via Ollama, ingrediënten als tekst in plaats van foto | Build-checkpoint 2: cloud tegen lokaal | 4 op 10 (n = 10, 1 run), zie `lokaal.md` |
| correctie | 13 december 2026 | Tijd zonder tool rechtgezet: ongeveer 5 minuten | In de post van week 4 staat 25 minuten. Dat was een fout van mij. De post is al ingediend en blijft staan. Ook de 20 minuten winst, 48 uur en €475 per jaar uit die post vervallen. | 5 minuten is een schatting, geen meting. Netto €67,61 per jaar, zie `value-chain.md` |
| correctie | 13 december 2026 | Bij score en kost het model gezet | De score is gemeten op GPT-6 Instant, de kost op GPT-5.6 Terra, medium | Score 3 op 5 (n = 5, 3 runs); kost €0,025 per run. Niet op hetzelfde model gemeten |
| advies | 13 december 2026 | Omslagpunt berekend en advies aangepast | In week 7 hing mijn advies af van een score van minstens 4 op 5. Nu hangt het af van de tijd zonder tool, met de fouten al meegerekend. | Ja, gebruiken, als kiezen zonder tool langer duurt dan ongeveer 40 seconden |
| correctie | 13 december 2026 | Uurkost van €30 naar €10 per uur, alles herrekend | €10 vind ik realistischer. Het blijft een eigen aanname. | Waarde van €214,50 naar €71,50, netto van €210,61 naar €67,61 per jaar, omslagpunt van ongeveer 30 naar ongeveer 40 seconden |
| open punt | 13 december 2026 | Twee oude metingen kan ik niet meer nagaan | Setup B in `modellen.md` staat als GPT-5.6 Sol Instant, maar ik weet niet meer zeker of dat klopt. En op 13 oktober noteerde ik voor v1 eerst 3 op 5, terwijl in Run 1 van `test-set.md` T01, T04 en T05 fout zijn (2 op 5). | Beide blijven staan zoals toen genoteerd. Ik gebruik ze niet voor mijn eindscore of advies |
| meting | 14 december 2026 | Tijd zonder tool gemeten met een timer: 4 min 15 s, 5 min 36 s en 4 min 02 s | De 5 minuten waren een schatting. Nu gebruik ik het gemiddelde van de meting. | Gemiddeld 277,7 s, ongeveer 4 min 38 s (n = 3). Netto van €67,61 naar €61,80 per jaar, bereik €52,53 tot €76,97. Omslagpunt blijft ongeveer 40 seconden |
| correctie | 14 december 2026 | Nieuw zwakste cijfer: 3 keer per week | De tijd zonder tool is nu gemeten. Hoe vaak ik de tool gebruik, heb ik nooit gemeten. | Bij 1 keer per week is het netto €20,60 per jaar in plaats van €61,80 |

## Klaar voor de memo

Mijn metingen met prompt v2, naast elkaar:

| Model | Inputs | Score | Runs | Bron |
|---|---|---|---:|---|
| GPT-5.6 Terra | T01–T10, foto | 10 van 10 | 1 | `test-set.md`, kolom Run 2 |
| GPT-6 Instant | T01–T05, foto | 3 van 5, telkens | 3 | `foutmarge.md` |
| Model niet genoteerd | T01–T30, foto | 23 van 30 | 1 | `test-set.md`, bovenaan |
| gemma4 e2b, lokaal | T01–T10, tekst | 4 van 10 | 1 | `lokaal.md` |

- **Mijn eindscore:** 3 van 5 inputs, op GPT-6 Instant, met prompt v2 (3 runs, foutmarge 3–3 op 5).
- **Hoe groot was mijn steekproef?** Klein: n = 5 foto's (T01–T05), elk drie keer getest. Mijn kost (€0,025 per run) is op een ander model gemeten: GPT-5.6 Terra, medium.
- **Welk cijfer vertrouw ik het minst?** De 3 keer per week dat ik de tool gebruik. Dat is een aanname, ik heb het nooit bijgehouden. De tijd zonder tool is nu wel gemeten: gemiddeld 4 min 38 s (n = 3).
- **Wat verandert er aan mijn advies als dat cijfer fout is?** Mijn advies is ja: de tool gebruiken, als kiezen zonder tool langer duurt dan ongeveer 40 seconden. Gebruik ik de tool maar 1 keer per week, dan zakt het netto van €61,80 naar €20,60 per jaar. Mijn advies blijft ja, want ook dan win ik elke keer tijd, maar het levert veel minder op. De berekening staat in `value-chain.md`.
