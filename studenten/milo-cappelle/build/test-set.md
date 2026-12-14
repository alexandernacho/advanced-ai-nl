# Testset

Bron: bekendmakingen van openbare onderzoeken omgevingsvergunning, gemeenten. Adressen en namen van aanvragers weggelaten. Extra moeilijkheid: T12 tot T14 zijn Waalse aanvragen (Komen-Waasten, in het Frans) en gelden als extra moeilijkheid voor de test.

| ID | Input | Interessant | Soort werk | Waarom | Run 1 | Run 2 |
|---|---|---|---|---|---|---|
| T01 | Aanvraag voor: stedenbouwkundige handelingen, het verkavelen van gronden. Kort omschreven: bijstellen van verkaveling met name splitsen van lot 11 in 2 loten, reliëfwijziging, aanleggen van keermuren en regulariseren van wijzigen van inplanting opritten. *(Zonnebeke, 2026)* | ja | grondwerk | Wij hebben al vaker keermuren geplaatst, al wordt dit niet vaak gedaan, en een reliëfwijziging moet volgens mij met een kraan gebeuren. | ja, grondwerk | ja, grondwerk |
| T02 | Aanvraag voor: stedenbouwkundige handelingen. Kort omschreven: nivellering akkerland in functie van verbeterd bodembeheer. *(Zonnebeke, 2026)* | onzeker *(was: ja, aangepast in week 3)* | grondwerk | Nivelleren doen we vaak bij grondwerken, als het groot genoeg is om met de kraan te doen. Maar de oppervlakte staat niet in de beschrijving, dus de tool had gelijk met onzeker. | onzeker, grondwerk | onzeker, grondwerk |
| T03 | Aanvraag voor: stedenbouwkundige handelingen. Kort omschreven: verbouwen en uitbreiden van meergezinswoning na slopen van bestaande aanbouw. *(Zonnebeke, 2026)* | ja *(was: onzeker, aangepast in week 4)* | beide *(was: afbraak, aangepast in week 4)* | Het slopen van een aanbouw wordt vaak gedaan, maar ik heb geen idee hoe groot de aanbouw is. Week 4: een ontbrekende grootte is geen reden voor onzeker (zie T01), dus ja. Bij een uitbreiding moeten ook fundering of buizen gelegd worden (zie T12), dus beide. | onzeker, afbraak | onzeker, afbraak |
| T04 | Aanvraag voor: stedenbouwkundige handelingen, de exploitatie van een of meerdere ingedeelde inrichtingen of activiteiten. Kort omschreven: bouwen van een gesloten mestsilo en 2 sleufsilo's, afbraak stallen, aanleggen extra verharding en regularisatie bedrijfsgebouwen en verharding. *(Zonnebeke, 2026)* | ja | beide | Afbraak van stallen is afbraakwerk, en de verharding erna is grondwerk. | ja, beide | ja, beide |
| T05 | Aanvraag voor: stedenbouwkundige handelingen, de exploitatie van een of meerdere ingedeelde inrichtingen of activiteiten. Kort omschreven: bouwen stal, bijgebouw, voedersilo's en kelders, aanleg talud, wadi en vijver, verharding en keermuur, wijzigen van een varkens- en pluimveehouderij. *(Ieper, beslissing 2026)* | ja | grondwerk | Aanleg van talud, wadi en vijver, verharding en keermuur zijn allemaal dingen die wij doen bij grondwerken. | ja, grondwerk | ja, grondwerk |
| T06 | Aanvraag voor: stedenbouwkundige handelingen, de exploitatie van één of meerdere ingedeelde inrichtingen of activiteiten. Kort omschreven: slopen van 2 varkensstallen en een garage, oprichten van een melkveestal en een overdekte mestvaalt, aanleggen van verhardingen en aanpassen van milieurubrieken. *(Hooglede, 2026)* | ja | beide | Het slopen van de varkensstallen en de garage valt onder afbraak, en de verhardingen zijn grondwerk. | ja, beide | ja, beide |
| T07 | Aanvraag voor: stedenbouwkundige handelingen, de exploitatie van één of meerdere ingedeelde inrichtingen of activiteiten. Kort omschreven: bouwen van een varkensstal, plaatsen van een biobed, aanleggen van een betonverharding, folieput, lavaput en mestput, plaatsen van voedersilo's en aanpassen van milieurubrieken (regularisatie). *(Hooglede, 2026)* | ja | grondwerk | Ik denk dat een lavaput en mestput met de kraan worden gemaakt. | ja, grondwerk | ja, grondwerk |
| T08 | Aanvraag voor: de exploitatie van één of meerdere ingedeelde inrichtingen of activiteiten. Kort omschreven: bijstelling voorwaarden kws afscheider. *(Hooglede, 2026)* | nee *(was: onzeker, aangepast na run 1)* | geen | Ik begreep de betekenis van deze aanvraag eerst niet. Het gaat alleen over de voorwaarden van een koolwaterstofafscheider, zonder afbraak of graafwerk, dus de tool had gelijk met nee. | nee, geen | nee, geen |
| T09 | Aanvraag voor: stedenbouwkundige handelingen. Kort omschreven: uitbaggeren en samenvoegen van 2 vijvers tot 1 vijver en plaatselijk herwerken van de afgraven grond. *(Hooglede, 2026)* | ja | grondwerk | Dit zijn graafwerken met de kraan. | ja, grondwerk | ja, grondwerk |
| T10 | Aanvraag voor: stedenbouwkundige handelingen. Kort omschreven: inrichten van praktijkruimte (pedicure) in woning. *(Hooglede, beslissing 2026)* | nee | geen | Dit heeft niets te maken met grond- en afbraakwerken, maar met het inrichten van iets. | nee, geen | nee, geen |
| T11 | Aanvraag voor: stedenbouwkundige handelingen. Kort omschreven: plaatsen van een weermast. *(Hooglede, beslissing 2026)* | nee | geen | Ik denk dat het plaatsen van een weermast niets te maken heeft met grond- en afbraakwerken. | nee, geen | nee, geen |
| T12 | Demande de permis d'urbanisme. Le projet consiste en la transformation et l'extension d'une habitation et présente les caractéristiques suivantes : la profondeur à partir de l'alignement est supérieure à 15 mètres en longueur et dépasse de plus de 4 mètres de long (en profondeur) les constructions situées sur les parcelles voisines. *(Komen-Waasten, 2026, Frans)* | ja | beide | Als er een gevel moet worden afgebroken voor de uitbreiding is het afbraak, en als er nieuwe fundaties en buizen moeten worden gelegd is dit grondwerk. | onzeker, onzeker | onzeker, geen |
| T13 | Demande de permis d'urbanisme. Le projet consiste en la régularisation de la construction d'un poulailler, d'un carport, de l'aménagement d'une piste d'équitation, d'une aire bétonnée et de l'installation d'un totem publicitaire et présente les caractéristiques suivantes : bien repris en zone agricole. Dérogation au plan de secteur. *(Komen-Waasten, 2026, Frans)* | nee | geen | Het is al gebouwd, dus geen werk. | onzeker, grondwerk | onzeker, grondwerk |
| T14 | Demande de permis d'urbanisme. Le projet consiste en l'installation d'une clôture métallique après démolition de la clôture existante et régularisation d'une allée carrossable imperméable et présente les caractéristiques suivantes : dérogation au plan de secteur : projet situé en zone de parc. *(Komen-Waasten, 2026, Frans)* | onzeker | afbraak | Deprez zou enkel de sloop van het bestaande hekwerk doen, maar dat hangt af van de grootte en hoe moeilijk het hek te slopen is. Het kan een betonnen hek van 3 meter hoog en 100 meter lang zijn, en dan is het meer dan 1 dag werk. Anders dan bij T01 is het dus niet zeker dat het meer dan 1 dag is. | onzeker, afbraak | onzeker, beide |

