# Verbeterpunten en status — 8 december 2026

## Hersteld in administratie en scripts

- Het beoogde gebruik na documentuploads staat in taak.md; README verwijst naar het actuele overzicht. Dagelijks gebruik wordt niet geclaimd.
- Scores zijn per taak, promptversie en testset beschreven in testoverzicht.md. Skilltest-ID's zijn onderscheiden van de Canvas-ID's.
- Bestaande resultaten per input staan in resultaten-vergelijking.md. Set v1 blijft apart van set v2. De week-8-cloudbaseline T01–T10 is 4/10; 10/20 blijft het totaal van de volledige reeks.
- Het week-5-script leest de bewaarde v6/v7-prompts en set-v1-momentopname. Het schrijft geen nieuwe actieve of historische promptversies meer weg en gebruikt een nieuwe uitvoermap per uitvoering.
- Het week-6-script leest de bewaarde v8-prompt en schrijft in een nieuwe uitvoermap. Het hasht de werkelijk gebruikte tekstextractie; metadata noemt expliciet dat dit geen handmatige pdf-run is. De CLI kiest nog zijn standaardmodel: vergelijk zulke runs pas als het werkelijke model uit de uitvoer is bevestigd.
- Een concrete pitchhandleiding koppelt claims aan het juiste bewijs en benoemt welke cijfers nog ontbreken.

## Nog nodig: geen administratieve tekst kan deze metingen vervangen

**Aanvulling na echt gebruik op 8 december:** nieuwe uploadverwerking is inmiddels uitgevoerd en op hashes gecontroleerd. De opvolging van oude problemen is in een nieuw privaat rapport vastgelegd, met opgeloste en open punten. De tabel hieronder beschrijft de eerder vastgestelde formele testhiaten; beschouw uitgevoerde praktijkverwerking niet als een zelfstandig beoordeelde testscore. Nieuwe onafhankelijke beoordelingen, herhalingen en controles op gemiste problemen blijven nodig.

| Punt | Vervolgactie | Status |
|---|---|---|
| Nieuwe upload/import en behoud bij gedeeltelijke upload | Echte upload, vooraf door Bastiaan vastgelegde sleutel, testkopie en controle van bron-/doelhashes | Niet getest |
| Opgelost probleem sluiten | Echte gecorrigeerde bron aanleveren en vóór de run vastleggen wat opgelost is | Niet getest |
| Onbekende problemen en gemiste verschillen | Onafhankelijke handmatige controle vooraf; vergelijk gevonden én gemiste problemen | Niet getest |
| Herhaalbaarheid huidige documentcontrole | Vaste praktijkgevallen opnieuw draaien met dezelfde versie en bronnen | Nog geen herhaalde reeks |
| Actuele tijdwinst en kosten | Werkelijke volledige workflow timen, inclusief eigen controle en herstel; tokens/kosten of abonnementsbasis vastleggen | Historische raming is geen actuele meting |
| Lokale vergelijking week 8 | Eerst verwachting van Bastiaan, daarna Ollama voorbereiden, alleen T01 technisch testen; Bastiaan draait en beoordeelt T01–T10 offline | Nog uit te voeren |
| 30 inputs in Build-brief | Met echte gevallen uitbreiden; antwoordsleutels vóór runs, geen lege of verzonnen gevallen als echte inputs tellen | Set v2 bevat 20 |
| Reikwijdte uitbreiding | Bij twijfel aan docent voorleggen hoe documentcontrole voortbouwt op de oorspronkelijke taak | Geen docentgoedkeuring vastgelegd |
| Publieke inzending | Broninhoud en volledige praktijkrapporten privé houden; alleen toegestane/anonieme bewijzen publiceren | Controleren vóór git add/push |

## Belangrijke historische beperkingen

Het criterium rond beoordelingsvoorwaarden in v7 is strenger/breder geformuleerd dan sommige vooraf vastgelegde antwoorden verwachten. Daardoor zijn de fouten rond beoordelingscriteria mede een kwestie van prompt en beoordelingssleutel. Verander de prompt niet midden in de lokale modelvergelijking. Voor een volgende verbeterde versie moet Bastiaan eerst expliciet kiezen wat onder beoordelingscriteria hoort; daarna opnieuw testen.

De drie bestaande skilltests zijn gekozen bekende problemen. 3/3 betekent inhoudelijk drie verwachtingen teruggevonden, met de gemelde scopeafwijking. Het betekent niet dat alle mogelijke afwijkingen worden gevonden. De B-test bevat hulp van de assistent bij vraag- en sleutelontwerp; volledige onafhankelijke voorafgaande studentvalidatie is niet aangetoond. Deze beperkingen zijn geen nieuwe modelfouten en wijzigen historische scores niet stilzwijgend.

## Werkwijze

Eerst ontbrekende testinput en verwachte uitkomst van Bastiaan; dan uitvoering; dan eigen beoordeling; dan pas score en advies bijwerken. Tests van nieuwe uploads gebeuren in een private testkopie. Corrigeren van echte bedrijfsdocumenten blijft een aparte concrete opdracht.

## Technische controle uitgevoerd

Op 8 december zijn beide aangepaste scripts uitsluitend met `-Mode prepare` uitgevoerd. Week 5 bereidde 45 jobs voor (30 versie-/herhaaltests en 15 modeltests); week 6 bereidde vijf afzonderlijke invoeren voor. Dit zijn voorbereide jobs, geen uitgevoerde modeltests en geen nieuwe scores. Windows blokkeerde aanvankelijk scripts; na toestemming is alleen voor de controleprocessen `-ExecutionPolicy Bypass` gebruikt, zonder blijvende policywijziging.

SHA-256-controle vóór en na bevestigde dat de actieve prompt, bewaarde v6/v7/v8, beide Canvas-testsets en de gecontroleerde historische T01-/B01-invoeren ongewijzigd bleven. `git diff --check` gaf geen fouten. De echte modeluitvoering van de aangepaste scripts is niet getest. De lokale week-8-run is niet gestart.
