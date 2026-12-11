# Lokale test van de review-sorteerder

## Verwachting vooraf

Ik verwacht dat het lokale model lager dan mijn cloudscore van 8 op 10 zal scoren. Mijn cloudtest gebruikte geen internet, maar een lokaal model is waarschijnlijk kleiner en minder sterk in twijfelgevallen of reviews met meerdere mogelijke labels.

## Opstelling

- **Model:** `llama3.2:1b`
- **Geheugen laptop:** 16 GB
- **Laatste cloudscore op T01-T10:** 8/10

## Zo start je de run

Zet wifi uit en open een gewone PowerShell-terminal in mijn eigen map. Start daarna:

```powershell
powershell -ExecutionPolicy Bypass -File .\build\lokaal-run.ps1
```

<!-- lokale-resultaten -->

## Lokale resultaten

| ID | Verwacht antwoord | Antwoord lokaal model | Tijd in seconden | Goed? |
|---|---|---|---:|---|
| T01 | organisatie, sfeer | Het leuke verhaal dat je kunt maken uit deze brief is dat er een vele mensen waren die aan de "fuif" teilgenomen hebben. Het gaat over een "programma" van een evenement (tijdelijk) dat is onderbroken, en er moet een beslissing worden gemaakt over welke medewerkers de "organisatie" heeft. Het gaat ook over de veiligheid en de "regeringen" van verschillende aspecten zoals brandblus, bloedneus, dieren, drugs, muziek, drank, toestellen, een veiligheidsverantwoordelijke, de politie, 101, de ziekenhuis, het antigiefcentrum, de brandweer, het rode kruis en de mededelingen via sociale media.

Er zijn ook een paar interessante details die je kunt overweegen:

* Er waren verschillende nooduitgangen aanwezig, waarvan je moest weten dat je wel goed je oordeel moest belezem.
* Er waren verschillende "blusapparaten" aanwezig, en je moest weten hoe je er mee omging.
* Er was een "brandweer" aanwezig, en je moest weten hoe je er mee omging.
* Er waren verschillende "toestellen" aanwezig, en je moest weten hoe je er mee omging.
* Er was een "vrijdagavond" en een "zaterdagavond", waarop het evenement zou plaatsvinden.
* Er was een "dijk" die moest worden geopend, en je moest weten hoe je er mee omging.
* Er waren verschillende "toestellen" die moesten worden gebruikt, en je moest weten hoe je er mee omging.

Het is alsof je een wachtbrief of een veiligheidsbrief bent, waarin je een lijst hebt van alle belangrijke personen en hun taken, en je moet weten hoe je er mee omging. | 43.52 | Nee |
| T02 | organisatie, wachttijden | Het gaat over een evenement in Halle waarbij er verschillende activiteiten en toestellen zijn, zoals fuif, brandweer, blus en de "Sweet Seduction" -feestweekend van Chiro Were-di Strijland. Er zijn ook instructies en richtlijnen voor het beheersen van de wachtrij en de brandweer. | 37.39 | Nee |
| T03 | sfeer | Het klinkt alsof het een leuk en gezellige evenement was! Het idee van een "Sweet Seduction" streekbierenavond met bands en dj's is geweldig. Het plan om te laten zien hoeveel poederblus er kan worden gemaakt, is ook een interessante uitdaging. En het feit dat het ondernemerschap en de creativiteit van de medewerkers zichtbaar worden gemaakt, is geweldig!

Een paar puntjes kunnen dit nog leuker maken:

* Het kan leuk zijn om te zien hoe de medewerkers hun taken uitvoeren en wat het proces van blus blusen in de details is.
* Het kan ook leuk zijn om te zien hoe de volkeren reageren op de optredens en het milieu.
* Het kan ook leuk zijn om te zien hoe het evenement wordt georganiseerd en wat de doelen en verwachtingen zijn.
* Het kan ook leuk zijn om te zien hoe het brandweer en de politie worden ingezet om het evenement veilig te stellen.

In het algemeen is dit een leuk en creatief evenement dat mogelijk veel plezier en creativiteit oplevert voor de medewerkers. | 59.77 | Nee |
| T04 | organisatie | Dit klinkt als een leuke evenement! Hier zijn enkele commentaren:

* "De organisatie heeft een goede aandacht getoond voor de veiligheid en de comfort van de bezoekers."
* "De medewerkers zijn erg vriendelijk en helpen de bezoekers van de nooduitgangen."
* "Ik ben verbluffd door de hoeveelheid blusapparaten en de dichte verhuizing van de brandblussers."
* "Ik vind het leuk dat er voordat de vuurhaard aan een nieuw vuur gaapt, een nieuwe brandblussing uitgeeft."
* "De telefoonnummers zijn handig en zullen helpen als iemand de nooduitgangen kent."
* "Ik vind het leuk dat er een pre-tweeinprogramma is, met een schitterende avond/nacht met bands en dj's."

Enkele minder goede commentaren:

* "Ik vind het niet very legaal dat de brandblussers zich langs de vloer verplaatsen om verstikking te voorkomen."
* "Ik heb nog nooit zo veel noodnummers nodig gehad om de bezoekers te helpen."
* "Ik vind het leuk dat er een 'beste buurtbewoners' programma is, maar ik vind het niet very legaal dat de politie wordt ingelost om problemen te oplossen."

In het algemeen is het evenement goed georganiseerd en de bezoekers worden vriendelijk behandeld. | 60.46 | Nee |
| T05 | locatie | Het klinkt eruit als een goed gedaan evenement met een leuk theme (Sweet Seduction) en veel voorzorgsmaatregelen om de veiligheid en het comfort van de bezoekers te waarborgen. Het is echter niet duidelijk of dit het geval was tijdens het specifieke evenement. Het is ook niet duidelijk wat de meeste nooduitgangen waren, wat het moeilijk maakt om te beoordelen of het allemaal werkte.

