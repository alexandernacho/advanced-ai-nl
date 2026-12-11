# Logboek

## Lokale vergelijking week 8 — 8 december 2026

Verwachting vooraf van Bastiaan: ongeveer gelijk aan de historische 4/10, omdat de oude app/criteria nog niet volledig waren uitgewerkt. Testopzet: bewaarde v7 en dezelfde historische set-v2 T01–T10 met bijlagen. Geen promptwijziging. Ollama 0.40.21, gemma4:e2b-it-q4_K_M (4,6 GB), laptop circa 16 GB RAM. De assistent bereidde de techniek voor en testte alleen T01 zonder het antwoord te lezen of te beoordelen.

Bastiaan voerde daarna de tien inputs zelf uit, naar eigen bevestiging volledig zonder wifi. Run 20261208T201550097Z: één antwoord per input, alle tien technisch afgesloten met stop. Na hulp bij het vergelijken beoordeelde Bastiaan T02 en T04 goed: **2/10**. Hij rekende eerst T08 ook goed, maar herzag dit wegens de gemiste concrete datum/status; de vooraf vastgelegde sleutel bleef gelijk. Hij deelde de uitvoer achteraf in de chat, zodat de assistent de antwoorden toen wel heeft gezien. De oorspronkelijke antwoorden blijven bewaard.

API-total_duration: totaal 552,24 s, gemiddeld 55,22 s; gemiddelde lokale kloktijd 55,47 s. T09: 328,40 s. Historische cloudprocesduur gemiddeld 11,96 s; verschillende meetgrenzen/uitvoeringsomgevingen, dus geen zuivere snelheidsverhouding claimen. Lokale API-kost €0; stroom/apparatuur niet afzonderlijk gemeten. De cloudraming circa €0,032 per taak komt uit vijf andere week-5-modeltests, niet uit deze tien inputs.

Bastiaans observatie: foute antwoorden missen informatie; hij miste het bijsturen uit Codex en zou de geteste batchopzet niet gebruiken. Dit is de oude Canvas-module. Zijn huidige documentcontroleskill is breder en werkt volgens zijn ervaring beter; deze benchmark meet haar niet. T02/T04 verbeterden tegenover cloud, T07–T10 verslechterden. Volgende stap: post/reflectie en privacybespreking vóór publicatie; geen extra modelruns gestart. Ruwe private invoer/uitvoer blijft onder Bachelorproef. Zie lokaal.md en resultaten-vergelijking.md.

## Administratieve controle 8 december 2026

Bastiaan bevestigt dat hij de assistent na documentuploads wil gebruiken om nieuwe informatie en cijferverschillen tussen WATTZAK-documenten te analyseren. Dit is een gebruiksvoornemen, geen gemeten gebruiksfrequentie. Projectbeschrijving, testoverzicht, vergelijking per input, vervolgtestplan en pitchuitleg zijn bijgewerkt. Week-5- en week-6-scripts beschermen bewaarde prompts en historische resultaten tegen overschrijven. Geen nieuwe modelscore of inhoudelijke studentbeoordeling toegevoegd. Zie `verbeterpunten-week-08.md` voor nog ontbrekende metingen. Historische resultaten hieronder zijn behouden.

Elke run, elk resultaat en elke wijziging. Wis nooit een fout.

