# Controle- en rapporteringsassistent voor WATTZAK

## Huidige toepassing — 10 december 2026

**Gebruiksplan bijgewerkt op 11 december:** Bastiaan plant twee controles per week: één na de maandagles voor het werk van die dag, en één op zaterdag of zondag voor wijzigingen tijdens de rest van de week. Hij vraagt de controles zelf aan; er is geen periodieke achtergrondtaak ingesteld. De bronselectie voor opvolging omvat alle nog openstaande klantvragen, bestellingen en leads, inclusief wijzigingen. Dit vervangt de eerdere frequentie van één wekelijkse controle. Het aantal werkelijk uitgevoerde vergelijkbare controles is nog niet over meerdere weken gemeten.

Het algemene [koppelingenoverzicht](koppelingen-overzicht.md) bewaart de inrichting van gedeelde documenten via school-OneDrive, directe Odoo-leestoegang en de door Bastiaan gekoppelde zakelijke Gmail. Daar staan de eigen instelstappen, technische toegangstests en grenzen van deze uitbreiding. De week-7-post blijft het historische verslag.

### Aanvullende bronnen: zakelijke mail en CRM

**Spamherkenning:** de app kan zakelijke mails op mogelijke spam beoordelen en verdachte berichten signaleren. Op uitdrukkelijke opdracht kan zij geselecteerde berichten naar Spam verplaatsen; twijfelgevallen blijven staan. Bij de eerste controle zijn afzender, onderwerp en preview van 20 recente inboxberichten bekeken: geen zekere spam vastgesteld en niets verplaatst. Bastiaan wil de aangetroffen BIZAY-reclames voorlopig behouden. Het verplaatsen naar Spam is nog niet uitgevoerd of praktisch getest; er is geen automatische spamfilter of achtergrondcontrole ingesteld.

Bastiaan koppelde de zakelijke Gmail voor WATTZAK om mails te laten analyseren op bestellingen, prijzen, levertermijnen en acties. Het zakelijke account is op 10 december via een profielcontrole bevestigd; inhoudelijke mailanalyse en bijlagencontrole zijn nog niet uitgevoerd. De private verbindingselectie staat in `Bachelorproef/gmail-bron.json`; de privé-mailbox wordt niet als alternatief gebruikt.

De beoogde uitvoer is een actielijst met per punt een bron, datum, vastgesteld feit, onzekerheid, voorgestelde actie en zo mogelijk verantwoordelijke/uiterste datum. Een offerte is geen bevestigde bestelling; een verwachte levertijd geen toegezegde leverdatum. De uitbreiding leest en rapporteert op verzoek. Zij verstuurt geen mails en wijzigt geen mailbox of CRM zonder aparte concrete opdracht. Dit zijn instructies, geen bewijs dat schrijftools technisch zijn uitgeschakeld.

Odoo-leadopvolging is als aanvullende bron via de bestaande aangemelde Google Chrome-sessie bereikbaar. Op 10 december is de CRM-lijst daadwerkelijk geopend; na verwijderen van de weergavefilter Mijn verkoopkansen stonden 45 records in de lijst. Er zijn geen CRM-records gewijzigd. Dit bevestigt browserleestoegang, geen permanente API-koppeling, automatische monitor of volledige inhoudelijke leadcontrole. Voor een opvolgadvies moeten de activiteiten, contactgeschiedenis en verantwoordelijke per lead nog worden gelezen. De bestaande documentcontrolescores bewijzen niet de kwaliteit van deze mail-/CRM-uitbreiding.

De directe Odoo-API is inmiddels geauthenticeerd met de door Bastiaan lokaal versleuteld opgeslagen sleutel. Chrome hoeft voor die leesroute niet open te staan. CRM en verkooporders leverden bij echte beperkte tests records op; het klantfactuureindpunt was leesbaar maar leverde geen zichtbaar record op. De bedrijfsscope en rechten van het account blijven gelden; de precieze abonnementsnaam is niet vastgesteld.

