# Buy-onderzoek week 7 — resultaten 3 sub-agents

Datum: 30/11/2026. Drie sub-agents, elk met exact dezelfde opdracht, zochten apart op het web.

## Zoekvraag (van Kyan)
- **Taak:** uit klantenreacties halen: naam, datum treinrit, online aankoop, abonnement, samenvatting van het probleem, en een label voor de juiste standaardbrief. Controle in het CRM blijft bij de medewerker.
- **Criteria:** privacy (GDPR), makkelijk in gebruik.
- **Prijs:** noteren en vergelijken, niet filteren.
- **CRM:** SAP (koppeling = plus).

## Overzicht: wie vond wat?

| Programma | Agent 1 | Agent 2 | Agent 3 | Prijs (zoals gevonden) | Koppeling SAP |
|---|:-:|:-:|:-:|---|---|
| SAP Service Cloud, ingebouwde AI (Case Classification) | ✅ | ✅ | ✅ | Op aanvraag (AI Units); agent 3: Joule Premium ± €56 per gebruikersband + AI Units (niet gecontroleerd) | Ja, ingebouwd |
| Reply Anything2Order | ✅ | ✅ | ✅ | Agent 1: €28.000 + €15.000 opstart (niet gecontroleerd); agent 2 en 3: niet gevonden | Ja |
| Zendesk | ✅ | ✅ | – | $19–$115 per agent/maand + AI-add-ons | Niet gevonden |
| Tekst | ✅ | – | – | Op aanvraag | Ja (eigen claim) |
| Levity | ✅ | – | – | Vanaf $79/maand + per e-mail (bronnen spreken elkaar tegen) | Niet gevonden |
| Freshdesk (Freddy AI) | – | ✅ | – | $19–$89 per agent/maand + Copilot $29 | Niet gevonden |
| Intercom Fin | – | ✅ | – | $0,99 per opgeloste vraag | Niet gevonden |
| Microsoft Power Automate + AI Builder | – | – | ✅ | $15 per gebruiker/maand (AI Builder apart) | Niet gevonden |
| MindStudio | – | – | ✅ | Vanaf $20/maand; Business op aanvraag | Niet gevonden |
| Forethought (Zendesk) | – | – | ✅ | Op aanvraag | Niet gevonden |

## Beste keuze volgens de agents

| Agent | Beste keuze | Waarom |
|---|---|---|
| 1 | Reply Anything2Order | Zet e-mails om naar SAP-gegevens, met een controlestap door een mens |
| 2 | Reply Anything2Order | Zet e-mails rechtstreeks om naar SAP-velden |
| 3 | SAP Service Cloud zelf | Zit al in het CRM, dus geen extra koppeling nodig |

## Wat de agents NIET vonden
- Officiële prijzen van de SAP-programma's (de SAP-pagina's blokkeerden de agents met foutcode 403)
- Bij geen enkel programma: bevestigd dat het naam, datum, online aankoop én abonnement apart uit een mail haalt
- Bij geen enkel programma: een bevestigde DPA + EU-opslag + "geen training op klantdata" op de officiële pagina

## Volledige tabellen per agent

### Agent 1
| Programma | Wat het doet | Prijs | Prijs gevonden op | GDPR | Makkelijk in gebruik | Koppeling SAP | Bron |
|---|---|---|---|---|---|---|---|
| SAP Case Classification Agent | Classificeert cases op basis van regels, geeft sentiment; geen extractie van naam/datum/abonnement gevonden | Op aanvraag (flat fee, activatie via AI Units) | 30/11/2026 (zoekresultaat, pagina 403) | Niet gevonden | Niet gevonden | Ja, ingebouwd | https://www.sap.com/products/crm/case-classification-agent.html |
| Reply Anything2Order | Haalt klant, referenties, bedragen uit e-mail, valideert, maakt SAP-objecten, mens bij twijfel | €28.000 + €15.000 setup (zoekresultaat, niet geverifieerd) | 30/11/2026 | Niet gevonden | Outlook-add-in; verder niet gevonden | Ja: S/4HANA, Sales Cloud, Service Cloud | https://www.sap.com/products/crm/partners/reply-deutschland-se-reply-anything2order-aipowered-omnichannel-processing.html |
| Tekst | Leest e-mails, herkent intent/onderwerp/prioriteit, stuurt naar juiste SAP-module | Op aanvraag, volume-gebaseerd | 30/11/2026 | Eigen claim: data na gebruik verwijderd; DPA/hosting niet gevonden | Niet gevonden | Ja (eigen claim) | https://www.tekst.com/enterprise-ai-sap-routing |
| Levity | No-code classificatie en extractie uit e-mails en documenten | Vanaf $79/maand + $0,05–0,30 per e-mail; Capterra: $100/maand | 30/11/2026 | GDPR + SOC 2 (homepage); EU-hosting niet bevestigd | No-code (reviewsite) | Niet gevonden | https://levity.ai ; https://www.capterra.com/p/219286/Levity/ |
| Zendesk (AI intent detection) | Voorspelt intent van tickets; helpdesk, geen SAP | Niet gevonden | 30/11/2026 | DPA beschikbaar; EU-regio's voor eigen modellen | Niet gevonden | Niet gevonden | https://support.zendesk.com/hc/en-us/articles/9196781863578-AI-Trust-at-Zendesk/ |

