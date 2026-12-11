# Koppelingen voor mijn WATTZAK-app

## Stand op 10 december 2026

Dit overzicht bewaart de inrichting en het bewijs van mijn bronkoppelingen voor de huidige controle- en rapporteringsapp. Het hoort bij de algemene appdocumentatie, niet bij een aanpassing van de week-7-post. De historische Canvas-tests meten deze uitbreiding niet.

| Bron | Hoe de app erbij kan | Wat daadwerkelijk gecontroleerd is |
|---|---|---|
| Gedeelde Teams/SharePoint-documenten | Via school-OneDrive gesynchroniseerd op mijn laptop; Codex leest die lokale bron. | 112 bestanden aangetroffen, 110 technisch leesbaar zonder leesfouten; twee bank-/accountnaamgevallen bewust niet inhoudelijk gelezen. |
| Odoo | Directe API-leestoegang met een lokaal versleuteld opgeslagen sleutel. Chrome hoeft hiervoor niet open. | Van 169 onderzochte zakelijke modellen waren 155 technisch leesbaar, 14 onbevestigd. Dit zijn technische gegevenstypen, geen 155 documenten of geslaagde inhoudelijke controles. |
| Zakelijke Gmail | Ik koppelde onze zakelijke Gmail voor WATTZAK; de zakelijke verbinding is geselecteerd voor de app. | Het accountprofiel is bevestigd; mailinhoud en bijlagen zijn nog niet geanalyseerd. |

## Wat ik instelde en waarvoor

Ik koppelde ook onze zakelijke Gmail om inkomende mails over bestellingen, prijzen en levertijden te kunnen laten analyseren en voorgestelde acties te krijgen. Alleen de zakelijke mailbox is daarvoor aangewezen; mijn persoonlijke Gmail wordt niet als alternatief gebruikt. De uitgevoerde profielcontrole bevestigt de accountselectie, maar bewijst nog geen werkende inhoudelijke mailanalyse of tijdsbesparing. De app mag op basis van deze koppeling geen mails versturen of mailboxwijzigingen uitvoeren.

Ik meldde mij aan bij school-OneDrive en liet de bestaande snelkoppeling naar onze gedeelde WATTZAK-map synchroniseren. Mijn eerste rechtstreekse koppelpoging werkte niet; via de OneDrive-app werd de map wel lokaal beschikbaar. De assistent legde daarna de bronverwijzing vast en testte de leesbaarheid. Zolang OneDrive bijgewerkt is, hoef ik voor deze bron geen nieuwe kopieën te uploaden.

Voor Odoo maakte ik een API-sleutel aan en sloeg die lokaal op via verborgen invoer. Op mijn verzoek richtte de assistent de leesadapter in en testte de toegang. Deze API-route is geen geïnstalleerde MCP-server. De verbinding blijft afhankelijk van een geldige sleutel, internet, mijn Windows-profiel en de bestaande Odoo-rechten.

De Odoo-controle zag 45 leads, 24 contactrecords, vijf offerte-/orderrecords en drie projecttaken. Vijf offerte-/orderrecords betekenen niet vijf bevestigde verkopen. De toegang maakt controles op leadopvolging en verschillen met documenten mogelijk; een volledige inhoudelijke audit is nog niet uitgevoerd. De 155 leesbare modellen zijn dus geen accuracyscore of bewijs van tijdwinst.

## Gebruik en grenzen

**Opvolgselectie, bevestigd 11 december:** bij een gevraagde opvolgcontrole alle nog openstaande klantvragen, bestellingen en leads meenemen, inclusief nieuwe wijzigingen. Niet alleen nieuwe of gewijzigde records: eerder geanalyseerd betekent niet afgehandeld. Bepaal open/afgehandeld uit de actuele bronstatus; als die ontbreekt of tegenstrijdig is, meld onzekerheid. Verzin geen contactmoment of afgesproken deadline. Deze keuze is nog geen geteste automatische selectiefilter; bestaande toegangstests bewijzen de volledigheid van deze opvolging niet. Afgesloten records niet automatisch verwijderen.

**Privacykeuze van 11 december:** Bastiaan wil voor analyse alleen relevante mailinhoud, bedrijfsnamen en noodzakelijke bestelgegevens gebruiken. Contactpersoonsnamen, telefoonnummers en privé-adressen zijn niet nodig; het team zoekt contactgegevens zelf op en verzorgt contact en bestellingen. Inhoud kan ook zonder die velden herleidbaar blijven. Automatisch afschermen vóór doorgifte aan cloud-AI is nog niet ingericht of getest: deze afspraak is geen bewijs dat bestaande connectorantwoorden al gefilterd zijn. Geen brede nieuwe mail-/CRM-uitlezing met onnodige contactgegevens uitvoeren op basis van deze documentatie.

**Extra appfunctie — spamherkenning:** mogelijke spam in de zakelijke mailbox signaleren, met reden voor de verdenking. Verplaatsen naar Spam kan op expliciete opdracht; de schrijfactie is nog niet praktisch getest. Bastiaan bevestigde dat de gevonden BIZAY-reclamemails voorlopig blijven staan. De functie draait op verzoek, zonder automatische filter of achtergrondtaak.

**Eerste spamcontrole, 10 december:** op verzoek zijn de afzenders, onderwerpen en korte previews van 20 inboxberichten uit de laatste 30 dagen bekeken. Geen duidelijk vastgestelde spam; niets verplaatst. Vijf reclameberichten kwamen van een leverancier waarbij ook een bestelling zichtbaar was. Reclame is niet automatisch spam. Dit was geen volledige inhoudelijke mail-/bijlagenanalyse of nauwkeurigheidsmeting. Bastiaan gaf toestemming duidelijke spam naar Spam te verplaatsen; twijfelgevallen blijven staan. Geen permanente filter of achtergrondtaak ingesteld.

De app leest en rapporteert op verzoek. Bij meldingen moet zij de bron benoemen: document met hoofdstuk/pagina/cel, of Odoo-record met herkenbare referentie. Bestellingen, prijzen en levertermijnen mogen alleen als vaststaand worden gerapporteerd als de bron dat ondersteunt. Ontbrekende opvolgdata worden niet ingevuld.

Bank-/inloggegevens, technische geheimen en binaire bijlagen vallen buiten de algemene Odoo-lezer. Vrije tekst kan alsnog gevoelige gegevens bevatten en vraagt controle vóór delen. De sleutel en ruwe bedrijfsgegevens blijven buiten GitHub. Er zijn geen Odoo-records of accountrechten gewijzigd en er is geen achtergrondmonitor ingesteld.

Voor gedeelde documenten kan ik apart een kleine wijziging opdragen door bestand, passage/cel en nieuwe inhoud exact te noemen. Dat is geen algemene toestemming om ook mails te versturen of CRM-records te wijzigen. Het lezen van onbetrouwbare mails en documenten naast bedrijfsdata vraagt bovendien aandacht voor prompt injection; een leesadapter bewijst niet dat alle andere uitgaande mogelijkheden van Codex zijn uitgeschakeld.

De volledige actuele appuitleg staat in [README.md](README.md). De technische rapporten en bronconfiguraties staan privé onder `Bachelorproef/`. Deze aanvulling is documentatie, geen tekst voor de memo die ik zelf moet schrijven.
