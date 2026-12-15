# Week 6: Tools vergelijken en zelf een tool bouwen

## Mijn live query

Vraag (fictief: Fietsatelier Vlietbrug, tweedehands e-bikes Utrecht): *Wat is de beste betrouwbare tweedehands e-bike in Utrecht met twee jaar garantie?*

| Run | Zoekopdrachten van de AI | Gelezen pagina's | Genoemde bedrijven |
|---|---|---|---|
| Eigen AI, run 1 (ChatGPT) | niet zichtbaar in het antwoord | Volgens de bronnenlijst in het antwoord: Rebike (aanbod: rebike.nl/collections/alle-elektrische-fiets-ebikes; garantievoorwaarden: service.rebike.com/nl/garantievoorwaarden), Tweewielers Van Meerten (website), eBikeXL (tweedehands aanbod, garantievoorwaarden, showroom), Consumentenbond, AD.nl (artikel bij Rebike). Of de AI deze pagina's echt las, is niet zichtbaar. | Rebike, Tweewielers Van Meerten, eBikeXL, H&B Exclusive (Kalkhoff Entice) |
| Eigen AI, run 2 (Gemini) | niet zichtbaar in het antwoord | Volgens de bronnenlijst in het antwoord: rebike.nl, ebikexl.nl (tweedehands en demofietsen), upway.nl, 030-fietsen.nl, fietsvoordeelshop.nl (winkels Utrecht), bikeflip.nl, gazelle.nl, batavus.nl, cortinafietsen.nl. Of de AI deze pagina's echt las, is niet zichtbaar. | Rebike, eBikeXL, Upway, 030 Fietsen, Fietsvoordeelshop Utrecht, BikeFlip Utrecht (merken: Gazelle, Batavus, Cortina) |
| Google AI-modus | niet zichtbaar in de interface | Rebike (bron niet zichtbaar in de tekst), Fietsenwinkel.nl en Fietsvoordeelshop Utrecht (officiële sites), plus de Google Maps-kaart van Fietsenwinkel.nl Megastore Utrecht. Of de AI deze pagina's echt las, is niet zichtbaar. | Rebike, Fietsenwinkel.nl (outlet), Fietsvoordeelshop Utrecht, 030 Fietsen, Banierhuis |

**Bronnen die Google AI-modus zichtbaar toonde:** de officiële sites van Fietsenwinkel.nl en Fietsvoordeelshop Utrecht. Bij Rebike stond geen bron. De lijst met biketotaal.nl, lucien.bike en bovag.nl komt uit een eerdere run en staat niet in de tekst die ik kon nakijken. Welke zoekopdrachten de AI intern gebruikte, is niet zichtbaar.

**Controle van de garantieclaim (BOVAG):** de AI noemt twee jaar garantie bij Utrechtse occasions. De BOVAG Aankoopgarantie op een gebruikte (high speed) elektrische fiets duurt twaalf maanden (Garantiebepalingen gebruikte (high-speed) elektrische fiets, juni 2022, bovag.nl). Het BOVAG-thema noemt twee jaar alleen bij nieuwe e-bikes van fabrikanten. De twee jaar die Rebike claimt, heb ik gecontroleerd op de garantiepagina (service.rebike.com/nl/garantievoorwaarden). Die noemt een aanvullende garantie van twee jaar op accu en motor, alleen voor consumenten en "in bepaalde gevallen". De pagina zegt niet duidelijk dat die twee jaar voor gebruikte fietsen geldt. De wettelijke garantie op een gebruikte e-bike is volgens de pagina twaalf maanden.

**Zou een kenner dezelfde noemen?**

Ik weet het niet zeker. Ik ben niet uit Utrecht en ken de lokale aanbieders niet. Ik zou daarom een kenner raadplegen die de markt kent en zelf al op zoek is geweest naar een tweedehands fiets met garantie, zodat ik geen eindeloze zoektocht hoef te doen.

**Wie had er moeten staan?**

eBikeXL komt zowel in run 1 als in run 2 voor, maar ontbreekt in de Google AI-modus. Dit toont aan dat het bedrijf in beide runs wordt vermeld, terwijl het niet terugkomt in de Google AI-tekst.

**Run 2 en Google: dezelfde bedrijven?**

Run 2 en de Google AI-modus noemen drie dezelfde bedrijven: Rebike, 030 Fietsen en Fietsvoordeelshop Utrecht. Run 2 noemt daarnaast eBikeXL, Upway en BikeFlip Utrecht. Google noemt daarnaast Fietsenwinkel.nl en Banierhuis.

