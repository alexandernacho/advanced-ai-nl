# Build-checkpoint 2 — cloud tegenover lokaal

## Verwachting vooraf — 8 december 2026

Bastiaan verwacht ongeveer dezelfde score als de eerdere cloudrun: **ongeveer 4/10**.

Zijn eigen uitleg vóór de lokale test:

> ik denk ongeveer gelijk, omdat de oude app nog niet helemaal was uitgewerkt en ondertussen heel wat is vooruitgegaan, toen waren niet alle criteria goed uitgewerkt

Toelichting bij de meetopzet: deze vergelijking gebruikt de bewaarde **v7**, niet de later verbeterde documentcontroleskill. De oude prompt en de bestaande antwoordsleutel blijven gelijk. De verbeteringen aan de huidige toepassing worden dus niet in deze lokale score gemeten. Bij de historische test bestaat spanning tussen de brede instructie over beoordelingscriteria en de antwoordsleutel; die beperking blijft zichtbaar.

## Offline chatobservatie van Bastiaan

Bastiaan stelde zonder internet de vraag “Wat is het nieuws van vandaag?” aan het lokale model. Het antwoord meldde geen toegang tot realtime nieuwsfeeds te hebben en geen specifiek nieuws van vandaag te kunnen geven. Het verwees naar nieuwswebsites/apps voor actuele informatie. Bij dezelfde poging in ChatGPT met wifi uit bleef de pagina laden; Bastiaan kon niet typen of een bericht versturen. Dit beschrijft zijn eigen waarneming, geen algemene claim over alle ChatGPT-omgevingen.

Dit staat los van de T01–T10-score. In de eerder gedeelde losse WATTZAK-chat gaf het lokale model algemene kostencategorieën en meldde het niet te weten wat WATTZAK precies was; in die chat waren de bedrijfsdocumenten nog niet meegegeven.

## Vergelijkingstabel

| Onderdeel | Cloudbaseline | Lokale run |
|---|---|---|
| Taak | Canvas-opdrachten structureren en documentstatus analyseren | Dezelfde taak |
| Prompt | Bewaarde v7 | Dezelfde v7 |
| Inputs | Set v2, T01–T10, met historische bijlagen | Dezelfde volledige modelinvoer |
| Model | GPT-6.1 Sol, medium | gemma4:e2b-it-q4_K_M |
| RAM laptop | Niet van toepassing op cloudserver | 16.368.726.016 bytes, circa 16 GB (15,24 GiB), uitgelezen op 8 december |
| Score T01–T10 | **4/10**, één geldige output per input | **2/10**, alleen T02 en T04 goed volgens Bastiaan |
| Kost per input | Historisch circa €0,032 zonder cache, gemiddeld over vijf andere week-5-modeltests; geen afzonderlijke kostmeting van deze tien inputs | Geen API-kost; stroom en apparatuur niet afzonderlijk gemeten |
| Tijd per input | Gemiddeld 11,96 s; min 7,40 s, max 20,61 s, n = 10, uit historische procesmetadata | Gemiddeld 55,22 s API-total_duration; 55,47 s kloktijd; samen 552,24 s API-tijd. T09: 328,40 s |
| Falen | T01–T06 fout, vooral beoordelingscriteria; T07–T10 juist, met open correctie van T08-sleutel | Bastiaan: de foute antwoorden missen informatie. Ook datums/statussen en de gevraagde documentanalyse ontbreken bij verschillende gevallen |
| Dataverwerking | Cloudmodel | Alleen localhost; Bastiaan bevestigt dat de volledige run zonder wifi gebeurde |

De volledige historische set-v2-run T01–T20 scoorde 10/20. Die score met twintig inputs is niet de noemer van deze vergelijking. De volledige eerdere resultaten staan in [resultaten-vergelijking.md](resultaten-vergelijking.md).

## Zo start je de run