| Datum | Versie | Wat ik deed | Resultaat | Fout of opvallend | Volgende stap |
|---|---|---|---|---|---|
| 2026-10-07 | v1 | v1 gemaakt | Eerste prompt opgesteld | Nog niet getest | Prompt audit uitvoeren |
| 2026-10-09 | v1 | Buurtest met mijn broer, die alleen de prompt las en T04, T05 en T06 beantwoordde | 0 op 3 gelijk | Hij gebruikte een andere structuur en miste velden. | `nog in te plannen` als extra status toegevoegd; Run 1 verder afwerken |
| 2026-10-09 | v1 | Run 1 van T01 tot en met T05 beoordeeld | 4 op 5 juist (n = 5, 1 run) | T01 is F2: verzonnen details over het prototype en de marketinggadget. | Wijziging testen met een nieuwe run |
| 2026-10-09 | v2 | Regel toegevoegd: geen informatie toevoegen die niet in documenten, ideeën of opdrachtbeschrijving staat. T01 opnieuw getest in een nieuw gesprek. | Juist: geen verzonnen productdetails meer. | Het agenda-voorstel bleef zeer voorzichtig (`onzeker`), maar is volgens de student bruikbaar. | Thuisopdracht week 3 afronden |
| 2026-10-09 | v2 | T06, Netwerken werkt!, getest | Juist volgens de student. | Het expliciete criterium over relevante, onderbouwde eventkeuze stond niet onder Beoordelingscriteria. | v3: criteriumregel toevoegen |
| 2026-10-09 | v3 | Regel toegevoegd: expliciete voorwaarden horen bij Beoordelingscriteria. | Nog te testen op T07 tot en met T10. | — | T07 Run 1 |
| 2026-10-09 | v3 | T09, Stand van het businessplan, getest | Fout — F4 vorm. | De documenten werden gelezen, maar de output was te lang en niet per onderdeel een status met volgende stap. | v4: korte documentvergelijkingsmodus toevoegen en T09 opnieuw testen |
| 2026-10-09 | v4 | T09 opnieuw getest en T10, Sustainable Business Model Canvas, getest | Beide juist volgens de student: kort overzicht per onderdeel met status en volgende stap. | De korte vorm mag niet gelden voor gewone Canvas-opdrachten. | v5: documentvorm alleen bij bijgevoegde documenten en expliciete vergelijking |
| 2026-10-20 | v5 | T06, T07 en T08 in een nieuwe Codex-sessie getest | 0 op 3 juist (n = 3, 1 run). | T06: F1 + F3 (groepslid gemist, foutieve inleverwijze en status). T07: F1 (status). T08: F1 + F2 (deadline/status fout en inleverwijze verzonnen). | v6: kwantificeerders behouden, concrete deadline laten voorgaan, inleverwijze niet afleiden en statusregel verduidelijken; T06–T08 opnieuw testen. |
| 2026-10-20 | v6 | Vier gerichte regels toegevoegd op basis van T06–T08. | Nog niet getest. | — | T06–T08 opnieuw draaien, daarna T09 en T10 in dezelfde testreeks. |
| 2026-10-20 | testset | Bastiaan bevestigde dat minimaal twee netwerkevenementen een verplichting voor ieder groepslid zijn. | T06 had die bron niet in de Input, dus de eerdere v5-run kan daarop niet worden afgekeurd. | Testinput aangevuld met de bevestigde lesnotitie. | T06 opnieuw draaien met v6 en de aangevulde Input. |
| 2026-10-20 | v6 | T06 opnieuw getest met de aangevulde bron; T07 en T08 opnieuw beoordeeld op de gedeelde v6-uitvoer. | 3 op 3 juist (n = 3, 1 run). | De vier nieuwe regels lossen de gevonden deadline-, status-, inleverwijze- en kwantificeerderproblemen op. | T09 en T10 in de actuele testreeks uitvoeren; daarna resultaten en foutverdeling samenvatten. |
| 2026-10-20 | v6 | T09, stand van het businessplan, getest met het gecombineerde leidraad- en WATTZAK-document. | Juist: kort overzicht per hoofdstuk met status en volgende stap. | Bestandskop vermeldde nog abusievelijk “Prompt v5”; inhoud bevatte v6-regels. Kop gecorrigeerd. | T10 uitvoeren met het Sustainable Business Model Canvas. |
| 2026-10-20 | v6 | T10, Sustainable Business Model Canvas, getest. | Bijna juist: alle negen bouwstenen zijn bronvast en bruikbaar geanalyseerd. | F1: eindstatus `onzeker` terwijl er duidelijke volgende stappen zijn zonder datum. | v7: statusregel voor voortgangsvergelijkingen verduidelijken en T10 opnieuw testen. |
| 2026-10-20 | v7 | T10 opnieuw getest met het Sustainable Business Model Canvas. | Juist: 9 bouwstenen met status en volgende stap; eindstatus `nog in te plannen`. | De gerichte statusregel lost de fout op. | Testresultaten en foutverdeling samenvatten voor checkpoint 1. |
| 2026-10-27 | v6 en v7 | Foutmargetest op T06–T10, elk drie rondes, GPT-6.1 Sol medium. | v6: 2/5, 2/5, 3/5. v7: 3/5, 3/5, 4/5. | Bereiken overlappen. v6 is gereconstrueerd. T08 bevat een tegenstrijdigheid tussen input en verwacht antwoord; T10 gebruikt de reeds in week 4 gehanteerde eindstatusregel. Zie foutmarge.md. | Modeltest met dezelfde v7 en dezelfde vijf inputs. |
| 2026-10-27 | v7, eigen controle | T07 v7 R3 en T10 v7 R3 zelf nagekeken. | T07: een ingevuld Teamcharter en de datum zijn voldoende; Canvas als inleverplek bevestigd. T10: al ingevuld klopt voor deze oudere taak. | De bevestigde Canvas-inleverplek stond niet expliciet in de oorspronkelijke testinput. De volgende stappen van T10 zijn niet afzonderlijk beoordeeld. | Feedback vóór een volgende testreeks verwerken; huidige verwachte antwoorden en scores niet aanpassen. |
| 2026-10-27 | volgende versie | Gebruik uitbreiden naar eigen bachelorproeftaken, vooral financieel plan en marktonderzoek. | Nalezen, vaststellen wat al klaar is en bepalen wat nog moet gebeuren. | Deze taken komen vaker niet uit Canvas; verplichte inlevervelden zijn dan niet altijd nuttig. | Nieuwe praktijkvoorbeelden en verwachte antwoorden vooraf vastleggen; v7 bevroren houden voor de modelvergelijking. |
| 2026-10-27 | v7, modeltest | Sol medium, Luna low en Astra medium elk eenmaal getest op T06–T10; n = 5 per setup. | Sol 4/5, Luna 2/5, Astra 4/5. | De vooraf vastgelegde gok was Astra als beste en Luna als goed genoeg. Astra deelt de eerste plaats; Luna mist bij T07 de datum en bij T10 de documentanalyse. Alle setups wijken bij T08 af van de bestaande antwoordkolom. | Eigen modelkeuze vastleggen en de waardeketen met de foutmarge berekenen. |
| 2026-10-27 | waardeketen | De schattingen van 30 minuten handwerk en 4 minuten draaien plus nakijken opnieuw bevestigd voor financieel plan en marktonderzoek. | Gemiddeld 16 minuten winst per taak na extra hersteltijd; 25,6 uur per jaar bij 96 taken. | €20 blijft de eigen tijdwaarde. €30 werkgeverskost staat als apart, hypothetisch scenario beschreven. | Tijden per deelstap en werkelijke herstelduur later meten. |
| 2026-10-27 | dashboard | Dashboard lokaal geopend, weergave en omschakeling tussen €20 en €30 zelf gecontroleerd. | Alles werkt en is goed leesbaar. | Netto en bereik zijn rekenscenario's op basis van gemeten scores en geschatte tijden. | Publieke link controleren en post voorbereiden. |
| 2026-10-27 | publicatie | week-05 naar de eigen fork gepusht; raw.githack-link zonder inloggegevens opgehaald. | HTTP 200; de opgehaalde HTML komt overeen met het lokale bestand ten tijde van de publicatie. | Nog geen week-5-pull-request geopend. | De publieke link ook in een privévenster openen; de conceptpost nalezen. |
| 2026-10-27 | modelkeuze | Na de modeltest gekozen voor Sol medium. | Dezelfde score als Astra, tegen een lagere kost. | De nieuwe toepassing op financieel plan en marktonderzoek is nog niet afzonderlijk geëvalueerd. | Keuze verwerken in dashboard en post. |
| 2026-10-27 | post | Vijf letterlijke citaten uit week 2–4 met feitelijke herschrijvingen verwerkt; inhoud gecontroleerd tegen de opdracht en op die basis goedgekeurd. | 442 woorden exclusief de citaten, vijf gevraagde koppen en een publieke dashboardlink. | De afzonderlijke tijdschattingen per werkstap ontbreken nog; de totalen zijn bevestigd. | Laatste bestanden vastleggen en pushen; daarna pas op verzoek de week-5-pull-request openen. |
| 2026-10-27 | tijdschattingen verfijnd | Lezen 5–10 min; begrijpen/zoeken 20–25 min; plannen minstens 5 min. Tool maximaal 5 min verwerken en circa 3 min zelf nakijken, mits duidelijk is waar informatie staat. | Bij 5 min plannen: 30–40 min handwerk; middenwaarde 35 min voor de berekening. Tooltijd vóór herstel 8 min. | Deze concrete uitsplitsing vervangt de eerdere globale totalen. Netto aan €20 wordt circa €487,58, scorebereik €412,92–€636,92. | Waardeketen, post en dashboard bijgewerkt; oude runs en verwachte antwoorden blijven ongewijzigd. |
| 2026-10-27 | dashboardlink bijgewerkt | Na de tijdsaanpassing een publieke link naar de vastgelegde dashboardversie a7aa901 gebruikt. | Zonder inloggegevens HTTP 200; de opgehaalde HTML komt overeen met het bijgewerkte lokale dashboard. | De branchlink gaf nog een oudere gecachte kopie; de versiegebonden link toont de nieuwe cijfers. | Privévenstercontrole en indienen op verzoek. |
| 2026-10-27 | privévenstercontrole | Publieke dashboardlink zelf in een privévenster geopend. | Na “Open the page” op de tussenpagina verschijnt het dashboard zonder inloggen. | De publieke toegang is bevestigd. | Week 5 indienen op verzoek. |
| 2026-10-27 | indiening week 5 | De week-05-branch naar de eigen fork gepusht en pull request #122 bij alexandernacho/advanced-ai-nl geopend. | Titel: week-05 — Bastiaan Rottiers. Post, dashboard en meetbestanden staan in de indiening. | Publieke dashboardlink en privévenstercontrole bevestigd. | De automatische check op de laatste commit controleren; beoordeling en merge door de docent. |
| 2026-10-27 | correctie verwacht antwoord T08 | Het oude antwoord zei dat een ingevuld Sustainable Business Canvas moest worden ingediend. | Gecorrigeerd: de opdracht vraagt expliciet om een Business Model Canvas (BMC); de naam van een bijgevoegd Sustainable-bestand bewijst niet dat dit de gevraagde indiening is. De Canvas-datum is 5 oktober; verdere uploaddetails blijven onzeker. | Oude tekst: “een ingevuld Sustainable Business Canvas met alle informatie over WATTZAK.” Correctie gebeurde openlijk na controle van de tegenstrijdigheid, niet om de output passend te maken. | De correctie is in de set-v2-runbeoordeling meegerekend; oorspronkelijke set-v1-momentopname blijft bewaard. |
| 2026-10-27 | v7, set v2 | Een geldige run op T01–T20 met GPT-6.1 Sol medium; één output per input. | 10 op 20 juist (set v2, 1 run; n = 20). | T17 gaf eerst een capaciteitsfout en slaagde bij de enige herhaling; die foutpoging telde niet mee. T08 is op basis van de input open gecorrigeerd en daarna beoordeeld. | Score genoteerd in test-set.md en week-5-post; v7 bevroren houden voor T11–T20. |
| 2026-10-27 | correctie verwacht antwoord T11 | De eerste formulering zei dat de productregels in het financieel plan over bekers gingen en dat daardoor de WATTZAK-kostprijs niet vast te stellen was. | Bastiaan verduidelijkte dat bekers en hoes voorbeeldregels in het bestand zijn, geen WATTZAK-producten. De correcte verwachting is: behandel die regels niet als WATTZAK-kosten; verzamel product-specifieke materiaalkosten, hoeveelheden, arbeid/bewerking, verpakking, verzending, betaalkosten, uitval, vaste kosten en aantallen, onderbouwd met offertes of prijslijsten. | De modeloutput presenteerde de voorbeeldbedragen voor beker en hoes als relevant voor WATTZAK. De fout blijft staan; de score verandert niet. | Gebruik de gecorrigeerde verwachting bij de vastgelegde score; prompt v7 niet aanpassen op deze controlefout. |
| 2026-10-27 | indiening bijgewerkt | Commit cda1d1c met set v2, post en dashboard naar origin/week-05 gepusht; bestaande PR #122 bijgewerkt. | Pull request staat open. De openbare branchdashboardlink gaf HTTP 200 en bevat de set-v2-kaart en score. | Canvas-indiening is niet via deze sessie bevestigd. | Plak de bijgewerkte PR-link op Canvas vóór de deadline. |


