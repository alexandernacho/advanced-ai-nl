# Logboek

Elke run, elk resultaat, elke wijziging. Wis nooit een fout.

| Datum | Versie | Wat ik deed | Resultaat | Fout of opvallend | Volgende stap |
|---|---|---|---|---|---|
| 2026-09-30 | v1 | Eerste prompt, vijf inputs in de testset, elk twee keer gedraaid | 10 op 10 juist (n = 5, 2 runs) | Geen fouten: testset te makkelijk? | Lastige inputs toevoegen |
| 2026-10-07 | v2 | Audit op de prompt: bouwsteen 4 (voorbeelden) ontbrak. Vier voorbeelden toegevoegd: GO, NO-GO (B + C), ONZEKER, NO-GO (A) | | | Testset naar tien |
| 2026-10-07 | v2 | Citatenregel aangepast: bij ontbrekende CE de lijst met certificaten citeren als die er is | | Voorbeeld 2 botste met de oude regel | |
| 2026-10-07 | v2 | Regel B herschreven met een "want": zonder CE mag je het niet verkopen in de EU, risico op blokkering en onverkoopbare stock | | | |
| 2026-10-07 | v2 | Telregel bovenaan de testset: label en juiste risico moeten kloppen, extra risico met echt citaat is geen fout, verzonnen citaat is altijd F2 | | T07 kan extra risico B uitlokken | |
| 2026-10-07 | v2 | Telregel aangevuld: bij `NO-GO` moeten alle verwachte risico's erbij, een gemist risico is F3 | | T08 is de eerste input met twee verwachte risico's (A, B) | |
| 2026-10-07 | v2 | Buurtest met Kobe op T07, T08, T10. Hij las alleen de prompt | 0 op 3 gelijk | T07: B i.p.v. D (zag geen supplement door "Snoepgoed"). T08: A, miste B (knuffel = speelgoed?). T10: ONZEKER door twijfel over nikkel, dat niet op de pagina staat | Mijn drie antwoorden blijven. Drie regels in de prompt |
| 2026-10-07 | v2 | Na de buurtest: beslisregel 4 (twee omschrijvingen → die met het meeste risico), speelgoedregel bij B, "want" bij beslisregel 3 (twijfel over een risico is geen ONZEKER) | | | Run 1: vijf inputs |
| 2026-10-07 | v2 | Run 1 op T06–T10, elk in een nieuw tijdelijk gesprek | 5 op 5 juist (n = 5, 1 run) | T07: twee keer risico D. T10: "licht" in de uitleg zonder gewicht in de input (aanname, geen citaat) | |
| 2026-10-07 | v3 | Eén wijziging (bouwsteen 2, regel): in de uitleg alleen wat op de pagina staat, geen "licht" of "klein" zonder gewicht of afmeting | | Aanleiding: T10 run 1 zei "licht" zonder gewicht in de input | T10 opnieuw draaien |
| 2026-10-07 | v3 | T10 opnieuw gedraaid in een nieuw tijdelijk gesprek | 1 op 1 juist (n = 1, 1 run) | "licht" is weg. De tool past de regel breder toe: "zonder vermelding van breekbaarheid" i.p.v. "niet breekbaar". Voorzichtiger, maar omslachtig | Thuis: alle tien met v3, twee runs |
| 2026-10-15 | v3 | 3 moeilijke inputs toegevoegd (T11–T13). Alle 13 twee keer gedraaid met `claude -p` (Haiku 5.5), elk in een apart gesprek | 24 op 26 juist (n = 13, 2 runs) | T05: 2 × F1. Regel 4 (meest riskante omschrijving) loste T07 op, maar breekt T05: de tool kiest "elektronisch" uit 4 producttypes. T12 run 2: extra risico A door "Niuniu Energy Drink" | |
| 2026-10-21 | v2, v3 | Foutmarge: v2 en v3 elk 3 runs op dezelfde 13 inputs (Haiku 5.5, `claude -p`) | v2: 12–13 van 13. v3: 12 van 13 in alle 3 runs | T05 is bij v3 3 van 3 keer fout (NO-GO (B) i.p.v. ONZEKER). Geen F2 en geen F3 in 78 runs (`build/foutmarge.md`) | |
| 2026-10-21 | v3 | Value chain (week 5) met de foutmarge erin | Netto ± 767 euro per jaar (bereik 767–883). Bij halve handtijd ± 71 euro per jaar | Zwakste cijfer: de 4 min 50 met de hand, geschat, niet getimed (`build/kosten.md`) | |
| 2026-10-21 | v3 | Drie modellen, 1 run per model, 13 inputs (`build/modellen.md`) | Sonnet 5.5 (medium): 10 van 13. Haiku 5.5: 12 van 13. Opus 5.5: 12 van 13 | Sonnet fout op T05, T06, T11. Opus niet beter dan Haiku. Maar 1 run per model, geen bewijs | |
| 2026-11-25 | v4 | Prompt op Vinted: risico D verwijst naar `build/bronnen/vinted-catalogusregels.md`. 1 run, 13 inputs, Haiku 5.5 (`build/test-vinted.md`) | 12 van 13 juist (n = 13, 1 run) | T05 fout (F1). T12: extra risico A met echt citaat, geen fout | |
| 2026-12-02 | v4 | Lokaal: gemma4:e2b-it-q4_K_M via Ollama, laptop met 16 GB (`build/lokaal.md`) | 0 van 2 juist (T01 en T02 fout). T03–T10 niet gedraaid | Ollama crashte bij T03, 2 keer geprobeerd. Cloud-score in dat bestand: 9 op 10. Dat klopt met 12 van 13: alleen T05 was fout in de run van 25 november, T05 zit in T01–T10, en lokaal draaide alleen T01–T10 | |

## Klaar voor de memo
- Mijn eindscore: 12 van 13 inputs, op Haiku 5.5 (Vinted-versie, 25 november).
- Hoe groot was mijn steekproef? Klein: 13 inputs, 1 run op de Vinted-versie. Versie 3 draaide ik 3 keer op dezelfde 13.
- Welk cijfer vertrouw ik het minst? De 4 min 50 met de hand. Dat is geschat, niet getimed.
- Wat verandert er aan mijn advies als dat cijfer fout is? Bij de helft zakt de tijdwinst naar ± 47 euro per jaar. Mijn advies blijft ja, want de tool kost bijna niets en de echte waarde is een foute bestelling vermijden (20 à 60 euro).
