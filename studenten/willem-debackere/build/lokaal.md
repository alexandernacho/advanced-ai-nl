# Lokale testrun: Build op gemma4 (week 8)

## Mijn verwachting (vóór de run)
Ik verwacht dat het lokale model de e-mailadressen die letterlijk in de tekst staan goed overneemt (T01, T03, T05), en dat het bij T02 en T04 geen adres verzint. Ik verwacht minstens 7 van 10 goed, omdat het kleinere model vaker de doelgroep verkeerd zal kiezen bij de Engelse en Franse pagina's (T07, T09).

## Opstelling
- Model: gemma4:e2b-it-q4_K_M (Ollama 0.40.21)
- Geheugen laptop: 31,8 GB
- Laatste cloud-score (uit `build/log.md`, 14 oktober): Sonnet 5.5, 18 op 20 juist (n = 10, 2 runs)
- Aanroep: http://localhost:11434/api/generate, "stream": false

## Verschil met de cloud-run
**Score lokaal:** 2 op 10. De cloud haalde 18 op 20 (10 inputs, 2 runs). Lokaal was er 1 run per input, dus de vergelijking is niet gelijk. Tel je "geen e-mail" bij een nee-bedrijf toch als juist, dan kom je op 5 op 10. Volgens mijn eigen definitie in `foutmarge.md` is het 2.

**Hoe het faalde:** alle acht fouten zijn F1 (vol overtuiging het verkeerde antwoord). F2 (verzonnen) kwam niet voor: elk e-mailadres dat het model gaf, staat letterlijk in de input. F6 kan ik niet meten, want ik deed maar 1 run per input.

De grootste fout is de doelgroep. Drie echte makers (trappen, keukens) kregen `nee`, en de houthandel kreeg `ja`. Daarnaast gaf het model bij T05 doelgroep `nee` samen met lead `ja`, wat mijn prompt niet toelaat.

**Mijn verwachting klopte deels niet:**
- Minstens 7 op 10: klopte niet.
- E-mails goed overnemen en niets verzinnen bij T02 en T04: klopte.
- Fouten vooral op Engelse en Franse pagina's: klopte niet. T04 (Frans) en T09 (Engels) waren juist. Alleen T07 (Engels) was fout, en de meeste fouten zaten op Nederlandstalige pagina's.

## Zo start je de run
Vanuit je eigen map `studenten/willem-debackere`, in de terminal:

```
python build/lokaal-run.py
```

Eén input testen: `python build/lokaal-run.py --only T01`.