### Agent 2
| Programma | Wat het doet | Prijs | Prijs gevonden op | GDPR | Makkelijk in gebruik | Koppeling SAP | Bron |
|---|---|---|---|---|---|---|---|
| SAP Service Cloud (NLP-classificatie) | Herkent sentiment en case type; veldextractie niet bevestigd | AI Units, op aanvraag | 30/11/2026 (zoekresultaat, pagina 403) | Niet gevonden | Niet gevonden | Ja, ingebouwd | https://www.sap.com/products/crm/service-cloud-version-2-nlp-classification.html |
| Reply Anything2Order | Zet e-mails en bijlagen om in SAP-objecten | Niet gevonden ("Teams Edition" zonder bedrag) | Niet gevonden | Niet gevonden | Niet gevonden | Ja | https://www.sap.com/products/crm/partners/reply-deutschland-se-reply-anything2order-aipowered-omnichannel-processing.html |
| Zendesk Suite/Support | Ticketplatform, AI classificeert en stelt acties voor | $19 / $55 / $115 per agent/maand (jaarlijks); Copilot $50; AI-resolutie $1,50–2,00 | 30/11/2026 | EU-opslag als add-on; DPA beschikbaar; training "to the extent instructed" | Niet gevonden | Niet gevonden | https://www.zendesk.com/pricing/ |
| Freshdesk + Freddy AI | Helpdesk, AI stelt antwoorden voor en vat samen | $19 / $55 / $89 per agent/maand; Copilot $29; AI Agent $49 per 100 sessies | 30/11/2026 | EU-hosting kiesbaar; DPA niet gevonden | Niet gevonden | Niet gevonden | https://www.freshworks.com/freshdesk/pricing/ |
| Intercom Fin | AI-agent die klantvragen beantwoordt | $0,99 per resolutie, min. 50/maand | 30/11/2026 (zoekresultaat) | EU-hosting (derden); DPA niet gevonden | Niet gevonden | Niet gevonden | https://fin.ai/pricing |

### Agent 3
| Programma | Wat het doet | Prijs | Prijs gevonden op | GDPR | Makkelijk in gebruik | Koppeling SAP | Bron |
|---|---|---|---|---|---|---|---|
| SAP Service Cloud (Case Classification, entity extraction) | Sorteert cases, haalt gegevens uit e-mails, ingebouwd | Op maat; Joule Premium ± €56 per user-band + AI Units à €7 (zoekresultaat, niet gecontroleerd) | Niet gevonden (pagina 403) | GDPR-claim, EU-standaardcontractbepalingen, "EU Access"; DPA/training niet gevonden | Waarschijnlijk SAP-beheerder nodig | Ja, ingebouwd | https://discovery-center.cloud.sap/ai-feature/7062122c-d0be-4691-940b-1f3c275617f6/ |
| Reply Anything2Order | Zet klantmails om in SAP-tickets of -orders, met validatie | Niet gevonden | 30/11/2026 (pagina 403) | Niet gevonden | Niet gevonden | Ja | https://www.sap.com/products/crm/partners/reply-deutschland-se-reply-anything2order-aipowered-omnichannel-processing.html |
| Microsoft Power Automate + AI Builder | Low-code flows die e-mails lezen, classificeren, extraheren | $15 per gebruiker/maand; AI Builder niet gevonden | 30/11/2026 | Niet gevonden op prijspagina | Low-code, vraagt technische vaardigheid | Niet gevonden | https://www.microsoft.com/en-us/power-platform/products/power-automate/pricing |
| MindStudio | No-code, classificeert e-mails, haalt gegevens, mens bij onvolledige records | $20/maand (jaarlijks $16); Business op aanvraag; AI-tokens apart | 30/11/2026 | GDPR-claim + DPA-link; EU-regio niet gevonden | Ja, no-code (vendor) | Niet gevonden | https://www.mindstudio.ai/pricing |
| Forethought (Zendesk) | AI-agent voor beantwoorden en triëren van tickets | Op aanvraag | 30/11/2026 | DPA (25/03/2026); EU-hosting niet gevonden | Niet gevonden | Niet gevonden | https://www.forethought.ai/pricing |