**Waarom het ene bedrijf wel genoemd werd, en het andere niet:** Ik weet niet precies waarom. De runs laten zien welke bedrijven de AI noemt, maar niet waarom.

## Kan AI dit bedrijf vinden?

**Criterium 1 · Gestructureerde data (validator.schema.org, Decathlon NL, Second Life)**

| Pagina | Gedetecteerd | Fouten / waarschuwingen |
|---|---|---|
| Productpagina KTM Macina Premium XT: https://www.decathlon.nl/p/mp/refurbished-e-bike-ktm-macina-premium-xt-zeer-goed/9e8c7f7e-2778-4d89-9f87-79f5a5ffcce1/c1c3 | BreadcrumbList (1 item), Product (1 item) met Offer: prijs 2799 EUR, InStock, UsedCondition | 0 / 0 |
| Programmapagina Second Life: https://www.decathlon.nl/circularity/second-life | Geen items gevonden | n.v.t. |

Score programmapagina: 2. Er zijn geen items gedetecteerd, en dat trekt de score naar beneden.

**Leesbaarheid programmapagina (criterium 2):** bovenaan staat "tweedehands producten", geen één-zin-uitleg van Second Life. De kop is "Ga voor sportproducten met ervaring"; de eerste zin is "Ontdek ons assortiment Second life-producten. Al onze tweedehands producten zijn door onze experts gecontroleerd om je de beste ervaring te bieden."

**Score criterium 2: 3.** De pagina is makkelijk te lezen.

**Score criterium 1: 2.**

**Garantie-informatie op drie plekken (Decathlon NL, tweedehands e-bikes)**

| Plek | Wat er staat |
|---|---|
| Zoekpagina "premium refurbished" | Label "Minimaal 2 jaar garantie*". De voetnoot verwijst naar een help-artikel. Dat artikel zegt dat de oplossing afhangt van of het product door Decathlon of door een marktplaatspartner is verkocht. De duur staat daar niet in de tekst die ik las. |
| Productpagina KTM Macina Premium XT | "15 maanden garantie" in de beschrijving |
| Programmapagina Second Life | "Je krijgt één jaar garantie op tweedehands aankopen." |

De drie bronnen spreken elkaar tegen. Voor criterium 2 (duidelijkheid op de pagina) en criterium 5 (autoriteit) is dat relevant. Mijn conclusie: de termijnen moeten consistent zijn, want nu is het verwarrend voor de klant. De termijn die ik als juist zie: twee jaar, op basis van het label op de zoekpagina. Let op: de programmapagina en de productpagina noemen een kortere termijn, en de voetnoot bij het label heb ik niet volledig gelezen.

**Zoekresultaten criterium 3 en 6 (zoekopdrachten met WebSearch, geen Google-resultaten)**

- **Criterium 6, "Decathlon Second Life":** de bovenste resultaten zijn programmapagina's van Decathlon in andere landen (UK, Ierland, Zwitserland, Frankrijk, Australië). De Nederlandse programmapagina verscheen pas bij een tweede zoekopdracht, "Decathlon Second Life tweedehands e-bike review ervaring". Dit is een zoekmachine-test, niet een Google-check. Voor een exacte Google-check moet je zelf in google.nl zoeken, of ik doe dat in Chrome.
- **Criterium 3, vermeldingen door anderen:** voor "Decathlon Second Life tweedehands e-bike review ervaring" vond de zoekmachine geen onafhankelijke reviews of klantervaringen. De resultaten waren Decathlon-productpagina's en persberichten van Decathlon zelf. Er staan verkopers van de e-bikes op de pagina's, zoals Rebike EU en BikeFair, maar daarover vond ik geen reviews.

**Google-check criterium 6 en 3 (uitgevoerd via de Claude-extensie, uitkomst overgenomen)**

- **Criterium 6:** "Decathlon Second Life" in Google. De Nederlandse programmapagina staat op plek 2 (decathlon.nl › circularity › second-life). Ik heb dit zelf gecontroleerd in google.be: ook plek 2.

In de AI-modus stond bij "Decathlon Second Life" hetzelfde als in Google, volgens mijn eigen check.