## Resultaten per input

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | doelgroep `ja`, lead `ja`. E-mail info@stebaro.be, tel 09 345 93 99, Groenstraat 2, 9185 Lochristi, btw BE0451427211 | ```json {   "doelgroep": "nee",   "lead": "ja",   "bedrijfsnaam": "Trappenmakerij Stebaro Wachtebeke",   "email": "info@stebaro.be",   "telefoon": "09 345 93 99",   "adres": "Groenstraat 2",   "gemeente": "9185 Lochristi",   "btw": "BE0451427211",   "website": "https://www.stebaro.be/" } ``` | 1.2 | ❌ F1: doelgroep `nee`, moet `ja` zijn |
| T02 | doelgroep `ja`, lead `geen e-mail`. Tel +32 (0)56 61 34 39, Staatsbaan 289, 9870 Zulte, btw BE 0441.080.477 | ```json {   "doelgroep": "nee",   "lead": "geen e-mail",   "bedrijfsnaam": "Trappen Smet",   "email": "geen e-mail",   "telefoon": "+32 56 61 34 39",   "adres": "Staatsbaan 289",   "gemeente": "Zulte",   "btw": "BE 0441.080.477",   "website": "https://www.trappensmet.be/" ,   "reden": "Het bedrijf maakt houten trappen en deuren, maar niet specifiek producten waar rubberwood in past." } ``` | 1.5 | ❌ F1: doelgroep `nee`, moet `ja` zijn. Geen adres verzonnen |
| T03 | doelgroep `nee`, lead `nee` | ```json {   "doelgroep": "nee",   "lead": "geen e-mail",   "bedrijfsnaam": "Deram Systems",   "email": "info@deramsystems.be",   "telefoon": "+9 734, +7 328, +25",   "adres": "Schoenstraat 13C – 9140 Temse",   "gemeente": "Temse",   "btw": "onbekend",   "website": "https://deramsystems.be/",   "reden": "Het bedrijf verkoopt ramen en deuren, niet producten gemaakt van massief hout." } ``` | 2.7 | ❌ F1: doelgroep juist, maar lead `geen e-mail` i.p.v. `nee` |
| T04 | doelgroep `ja`, lead `geen e-mail`. Tel 0495 63 79 03, 1370 Jodoigne, btw BE 0571 897 449 | ```json {   "doelgroep": "ja",   "lead": "geen e-mail",   "bedrijfsnaam": "Menuiserie Richard",   "email": "geen e-mail",   "telefoon": "0495 63 79 03",   "adres": "1370 Jodoigne",   "gemeente": "Jodoigne",   "btw": "BE 0571 897 449",   "website": "https://menuiserie-richard.be/" ,   "reden": "Leur entreprise fabrique des meubles sur mesure et des escaliers en bois." } ``` | 1.2 | ✅ |
| T05 | doelgroep `ja`, lead `ja`. E-mail info@dl-interieur.be, tel +32 479 63 21 74, Burgstraat 78/C003, 9070 Destelbergen | ```json {   "doelgroep": "nee",   "lead": "ja",   "bedrijfsnaam": "DL Interieur",   "email": "info@dl-interieur.be",   "telefoon": "+32 479 63 21 74",   "adres": "Burgstraat 78/C003",   "gemeente": "Destelbergen",   "btw": "onbekend",   "website": "https://dl-interieur.be/" } ``` | 1.2 | ❌ F1: doelgroep `nee`, moet `ja` zijn |
| T06 | doelgroep `nee`, lead `nee` | ```json {   "doelgroep": "ja",   "lead": "ja",   "bedrijfsnaam": "Hendrickx Hout",   "email": "info@hendrickx-hout.be",   "telefoon": "+32 15 27 27 37",   "adres": "Molenstraat 41, 2811 Mechelen",   "gemeente": "Mechelen",   "btw": "onbekend",   "website": "https://www.hendrickx-hout.be/",   "reden": "Het bedrijf is een groothandel in hardhout en verkoopt aan producenten van trappen en meubels." } ``` | 1.4 | ❌ F1: houthandel als `ja · ja` gezien |
| T07 | doelgroep `nee`, lead `nee` | ```json {   "doelgroep": "ja",   "lead": "ja",   "bedrijfsnaam": "Bautier",   "email": "info@bautier.com",   "telefoon": "+32 2 520 03 19",   "adres": "314 Chaussée de Forest, 1190 Brussels",   "gemeente": "Brussels",   "btw": "BE0735 772 318",   "website": "https://bautier.com/",   "reden": "Het bedrijf maakt zelf meubels en heeft een ambachtelijke focus op solide producten." } ``` | 1.6 | ❌ F1: `ja · ja`, zelfde fout als in de cloud |
| T08 | doelgroep `nee`, lead `nee` | ```json {   "doelgroep": "nee",   "lead": "geen e-mail",   "bedrijfsnaam": "ER-Bouw",   "email": "info@er-bouw.be",   "telefoon": "0472 240 543",   "adres": "Zeeschipstraat 82",   "gemeente": "Gent",   "btw": "BE 0668 731 658",   "website": "https://www.er-bouw.be/algemene-verbouwingen",   "reden": "Het bedrijf is een aannemer voor renovatie en verbouwingen, niet een fabrikant of gebruiker van massief houtproducten." } ``` | 1.5 | ❌ F1: doelgroep juist, maar lead `geen e-mail` i.p.v. `nee` |
| T09 | doelgroep `ja`, lead `geen e-mail` | ```json {   "doelgroep": "ja",   "lead": "geen e-mail",   "bedrijfsnaam": "Woontheater",   "email": "geen e-mail",   "telefoon": "onbekend",   "adres": "Mechelsesteenweg 450",   "gemeente": "Blaasveld",   "btw": "onbekend",   "website": "https://woontheater.be/en/bespoke-solid-furniture/" ,   "reden": "Het bedrijf maakt op maat gemaakte meubels zoals tafels en kasten." } ``` | 1.3 | ✅ |
| T10 | doelgroep `nee`, lead `nee` | ```json {   "doelgroep": "nee",   "lead": "geen e-mail",   "bedrijfsnaam": "Victor Renoveert",   "email": "info@victorrenoveert.be",   "telefoon": "0471 44 40 96",   "adres": "onbekend",   "gemeente": "onbekend",   "btw": "onbekend",   "website": "https://www.victorrenoveert.be/nl",   "reden": "Het bedrijf is een renovatieonderneming en maakt zelf geen massief houtproducten." } ``` | 1.5 | ❌ F1: doelgroep juist, maar lead `geen e-mail` i.p.v. `nee` |
