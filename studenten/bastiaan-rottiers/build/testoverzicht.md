# Testoverzicht WATTZAK

Historisch overzicht tot 8 december 2026; aanvulling voor 10 december onderaan. De actuele documentcontroletests staan in [controleapp-resultaten.md](controleapp-resultaten.md). Houd die apart van de oude Canvas-metingen.

## Wat wordt getest?

| Reeks | Taak en versie | Inputs en uitvoering | Bestaand resultaat | Wat bewijst dit niet? |
|---|---|---|---|---|
| Eerste ontwikkeltests | Canvas-assistent v1–v7 | T01–T10, verschillende versies en gerichte herhalingen | Historisch 10/14 beoordeelde antwoorden, op 10 verschillende inputs; zie log | Geen score van één vaste eindversie; 14 is geen aantal unieke inputs |
| Foutmargetest | v6 gereconstrueerd tegenover v7; Sol medium | Set v1, T06–T10; 3 rondes per versie | v6: 2/5, 2/5, 3/5; v7: 3/5, 3/5, 4/5 | Geen bewezen algemene verbetering; oude T08-verwachting is problematisch; min–max is geen betrouwbaarheidsinterval |
| Modeltest | v7; drie setups | Set v1, T06–T10; 1 ronde per setup | Sol 4/5, Luna 2/5, Astra 4/5 | Geen algemene modelranglijst; Luna verandert ook effort; dezelfde T08-beperking |
| Set-v2-controle | v7; Sol medium | T01–T20; 1 geldige output per input | 10/20; binnen T01–T10: 4/10 | Geen score voor v8 of wattzak-update; set v1 en v2 zijn niet identiek |
| Brontest | v8; handmatige ChatGPT-sessies, model Terra volgens Bastiaan | B01–B05 met catalogus-pdf | 4/5 na Bastiaans herbeoordeling; losse B02-herhaling juist | Geen 5/5 oorspronkelijke reeks; geen test van de later gepubliceerde Markdown-bron; geen algemene documentcontrole |
| Gedragstests skill | wattzak-update | Drie gekozen echte documentvergelijkingen op 1 december | 3/3 inhoudelijk volgens Bastiaan; bij derde test lees-scopeafwijking | Geen geteste nieuwe upload, volledig dossier of bewezen sluiting van opgelost probleem; geen foutloos totaalproces |
| Lokale vergelijking week 8 | Bewaarde v7, dezelfde invoer als set-v2-cloudrun; gemma4:e2b-it-q4_K_M | T01–T10 door Bastiaan zonder wifi uitgevoerd, één antwoord per input | 2/10 volgens Bastiaan; T02/T04 goed. Gemiddeld 55,22 s API-tijd, T09 328,40 s | Geen meting van de nieuwe documentcontroleskill; vaste batchopzet verschilt van interactief Codex-gebruik |

De T01–T03 van de skilltests zijn andere gevallen dan T01–T03 uit de Canvas-testset. Noem ze bij uitleg **skill T01–T03** en **Canvas T01–T10**; historische bestanden en ID's zijn niet hernoemd.

## Bronnen

- [Logboek](log.md), [Canvas-testset set v2](test-set.md), [set-v1-momentopname](test-set-v1.md).
- [Foutmarge en beperkingen](foutmarge.md), [modeltest](modellen.md).
- [Brontest en eigen beoordelingen](test-set-bron.md).
- [Openbare skilltestsamenvatting](week-07-skill-tests.md). Volledige bronnen en verwachtingen blijven in het private bachelorproefdossier.
- [Kosten](kosten.md): Sol circa €0,032 per taak zonder cache in de vijf week-5-modeltests. Historische API-equivalente raming, geen actuele prijs of gemeten prijs voor de nieuwe volledige documentcontrole.

## Regels voor volgende metingen

1. Leg taak, versie, bronbestanden, vraag en Bastiaans verwachte antwoord vast vóór de run. Een voorstel van de assistent is nog geen goedgekeurde antwoordsleutel.
2. Gebruik voor een zuivere modelvergelijking dezelfde prompt, inputtekst, bijlagen en beoordelingssleutel. Vermeld contextlimieten, bronformaat en uitvoeringsomgeving als die verschillen.
3. Geef het model alleen prompt, vraag en noodzakelijke broninhoud. Houd verwachte antwoorden en oude resultaten buiten de modelinvoer. Een eerdere probleemmelding mag alleen mee als probleemopvolging de geteste taak is.
4. Bewaar iedere poging en herhaling apart. Noteer model, instellingen, datum, bron- en prompthashes, tijd en eventueel tokens. Een technische storing is geen inhoudelijk fout antwoord; meld pogingen en herhalingen wel.
5. Bastiaan beoordeelt tegen de vooraf vastgelegde sleutel. Noteer F1 fout, F2 verzonnen, F3 gemist, F4 vorm, F5 geweigerd of F6 wisselend. Meer dan één klasse kan gelden.
6. Een juiste uitkomst én een instructieafwijking rapporteren we apart. Middel scores uit verschillende taken niet tot één betrouwbaarheidscijfer.
7. Corrigeer een foutieve antwoordsleutel openlijk, met reden en datum. Bewaar de oude beoordeling; label een nieuwe beoordeling apart. Poets historische scores niet op.

## Nog ontbrekend voor de praktische toepassing

**Update 8 december:** een echte nieuwe upload is verwerkt: 113 bestanden met gecontroleerde bron-/doelhashes, 68 identiek, 41 nieuw op doelpad, 4 vervangen; vijf eerdere actieve bestanden zijn verplaatst naar de lokale Prullenbak. Bastiaan wees het leidende businessplan vóór de verwerking aan. Dit is bewijs van uitgevoerde import, geen nieuwe inhoudelijke accuracyscore: een volledige, onafhankelijk vooraf vastgelegde sleutel voor alle documentverschillen ontbrak. Het nieuwe private rapport volgt de twintig eerdere meldingen op. Bastiaan moet de inhoudelijke bevindingen nog beoordelen. De historische beperking van de skilltests van 1 december blijft staan.

De import is nu daadwerkelijk uitgevoerd; systematische herhaling, randgevallen bij gedeeltelijke uploads, gemiste onbekende problemen en een onafhankelijk beoordeelde opvolgtest ontbreken nog. Gebruik [testplan-documentcontrole.md](testplan-documentcontrole.md). De drie bestaande skilltests zijn doelgericht gekozen en klein: bekende problemen terugvinden meet niet hoeveel onbekende problemen de tool mist.

## Documentcontrole — voorbereiding 10 december

De actieve toepassing staat in prompt.md en de nieuwe meetset in test-set.md. Dertig echte bronvragen DC10–DC39 zijn vóór modeluitvoering met een assistent-voorstelsleutel vastgelegd; twee herhalingen. Geen vooraf door Bastiaan gevalideerde sleutel, geen onafhankelijke eindscore. Zie controleapp-resultaten.md. De opnieuw uitgevoerde bronextractie las86 ongewijzigde bronnen; er was geen nieuwe upload. Historische Canvas-scores blijven apart.