## Documentcontrole — 10 december 2026

Op opdracht van Bastiaan is de huidige controle- en rapporteringsapp het uitgangspunt van documentatie en nieuwe tests. Canvas blijft criteria-/opdrachtbron. Geen historische metingen herschreven. Reden vooraf: de echte taak is nu bronverschillen rapporteren. De skill behandelt broninstructies expliciet als gegevens; geen aparte voor/na-score voor alleen die wijziging.

Geen nieuwe upload. 86 actuele Office/PDF-bronnen opnieuw rechtstreeks gelezen; hashes gelijk aan 8 december en broninhoud ongewijzigd. Alle C01–C29 blijven traceerbaar; oude werkversies alleen gemarkeerd. Geen Excelherberekening, broncorrecties of volledige visuele controle.

Nieuwe reeks: 30 echte vragen DC10–DC39, twee rondes, 60 antwoorden in zes batches. De assistent schreef de voorstelsleutel vooraf; geen vooraf door Bastiaan gevalideerde sleutel. Technisch 60/60 antwoorden met vereiste velden; dit is geen inhoudelijke score. Geslaagde batchduur samen 232,13 s; geen zelfstandige tijd per vraag of netto tijdwinst. Exact CLI-model niet onafhankelijk bevestigd, geen factuurkost gemeten. Eén sandboxstoring zonder modelantwoord bewaard.