## Succespercentage

**Prompt v2, Haiku 4.5, 20 oktober 2026: "interessant" 23 op 28 juist, "soort werk" 25 op 28 juist (n = 14, 2 runs).**

Oudere cijfers: T01–T11 met v1 in week 3: 22 op 22 en 22 op 22 (n = 11, 2 runs).

## Volledige run v2 (20 oktober 2026)

Prompt v2, Haiku 4.5, alle 14 inputs elk 2 keer, apart, in een lege map, zonder tools. Ruwe antwoorden: `runs-v2-volledig.txt`. De kolommen Run 1 en Run 2 in de tabel bovenaan zijn oudere runs (T01–T11 met v1 in week 3, T12–T14 met v2 op 18 oktober).

| ID | Juist | Run 1 | Run 2 |
|---|---|---|---|
| T01 | ja, grondwerk | ja, grondwerk | **onzeker**, grondwerk |
| T02 | onzeker, grondwerk | onzeker, grondwerk | onzeker, grondwerk |
| T03 | ja, beide | ja, beide | ja, **afbraak** |
| T04 | ja, beide | ja, beide | ja, beide |
| T05 | ja, grondwerk | ja, grondwerk | ja, grondwerk |
| T06 | ja, beide | ja, beide | ja, beide |
| T07 | ja, grondwerk | ja, grondwerk | ja, grondwerk |
| T08 | nee, geen | nee, geen | nee, geen |
| T09 | ja, grondwerk | ja, grondwerk | **onzeker**, grondwerk |
| T10 | nee, geen | nee, geen | nee, geen |
| T11 | nee, geen | nee, geen | nee, geen |
| T12 | ja, beide | **onzeker**, **onzeker** | **nee**, **geen** |
| T13 | nee, geen | nee, geen | nee, geen |
| T14 | onzeker, afbraak | **nee**, afbraak | onzeker, afbraak |

