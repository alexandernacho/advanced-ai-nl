# Foutmarge, 6 december 2026

Model: claude-haiku-5-5. n = 10, 3 runs. Zelfde inputs uit `build/test-set.md`. Elke run in een nieuwe sessie (`claude -p --model claude-haiku-5-5 --tools ""`, lege map), met prompt v1.

Er is maar één versie van de prompt (v1), dus er is geen vergelijking tussen twee versies. Volgens de README: je huidige versie drie keer, dan heb je een foutmarge en nog geen claim.

| Versie | Run 1 | Run 2 | Run 3 | Foutmarge (min–max) |
|---|---:|---:|---:|---:|
| v1 | 9/10 | 9/10 | 9/10 | 9–9 |

Fout in alle drie de runs: input 9, bench. Het juiste antwoord in de testset is `"rond de 100 kg"`; het model zegt `"niet vermeld"`. Besluit van de student: het juiste antwoord blijft `"rond de 100 kg"`, dus letterlijk overnemen. De score blijft 9/10 in elke run.

Let op: in week 3 stond in `build/log.md` 20 op 20 juist. Die runs staan niet met een model erbij. Dit verschil kan het model zijn (Haiku 4.5 of Haiku 5.5), of de nakijkregel. Dat is nog niet uitgezocht.

Mijn claim: geen. Er is nog geen verandering om te testen.