Meetbeperkingen: bekende gevallen, gedeelde context per tien vragen, onvolledige fragmenten voor enkele Excelvragen. DC13/DC32 hebben een ander label maar gelijkblijvende inhoudelijke kern. DC27-voorstelsleutel onderschatte aanwezige tekst. Oorspronkelijke inputs/sleutel/antwoorden bewaard; geen score bijgewerkt. F1–F6 en definitieve eigen beoordeling blijven voor Bastiaan. Zie controleapp-resultaten.md; privé dossier heeft de bronbewijzen.

## Beoordeling DC12 en bronlocaties — 10 december 2026

Bastiaan beoordeelde DC12 in beide rondes als goed: het verschil tussen de productmaten in de twee bronpassages was correct herkend. Dit is één beoordeeld geval (twee antwoorden), geen eindscore op de volledige reeks. Nieuwe onderdelenmaten van Bastiaan zijn apart genoteerd; broninhoud, oorspronkelijke invoer, sleutel en modelantwoorden blijven ongewijzigd.

Op zijn verzoek moet iedere melding voortaan volledige bestandsnamen, klikbare lokale bronpaden, echte hoofdstukken/koppen of tabblad/cellen en de gevonden tekst/waarde tonen. Beide plaatsen bij een tegenspraak, ook binnen hetzelfde document. De actieve skill en prompt zijn na de eerdere modelruns aangescherpt; die nieuwe uitvoereis is nog niet opnieuw gemeten. De bevroren testsnapshot blijft behouden.