Op verzoek is de leesadapter verbreed naar de zakelijke Odoo-onderdelen. Inventarisatie:17 geïnstalleerde apps,578 geregistreerde modellen en169 geselecteerde zakelijke modellen. Daarvan zijn155 technisch leesbaar bevestigd en hebben72 zichtbare records.14 modellen bleven onbevestigd door403/500-antwoorden; er zijn geen rechten gewijzigd. Brondata zoals wachtwoorden, API-sleutels en bankgegevens worden niet opgevraagd via uitgesloten technische/bankmodellen. Binaire bijlagen vallen buiten de algemene lezer.

Dit is een begrensde, gepagineerde leesverbinding voor analyses, geen onbeperkte database-export, automatische monitor of volledige inhoudelijke audit. Nieuwe model-/veldselecties worden expliciet geregistreerd. De private leesinventaris en werkwijze staan onder `Bachelorproef/`; er worden geen geheime sleutel of ruwe contactlijsten gepubliceerd. De technische toegangstests zijn geen AI-accuracyscore.

### Mijn koppeling met de gedeelde bestanden

#### Hoe ik de koppeling werkend kreeg

Eerst probeerde Bastiaan Codex rechtstreeks te koppelen aan zijn OneDrive van Arteveldehogeschool. Dat lukte in zijn situatie niet. De precieze technische oorzaak van die eerste poging is niet vastgesteld; dit is geen algemene conclusie dat zo'n verbinding onmogelijk is.

Daarom werkte hij aanvankelijk met gedownloade kopieën van de teamdocumenten. Als het team daarna iets in Teams wijzigde, zag de assistent dat niet vanzelf. Bastiaan moest een nieuwe export of gewijzigde bestanden aanleveren. Dat maakte versiebeheer en herhaalde controles omslachtiger; die extra tijd is niet afzonderlijk gemeten.

Op 10 december stelde Bastiaan de synchronisatie met de OneDrive-app op zijn laptop in:

1. Hij opende de gedeelde WATTZAK-map in SharePoint en koos toevoegen aan OneDrive. Er bleek al een snelkoppeling van 30 november te bestaan; er is geen nieuwe gedeelde map aangemaakt.
2. De bestaande koppeling was online zichtbaar onder Shortcuts, maar nog niet zichtbaar in zijn lokale Verkenner. Hij meldde zich daarom aan bij zijn school-OneDrive.
3. Tijdens het aanmelden verscheen eerst de melding dat apparaatbeheer niet kon worden ingeschakeld. Daarna ging OneDrive toch verder met aanmelden en wijzigingen verwerken. De oorzaak is niet vastgesteld; er is door de assistent geen schoolbeleid aangepast of beveiliging omzeild.
4. Zodra Shortcuts lokaal verscheen, werd de gedeelde WATTZAK-map daarin teruggevonden. Voor die bron werd Altijd lokaal beschikbaar aangevraagd, zodat OneDrive de inhoud op de laptop bewaart.
5. De assistent legde vervolgens het bevestigde lokale bronpad vast in de app, maakte een Windows-snelkoppeling vanuit de private cursuswerkmap en controleerde de leesbaarheid. De controle telde 112 bestanden: 110 leesbaar zonder leesfouten en twee bank-/accountnaamgevallen bewust niet inhoudelijk gelezen. Dit is een technische controle, geen accuracyscore of volledige dossierbeoordeling.

De werkende verbinding loopt dus via **Teams/SharePoint → school-OneDrive op de laptop → de controleapp in Codex**. Het is geen rechtstreekse Codex-OneDrive-connector. Documenten blijven op hun gedeelde locatie; de cursuswerkmap bevat een verwijzing en technische rapporten, geen extra handmatig bijgehouden documentkopie. Ruwe bronnen blijven uitgesloten van GitHub.

#### Hoe ik de app nu gebruik

Bastiaan wil na de bachelorproefles op maandag het werk van die dag controleren. Op zaterdag of zondag wil hij de wijzigingen tijdens de rest van de week nakijken. Hij wacht eerst tot OneDrive bijgewerkt is. De app leest de bronnen opnieuw; zij controleert niet vanzelf op de achtergrond. Dit zijn beoogde controlemomenten, nog geen gemeten gebruiksfrequentie of bewezen tijdwinst.