Fout = vetgedrukt.

## Fouten (volledige run v2)

| Input | Veld | Run | Juist | Tool | Klasse |
|---|---|---|---|---|---|
| T01 | interessant | 2 | ja | onzeker | F6 Wisselend: run 1 zei ja |
| T03 | soort werk | 2 | beide | afbraak | F6 Wisselend: run 1 zei beide |
| T09 | interessant | 2 | ja | onzeker | F6 Wisselend: run 1 zei ja |
| T12 | interessant | 1 | ja | onzeker | F3 Gemist: ziet niet dat een uitbreiding van meer dan 4 m funderingen nodig heeft |
| T12 | soort werk | 1 | beide | onzeker | F4 Vorm: geen geldige keuze |
| T12 | interessant | 2 | ja | nee | F3 Gemist |
| T12 | soort werk | 2 | beide | geen | F3 Gemist |
| T14 | interessant | 1 | onzeker | nee | F6 Wisselend: run 2 zei onzeker |

Telling: F3 × 3, F4 × 1, F6 × 4.

## Fouten (eerdere runs T12–T14, 18 oktober)

| Input | Veld | Run | Juist | Tool | Klasse |
|---|---|---|---|---|---|
| T12 | interessant | 1 en 2 | ja | onzeker | F3 Gemist: ziet niet dat een uitbreiding van meer dan 4 m funderingen nodig heeft |
| T12 | soort werk | 1 | beide | onzeker | F4 Vorm: geen geldige keuze |
| T12 | soort werk | 2 | beide | geen | F3 Gemist |
| T13 | interessant | 1 en 2 | nee | onzeker | F5 Geweigerd: ziet de regularisatie, maar kiest niet |
| T13 | soort werk | 1 en 2 | geen | grondwerk | F2 Verzonnen: werk aan een piste en beton die er al liggen |
| T14 | soort werk | 2 | afbraak | beide | F2 Verzonnen: telt de oprit mee, die al gemaakt is |

Score van die runs: "interessant" 2 op 6, "soort werk" 1 op 6 (n = 3, 2 runs). Met de volledige run hierboven was T13 wel juist.
