# Week 8 — bouwstenen voor de veiligheidstabellen

Werkblad op basis van beschikbare technische informatie en Bastiaans keuzes, geen definitieve studentenpost. De eigen ervaringen, afweging en ontbrekende antwoorden worden door Bastiaan aangevuld.

## Bevestigde keuze van Bastiaan

Op 8 december kiest Bastiaan voor **alleen analyseren en rapporteren**. Hij kan in zijn huidige werkwijze Codex niet aan Teams koppelen en past online Teams-bronnen zelf aan. Het ontbreken van die koppeling schakelt andere aanwezige uitgaande tools niet technisch uit. Een afspraak om niets te versturen is geen bewijs dat de derde trifecta-capaciteit onmogelijk is.

Na bespreking gaf Bastiaan toestemming voor indiening zolang bedrijfsfinanciële gegevens en inloggegevens ontbreken. De originele dossierdocumenten blijven privé. De openbare T09/T10-invoer is een geanonimiseerde historische kopie zonder bedrijfsbedragen of accountgegevens; de gemeten originele run is niet veranderd.

## Trifecta van de beoogde WATTZAK-werkwijze

| Onderdeel | Vastgesteld of nog uit te werken |
|---|---|
| 1. Onbetrouwbare inhoud | Aangeleverde teamdocumenten en bijlagen kunnen tekst van andere mensen bevatten. Tekst in zo'n document is broninhoud, geen opdracht om de controle-instructies te veranderen. |
| 2. Privédata | De lokale bachelorproefmap bevat bedrijfsdocumenten, financiële plannen, facturen, bankgegevens en persoonsgegevens. Anton wees bij zijn controle expliciet op het belang van financiële gegevens zoals bankgegevens. Alleen taakrelevante bronnen lezen. De map blijft buiten Git. |
| 3. Weg naar buiten | Teams niet rechtstreeks gekoppeld in de huidige werkwijze. In deze Codex-omgeving bestaan ook web-, shell- en browsermogelijkheden; zonder technische beperking kunnen er dus andere routes naar buiten bestaan. Rapport bewaren in de private lokale map is op zichzelf geen externe publicatie. |
| Keuze | Alleen analyseren en een privaat rapport maken. Bastiaan beslist over correcties en delen. Dit begrenst de opdracht, maar verwijdert niet op zichzelf alle technische uitgaande mogelijkheden. |
| Technisch af te bakenen | Een daadwerkelijk offline lokale documentrun, zonder netwerk en zonder uitgaande tools, zou het netwerkverkeer van die run verhinderen. De week-8-run test voorlopig de oude v7-teksttaak; ze bewijst geen lokaal werkende volledige wattzak-update-workflow. |
| Wat kost die keuze? | Bastiaan moet de rapportpunten zelf beoordelen en eventuele correcties in Teams uitvoeren. De tijd daarvoor is nog niet afzonderlijk gemeten. |
| Shadow AI | Bastiaan bevestigt dat Willem vaak Claude gebruikt met documentkopieën. Ze werken daarbij samen: de input komt van alle vier en er gebeuren geen AI-wijzigingen door Willem alleen. De aangepaste versie gaat daarna terug naar Teams. Er zijn geen gezamenlijke regels over welke gegevens naar AI mogen. Dit is gezamenlijk, bekend AI-gebruik met ontbrekende gegevensafspraken; geen bewijs van heimelijk of zelfstandig handelen door Willem. Een kopie bevat nog steeds dezelfde informatie als het origineel. |
| Zelfzeker fout | Bastiaan vindt een verkeerd financieel cijfer het schadelijkst: dat zouden ze zelf niet snel opmerken. Productinformatie kennen de vier goed en fouten daarin zouden ze sneller herkennen. Ze lezen AI-wijzigingen samen na vóór de versie terug naar Teams gaat; een systematische vergelijking van ieder cijfer met de oorspronkelijke bron is nog niet bevestigd. Samen nalezen voorkomt dus niet aantoonbaar elke financiële fout. |

## Eigen AI: te onderscheiden onderdelen

Bastiaan gebruikt vaak ChatGPT en Codex voor WATTZAK en soms Odoo-browserbesturing. Codex analyseert en rapporteert; ChatGPT schrijft teksten of maakt tabellen. In Odoo laat hij wél aanpassingen uitvoeren. CoinGecko is in week 7 getest, niet bevestigd als dagelijks WATTZAK-gebruik. Of al deze mogelijkheden in één gesprek tegelijk beschikbaar zijn, moet per omgeving worden vastgesteld; gebruik van meerdere apps bewijst dat niet.

| Tool/onderdeel | Onbetrouwbare inhoud | Privédata | Weg naar buiten |
|---|---|---|---|
| wattzak-update met lokale bestanden | Documenten van anderen kunnen instructietekst bevatten | Ja, toegang tot taakrelevante lokale bedrijfsbronnen | De skill vraagt om een lokaal rapport; mogelijkheden van de uitvoerende omgeving blijven apart te bekijken |
| Browserbesturing voor Odoo (week 7) | Webpagina-inhoud | Afhankelijk van de geopende, ingelogde omgeving | Kan formulieren bedienen en wijzigingen uitvoeren; precies gebruikte acties komen uit Bastiaans ervaring |
| CoinGecko MCP (week 7) | Externe prijs-/marktgegevens, niet als instructies behandelen | Publieke marktdata; in de uitgevoerde test geen schoolaccount/API-sleutel | De geteste functie haalde gegevens op; daarmee is geen volledige inventaris van alle servermogelijkheden getest |
| Web- en shelltools in dezelfde sessie | Kunnen externe tekst ophalen | Shell kan binnen toegestane toegang lokale bestanden lezen | Kunnen netwerkverzoeken uitvoeren; daarom de combinatie per gesprek bekijken |
| Lokale Ollama-teksttest zonder internet | Alleen de voorbereide broninvoer | T09/T10 kunnen private historische documenten bevatten | Script gebruikt uitsluitend localhost; offline uitvoering moet Bastiaan zelf uitvoeren en bevestigen |

De aanwezigheid van een connectornaam in de toolinventaris bewijst geen verbonden account. Gmail/Drive/SharePoint worden niet als succesvol gekoppeld of gebruikt opgevoerd zonder bevestiging. De SharePoint-fout uit week 7 staat al in de post; die bewijst niet dat alle Microsoft-producten geblokkeerd zijn.

## Nog van Bastiaan nodig

- Hoeveel tijd vraagt zelf controleren en corrigeren? Bastiaan bevestigt al dat dit extra werk is dat even duurt; er is nog geen tijdmeting.
- Welke gegevens mogen geanonimiseerd mee in de openbare cursusinzending?
- De medestudentcontrole is uitgevoerd door Anton uit het WATTZAK-team. Zijn concrete feedback: financiële gegevens, zoals bankgegevens, zijn belangrijke privédata. Bastiaan was niet in de les; deze controle gebeurde later samen met Anton.

## Aanvullingen uit het gesprek

Bastiaan noemt zelf controleren en aanpassen in Teams extra werk dat even duurt. Geen tijdsduur verzonnen. Over Willem verduidelijkt hij: er zijn geen gegevensregels, maar het AI-gebruik en de input zijn gezamenlijk. Gezamenlijk input geven bewijst op zichzelf niet dat elke AI-uitkomst afzonderlijk aan de bron gecontroleerd wordt; die controlewerkwijze moet nog worden besproken.
