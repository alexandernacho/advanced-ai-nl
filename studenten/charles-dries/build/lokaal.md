# Lokale test van mijn Build

## Mijn verwachting vooraf

Ik verwacht dat het lokale model lager scoort dan het cloudmodel, omdat het kleiner moet zijn om op mijn laptop te passen en daardoor mogelijk meer moeite heeft met de opdracht.

## Zo start je de run

Zet wifi uit en koppel een eventuele netwerkkabel los. Open een gewone PowerShell-terminal in je eigen studentenmap en voer uit:

```powershell
node build/lokaal-run.mjs
```

Het script voegt bij elke run een nieuwe resultatentabel toe aan dit bestand. Beoordeel zelf de kolom 'Goed?'.

## Vergelijking

- Lokaal model: `gemma4:e2b-it-q4_K_M`.
- Geheugen laptop: ongeveer 16 GB.
- Laatste cloudscore: 10 op 10 (run 2, prompt v1).
- De lokaal geteste prompt is de v1 die bij de cloudmeting hoort, vóór de toevoeging van bronvragen in week 6.
- Lokale score: 2 op 10.


## Resultaten lokale run

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (seconden) | Goed? |
|---|---|---|---:|---|
| T01 | locatie/bereikbaarheid | {"label": "onzeker/anders", "reden": "De reactie bevat een mix van observaties zonder een duidelijk focuspunt."} | 15.08 |  |


## Resultaten lokale run

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (seconden) | Goed? |
|---|---|---|---:|---|
| T01 | locatie/bereikbaarheid | {"label": "onzeker/anders", "reden": "De reactie bevat geen duidelijk specifiek verbeterpunt."} | 1.48 | fout |
| T02 | geen verbeterpunt | {"label": "geen verbeterpunt", "reden": "De reactie is uitsluitend positief over het programma."} | 1.23 | goed |
| T03 | prijs | {"label": "catering", "reden": "De bezoeker geeft een verbeterpunt over het eten en drinken."} | 1.42 | fout |
| T04 | programma | Reactie: De band was geweldig, maar de wachtrij voor de bar was erg lang en het eten was koud.<br>{"label": "catering", "reden": "De reactie noemt dat het eten koud was, wat een verbeterpunt voor de catering is."} | 5.31 | fout |
| T05 | veiligheid | {"label": "onzeker/anders", "reden": "De reactie bevat meerdere onderwerpen zonder een duidelijk specifiek verbeterpunt."} | 1.85 | fout |
| T06 | geen verbeterpunt | {"label": "geen verbeterpunt", "reden": "De reactie is uitsluitend positief."} | 1.18 | goed |
| T07 | onzeker/anders | {"label": "geen verbeterpunt", "reden": "De reactie is uitsluitend positief."} | 1.19 | fout |
| T08 | prijs | {"label": "programma", "reden": "De reactie richt zich op de kwaliteit van de optredens."} | 1.66 | fout |
| T09 | locatie/bereikbaarheid | {"label": "onzeker/anders", "reden": "De reactie bevat meerdere onderwerpen zonder één duidelijk verbeterpunt te benoemen."} | 2.23 | fout |
| T10 | programma | Reactie: Het eten was erg slecht, ik had veel honger en de drankjes waren te duur.<br>{"label": "catering", "reden": "De reactie noemt zowel slecht eten als dure drankjes."} | 4.18 | fout |

## Mijn beoordeling en conclusie

Het lokale model behaalde 2 op 10; de laatste cloudrun behaalde 10 op 10. Mijn verwachting dat het lokale model lager zou scoren, klopte. Het model las volgens mij vaak iets volledig anders: bij T04 en T10 behandelde het een andere reactie dan de input. Ik zou deze lokale versie niet vertrouwen om bezoekersreacties automatisch te sorteren, omdat de score heel slecht is.
