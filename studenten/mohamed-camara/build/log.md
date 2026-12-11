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