Installatie en technische proef zijn afgerond. Open een gewone PowerShell-terminal in je eigen studentenmap, zet wifi uit en trek een eventuele netwerkkabel uit. Voer uit:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build\lokaal-run.ps1
```

`ExecutionPolicy Bypass` geldt alleen voor dat proces; het wijzigt de blijvende Windows-instelling niet. Dit is nodig omdat deze laptop scripts standaard blokkeert. Het script gebruikt uitsluitend `http://localhost:11434/api/generate`; het downloadt of installeert niets.

De volledige T01–T10-run wordt door Bastiaan uitgevoerd zonder internet. De assistent test uitsluitend T01 via `-Smoke`, leest de modelantwoorden niet en beoordeelt niets. De technische proef staat los van de tien beoordeelde antwoorden.

Vooraf offline chatten:

```powershell
ollama run gemma4:e2b-it-q4_K_M
```

Vraag iets over WATTZAK en “Wat is het nieuws van vandaag?”. Stop met `/bye`. Probeer dezelfde vraag in je gewone cloudchat terwijl internet uit staat en noteer zelf wat er gebeurt.

## Bronnen, instellingen en privacy

`lokaal-inputs.json` bevat de tien vooraf vastgelegde verwachte antwoorden en per geval de volledige modeltekst. Het script neemt uitsluitend de modeltekst op in de aanvraag. T09/T10 hebben voor publicatie een achteraf geanonimiseerde tekstkopie: namen, adres en e-mailadressen zijn vervangen. Deze historische invoer bevat geen bedrijfsbedragen of bankrekeningnummers. De oorspronkelijke invoer staat privé onder `Bachelorproef/controles/week-08-lokaal/`, buiten Git. Zowel de originele als de gepubliceerde tekst heeft een eigen SHA-256-hash.

T09 bevat circa 67.000 tekens inclusief prompt en bronnen. De ingestelde context is 32.768 tokens; de uitvoerlimiet is 4.096 tokens. Het script gebruikt `stream: false` en `think: false`, zonder de inhoud van v7 te wijzigen. Het lokale model heeft een andere uitvoeringsomgeving en chattemplate dan de historische Codex-cloudrun. Identieke aangeleverde tekst maakt de volledige systeemcontext dus niet identiek.

De ruwe originelen blijven privé. In de openbare tabel staan nu ook de volledige, gecontroleerde T09/T10-modelantwoorden: die bevatten geen bedrijfsbedragen of inloggegevens. De openbare invoer bevat alleen geanonimiseerde historische documenttekst, geen actuele dossierdocumenten.

Bastiaan gaf na de privacybespreking toestemming om alles in te dienen zolang bedrijfsfinanciële gegevens en inloggegevens ontbreken. Modelkosten en meetcijfers voor de cursus zijn apart van bedrijfsfinanciën gehouden. Bankgegevens, actuele financiële werkboeken en accountdocumenten blijven buiten Git.

De score **2/10** hoort bij de originele historische invoer die Bastiaan draaide, niet bij een nieuwe run op de geanonimiseerde publicatiekopie. Er is niet opnieuw getest. Het script kiest de oorspronkelijke private tekst wanneer die lokaal aanwezig is en verifieert de originele hash. Zonder die bestanden gebruikt het de volledige geanonimiseerde tekst uit de JSON en registreert die andere invoerversie expliciet. De promptinstructies zelf blijven v7; alleen de documentkopie voor publicatie is aangepast.

Oudere lokale runs blijven bewaard. Een herhaling krijgt een nieuwe datumcode; een technische fout wordt apart opgeslagen. De resultaten worden niet automatisch goed/fout verklaard. `done_reason: length` betekent dat de uitvoerlimiet werd bereikt en moet bij de beoordeling worden vermeld.

De cloudtijd is de verstreken duur van een afzonderlijk Codex-proces. De lokale `total_duration` is de door Ollama gerapporteerde tijd; het script bewaart daarom ook de lokale kloktijd. Gebruik die kloktijd voor een voorzichtigere tijdvergelijking. De oorspronkelijke cloudprocessen liepen deels parallel, terwijl deze lokale run na elkaar loopt.

