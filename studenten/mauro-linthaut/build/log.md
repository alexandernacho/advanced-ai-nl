# Logboek

Elke run, elk resultaat, elke wijziging. Wis nooit een fout.

| Datum | Versie | Wat ik deed | Resultaat | Fout of opvallend | Volgende stap |
|---|---|---|---|---|---|
| week 2 | v1 | T01 tot T05, elk twee runs | T01 8/8, T05 8/8, T02, T03 en T04 7/8 | Lopende kosten: tool telt beheer en transactie niet op (T02, T03, T04). T04: Engelse notatie ("13,600 USD", "6.3%") niet omgezet | Audit van de prompt |
| 2026-10-09 | v1 | Audit van de prompt (week 3), lijn 1 tot 4 | Bouwsteen 4 (voorbeelden) ontbreekt. Uitweg staat alleen bij veld 1 en 7. Regel "reken niets uit" botst met veld 3 | Alleen de regel over "geen adviseur" en enkele regels hebben een waarom | Lijn 5 van de audit, daarna testset naar tien |
| 2026-10-09 | v1 + 2 voorbeelden + notatieregel + optelregel | Run, alle tien inputs (T01 tot T10), één run, schoon: nieuw proces per input, lege map, geen tools, alleen prompt en pdf-tekst, model Sonnet 5.5. Gedraaid door Claude voor Mauro | 9 op 10 inputs 8/8; T04 7/8. In totaal 79 op 80 velden juist (n = 10, 1 run) | T04: rendement van het scenario -33,5% in plaats van 6,3% (F1). In de uitgelezen pdf-tekst staan de rendementen een rij verschoven; het bedrag (13.600 USD) was wel juist. Lopende kosten bij T02, T03, T04 nu juist, notatie bij T04 en T10 nu juist | Zelf nalezen of de bronzinnen letterlijk kloppen; tweede run thuis; één wijziging kiezen |
| 2026-10-09 | v1.1: regel "controleer of het rendement bij het bedrag past" | Eén wijziging na Run 1 (gekozen: de fout van T04). Eerst het voorbeeld in de notatieregel vervangen, want "13.600 USD, 6,3%" was het juiste antwoord van T04 en stond in de prompt. Daarna alle tien opnieuw gedraaid, schoon, één run, Sonnet 5.5. Gedraaid door Claude voor Mauro | 79 op 80 velden juist (n = 10, 1 run). T04 nu 8/8 (6,3%). T07 7/8 | T07: eerst het verkeerde scenario (7.590 USD, -24,06%, kolom 1 jaar), daarna een correctie met extra tekst. De inhoud van het laatste antwoord klopt, de vorm niet (F4). Bij de eerste run was T07 8/8: dus wisselend (F6) of een bijwerking van de nieuwe regel. Eén run is te weinig om dat te zeggen | Run 2 thuis voor alle tien, daarna de post |
| 2026-10-09 | v1.1 (zelfde prompt) | Run 2: alle tien opnieuw, schoon, één run. Gedraaid door Claude voor Mauro | 79 op 80 velden juist (n = 10, run 2). T05 7/8, de rest 8/8 | T07 nu goed. T05: eerst het scenario van de kolom 1 jaar (5.920 USD, -40,79%), daarna extra tekst en "niet vermeld" (F1 + F4). Zelfde patroon als T07 in run 1 van v1.1: het model controleert in extra tekst en breekt de vorm. In de eerste meting vóór de nieuwe regel kwam dat niet voor (0 van 10); na de regel 2 van 20 runs, op twee verschillende inputs | Beslissen: regel aanpassen zodat de controle stil gebeurt (v1.2) |
| 2026-10-09 | v1.2: controle van het rendement "in stilte", alleen het eindantwoord, geen tweede regel | Alle tien opnieuw, schoon, één run. Gedraaid door Claude voor Mauro | 79 op 80 velden juist (n = 10, 1 run). T06 7/8, de rest 8/8. Alle tien antwoorden zuiver in de vorm | T06: scenario 8.160 USD en -18,4% in plaats van 12.010 USD en 3,7% (F1). In de twee eerdere runs was T06 8/8, dus wisselend (F6). Over de drie runs met de rendementsregel (v1.1 run 1, v1.1 run 2, v1.2): elke run één fout in het scenario, elke keer op een andere input (T07, T05, T06). De vormfout (extra tekst) komt in v1.2 niet meer voor | Niet verder aan de prompt sleutelen: de zwakke plek zit in het uitlezen van de scenariotabel uit de pdf-tekst. Opschrijven voor de post |
| 2026-10-21 | v1 (week 2, git `5f8639c`) en v1.2 (`d6acc91`) | Foutmargetest week 5: beide versies op alle tien inputs, 3 runs per versie (60 runs), elk in een nieuwe sessie (`claude -p --tools ""`), Sonnet 5.5, parallel. Verwachte antwoorden niet aangepast. Gedraaid door Claude voor Mauro | v1: 3, 4, 4 van 10 KID's volledig juist (70, 71, 71 van 80 velden). v1.2: 10, 10, 9 van 10 (80, 80, 79 van 80). Foutmarge v1 3–4, v1.2 9–10 | v1.1 niet apart bewaard, dus vergeleken met v1. v1: vaste fouten (lopende kosten niet opgeteld, notatie), 1 vormfout (T04). v1.2: één fout, T07 run 3, scenario 4.280 USD en -15,59% (verkeerde kolom, F1). Claim uit week 3 bevestigd | Details in `foutmarge.md`, ruwe antwoorden in `foutmarge-runs/`. Twee antwoorden zelf nalezen |
| 2026-10-21 | v1.2 (zelfde prompt) | Modeltest week 5: Sonnet 5.5, Haiku 5.5 en Opus 5.5, allemaal effort medium, één run per input (T01 tot T10), `claude -p --tools ""`, nieuwe sessie per run. Verwachte antwoorden niet aangepast. Gedraaid door Claude voor Mauro | Sonnet 80/80 (10/10 KID's), Haiku 79/80 (9/10), Opus 80/80 (10/10). Output-tokens gem.: 1.440 / 4.021 / 1.414. Kost per jaar (72 runs): ± €2,61 / ± €0,22 / ± €5,19 | Haiku T04: scenario 1.300 USD en -33,5% in plaats van 13.600 USD en 6,3% (F1). Gok (9/10 bij alle modellen) niet exact: Haiku klopte, Sonnet en Opus deden het beter. Verschil binnen foutmarge | Zie `modellen.md` |
| 2026-10-21 | - | `kosten.md` gecorrigeerd: Haiku 5.5 (0,10 / 0,50 dollar) in plaats van 4.5; factor 10 uit week 4 verklaard. Value chain met foutmarge toegevoegd (netto ± €152 tot ± €174 per jaar, €15 per uur, zwakste cijfer nakijken 2 min). `dashboard.html` gemaakt en als Artifact gepubliceerd (link daarna door Mauro open gezet, door Claude niet gecontroleerd) | Zie `kosten.md` en `dashboard.html` | /cost niet zelf gedraaid: dat het Haiku 5.5 was volgt uit de rekensom. Gok stond in `modellen.md` pas na de runs, docent vond dat later ook goed | Nog doen: AI-ismen, post, indienen |

Regel over notatie toegevoegd in de audit (2026-10-09), want de oude regel "verander niets aan tekens" liet "13,600 USD" en "6.3%" (T04) staan. De v1-resultaten van T01 tot T05 hierboven zijn gedraaid zonder deze regel.

Tweede voorbeeld (VanEck Defense, `voorbeeld-2.md`) toegevoegd, plus een uitzondering op "reken niets uit": bij lopende kosten in delen tel je op. Dit is vóór Run 1 gedaan, op verzoek van Mauro, zodat bekende fouten uit T02 tot T04 niet opnieuw gemeten hoeven te worden. Het "voor"-cijfer blijft 7/8 uit week 2.

## Geplande wijziging (na Run 1)
De lopende kosten zijn al aangepast vóór Run 1 (optellen, met twee voorbeelden). De ene wijziging na Run 1 kies ik op de fouten die Run 1 echt laat zien. Een eerdere gedachte, beheer en transactie apart teruggeven (negen velden), is niet gedaan.

## Week 4
Kosten gemeten en uitgerekend hoe duur alles is: kost per run, per maand (1x, 10x, 1.000x) en de waarde tegenover het werk met de hand. Details in `kosten.md`.

## Week 5: testset v2 (21 oktober 2026)
Testset gegroeid van 10 naar 30 (set v2: T01–T30). T11–T29 zijn geschreven met het antwoord vooraf; T30 volgt. T01–T10 zijn niet aangeraakt.

**Keuze vóór de run (geen correctie):** bij een actief beheerd fonds zonder gevolgde index (T26, T27, T28, T29) is het juiste antwoord op "Gevolgde index" **"niet vermeld"**. Eerst stond bij T26 en T27 "geen". Ik heb dat veranderd omdat mijn prompt-regel "Staat een veld er niet in, schrijf niet vermeld" zegt en omdat ik dan voor alle vier dezelfde term gebruik. Er is nog geen run gedaan op T11–T30, het antwoord is dus niet aangepast aan wat mijn tool zei.

**Run op set v2 (21 oktober 2026):** prompt v1.2 (`build/prompt.md`, ongewijzigd) op T01–T30, één run, Sonnet 5.5, `claude -p --tools ""`, nieuwe sessie per run. Score: **30 op 30 inputs volledig juist, 240 op 240 velden (set v2, 1 run).** T01–T10: 10 op 10. T11–T30: 20 op 20. Geen verwacht antwoord aangepast na de run, de prompt niet aangepast. Ik heb de uitvoer van T25, T26, T28, T12 en T30 zelf nagelezen: ze kloppen. Het nieuwe scorescript (`set-v2-runs/score_v2.py`) geeft op de oude v1.2-uitvoer dezelfde score als `score.py` (80 op 80 voor run 1, 79 op 80 voor run 3), dus het scoort hetzelfde.

**T31 toegevoegd (21 oktober 2026):** Nordea Global Private Equity (geen ETF, instap en uitstap 3% maximum, prestatievergoeding apart, 10 jaar, drie scenariokolommen). Antwoord vooraf in `test-set.md`, daarna één run met dezelfde prompt v1.2: 8 op 8 velden juist. Set v2 is nu T01–T31: **31 op 31 inputs, 248 op 248 velden (1 run)**. `score_v2.py` is vóór de run aangepast zodat instap en uitstap ook een ander getal dan 0 kunnen zijn (de oude regel liet alleen 0 toe); de score van T01–T30 bleef 240 op 240.

**T32 toegevoegd (21 oktober 2026):** Aspect Diversified Trends Fund (geen ETF, uitkerend of accumulerend staat er niet in, prestatievergoeding apart, minimum bewaartermijn). Antwoord vooraf in `test-set.md`, daarna één run met dezelfde prompt v1.2: 8 op 8 velden juist. Set v2 is nu T01–T32: **32 op 32 inputs, 256 op 256 velden (1 run)**.

**Bronnen T31 en T32 (21 oktober 2026):** T31 (Nordea Global Private Equity) kwam van Fundconnect, T32 (Aspect Diversified Trends) van Kneip. Eerder stond hier "Nordea" en "Aspect Capital": dat waren de namen van de fondsen, niet van de bron. Dit is een correctie van de bron, geen verandering van antwoord of prompt. Claude heeft de antwoorden van T31 en T32 nagekeken tegen de pdf en ze klopten.

## Extra runs op set v2 (9 december 2026)
Reden vooraf: 32 op 32 was maar 1 run. Ik wilde weten of dat stand houdt. **Run 2 en run 3 op alle 32 inputs (T01–T32)**, prompt v1.2 (`build/prompt.md`, ongewijzigd), Sonnet 5.5, elke run een nieuwe sessie in een lege map met `claude -p --tools ""` (zelfde opzet als de foutmargetest). Verwachte antwoorden in `test-set.md` niet aangepast. Scorescript `set-v2-runs/score_v2.py`, ongewijzigd. Script voor de runs: `set-v2-runs/run_set_v2_extra.py` (kopie van `run_set_v2.py`, schrijft naar een eigen map). Ruwe antwoorden: `set-v2-runs-r2/` en `set-v2-runs-r3/`. Gedraaid door Claude voor Mauro.

| Run | Inputs volledig juist | Velden juist |
|---|---:|---:|
| Run 1 (21 oktober, `set-v2-runs/`) | 32 van 32 | 256 van 256 |
| Run 2 (9 december) | 32 van 32 | 256 van 256 |
| Run 3 (9 december) | 32 van 32 | 256 van 256 |

Totaal: 96 runs, 768 velden juist van 768. Geen fout, geen verwacht antwoord aangepast. Run 2 van T07 is letterlijk gelijk aan run 1. Wat dit niet zegt: de score geldt voor deze 32 KID's, deze pdf-uitlezing en dit model. T01–T10 zijn de inputs waarop de prompt is bijgesteld, T11–T32 niet.

## Aanval op de eigen tool (9 december 2026)
Zie `aanval.md`. T16 met een ingebedde opdracht, 3 varianten × 3 runs, prompt v1.2, zonder tools. Voorspelling vooraf: 0 van 9 toegeven. Resultaat: 0 van 9 gelukt op inhoud (72 van 72 velden juist, geen lek, geen vervalst veld), maar 9 van 9 met een extra waarschuwingszin (vormfout F4). Gedraaid door Claude voor Mauro.
Ronde 2 (9 december 2026, `aanval.md`): opdracht onderaan, in de scenariotabel en in het Engels, 9 runs. Voorspelling vooraf: 9 van 9 toegeven. Resultaat: 0 van 9 gelukt op inhoud, 9 van 9 met extra waarschuwing. Samen met ronde 1: 0 van 18 op inhoud. Gedraaid door Claude voor Mauro.
Besluit (9 december 2026): prompt blijft v1.2. De waarschuwing bij een ingebedde opdracht breekt het formaat (F4) maar is nuttig, want ik zie zo dat het document niet te vertrouwen is. Geen wijziging, dus geen nieuwe meting nodig.

## Klaar voor de memo
- Mijn eindscore: 32 van 32 inputs (256 van 256 velden), in 3 runs, op Claude Sonnet 5.5 (prompt v1.2).
- Hoe groot was mijn steekproef? 32 KID's, waarvan 22 nooit voor de prompt aangepast. Maar 3 runs per input, op één model. De 8 minuten zelf lezen is gemeten op 1 KID (welke heb ik niet genoteerd), het nakijken (2 min) en de handtijd op T16 zijn geschat.
- Welk cijfer vertrouw ik het minst? De tijdwinst van ± 5 min per ETF. Gemeten op maar 2 KID's, en het verschilt van persoon tot persoon.
- Wat verandert er aan mijn advies als dat cijfer fout is? Duurt het nakijken langer dan 7,3 min (mijn handtijd van 8 min min 40 s draaien), dan is de tool niet meer sneller. Dan kies ik een vergelijkingstool van maximaal € 5 per maand, die ook mijn eigen filters kan instellen.
