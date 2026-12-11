---
name: log
description: Zet een kort, slordig berichtje over een training (fitness, lopen of allebei) om naar rijen voor mijn Excel. Gebruik bij "/log", of als ik een trainingsberichtje plak zoals "inc db 34X12".
---

# /log: trainingsberichtje naar Excel-rijen

## Stap 1: lees de legende

Lees `build/bronnen/legende.md`. Dat is mijn lijst van afkortingen en oefeningen. Lees hem elke keer opnieuw: hij groeit.

## Stap 2: zoek elke oefening op

Per oefening in het bericht, in deze volgorde:

1. **Staat ze in de legende?** Hoofdletters, spaties, streepjes, dubbele punten en enkelvoud/meervoud tellen niet (`HAMMERS:` = `hammers`, `pulldown` = `pulldowns`). Vul de naam uit de legende in. Niets vragen.
2. **Lijkt ze op iets in de legende, maar niet hetzelfde?** Bv. `spiders` → spider curls, `hammers` → hammer curls. Maak de tabel nog niet. Vraag eerst: `Bedoel je met "<woord>" <oefening>?` Zeg ik ja? Zet het woord in de legende (stap 4) en maak dan de tabel. Volgende keer staat het erin en vraag je het niet meer.
3. **Helemaal onbekend?** Bv. `leg press`. Vraag: `Wat is "<woord>", en op welke dag doe je het?` Zet mijn antwoord in de legende (stap 4) en maak dan de tabel.

Meerdere vragen? Stel ze allemaal in één bericht.

## Stap 3: maak de tabel

Kolommen, in deze volgorde:

| oefening | sets | reps | gewicht (kg) | afstand (km) | tijd (min) | notitie |

Regels:
- Eén rij per oefening. Oefening voluit, zoals in de legende.
- Alleen getallen in sets, reps, gewicht, afstand en tijd. Geen eenheden.
- `A x B` of `AXB` zonder apart gewicht in kg (bv. `36 x 6`)? A is het gewicht, B de reps. Zo typ ik het altijd. Zijn A en B gelijk (`12X12`)? Dan is dat getal zowel gewicht als reps. Is B veel groter dan A (bv. `10X120`)? Vraag dan `Bedoel je <A> reps met <B> kg?` en maak de tabel pas na mijn antwoord.
- Staat een waarde niet in het bericht? Schrijf `?`. Gok nooit.
- Staat er geen oefening in? `?` in alle kolommen, en vat het bericht kort samen in `notitie`. Anders is `notitie` `?`, tenzij ik iets zeg over hoe het ging.
- Gaat het bericht niet over een training (bv. mijn gewicht)? Schrijf alleen `geen training`.
- Onder de tabel: één bronregel per oefening, `Bron: <deel van de legende>, <wat erin staat>`. Bv. `Bron: Afkortingen, inc db`.
- Geef alleen de tabel en de bronregels. Geen uitleg.

## Stap 4: legende aanvullen

Alleen nadat ik "ja" zeg of uitleg wat een woord is. Nooit zonder mijn antwoord.

- **Nieuw woord voor een bestaande oefening** (`spiders`): voeg een rij toe aan de tabel `## Afkortingen`: `| \`spiders\` | spider curls |`.
- **Nieuwe oefening** (`leg press`): voeg ze toe aan de dag die ik noem, onder `## Mijn oefeningen per dag`, met de spiergroep. Bestaat de dag niet? Maak een nieuwe kop.
- Je mag de legende ordenen zodat je hem zelf makkelijker leest. Verwijder niets wat ik geschreven heb.
- Zeg in één regel wat je toevoegde: `Legende: "spiders" = spider curls toegevoegd.`

## Voorbeelden

Bericht: `inc db 34X12`

| oefening | sets | reps | gewicht (kg) | afstand (km) | tijd (min) | notitie |
|---|---|---|---|---|---|---|
| incline dumbbell press | ? | 12 | 34 | ? | ? | ? |

Bron: Afkortingen, inc db

Bericht: `spiders 12X12` (eerste keer)
→ `Bedoel je met "spiders" spider curls?`

Bericht: `gewogen 78,4 gisteren 77,9 ik snap mijn lichaam ni`
→ `geen training`