Documentatie geraadpleegd op 8 december 2026: [quickstart](https://docs.ollama.com/quickstart.md), [hardware](https://docs.ollama.com/gpu.md), [generate API](https://docs.ollama.com/api/generate.md), [gekozen model en downloadgrootte](https://ollama.com/library/gemma4:e2b-it-q4_K_M).

## Resultaten

De technische proef op uitsluitend T01 is geslaagd: Ollama retourneerde `done=True`, `done_reason=stop`, 2.173 inputtokens en `total_duration` circa **61,96 seconden**. Het modelantwoord is privé opgeslagen, niet getoond aan de assistent, niet gelezen en niet beoordeeld. Dit is geen inhoudelijke score en telt niet mee als de volledige offline testreeks. T02–T10 zijn niet door de assistent uitgevoerd.

Ollama-versie: 0.40.21. Modeldownload voltooid: `gemma4:e2b-it-q4_K_M`, ID `b37049369adf`, getoonde grootte 4,6 GB. Dit ligt onder een derde van het gemeten RAM (circa 5,46 GB). De modelmetadata tijdens de proef vermeldde context 32.768 en geen VRAM-gebruik; dit is geen piekmeting van het totale geheugen bij alle tien inputs.

De volledige offline run is door Bastiaan uitgevoerd: run `20261208T201550097Z`. Hij bevestigt dat alles zonder wifi gebeurde. Zijn definitieve beoordeling is **2/10**, alleen T02/T04 goed. Hij rekende eerst ook T08 goed, maar herzag dit na bespreking van de ontbrekende datum/status. De antwoordsleutel bleef ongewijzigd. De beoordelingskolommen zijn op zijn aanwijzing ingevuld; de antwoorden zijn niet aangepast. Achteraf heeft Bastiaan de antwoorden in de chat gedeeld en hulp gevraagd bij de vergelijking. De assistent heeft deze antwoorden dus na de run wel gezien; de eindbeoordeling kwam van Bastiaan.

## Betekenis voor de huidige toepassing

Bastiaan benadrukt dat zijn huidige WATTZAK-assistent veel verder ontwikkeld is, breder werkt dan de Canvas-cursus en volgens zijn ervaring beter werkt. In de oude opzet was niet alle aanvullende uitleg uit de les vastgelegd. Deze vergelijking houdt de oude v7 en historische invoer vast om de modeluitkomsten vergelijkbaar te houden. Ze meet **niet** de kwaliteit van de nieuwe documentcontroleskill en bewijst niet dat die nieuwe toepassing lokaal onbruikbaar zou zijn.

Als een antwoordsleutel uitleg vereist die niet in de modelinvoer staat, is dat een beperking van de testopzet. Niet iedere gevonden fout is daarmee verklaard: bij T07/T08 stond de gemiste concrete datum wel in de invoer. De extra praktijkervaring en de drie gerichte skilltests blijven apart van deze historische benchmark.

Bastiaan zou deze geteste lokale opzet niet gebruiken: hij miste het kunnen bijsturen zoals hij dat in Codex deed. Dat is zijn gebruikservaring met de vaste batchtest, geen technische claim dat lokale modellen nooit vervolgvragen toelaten. Een interactieve cloudwerkwijze vergelijken met een vaste lokale test meet ook een verschil in werkwijze. Voor een advies over lokaal draaien van de huidige skill is een aparte gelijkwaardige test nodig.

## Eigen vergelijking na de run

- Lokale score op T01–T10: **2/10**, alleen T02/T04 goed volgens Bastiaan.
- Verschil: T02/T04 verbeteren; T07–T10 verslechteren. T01/T03/T05/T06 blijven fout, met deels andere fouten. Bastiaan noemt ontbrekende informatie; de gedeelde antwoorden missen onder meer datums en de gevraagde documentanalyse.
- Verwachting: ongeveer 4/10 verwacht; 2/10 gemeten. De verwachting kwam niet uit. De oude prompt/criteria waren onvolledig uitgewerkt; noodzakelijke aanvullende lesuitleg ontbrak soms. Dit verklaart niet automatisch alle fouten, want bijvoorbeeld de datum van T07/T08 stond wel in de input.
- Advies van Bastiaan: de geteste lokale batchopzet zou hij niet gebruiken, omdat hij het bijsturen uit Codex mist. Over de nieuwere, bredere WATTZAK-skill geeft deze oude benchmark geen lokale kwaliteitsscore. Volgens zijn eigen ervaring werkt de nieuwere toepassing beter. De drie eerdere skilltests blijven apart.

Deze antwoorden zijn na de eigen beoordeling ingevuld op basis van Bastiaans uitspraken. Zijn aanvankelijke T08-oordeel is zichtbaar herzien; scores of verwachte antwoorden zijn niet aangepast om een verbetering te suggereren.


## Uitgevoerde lokale run 20261208T201550097Z

# Lokale run 20261208T201550097Z

Model: gemma4:e2b-it-q4_K_M. RAM: circa 16 GB. Cloudbaseline op dezelfde T01-T10: 4/10.

T09/T10: ruwe originelen blijven privé; voor publicatie zijn gecontroleerde antwoorden en een geanonimiseerde invoerkopie opgenomen. Verwachte antwoorden gingen niet naar het model. Geen automatische beoordeling.

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (seconden) | goed? |
|---|---|---|---:|---|
| T01 | **Wat we moeten opleveren:** een prototype of marketinggadget voor WATTZAK.<br>**Concrete stappen:** maken, uploaden via Canvas en meenemen naar de les.<br>**Deadline:** vrijdag 9 oktober 2026, 23:59.<br>**Inleverwijze:** uploaden via Canvas.<br>**Beoordelingscriteria:** `onzeker`.<br>**Agenda-voorstel:** prototype of marketinggadget voor WATTZAK indienen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** een Fablab-prototype of marketinggadget.<br>- **Concrete stappen:** opdracht inleveren.<br>- **Deadline:** vrijdag 9 oktober 2026, 23:59.<br>- **Inleverwijze:** upload het via Canvas en neem het mee naar de les.<br>- **Beoordelingscriteria:** niet meegegeven.<br>- **Agenda-voorstel:** “Fablab prototype of marketinggadget indienen” op vrijdag 9 oktober 2026 om 23:59.<br>- **Status:** klaar voor agenda | 54.915 | fout |
| T02 | **Wat we moeten opleveren:** een inschrijving voor de Step Up Business Awards.<br>**Concrete stappen:** inschrijven via de Canvas-link.<br>**Deadline:** maandag 12 oktober 2026, 10:00.<br>**Inleverwijze:** via de link in Canvas.<br>**Beoordelingscriteria:** `onzeker`.<br>**Agenda-voorstel:** inschrijven voor de Step Up Business Awards.<br>**Status:** klaar voor agenda | - Wat we moeten opleveren: een inschrijving voor de competitie van de Step Up Business Awards.<br>- Concrete stappen: alle groepslid schrijven zich in via de opgegeven link.<br>- Deadline: maandag 12 oktober 2026, 10:00.<br>- Inleverwijze: inschrijven via de opgegeven link in Canvas; de exacte link is `onzeker`.<br>- Beoordelingscriteria: `onzeker`<br>- Agenda-voorstel: “Groep inschrijven voor Step Up Business Awards” op maandag 12 oktober 2026 om 10:00.<br>- Status: klaar voor agenda | 14.318 | goed |
| T03 | **Wat we moeten opleveren:** een volledig businessplan van ongeveer 30 tot 45 pagina's, met alle elementen uit de leidraad.<br>**Concrete stappen:** businessplan maken, controleren op alle elementen uit de leidraad en indienen.<br>**Deadline:** dinsdag 8 december 2026, 09:00.<br>**Inleverwijze:** als Word-document via deze Canvas-opdracht, met naam `Groepsnummer-Bedrijfsnaam-Coachnaam`.<br>**Beoordelingscriteria:** alle elementen uit de leidraad moeten aanwezig zijn; de afzonderlijke elementen zijn `onzeker` omdat de leidraad niet is meegegeven.<br>**Agenda-voorstel:** volledig businessplan indienen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** het businessplan van de start-up.<br>- **Concrete stappen:**<br>    - geef het document de naam `Groepsnummer-Bedrijfsnaam-Coachnaam`;<br>    - lever het in als Word-document, niet als pdf;<br>    - voeg alle noodzakelijke links en bijlagen toe;<br>    - comprimeer alle afbeeldingen zodat het bestand niet te zwaar is.<br>- **Deadline:** dinsdag 8 december 2026, 09:00.<br>- **Inleverwijze:** dien het Word-document in via deze Canvas-opdracht.<br>- **Beoordelingscriteria:** `onzeker`<br>- **Agenda-voorstel:** “Businessplan start-up indienen” op dinsdag 8 december 2026 om 09:00.<br>- **Status:** klaar voor agenda | 17.677 | fout |
| T04 | **Wat we moeten opleveren:** een inschrijving voor de Step Up Fair en de extra sales-pitchcompetitie.<br>**Concrete stappen:** inschrijven voor beide via de Canvas-link.<br>**Deadline:** maandag 19 oktober 2026, 10:00.<br>**Inleverwijze:** inschrijven via de Canvas-link.<br>**Beoordelingscriteria:** `onzeker`.<br>**Agenda-voorstel:** inschrijven voor Step Up Fair en sales-pitchcompetitie.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** Inschrijving voor de deelname aan de Step Up Fair en inschrijving voor de extra competitie rond de sales pitch.<br>- **Concrete stappen:**<br>    - Schrijf je in voor de deelname aan de Step Up Fair via een Canvas-link.<br>    - Schrijf je in voor de extra competitie rond de sales pitch.<br>- **Deadline:** maandag 19 oktober 2026, 10:00.<br>- **Inleverwijze:** Schrijf je in via de Canvas-link.<br>- **Beoordelingscriteria:** `onzeker`<br>- **Agenda-voorstel:** “Inschrijven voor Step Up Fair en sales pitch competitie” op maandag 19 oktober 2026 om 10:00.<br>- **Status:** klaar voor agenda | 19.222 | goed |
| T05 | **Wat we moeten opleveren:** een pdf van een voorbeeldfactuur voor twee eenheden van het product of de dienst.<br>**Concrete stappen:** voorbeeldfactuur maken, laten nakijken door de business coach, controleren met de checklist en indienen.<br>**Deadline:** maandag 7 december 2026, 12:00.<br>**Inleverwijze:** een pdf indienen via de Canvas-opdracht.<br>**Beoordelingscriteria:** bij verwijzing naar algemene voorwaarden moeten die op de website staan; verdere criteria uit de checklist zijn `onzeker`.<br>**Agenda-voorstel:** voorbeeldfactuur indienen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** een pdf van een voorbeeldfactuur alsof twee eenheden van je product of dienst verkoopt.<br>- **Concrete stappen:**<br>  - Controleer de voorbeeldfactuur door je business coach.<br>  - Zorg ervoor dat verwijzingen naar algemene voorwaarden op een website daar ook staan.<br>  - Gebruik de checklist uit de module Business coach en algemene info.<br>- **Deadline:** maandag 7 december 2026, 12:00.<br>- **Inleverwijze:** lever een pdf van een voorbeeldfactuur in.<br>- **Beoordelingscriteria:** zorg dat verwijzingen naar algemene voorwaarden op een website daar ook staan.<br>- **Agenda-voorstel:** “Voorbeeldfactuur inleveren” op maandag 7 december 2026 om 12:00.<br>- **Status:** klaar voor agenda | 20.453 | fout |
| T06 | **Wat we moeten opleveren:** bewijs dat ieder groepslid minimaal twee netwerkevenementen bezocht die relevant zijn voor WATTZAK.<br>**Concrete stappen:** relevante events kiezen, ieder twee events bijwonen, eventuele kosten eerst met de mede-ondernemers bespreken en een foto op sociale media plaatsen met de business coach getagd.<br>**Deadline:** maandag 14 december 2026, 23:59.<br>**Inleverwijze:** `onzeker`.<br>**Beoordelingscriteria:** de events moeten onderbouwd relevant zijn voor het start-upproject.<br>**Agenda-voorstel:** twee relevante netwerkevenementen plannen en bewijs op sociale media plaatsen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:**<br>    - Minimaal twee netwerkevenementen bijwonen.<br>    - Kosten voor evenementen bespreken met mede-ondernemers; kosten mogen in de boekhouding.<br>    - Een foto op sociale media plaatsen en de business coach taggen.<br>    - Evenementen onderbouwen in functie van het start-upproject.<br>- **Concrete stappen:**<br>    - Minimaal twee netwerkevenementen bijwonen.<br>    - Bespreken van eventuele kosten met de mede-ondernemers.<br>    - Plaatsen van een foto op sociale media en taggen van de business coach.<br>    - Evenementen kiezen onderbouwd in functie van het start-upproject.<br>- **Deadline:** maandag 14 december 2026, 23:59<br>- **Inleverwijze:** Plaats een foto op sociale media en tag je business coach.<br>- **Beoordelingscriteria:**<br>    - Evenementen kiezen onderbouwd in functie van het start-upproject.<br>- **Agenda-voorstel:** “Netwerken werkt!” op maandag 14 december 2026 om 23:59<br>- **Status:** klaar voor agenda | 30.771 | fout |
| T07 | **Wat we moeten opleveren:** een ingevuld Teamcharter.<br>**Concrete stappen:** het Teamcharter-sjabloon invullen en indienen.<br>**Deadline:** 5 oktober 2026.<br>**Inleverwijze:** `onzeker`.<br>**Beoordelingscriteria:** `onzeker`.<br>**Agenda-voorstel:** Teamcharter indienen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** Het ingevulde Teamcharter-document.<br>- **Concrete stappen:**<br>    - Download het Teamcharter-sjabloon.<br>    - Vul het Teamcharter-sjabloon in.<br>    - Dien het Teamcharter-document in.<br>- **Deadline:** ten laatste in (geen concrete datum gespecificeerd).<br>- **Inleverwijze:** Het Teamcharter-document indienen (impliciet via Canvas, aangezien het een Canvas-opdracht is).<br>- **Beoordelingscriteria:** Het document biedt houvast bij teamdoelen en gesprekken over samenwerking; coaches kunnen het gebruiken bij groepscoaching.<br>- **Agenda-voorstel:** “Teamcharter invullen en indienen” (geen concrete datum beschikbaar).<br>- **Status:** nog in te plannen | 24.072 | fout |
| T08 | **Wat we moeten opleveren:** een ingevuld Business Model Canvas (BMC) dat het idee concretiseert.<br>**Concrete stappen:** download het BMC via Canvas, vul het in en dien het in.<br>**Deadline:** 5 oktober 2026; de tekst noemt daarnaast indiening uiterlijk tegen week 4. Het tijdstip is onzeker.<br>**Inleverwijze:** onzeker; exacte uploadlocatie en bestandsvorm zijn niet opgegeven.<br>**Beoordelingscriteria:** gebruik het BMC om het idee te concretiseren; de uitleg verwijst naar negen bouwstenen. Verdere criteria zijn onzeker.<br>**Agenda-voorstel:** BMC indienen.<br>**Status:** klaar voor agenda | - **Wat we moeten opleveren:** Het Business Model Canvas (BMC) dat het idee concreet maakt.<br>- **Concrete stappen:**<br>    - Gebruik het BMC-download en de uitleg over de negen bouwstenen op de website van Securex.<br>    - Concretezer het idee met het BMC.<br>    - Dien het BMC in uiterlijk tegen week 4 in.<br>- **Deadline:** tegen week 4<br>- **Inleverwijze:** Niet gespecificeerd in de Input.<br>- **Beoordelingscriteria:** Niet gespecificeerd in de Input.<br>- **Agenda-voorstel:** “BMC opladen” tegen week 4.<br>- **Status:** nog in te plannen | 20.492 | fout |
| T09 | Per onderdeel van de leidraad tonen of het `al ingevuld`, `deels ingevuld`, `nog te starten` of `onzeker` is. Daarna de logische volgende onderdelen tonen die de groep met de huidige WATTZAK-informatie verder kan aanvullen. | Hier is de voorbereidingskaart op basis van de verstrekte Input en de bijgevoegd documenten:<br><br>**Wat we moeten opleveren**<br>Het vergelijken van de verplichte structuur van het businessplan met de huidige versie van het businessplan.<br><br>**Concrete stappen**<br>* Vergelijk de verplichte structuur van het businessplan met de huidige versie van het businessplan.<br><br>**Deadline**<br>Geen concrete deadline gespecificeerd.<br><br>**Inleverwijze**<br>Geen specifieke inleverwijze gespecificeerd.<br><br>**Beoordelingscriteria**<br>* Elk cijfer in het document is terug te rekenen: de lezer ziet waar het vandaan komt.<br>* Elke bewering over de markt of de klant steunt op een bron of op eigen onderzoek.<br>* De cijfers in hoofdstuk 7 (verkoop) en hoofdstuk 10 (financieel) zijn identiek.<br>* Ook de kosten uit de hoofdstukken 3, 5, 6, 7, 8, 9 en 12.4 zitten in hoofdstuk 10.<br>* Wat jullie na het marktonderzoek gewijzigd hebben, is zichtbaar gemotiveerd in het plan.<br>* De executive summary klopt met de rest van het document.<br>* Vorm Nummering en titels volgen deze inhoudstafel.<br>* De inhoudstafel is bijgewerkt en de paginanummers kloppen.<br>* Alle visuals worden zo ingevoegd zodat het bestand niet te veel opslagruimte inneemt (comprimeren)!<br>* Alle bijlagen zijn genummerd en worden in de tekst vermeld.<br>* Alle links werken en zijn toegankelijk voor de coach en de jury.<br>* Spelling en grammatica nagelezen; consistent taalgebruik doorheen het hele document, ook al schreven jullie met meerdere.<br>* Bronnen correct gerefereerd, gebruik van AI vermeld.<br><br>**Agenda-voorstel**<br>“Vergelijking Businessplan structuur” | 328.399 | fout |
| T10 | Voor elk van de negen bouwstenen tonen wat voor WATTZAK al ingevuld is, wat ontbreekt of `onzeker` is, en welke invulling of informatie de logische volgende stap is. | **Wat we moeten opleveren**<br>De huidige invulling van het Sustainable Business Model Canvas.<br><br>**Concrete stappen**<br>* Bekijk de huidige invulling van het Sustainable Business Model Canvas.<br><br>**Deadline**<br>Geen concrete deadline opgegeven in de input.<br><br>**Inleverwijze**<br>Geen inleverwijze opgegeven in de input.<br><br>**Beoordelingscriteria**<br>Geen beoordelingscriteria opgegeven in de input.<br><br>**Agenda-voorstel**<br>“Bekijken van de huidige invulling van het Sustainable Business Model Canvas”<br><br>**Status: nog in te plannen** | 21.921 | fout |

Volledige private tabel: Bachelorproef/controles/week-08-lokaal/run-20261208T201550097Z/lokaal-volledig.md. Vul zelf de kolom goed? in. Een privacygeschikte inzendversie van T09/T10 moet nog worden voorbereid; ruwe bedrijfsinhoud hoort niet in Git.