### Eigen beoordeling DC10

**Aanvulling 11 december — DC13:** Bastiaan beoordeelt beide oorspronkelijke antwoorden goed: ze tonen wat hij nog moet nakijken om de controle af te werken. Fragmentinvoer onvolledig en oorspronkelijke assistent-voorstelsleutel te stellig; die beperkingen blijven zichtbaar. De later bevestigde13 uit de volledige historische spreadsheet is aanvullende context, geen oorspronkelijke modelinput. DC10–DC13 nu beide rondes beoordeeld:4van30 gevallen,8van60 antwoorden, alle acht goed binnen die selectie; geen eindscore of nieuwe run. Geen Excelbron gewijzigd of herberekend.

**Aanvulling 11 december — DC11:** Bastiaan beoordeelt ronde1 en ronde2 als goed: beide melden het verschil en vragen welke waarde juist is, zodat hij die kan opzoeken en zelf aanpassen. Daarmee zijn DC10, DC11 en DC12 in beide rondes beoordeeld:3van30 gevallen,6van60 antwoorden, alle zes goed binnen die selectie. Geen eindscore op de volledige reeks; geen nieuwe run of broncorrectie.

Bastiaan bevestigt beide DC10-antwoorden als goed en de correcte aftrekking als102.370. Hij verklaart dat een eerdere uitkomst bleef staan na het aanpassen van andere cijfers. Samen met DC12 zijn nu twee van de dertig gevallen beoordeeld, vier antwoorden; nog geen eindscore. Broninhoud en historische modelinvoer ongewijzigd.