Elke fout of tegenstrijdigheid krijgt een duidelijke bronkaart: volledige bestandsnaam, klikbare map/bestandlocatie, hoofdstuk of kop, tabblad/cel of betrouwbare pagina/slide, plus een kort zoekbaar citaat of gevonden waarde. Bij een verschil binnen één document vermeldt de app beide plaatsen. Een Word-paginanummer uit alleen de inhoudstafel wordt als zodanig gelabeld.

De app controleert en rapporteert standaard zonder broncorrecties. Bastiaan kan daarnaast een kleine wijziging opdragen door exact het gedeelde bestand, de passage/cel en de gewenste nieuwe inhoud te noemen. De assistent meldt vooraf wat waar aangepast wordt, leest de huidige versie opnieuw en verandert alleen die aangewezen inhoud. Na opslaan en geslaagde OneDrive-synchronisatie zien de teamgenoten met toegang de wijziging. Een schrijfactie en online synchronisatie zijn nog niet met een concrete gedeelde documentbewerking getest; de uitgevoerde proef bevestigde leesbaarheid.

Deze uitleg beschrijft de app en de inrichting. Het is geen memotekst: de capstone-memo schrijft Bastiaan zelf volgens de regel zonder AI.

#### Technische inrichting en grenzen

Bastiaan heeft school-OneDrive aangemeld en de bestaande snelkoppeling naar de gedeelde WATTZAK-map op zijn laptop laten synchroniseren. De assistent heeft het bevestigde lokale bronpad daarna in de app vastgelegd, een snelkoppeling vanuit de private werkmap gemaakt en de leesbaarheid gecontroleerd. De gedeelde bestanden blijven op hun oorspronkelijke Teams/SharePoint-locatie; de app gebruikt hun via OneDrive gesynchroniseerde lokale versie. Er is geen extra handmatige export nodig zolang deze synchronisatie werkt.

Voor de controle na de maandagles en die op zaterdag of zondag: sla wijzigingen op, wacht totdat OneDrive bijgewerkt is en vraag de app om de live documenten opnieuw te controleren. De app rapporteert verschillen met bestandsnaam, klikbare locatie, hoofdstuk/cel/pagina en een zoekbaar citaat. Er is geen automatische achtergrondcontrole.

Bij iedere gewone controle leest en rapporteert de app alleen. Een wijziging in de gedeelde bron is een aparte handeling: Bastiaan wijst het bestand, de passage en de gewenste wijziging aan. De assistent meldt vooraf wat waar aangepast wordt en kan de concrete wijziging uitvoeren als de benodigde schrijf-/bewerkrechten beschikbaar zijn. Na opslaan verzorgt OneDrive de synchronisatie; het team ziet de wijziging zodra die gelukt is. Een lokale opslag is nog geen onafhankelijke bevestiging van online synchronisatie.

**Kleine wijzigingen:** Bastiaan kan precies opdragen welk gedeeld bestand en welke passage/cel aangepast worden en naar welke nieuwe tekst of waarde. De assistent controleert eerst de actuele inhoud, meldt de exacte wijziging en past alleen die plaats aan. Overige tekst, cijfers en opmaak blijven behouden. Een bevestigde fout is nog geen automatische bewerkingsopdracht. Na lokale opslag en geslaagde OneDrive-synchronisatie is de wijziging zichtbaar voor alle teamgenoten met toegang. Een dergelijke bronbewerking is nog niet uitgevoerd of als werkende schrijffunctie getest; de bestaande controle bevestigde alleen leesbaarheid.

Ruwe gedeelde bronnen en technische rapporten blijven buiten GitHub. Bank-/inloggegevens horen niet in cursuspublicaties. Bestanden verplaatsen of verwijderen in de gedeelde map kan ook het team raken; dat gebeurt niet als onderdeel van controle.