**Score criterium 6: 2.** Het is makkelijk te vinden, maar niet bovenaan. Pagina 1 bevat zes gewone resultaten: vier Belgische Decathlon-pagina's (decathlon.be) en de persartikelen van HLN en FashionUnited (beide .be). Google toont gecodeerde links, dus alleen de afgekorte adressen zijn gelezen.
- **Criterium 3:** op plek 3 een HLN-artikel (9 april 2025, over Decathlon die tweedehands sportspullen koopt) en op plek 4 een FashionUnited-artikel (29 augustus 2022). Op de eerste twee pagina's (20 resultaten) geen onafhankelijke reviews, vergelijkingssites of forums, ook niet Fietsforum. Het Facebook-resultaat (Decathlon Newcastle - Gateshead) is een bericht van een Decathlon-winkel zelf en telt niet mee als onafhankelijke bron. De resultaten die Google als "erg lijken op" wegliet, zijn niet bekeken.
- **Eigen zoekopdracht (criterium 3):** "decathlon second life reviews" heeft geen onafhankelijke review, vergelijkingssite of forumdiscussie opgeleverd.
- **Afbakening criterium 3:** alleen vermeldingen over Second Life tellen mee. Het HLN-artikel (9 april 2025) gaat over een Second Life-actie in de winkel van Roeselare, en telt mee als neutrale berichtgeving over een actie, geen beoordeling. De datalek-vermelding (november 2026) en het nieuws over Sport 2000 gaan over Decathlon als merk en tellen niet mee. Het FashionUnited-artikel over tweedehands sportspullen (2022) kon ik niet openen.
- **Beperkingen:** de resultaten zijn sterk Belgisch, en de locatie-instelling van Google is niet gecontroleerd. Een zoekopdracht vanaf een andere locatie kan een andere volgorde geven. Google liet een aantal vergelijkbare resultaten weg, die zijn niet bekeken.

**Criterium 4 · Echt genoemd in AI-antwoorden:** in de Google AI-modus-run voor vraag 1 (tweedehands e-bike Utrecht) werd Decathlon niet genoemd, en de bronnen die de AI toonde bevatten geen Decathlon-pagina. De AI las in deze run dus geen Decathlon-pagina en noemde het bedrijf niet. Voor criterium 4 is het Decathlon-criterium nog niet getest. Mijn runs gingen over de e-bikevraag, en daarin werd Decathlon niet genoemd. Een run over Decathlon zelf heb ik niet gedaan.

**Criterium 5 · Autoriteit:** Decathlon als groot merk weegt zwaarder dan de drie verschillende garantiedata. Mijn oordeel, na de checks hierboven.

**Vraag 9: welke erkenningen of cijfers zie ik op de programmapagina, en welke ontbreken?** Ik zie: de Thuiswinkel waarborg (in de footer, de enige erkenning), 1 jaar garantie op Second Life-producten en tweedehands aankopen, "Minimaal 2 jaar garantie*" in de kopbalk, en een retourtermijn van 30 dagen en "gratis retourneren binnen 365 dagen*". Ontbreekt: percentages, aantallen en prijzen, en onafhankelijke keurmerken. De sterretjes worden op de pagina niet uitgelegd.

**Score criterium 5: 2.**

**Scores:** criterium 1: 2 · criterium 2: 3 · criterium 3: 2 · criterium 4: 2 · criterium 5: 2 · criterium 6: 2.

**Totaal: 13 op 18 (aanwezig).**

**Tactiek:** Decathlon moet de Nederlandse en Belgische pagina's dezelfde termen laten gebruiken, zoals "Second Life" en "tweedehands", en op elke pagina duidelijk aangeven voor welk land die geldt, zodat bezoekers, ook Belgen op de Nederlandse site, geen fouten maken. Bewijs: de Belgische pagina's domineren pagina 1 van Google, en de garantie staat op drie plekken met verschillende duur.

## Mijn tool leest een bron

Document: het menu van De Kastart (`build/bronnen/menu-dekastart.md`). Waarom dit document: omdat ik hier graag ga eten. Score: 4 op 5 juist.

Fout geval: B05, de vraag "Hoeveel kost een Duvel?". Duvel staat niet in het menu. De tool zei dat eerlijk, maar gaf daarna alle drankjes met hun prijs, terwijl ik alleen een antwoord uit het document had willen zien. Waarom denk ik dat dat gebeurde: Claude geeft graag een duidelijk en uitgebreid antwoord, ook als dat niet nodig is. Een computer volgt precies wat er gevraagd wordt, en daarom was `tool.md` waarschijnlijk niet duidelijk genoeg. Er stond niet bij dat de tool alleen het gevraagde antwoord moet geven.
