# Week 6: Vindt de AI Get Driven?

## Mijn live query
Vraag: "Ik heb te veel gedronken op een feest in Gent. Welke dienst kan een chauffeur sturen die mij met mijn eigen auto naar huis rijdt?"

| | Eigen AI 1 | Eigen AI 2 | Google AI-modus |
|---|---|---|---|
| Zoekopdrachten | "chauffeur eigen auto naar huis Gent dienst"; "Responsible Young Drivers Gent"; "chauffeur rijdt je met je eigen wagen naar huis na feest België" | "chauffeur rijdt je met je eigen auto naar huis Gent dienst"; "bob chauffeur aan huis eigen wagen België na feestje ophalen"; "Responsible Young Drivers eindejaarsfeesten 2026 thuisbrengen eigen auto"; ""bob chauffeur" Gent eigen auto naar huis gebracht service" | Niet zichtbaar |
| Gelezen pagina's | 1: huureenstuur.be (vergelijkingssite) | 1: huureenstuur.be (vergelijkingssite) | 7: eigen sites van Troom (3), Get Driven (2), DriverBuddy (1) en UwChauffeur (1) |
| Genoemde bedrijven | Troom, Take My Wheel, Get Driven, Responsible Young Drivers, Uber | Rent A Bob (DriveMe), Responsible Young Drivers, Uber | Get Driven, Troom, DriverBuddy, V-Tax, Gentse Taxi |
| Wie ontbreekt? | Geen opgave | Get Driven | Geen opgave |

**Zou een kenner van deze markt dezelfde bedrijven noemen?** Deels. Als chauffeur zou ik Get Driven en Troom noemen. Die staan in run 1 en bij Google, maar niet in run 2.

**Run 2 en Google: dezelfde bedrijven?** Nee.

Claude las in beide runs alleen huureenstuur.be, maar noemde Get Driven in run 1 wel en in run 2 niet. Bij Claude is het dus toeval of Get Driven genoemd wordt. Google las twee eigen pagina's van Get Driven en noemde het als eerste. Wie gelezen wordt, wordt betrouwbaarder genoemd.

## Kan AI dit bedrijf vinden?
Audit van Get Driven: zes criteria, elk met een score van 0 tot 3.

**1. Gestructureerde data: 0 op 3.** Bewijs: Getest op validator.schema.org: https://www.getdriven.app/nl-BE (homepage) en https://www.getdriven.app/nl-BE/short-ride (productpagina). Beide: geen items gevonden, geen enkele schema-naam (geen Organization, Service, Offer of FAQPage). Score 0.

**2. Leesbaar voor AI: 2 op 3.** Bewijs: de FAQ heeft duidelijke vragen als koppen, maar de prijs (€79 Short Ride, max. 2 uur) staat alleen op de homepage, niet in de FAQ.

**3. Vermeldingen door anderen: 2 op 3.** Bewijs: 4,8 sterren uit 91 Google-reviews, en vermeld op de vergelijkingssite huureenstuur.be.

**4. Echt genoemd in AI-antwoorden: 2 op 3.** Bewijs: genoemd in 2 van de 3 runs, bij Google als eerste.

**5. Autoriteit: 3 op 3.** Bewijs:
- Eigen cijfers: 5.000 ritten per maand, meer dan 2.000 chauffeurs in België, Nederland en Duitsland.
- Pers: VRT NWS (19 sept. 2026, https://www.vrt.be/vrtnws/nl/2026/09/19/viktor-verhulst-gert-verhulst-investeren-in-chauffeursdienst-get/), Forbes België, Club Brugge Business.
- Erkenning: Gert en Viktor Verhulst zijn investeerder, Viktor is creatief directeur.
- Eigen observatie, zeer recent en nog niet online terug te vinden: James Cooke noemde Get Driven in De Slimste Mens.
- De AI las geen van deze bronnen in mijn live query.

**6. Zoeken op de merknaam: 3 op 3.** Bewijs: "Get Driven" in Google: eigen site bovenaan met subpagina's, plus een bedrijfskaart.

**Totaal: 12 op 18, aanwezig.**

Mijn live query liet zien dat Google twee eigen pagina's van Get Driven las en het als eerste noemde, en dat Claude alleen één vergelijkingssite las.

Vijf tips om Get Driven vaker gevonden te laten worden:

1. **Voeg gestructureerde data toe.** Zet FAQPage op de FAQ en Service met een prijs (Offer) op de dienstpagina, zodat een machine de vragen en de prijs in vaste velden leest.
2. **Zet de vraag van de klant als kop op de eigen site.** Bijvoorbeeld: "Kan ik een chauffeur sturen als ik te veel gedronken heb?", met het antwoord in één zin en het tarief erbij. Een AI kan zo het antwoord letterlijk overnemen.
3. **Zorg dat vergelijkingssites Get Driven noemen en de juiste gegevens tonen.** Claude las alleen huureenstuur.be. Staat Get Driven daar niet, of met oude gegevens, dan wordt het niet genoemd. Vraag de site om een update of een vermelding.
4. **Maak een pagina voor de situatie in Gent.** Een pagina over chauffeursdiensten in Gent, met de avondtoeslag van €4,99 en de rit naar huis met de eigen auto, sluit aan bij de vraag die ik stelde. Google las al twee eigen pagina's, dus de eigen sites zijn de sterkste hefboom.
5. **Zet de pers, de cijfers en Viktor Verhulst op een pagina van de eigen site.** De pers en de cijfers staan nu buiten de eigen site, en de AI las geen van die bronnen in mijn live query. Een aparte pagina met de cijfers, de pers en de investeerders is leesbaar voor een AI.

## Mijn tool leest een bron
Het document is de FAQ voor klanten van GetDriven, van getdriven.app. Ik heb hem letterlijk overgenomen in `build/bronnen/getdriven-faq.md`. Mijn testset heeft vijf vragen: vier die het document beantwoordt en één die het niet beantwoordt (B01 tot B05). Score: **5 op 5 juist** (n = 5, 1 run, claude-haiku-5-5).

Eén correctie: het juiste antwoord bij B04 heb ik na de run aangepast. Mijn eerste versie las het document verkeerd: "Ja, de verzekering dekt schade aan het voertuig van de klant." Het juiste antwoord is: niet standaard. Schade aan je eigen auto door de chauffeur valt onder je eigen omnium. Met de aanvullende verzekering van €3 per uur is ze wel gedekt.

Bij het nakijken: B04 klopt inhoudelijk, maar begint misleidend met "Ja". B05 klopt, al gaf de tool veel extra informatie die niet gevraagd was.
