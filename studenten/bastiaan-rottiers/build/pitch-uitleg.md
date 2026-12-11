# Je Build en testsets uitleggen bij de pitch

## Actuele bewijsselectie — 10 december

Begin pitch 2 met de huidige controle- en rapporteringsapp: toon een aangeleverde documentset, een echte melding en de bronplaatsen. Canvas is de bron van vereisten/evaluatiecriteria; de app is breder dan Canvas-kaarten. Gebruik geen privébedragen, persoonsgegevens of inloggegevens in openbare beelden.

De nieuwe DC-reeks bevat 30 unieke echte bronvragen met twee herhalingen. Zeg erbij dat de assistent de gevallen en voorstelsleutel opstelde, dat de eigen beoordeling nog moet gebeuren en dat tien vragen context delen. 60 technisch aanwezige antwoorden betekent geen 60 juiste antwoorden. Lees [controleapp-resultaten.md](controleapp-resultaten.md) voordat je een score gebruikt. De oude 2/10 is uitsluitend het lokale resultaat van de Canvas-module.

Volg voor pitch 2 de cursus: binnen 30 seconden een echte input en uitvoer; daarna eigen score met steekproef, één getoonde fout, kosten per run/maand, je eigen advies en zwakste aanname. Voor de huidige app zijn netto tijdwinst en actuele totale kosten nog niet gemeten. Vul die niet in met de oude Canvas-raming. Het private voorbereidingsdossier heeft de concrete bewijsselectie; dit blad is geen definitieve spreektekst.

Dit is een uitleg- en oefenblad, geen ingeleverde reflectie of definitieve spreektekst. Bastiaan kiest zijn advies en verwoordt zelf zijn ervaringen. Gebaseerd op cursus/beoordeling/pitch.md, gelezen op 8 december 2026.

## Wat is de Build?

Beschrijf de huidige toepassing concreet: de WATTZAK-assistent vergelijkt opgeslagen gedeelde documenten via school-OneDrive, meldt verschillen en verwijst naar de bronplaatsen. Daarnaast is directe Odoo-leestoegang technisch getest; zakelijke Gmail is alleen op accountprofiel bevestigd. Bastiaan en zijn team beslissen wat aangepast moet worden. Het is een skill in Codex met bronkoppelingen. Een zelfstandige app, automatische achtergrondcontrole en dagelijkse inzet zijn niet aangetoond. Zie de [algemene koppelingenadministratie](koppelingen-overzicht.md) voor de instelstappen en toegangstests; deze tellen niet als inhoudelijke AI-accuracyscore.

De ontwikkeling liep van Canvas-opdrachten structureren naar documenten lezen en vergelijken. Dat verklaart waarom er verschillende testsets zijn. Zeg welke module je demonstreert en toon het bewijs dat bij die module hoort.

## Wat betekenen de testsets?

| Vraag van de docent | Uitleg die je moet kunnen geven |
|---|---|
| Waarom meerdere sets? | De oorspronkelijke Canvas-inputs meten opdrachtinformatie en documentstatus. De B-vragen meten feiten uit één catalogus. De drie skilltests meten vergelijking en opvolging in echte WATTZAK-documenten. Die taken zijn verwant, maar de scores zijn niet onderling uitwisselbaar. |
| Wat is een input? | Eén vooraf vastgelegde vraag mét de benodigde broninhoud. T09 met twee documenten blijft één testgeval. |
| Wat is een run? | Eén keer die input laten beantwoorden met een bepaalde versie en setup. Dezelfde vijf inputs drie keer uitvoeren geeft vijftien antwoorden, niet vijftien verschillende inputs. |
| Wie bepaalt goed/fout? | Bastiaan beoordeelt tegen een vooraf vastgelegde sleutel. Benoem bij de B-test dat de assistent de uitgewerkte vragen/antwoorden hielp opstellen; onafhankelijke studentvalidatie vóór uitvoering is niet volledig gedocumenteerd. |
| Wat betekent 10/20? | Prompt v7 haalde in één set-v2-reeks tien juiste antwoorden op twintig inputs. Het is geen algemene betrouwbaarheid van de huidige skill. |
| Waarom 4/10 bij week 8? | Dat is de deelset T01–T10 uit dezelfde 20-inputrun. Alleen die tien vergelijken we met dezelfde tien lokale inputs. |
| Is 3/3 bewijs dat de app goed werkt? | Het toont dat drie gekozen inhoudelijke controles goed werden beoordeeld. Eén test had een lees-scopeafwijking. Nieuwe uploads verwerken en problemen sluiten zijn daarmee niet bewezen. |
| Waarom oude fouten bewaren? | Ze tonen waar de tool faalt en voorkomen dat een nieuwe versie alleen op succesvolle voorbeelden wordt beoordeeld. |
| Wat betekent foutmarge hier? | Alleen de laagste en hoogste van drie waargenomen scores op vijf inputs. Geen statistisch betrouwbaarheidsinterval. |
| Welke vergelijking was niet zuiver? | Set v1 had een tegenstrijdige T08-verwachting. De latere set-v2-sleutel is open gecorrigeerd. De oude scores blijven apart. |

