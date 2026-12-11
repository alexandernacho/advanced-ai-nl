# Week 8: Werkt zonder internet en cloud, maar niet zonder fouten

## De trifecta van mijn AI

Ik gebruik verschillende tools zoals Claude (in de browser), Claude Code, Google AI en Gemini. Claude in de browser gebruik ik het meest. Het kan mijn mails uitlezen, concepten maken en mails zelf versturen. Het heeft ook een geheugen dat dingen over mij onthoudt, zoals wie ik ben, welke hobby's ik heb en welke richting ik volg.

Claude Code gebruik ik voor alles van het vak Advanced AI for Business. Het kan bestanden lezen en uitschrijven in mijn mappen die verbonden zijn. Het kan ook commando's uitvoeren in PowerShell. Ook het pushen naar mijn fork op GitHub doet hij voor mij, ik moet enkel zelf de pull request doen.

Ik nam een gesprek met Claude over mijn afstudeerstage. In dat gesprek vroeg ik Claude om in de browser te zoeken naar bouwbedrijven waar meer dan 20 mensen werken en er een verantwoordelijke is voor de werfvoorbereidingen, omdat ik graag in deze sector mijn stage zou doen. Daarna stuurde ik hem mijn zelfgeschreven algemene motivatiebrief en vroeg hem om die per bedrijf te personaliseren. De drie benen:

- **Tekst van vreemden: ja.** Claude zocht op het internet naar bedrijven rond Ieper en las hun websites.
- **Privédata: ja.** Claude kende mijn studie, mijn vakantiejob bij Deprez en mijn criteria uit zijn geheugen, en las mijn motivatiebrief en mijn cv.
- **Naar buiten sturen: ja.** Gmail is gekoppeld, dus Claude kan een mail met mijn brief en cv naar die bedrijven sturen.

Ik zou het derde been uit dit gesprek eruit laten, omdat ik hier het minst verlies. Ik koppel Gmail los van Claude en laat hem enkel de mails per bedrijf als tekst klaarzetten. Het versturen per bedrijf is niet veel werk, en als ik het zelf doe, ben ik altijd zeker dat de juiste mail naar het juiste bedrijf gaat. Alleen kost het wat meer tijd.

## De trifecta van mijn capstone-plek

Ik raad Deprez mijn eigen Build aan: een tool die bouwaanvragen van gemeenten sorteert, met Sonnet 5.5 in de cloud. Die zegt per aanvraag of ze interessant is en welke soort werk erin zit. De tool wordt gebruikt door de zaakvoerder en de persoon op kantoor die de werfbezoeken doet en de prijzen maakt. Zij willen in rustige periodes grotere werven vinden.

**Ziet de tool tekst die door vreemden is geschreven?** Ja. De tool ziet een tekst die door vreemden is geschreven, namelijk door de gemeente.

**Ziet de tool privédata?** Ja, je ziet in elke bekendmaking privé-informatie. Je ziet de naam van de aanvrager en het adres van het project (wat meestal een eigen huis of pand is). Dit zijn allemaal persoonsgegevens, ook al zijn ze openbaar. De interne gegevens van Deprez, zoals offertes en prijzen, kan de tool enkel zien als Deprez dit zelf koppelt aan de tool.

**Kan de tool iets naar buiten sturen?** Nee. De tool kan zelf niets versturen of delen. Hij heeft geen mail, geen internet en geen tools, en hij geeft alleen een antwoord terug op mijn scherm. De tekst gaat wel naar Anthropic, omdat Sonnet in de cloud draait en niet op het toestel zelf. Maar dit tel ik niet mee als been, omdat dit niet echt iets naar een andere persoon stuurt.

**Welk been zou Deprez wegknippen?** Het privédata-been zou kunnen. Dan zenden we alleen de omschrijving van de bekendmaking naar de cloud, en niet de naam en het adres van de aanvrager. Dan gaan er ook geen persoonsgegevens naar Anthropic. Wat we daardoor verliezen, is dat de tool niet meer kan zeggen wie de aanvrager is. We kunnen dan wel de bekendmakingen selecteren, maar niet weten van wie ze zijn. Dan moeten we zelf door de bekendmakingen zoeken om te weten welke aanvraag het is en van wie, zodat we contact kunnen opnemen. Dit been wegknippen is dus moeilijk. Ik kies daarom voor moeilijk wegknippen. Het is ook niet nodig: de tool heeft maar twee benen, dus de aanval werkt niet. Deprez moet vooral nooit het derde been toevoegen, bijvoorbeeld door de tool zelf mails te laten sturen naar aanvragers.

## Mijn Build op mijn eigen laptop

Het lokale model llama3.2 had in 1 run maar 4 op de 10 aanvragen juist op de rubriek "interessant", en maar 3 op de 10 juist op de rubriek "soort werk". Sonnet 5.5 haalde in 1 run op dezelfde aanvragen (T01 t/m T10) dan weer 10 op 10 bij "interessant" en 9 op 10 bij "soort werk" (bron: `build/lokaal.md`). Dus voor een bouwbedrijf, of specifiek voor mijn bedrijf Deprez, telt vooral het eerste cijfer, omdat ze vooral willen weten of het interessant is of niet. En llama3.2 zei op 7 van de 10 aanvragen "onzeker", dus zou Deprez veel belangrijke werven kunnen missen.