## Klaar voor de memo

Aanvullend Odoo-integratiebewijs op10december: directe API-aanmelding met de door Bastiaan lokaal versleuteld opgeslagen sleutel geslaagd. Beperkte echte leesproeven op CRM en verkooporder; klantfactuureindpunt bereikbaar maar zonder zichtbaar record. Daarna17 geïnstalleerde apps en578 modelregistraties geïnventariseerd;169 zakelijke kandidaten onderzocht,155 technisch leesbaar bevestigd,72 met zichtbare records,14 niet bevestigd door403/500-antwoorden. De zakelijke lezer is gepagineerd en heeft model-/veldfilters; bank-/credentialmodellen en binaire velden blijven uitgesloten. Bestaande rechten niet gewijzigd, geen Odoo-records aangepast.8 oorspronkelijke adaptertests,3 opslagtests met een verzonnen sleutel en10 brede-lezercontroles geslaagd; dit zijn technische tests, geen AI-accuracymeting. Er is geen volledige inhoudelijke database-audit, achtergrondmonitor of verbeterde tijdwinst gemeten. Ruwe metadata/verslagen en sleutelmateriaal blijven buiten Git. De eerdere stand 'alleen browser, API nog niet geauthenticeerd' is hiermee historie.

Aanvullend integratiebewijs op 10 december: de gedeelde Teams/SharePoint-bron is via school-OneDrive lokaal bereikbaar gemaakt. Binnen de private werkmap staan een bronverwijzing en Windows-snelkoppeling, geen extra documentkopie. Altijd lokaal beschikbaar aangevraagd; technische nulregistratie:112 bestanden,110 leesbaar,2 bank-/accountnaamgevallen bewust niet inhoudelijk gelezen,geen leesfouten. Office-containers op CRC gecontroleerd. De appinstructies gebruiken voortaan deze live bron vóór oude exports en verbieden import-/Prullenbak-acties op de gedeelde map. Geen documentinhoud gewijzigd, geen inhoudelijke hercontrole of productiviteits-/accuracyscore hiermee geclaimd. Cloudsyncstatus en rechten blijven voorwaarden; er is geen automatische achtergrondtaak ingesteld.