## Indeling voor pitch 2: maximaal drie minuten

| Tijd | Wat je laat zien | Wat je zelf uitlegt |
|---|---|---|
| 0:00–0:30 | Eén echte, niet-vertrouwelijke input en een echt antwoord van je huidige documentcontrole | Voor wie, wat erin gaat en wat eruit komt. Geen lange ontstaansgeschiedenis. |
| 0:30–1:15 | Bronplaatsen naast de bevinding; score met aantal inputs en taaklabel | Waarom deze bevinding controleerbaar is en wat de drie skilltests wel/niet bewijzen. |
| 1:15–1:50 | Eén echte fout of instructieafwijking | Wat er misging, welk gevolg dat kan hebben en welke controle jij uitvoert. Gebruik geen verzonnen demoresultaat. |
| 1:50–2:20 | Kostenregel met duidelijke meetbasis | De oude €0,032 per taak is een historische API-equivalente raming voor vijf eerdere taken, geen gemeten kost van het volledige actuele dossier. Meet de actuele workflow vóór je daar een prijs voor claimt. |
| 2:20–3:00 | Je advies en één concrete onzekerheid | Jouw gebruiksbeslissing, je zwakste cijfer en welk volgend resultaat je advies zou veranderen. |

Een lokale Canvas-score kan kort als aparte module worden getoond. Gebruik die niet als nauwkeurigheidscijfer voor de nieuwe documentcontroleskill. In de volledige post hoort de tabel met alle eerdere runs; in drie minuten kies je het relevante bewijs en verwijs je naar testoverzicht.md voor de rest.

## Welke fout kun je tonen?

- Bij een demo van de huidige skill: de derde test vond het probleem inhoudelijk, maar las bij de historische melding ook omliggende controlepunten. Leg uit waarom een juiste uitkomst nog geen volledige instructienaleving is. Anonimiseer de weergave.
- Bij uitleg van de oorspronkelijke Canvas-module: T01 verzon in de eerste versie prototype-details die niet in de input stonden. Of toon een bewaard set-v2-antwoord dat onterecht beoordelingscriteria invult. Label versie en reeks.
- Bij de catalogusmodule: B02 miste de gevraagde volumeberekening. De oorspronkelijke score bleef 4/5; een latere juiste herhaling vervangt die niet.

Toon een echt bewaard antwoord. Controleer vóór opname namen, rekeninggegevens, bedragen die vertrouwelijk zijn en andere private inhoud. Gebruik zo nodig alleen een toegestane uitsnede en leg uit dat de volledige bron privé blijft.

## Zelf invullen vóór opnemen

1. Mijn advies aan WATTZAK is …
2. De gemeten taak waarop dat advies steunt is …
3. Mijn sterkste cijfer is … op … verschillende inputs, met … runs per input.
4. Mijn zwakste cijfer/aanname is … omdat …
5. Een fout die ik werkelijk heb gezien is …; het praktische gevolg is …
6. Ik zou mijn advies veranderen als …

Oefen hardop met een klok. Pitch 2 is een video van drie minuten, in te leveren op Canvas tegen 15 december 15:00 volgens de gelezen pitchfiche. Een website of document alleen vervangt de video niet. Op 16 december volgen vragen bij de verdediging. Controleer Canvas op eventuele aanvullende docentberichten.