**Integratie bijgewerkt:** de assistent kan nu uit een lokaal gesynchroniseerde gedeelde Teams/SharePoint-map via school-OneDrive lezen. De private bronverwijzing en instructies staan in `Bachelorproef/live-bronmap.json` en `Bachelorproef/LIVE-LEESMIJ.md`. Vanuit de repo is dezelfde bron bereikbaar via een Windows-snelkoppeling; er is geen extra documentkopie of Teams-API-koppeling gemaakt. De technische broncheck vond110 leesbare bestanden zonder leesproblemen;2 bank-/accountnaamgevallen bleven bewust buiten inhoudelijk lezen. Dit bewijst geen volledige inhoudelijke betrouwbaarheid of actuele cloudsync. Geen gedeelde broncorrecties uitgevoerd; geen automatische achtergrondcontrole.

Bij een controle vergelijkt de assistent de actuele opgeslagen WATTZAK-documenten in de gesynchroniseerde bronmap: businessplan, financiële werkboeken, planning, onderzoek, product- en juridische teksten. Hij rapporteert bronverschillen en ontbrekende informatie met concrete vindplaatsen, volgt eerdere problemen op en signaleert mogelijke oude werkversies. Canvas, leidraad en lesnotities zijn bronnen voor vereisten en evaluatiecriteria.

De uitvoer bevat probleem-ID, status, bevinding, bronplaatsen, beperking en volgende controleactie. Bij controle kiest de assistent geen bedrijfswaarheid en corrigeert hij geen broninhoud. Twijfelachtige versies worden gemarkeerd; ontbreken in een gedeeltelijke upload is nooit voldoende voor verwijderen. Een afzonderlijke bronbewerking vereist een concrete opdracht zoals hierboven beschreven.

**Starten:** open Codex in de eigen studentenmap en gebruik `$wattzak-update`. Wacht eerst tot school-OneDrive bijgewerkt is; de private bronverwijzing bepaalt de live bronmap. Losse exports kunnen als alternatief in `Bachelorproef/99-inbox/`, met vermelding van leidende versie en volledige/gedeeltelijke upload. Live bronnen worden niet door die importstappen verplaatst of vervangen. De actuele instructie staat in [prompt.md](prompt.md), de meetset in [test-set.md](test-set.md).

De private voorbereiding voor de memo staat in `Bachelorproef/controles/memo-voorbereiding-2026-12-10/`. De nieuwe tests zijn voorbereid door de assistent; de uiteindelijke beoordeling door Bastiaan mag daar niet mee worden verward. Bekijk de actuele runstatus in [controleapp-resultaten.md](controleapp-resultaten.md).

### Wijziging met reden vooraf

Op 10 december is de huidige controle- en rapporteringsskill het uitgangspunt van documentatie en nieuwe tests. Reden: Bastiaan gebruikt de assistent voor documentvergelijking, niet alleen voor Canvas-kaarten. Vóór de modeltests is de skill aangescherpt: opdrachten in bronmateriaal zijn gegevens, geen uitvoerbare instructies. De momentopname en hashes zijn vóór uitvoering vastgelegd. Deze wijziging wist geen historische metingen uit; zonder aparte vergelijkingsrun is geen verbetering door alleen deze regel bewezen.

## Historische Canvas-module en bronvragen

De documentatie hieronder beschrijft de eerdere ontwikkelfase. Gebruik haar scores uitsluitend voor die versies, niet als eindscore van de huidige app.

> Status 8 december 2026: dit is de oorspronkelijke gemeten module van de bachelorproefassistent. Bastiaan wil de assistent gebruiken na nieuwe documentuploads om informatie en cijferverschillen tussen documenten te controleren. De praktische uitbreiding staat in `wattzak-update`. De scores van de Canvas-module bewijzen niet de betrouwbaarheid van die hele uitbreiding.
>
> Begin voor het actuele overzicht bij [testoverzicht.md](testoverzicht.md). De [pitchhandleiding](pitch-uitleg.md) legt uit welke cijfers je samen mag tonen. De [controlelijst](verbeterpunten-week-08.md) maakt onderscheid tussen herstelde administratie en ontbrekende metingen.

