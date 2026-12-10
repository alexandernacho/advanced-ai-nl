# Week 8: Wie kan mijn AI laten lekken?

## De trifecta van mijn AI
Ik koppelde mijn Gmail aan Claude. De drie benen zaten erin: de AI leest mails van vreemden, hij ziet mijn hele mailbox, en hij kon mails versturen, beantwoorden en doorsturen.

Ik haalde het been "een weg naar buiten" niet helemaal weg. Ik zette versturen, beantwoorden en doorsturen op geblokkeerd in de Gmail-koppeling. Bij de test om een mail te versturen maakte de AI een concept en bood aan het via de ingebouwde browser te versturen. Dat been zit dus nog op een andere manier vast. Om het helemaal weg te halen, zou ik de browser en Claude in Chrome ook moeten uitzetten.

Ik heb geen bezwaar tegen dat de AI mails kan versturen, beantwoorden en doorsturen. Dat is veel makkelijker dan dat ik het zelf via Chrome moet doen, en ik gebruik het elke week voor mijn team en mijn vakantiejob. Ik zet die functies op "needs approval", zodat ik altijd weet wat er uitgaat. Het risico is dat een mail met verborgen opdracht de AI laat versturen. Ik beperk dat door elke verzending zelf te bevestigen, en door geen mails van onbekende afzenders met de AI te laten openen.

## De trifecta van mijn capstone-plek
Mijn capstone-plek is DB Hardwoods. De AI-tool die we overwegen, heeft twee taken: leads zoeken en een eerste kennismakingsmail opstellen.

| Been | Leads-tool | Mail-tool |
|---|---|---|
| **1. Onbetrouwbare tekst** | Websites van prospects die de tool leest | Binnenkomende mails van onbekende afzenders |
| **2. Privédata** | Alleen als de tool gekoppeld wordt aan de klantendatabase; anders weinig | Veel: de hele mailbox met klantcontact |
| **3. Weg naar buiten** | Gepersonaliseerde eerste mail naar prospects; alleen na controle | Samenvatten en antwoorden; alleen na controle |

Ik knip het derde been weg, zeker in het begin: de tool maakt alleen concepten, en niets gaat naar buiten zonder dat ik het zelf verstuur. Zo voer ik eerst een controle uit op elke mail. Dat is een keuze van mij, geen eigenschap van de tool, en ik schrijf erbij dat ik het later opnieuw bekijk.

## Mijn Build op mijn eigen laptop
Mijn laptop heeft 31,8 GB geheugen. Ik draaide `gemma4:e2b-it-q4_K_M` via Ollama, met dezelfde tien inputs (T01 tot T10) als in de cloud. Het script en de resultaten staan in `build/lokaal.md`.

**Score:** lokaal 2 op 10, cloud 18 op 20 (10 inputs, 2 runs). De vergelijking is niet helemaal gelijk: lokaal was er één run per input.

**Hoe het faalde:** acht keer F1, vol overtuiging het verkeerde antwoord. De grootste fout is de doelgroep: drie echte makers kregen `nee`, en de houthandel kreeg `ja`. Verzonnen e-mailadressen (F2) kwamen niet voor.

**Mijn verwachting klopte deels niet.** Ik verwachtte minstens 7 op 10, en dat klopte niet. Mijn verwachting dat het model e-mailadressen goed overneemt en niets verzint bij T02 en T04, klopte wel.

Een open model op mijn laptop is niet zomaar geschikt voor dit werk. Het verzon geen enkel e-mailadres, maar het koos de doelgroep vaak verkeerd.
