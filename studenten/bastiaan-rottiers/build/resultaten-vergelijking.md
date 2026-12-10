# Resultaten per input

Stand 8 december 2026. Historische beoordelingen blijven bewaard. Lokale beoordeling door Bastiaan na zijn eigen run en hulp bij het vergelijken van de uitvoer. `—` betekent niet getest in die reeks.

## Week 8: dezelfde set-v2-invoer vergelijken

Cloud: prompt v7, GPT-6.1 Sol medium, 27 oktober 2026, één geldige output per input. Lokaal: gemma4:e2b-it-q4_K_M, run 20261208T201550097Z, dezelfde bewaarde volledige modelinvoer, inclusief bijlagen. Bastiaan rekent T02/T04 goed. Hij rekende eerst ook T08 goed, maar herzag dit na controle van de ontbrekende datum/status. Definitief: 2/10.

| Input | Cloud v7, set v2 | Lokaal v7, zelfde invoer |
|---|---|---|
| T01 | fout | fout |
| T02 | fout | goed |
| T03 | fout | fout |
| T04 | fout | goed |
| T05 | fout | fout |
| T06 | fout | fout |
| T07 | goed | fout |
| T08 | goed, na open correctie antwoordsleutel | fout |
| T09 | goed | fout |
| T10 | goed | fout |
| **Score T01–T10** | **4/10** | **2/10** |

Bastiaan omschrijft de fouten als ontbrekende informatie die hij eerder wel kreeg. Dat is vooral zichtbaar bij T07–T10, die in de cloud goed waren. Niet elk lokaal fout geval was eerder goed: T01/T03/T05/T06 waren in de cloud ook fout, met deels andere foutpatronen. T02 en T04 verbeterden juist. De lokale reeks heeft dus twee verbeterde en vier verslechterde beoordelingen tegenover deze cloudbaseline. De antwoordsleutel en prompt zijn hiervoor niet aangepast.

De volledige cloudreeks T01–T20 haalde 10/20. Die totaalscore heeft een andere noemer en wordt niet rechtstreeks vergeleken met tien lokale inputs. T01–T06 tonen vooral een probleem rond het onderscheid tussen opdrachtvereisten en beoordelingscriteria. We veranderen v7 niet tijdens deze modelvergelijking.

## Oudere runs op set v1: apart tonen

Deze beoordelingen blijven historisch intact. T08 had hier een onjuiste/tegenstrijdige verwachting over BMC tegenover Sustainable Business Canvas. Ze zijn geen zuivere ranglijst tegenover set v2. T10 kende bovendien een historische eindstatusvoorwaarde. Zie foutmarge.md.

| Input | v6 R1 | v6 R2 | v6 R3 | v7 R1 | v7 R2 | v7 R3 | Sol medium | Luna low | Astra medium |
|---|---|---|---|---|---|---|---|---|---|
| T01 | — | — | — | — | — | — | — | — | — |
| T02 | — | — | — | — | — | — | — | — | — |
| T03 | — | — | — | — | — | — | — | — | — |
| T04 | — | — | — | — | — | — | — | — | — |
| T05 | — | — | — | — | — | — | — | — | — |
| T06 | goed | goed | goed | goed | goed | goed | goed | goed | goed |
| T07 | fout | fout | fout | fout | fout | goed | goed | fout | goed |
| T08 | fout* | fout* | fout* | fout* | fout* | fout* | fout* | fout* | fout* |
| T09 | goed | goed | goed | goed | goed | goed | goed | goed | goed |
| T10 | fout | fout | goed | goed | goed | goed | goed | fout | goed |
| **Score op vijf inputs** | **2/5** | **2/5** | **3/5** | **3/5** | **3/5** | **4/5** | **4/5** | **2/5** | **4/5** |

*Historisch oordeel met de hierboven genoemde beperking. De eerste ontwikkelruns zijn verspreid over versies en gerichte herhalingen; presenteer het historische totaal 10/14 alleen als ontwikkelgeschiedenis, niet als afzonderlijke versie in deze tabel. B01–B05 en skill T01–T03 horen bij andere taken en krijgen geen kolom in deze Canvas-vergelijking.