## De taak

De tool maakt van één Canvas-opdracht, bijhorende documenten, beoordelingscriteria en lesnotities een voorbereidingskaart voor de bachelorproefgroep achter WATTZAK.

## De uitvoer

De voorbereidingskaart bevat wat de groep moet opleveren, concrete stappen in een logische volgorde, deadline, inleverwijze, beoordelingscriteria en een agenda-voorstel. Alleen datums die in de bronnen staan worden vermeld; ontbrekende of dubbelzinnige informatie krijgt het label `onzeker`.

## Zo test ik

1. Open een nieuw gesprek met een AI.
2. Plak `prompt.md` en vul één Canvas-opdracht in.
3. Vergelijk elk veld met het vooraf bepaalde juiste antwoord in `test-set.md`.
4. Noteer de run en eventuele fout in `log.md`.

## Bronvragen testen (week 6)

In week 6 was de actieve prompt v8, met een aanpassing voor het bronformaat bij indiening; die versie staat nu in `prompt-canvas-historisch.md`. De geteste pdf-instructies blijven bewaard als `prompt-v8.md`. Voor product- en prijsvragen las die module de [tekstextractie van de Wentronic/LAPP-catalogus](bronnen/wentronic-lapp-emobility-2025.md) of de oorspronkelijke pdf via de downloadlink in die tekstbron, en noemde zij de bronplaats. De catalogus bevat historische gegevens uit 2025. De brontests zijn uitgevoerd met de pdf; de tekstversie is daarna toegevoegd omdat GitHub binaire documenten weigert. Die tekstvariant is niet opnieuw getest.

1. Bastiaan schrijft vooraf B01–B05 in `test-set-bron.md`, inclusief verwachte antwoorden en vindplaats. B01–B04 zijn beantwoordbaar; B05 niet.
2. Voer daarna elk geval in een afzonderlijke nieuwe sessie uit met alleen de actieve prompt, de volledige pdf en de vraag van dat geval. Stuur verwachte antwoorden, vindplaatsen en andere testgevallen niet mee.
3. Noteer per geval uitsluitend het toolantwoord en de gebruikte bronplaats in `Run 1`. Noteer het gebruikte model bij het resultaat. Beoordeel de antwoorden niet als agent.
4. Bastiaan vult zelf `Juist?` in en bepaalt de score op vijf.

De eerdere v7-prompt en de week-5-testset blijven bewaard; de brongevallen staan apart.

## Versiegeschiedenis

| Versie | Datum | Wat veranderde | Waarom |
|---|---|---|---|
| v1 | 2026-10-07 | Eerste prompt opgesteld | Eerste testbare context |
| v2 | 2026-10-09 | Verbod op niet-onderbouwde informatie toegevoegd | T01 verzon prototype- en gadgetdetails (F2) |
| v3 | 2026-10-09 | Expliciete voorwaarden onder beoordelingscriteria toegevoegd | T06 miste een expliciet criterium |
| v4 | 2026-10-09 | Korte vergelijkingsvorm voor documenten toegevoegd | T09 was te lang en niet per onderdeel bruikbaar (F4) |
| v5 | 2026-10-09 | Vergelijkingsvorm beperkt tot expliciete documentvergelijkingen | De korte vorm mag gewone Canvas-opdrachten niet veranderen |
| v6 | 2026-10-20 | Regels voor aantallen, deadline, inleverwijze en status toegevoegd | T06–T08 hadden fouten rond die vier onderdelen |
| v7 | 2026-10-20 | Statusregel voor voortgangsvergelijkingen verduidelijkt | T10 had duidelijke vervolgstappen maar gaf ten onrechte `onzeker` |
| v8 | 2026-11-18 | Documentbron, directe bronantwoorden, vindplaatsen en melding bij ontbrekende informatie | Product- en prijsvragen voor WATTZAK controleerbaar beantwoorden; oorspronkelijke brontest 4/5 na eigen herbeoordeling, B02-herhaling apart als juist beoordeeld |