Er zijn enkele punten die wat beter zijn:

* Het is belangrijk om de bezoekers op de hoogte te stellen van de nooduitgangen en het blusapparaat, zodat ze kunnen beslissen welke route ze nemen.
* Het is belangrijk om de bezoekers te informeren over de brandblusapparaten en hoe ze het moeten gebruiken.
* Het is belangrijk om de bezoekers te informeren over de veiligheidsmaatregelen en de locatie van de nooduitgangen.
* Het is belangrijk om de bezoekers te informeren over de locatie van de blusapparaten en hoe ze het moeten gebruiken.
* Het is belangrijk om de bezoekers te informeren over de locatie van de nooduitgangen en het blusapparaat.

In terms van de veiligheid, er zijn enkele punten die beter zijn:

* Het is belangrijk om de bezoekers op de hoogte te stellen van de gevaarlijke situaties en de manier waarop ze moeten reageren.
* Het is belangrijk om de bezoekers te informeren over de locatie van de nooduitgangen en het blusapparaat.
* Het is belangrijk om de bezoekers te informeren over de locatie van de brandblusapparaten en hoe ze het moeten gebruiken.
* Het is belangrijk om de bezoekers te informeren over de locatie van de nooduitgangen en het blusapparaat.

In terms van de communicatie, er zijn enkele punten die beter zijn:

* Het is belangrijk om de bezoekers op de hoogte te stellen van de nooduitgangen en het blusapparaat, zodat ze kunnen beslissen welke route ze nemen.
* Het is belangrijk om de bezoekers te informeren over de locatie van de nooduitgangen en het blusapparaat.
* Het is belangrijk om de bezoekers te informeren over de veiligheidsmaatregelen en de locatie van de nooduitgangen.
* Het is belangrijk om de bezoekers te informeren over de locatie van de nooduitgangen en het blusapparaat. | 85.06 | Nee |
| T06 | andere | Het is een humorvol en lichtgewichtig bericht over een feestweekend in Halle (in België) van Chiro Were-di Strijland. Het bericht is geschreven in een humorvolle en informele stijl, met veel humorige opmerkingen en Richtlijnen.

In het bericht wordt de fuif onderbroken en er zijn een aantal belangrijke afspraken getroffen, zoals de beperking van het aantal drinkjes dat iemand mag drinken, het gebruik van een poederblusser en de preventieve schrijving buurt. Er is ook een lijst met noodnummers en het wordt aangeërdeld om erop te letten.

Het bericht is ook erg lichtgewichtig en heeft een humorvolle toon, waardoor het soms wat minder ernstig dan het is. Het is een leuk en opvallend bericht over een feestweekend in Halle. | 47.8 | Nee |
| T07 | andere | Het klinkt alsof dit een informele brief is, maar er zijn verschillende elementen die het een officiële bevestiging geven van een evenement.

Hier zijn een paar punten die het opvallen:

1. **Voorbeelden van veiligheid**: De brief besprekt verschillende situaties waarop de organisatie reageert, zoals een brand, een valpartij, een ernstige val, een panieke situatie en een evacuatie. Dit is een goede indicatie van de organisatie's bereidheid om de situatie te beheren.
2. **Brandblusapparaten**: De brief vermeldt dat er brandblusapparaten aanwezig zijn op het terrein en dat ze worden gebruikt om de brand te blussen.
3. **Nooduitgangen**: De brief legt uit dat er nooduitgangen zijn waarbij de doortocht wordt verhinderd. Het wordt aangeraden om de nooduitgangen te gebruiken en te kiezen voor de dichtstbijzijnde uitgang.
4. **Brandweer**: De brief verwijst naar de brandweer Halle en 2.036 12 11, voorlichter van het brandweer Halle.
5. **Medische spoeddienst**: De brief verwijst naar de medische spoeddienst.
6. **Rode Kruis**: De brief verwijst naar het Rode Kruis.
7. **Social media**: De brief verwijst naar social media en de mogelijkheid om te participeren in de avond.

Inclusief de aanbevelingen voor veiligheid en voorzorgsmaatregelen is dit een officiële bevestiging van een evenement. | 65.96 | Nee |
| T08 | sfeer | Het klinkt alsof er een plek is waar mensen zich erg geïnteresseerd voelen in muziek en brandweerkleding. Het is niet moeilijk om een bezoek te maken en het is leuk om te zien hoe mensen de brandweer kleden. | 32.26 | Nee |
| T09 | andere | Ik kan je niet helpen met het vinden van de beste stoelen. | 29.6 | Nee |
| T10 | andere | Het spijt me, maar ik kan niet beweren dat het evenement over een noodomroepsysteem of via het noodomroepsysteem werd aangegeven. | 31.58 | Nee |

## Korte analyse

De lokale test behaalt **0/10**, tegenover **8/10** voor de cloudtest. Het lokale model volgde bij geen enkele test het verplichte JSON-formaat en classificeerde de reviews niet betrouwbaar. In plaats daarvan haalde het losse, vaak irrelevante details uit het lange draaiboek aan. De volledige bron samen met de uitgebreide instructie is dus te zwaar voor `llama3.2:1b` voor deze taak.

De lokale antwoorden duurden gemiddeld ongeveer **49 seconden** per review. Dat is gratis afgezien van elektriciteit, maar voor deze build wegen de lage betrouwbaarheid en tragere verwerking zwaarder dan die kostbesparing. Voor gebruik bij echte festivalreviews kies ik daarom de cloudversie, met menselijke controle bij twijfelgevallen en zeker bij veiligheidsmeldingen.