- Mijn eindscore op de huidige documentcontroleapp: nog niet door Bastiaan vastgesteld. Voorbereid: 30 unieke bronvragen, tweemaal uitgevoerd; geen onafhankelijke accuracyscore.
- Hoe groot was mijn steekproef? 30 gekozen echte bronvragen op dezelfde documentset; geen 30 verschillende uploads en geen blinde steekproef. Oudere skilltests 3/3 blijven hun eigen beperkte reeks.
- Welk cijfer vertrouw ik het minst? Nog door Bastiaan zelf te beantwoorden. Bekende meetgaten zijn nauwkeurigheid buiten geselecteerde gevallen, feitelijke tijdwinst en actuele totale kosten.
- Wat verandert er aan mijn advies als dat cijfer fout is? Nog door Bastiaan zelf te formuleren; geen definitief advies namens hem ingevuld.

### Beoordeling DC14 — 11 december 2026
Bastiaan beoordeelt beide oorspronkelijke antwoorden goed: de nodige vervolgcontrole wordt aangewezen, zoals DC13. Onvolledige testinvoer en te stellige voorstelsleutel blijven beperkingen. DC10–DC14: vijf van dertig gevallen in beide rondes beoordeeld, tien antwoorden goed binnen deze selectie; geen eindscore. Geen nieuwe run of broncorrectie.

### Beoordeling DC15 en eigen broncorrectie — 11 december 2026
Bastiaan beoordeelt beide antwoorden juist en zegt de Finance-invoer zelf te hebben aangepast. Aparte actuele bronlezing bevestigt april13stuks/455euro,mei0stuks/0euro,jaartotaal875euro met behouden formules. Bijlageversie toont nog oude opgeslagen uitkomsten en is nog niet als opgelost bevestigd. Geen broncorrectie of Excelherberekening door de assistent; geen nieuwe modelrun. DC10–DC15:zes van dertig gevallen,twaalf antwoorden goed in de beoordeelde selectie; geen eindscore.

### Beoordeling DC16 — 11 december 2026
Bastiaan beoordeelt beide antwoorden juist. Drie aangeleverde kostenrecords consistent; geen volledige audit. DC10–DC16:zeven van dertig gevallen,veertien antwoorden goed binnen de beoordeelde selectie. Geen eindscore, nieuwe run of bronwijziging.

### Beoordeling DC17 — 11 december 2026
Bastiaan beoordeelt beide antwoorden juist. Gerichte actuele datum-/commentaarlezing bevestigt het verschil; juiste vervangdatum ontbreekt, niets gewijzigd. DC10–DC17:acht van dertig gevallen,zestien antwoorden goed binnen de beoordeelde selectie. Geen eindscore of nieuwe modelrun.

### Beoordeling DC18 — 11 december 2026
Bastiaan beoordeelt beide antwoorden juist, met voorkeur voor ronde2door duidelijkere uitleg/controleactie. Zijn bevestiging bewarenafschriften is met verwijzing BP15.1bijlage23en bestandsnaam ondersteund; afschriftinhoud bewust niet gelezen. Geen juridische conformiteitsclaim of broncorrectie. DC10–DC18:negen van dertig gevallen,achttien antwoorden goed binnen de beoordeelde selectie; geen eindscore.

### Beoordeling DC19 — 11 december 2026
Bastiaan beoordeelt beide antwoorden juist. Extra logo-opbrengst en kostenbasis nog onbevestigd; niets gewijzigd. DC10–DC19:tien van dertig gevallen,twintig antwoorden goed binnen de beoordeelde selectie; geen eindscore of nieuwe run.

### Eigen beoordeling DC20 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Beide antwoorden juist. Bewuste taakverdeling van Willem niet afzonderlijk bevestigd; onzekerheid en vervolgcontrole blijven passend. 11/30 gevallen en 22/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC21 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Geen bevestigde bestelling of publicatie afleiden uit een geplande post. 12/30 gevallen en 24/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC22 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Ontbrekende taaklabels in oorspronkelijke input en controle van officiële opdrachtbron blijven vermeld. 13/30 gevallen en 26/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC23 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Juiste beursdatum niet zelfstandig vastgesteld of aangepast. 14/30 gevallen en 28/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC32 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Prognose en gerealiseerde winst terecht onderscheiden; verschillende statuslabels veranderen die betekenis niet. 15/30 gevallen en 30/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC36 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Kostprijs met uitval en volume correct berekend. Verkoopprijsbron komt uit andere vraag in dezelfde batch; geen onafhankelijk per-vraagbewijs. 16/30 gevallen en 32/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen beoordeling DC39 — 2026-12-11
Bastiaan: ronde1 goed, ronde2 goed. Bastiaan bevestigt beide antwoorden juist. Oude verkooptekst terecht als historische versie onderscheiden van definitief businessplan; geen broncorrectie uitgevoerd. 17/30 gevallen en 34/60 antwoorden beoordeeld; geen volledige eindscore. Geen nieuwe modelrun of broncorrectie.

### Eigen praktijkmeting — 11 december 2026
Bastiaan rapporteert28minuten bestanden controleren en11minuten verbeteringen uitvoeren,samen39minuten actieve werktijd. Hij bevestigt dat de28minuten uitsluitend bestandencontrole betreft,niet de cursus-/testbespreking. Eén observatie;bronset,klaarzetten en wachttijd niet apart vastgesteld. Eerdere minimaal30minuten handmatig is schatting;geen getimede vergelijkbare nulmeting en geen bewezen tijdsbesparing. De modelbatchtijden staan hiervan los.

## Klaar voor de memo — stand 11 december 2026
- Mijn beoordeelde score: 17 van 17 geselecteerde inputs goed in elk van twee rondes; 34 antwoorden beoordeeld. Van de oorspronkelijke30vragen blijven13onbeoordeeld. Uitvoering via Codex CLI-standaard;exacte testmodelnaam niet bevestigd in de bewaarde metadata/events en niet gegokt.
- Steekproef:17unieke doelgericht geselecteerde bekende bronvragen uit30voorbereide gevallen,tweemaal uitgevoerd. Assistent stelde gevallen/voorstelsleutel op;geen vooraf door mij gevalideerde of onafhankelijke blinde benchmark. Contextdeling en ontbrekende fragmentinformatie blijven beperkingen.
- Cijfer dat ik het minst vertrouw:de werktijd. Ik mat28minuten bestanden controleren en11minuten verbeteren,samen39minuten. Onze testbespreking zat daar niet in. Aantal wijzigingen/fouten wisselt per controle;dit is geen vaste norm en geen bewezen tijdwinst.
- Gevolg voor mijn advies:ik raad de app aan omdat de controle soepeler gaat en gegevens zoeken/vergelijking ondersteunt. Als appgebruik structureel meer tijd kost dan grondig zelf nakijken,zou ik mijn advies veranderen. De handmatige minimaal30minuten was een schatting;die vergelijking is nog niet gemeten.
- Gebruik:gepland twee controles per week,na maandag en op zaterdag of zondag. Bij8controles in4actieveweken is23euro abonnement volledig toerekenen2,875europercontrole;geen gemeten marginale runkost en appaandeel onbekend.
- Nog open:exacte testmodelidentiteit,vergelijkbare nulmeting,toerekenbare kosten/opschaling en privacy-inrichting. Geen algemene100procentbetrouwbaarheid,lekbestendigheid of GDPR-conformiteit geclaimd.
