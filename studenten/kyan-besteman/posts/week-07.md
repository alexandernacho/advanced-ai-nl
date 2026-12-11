# Week 7: Connect, niet Buy, voor de NMBS-klantenservice

## Mijn skill

Vroeger moest ik Claude bij elke slide opnieuw vragen om hem uit te leggen. Daarna volgden veel bijvragen, waardoor ik ± 5 minuten per slide verloor.

Mijn skill `slide-uitleg` houdt nu rekening met mijn ADD:
- sleutelwoorden staan vetgedrukt
- korte zinnen
- ezelsbruggetjes
- snap ik het niet, dan krijg ik een andere uitleg met een ander voorbeeld, geen langere

Ik testte hem op 3 slides: 3 van de 3 waren goed. De uitleg was concreet en duidelijk, en de voorbeelden kwamen uit het echte leven.

## Mijn connector

Ik koppelde Gmail in de Claude-app. Ik vroeg: "Geef mij mijn laatste belangrijke mails, van personen of bedrijven die mij persoonlijk stuurden, niet via automatische mails."

Claude gaf een tabel met 4 persoonlijke mails en filterde de automatische mails eruit. Het zette er ook bij wat ik nog moest opvolgen. De datums klopten, ik vond geen fouten. Toestemming vroeg de app alleen bij het koppelen. Het nuttigste: ik zag snel welke mails belangrijk waren.

Daarnaast koppelde ik CoinGecko als MCP-server in Claude Code. Zonder koppeling wist Claude de bitcoinprijs niet. Met koppeling gaf het € 54.508 (+1,14 % in 24 uur), bijgewerkt om 12:57, het moment waarop ik de vraag stelde.

## Build, Connect, Buy

| | Voor de NMBS-klantenservice | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn prompt omzetten in een skill, of in een chatbot waarin ik de klantenreactie kopieer. | Bijna niets. De prompt is gewone tekst en van mij. Andere AI-tools zoals Codex kunnen hem ook lezen, maar dat heb ik niet getest. |
| **Connect** | Claude gekoppeld aan SAP: het haalt de info uit de klantenreactie én zoekt zelf de gegevens op in het CRM (abonnement, online aankoop, naam). De medewerker kijkt alleen na of alles klopt. | Weinig: MCP is een open standaard, dus een andere AI kan dezelfde koppeling gebruiken. Het grootste risico: klantgegevens zijn privé. Mijn baas en de IT-dienst moeten eerst toestemming geven. |
| **Buy** | SAP Service Cloud: de AI zit al in ons CRM, maar moet waarschijnlijk apart aangezet en betaald worden (via "AI Units", prijs op aanvraag). Of Reply Anything2Order, een extra programma dat mails omzet naar SAP-gegevens (± € 28.000 + € 15.000 opstart, niet gecontroleerd). | Veel: het programma is van SAP of Reply. Verdubbelt de prijs, dan kunnen we niets doen. Overstappen is moeilijk, zeker bij SAP, omdat ons hele CRM daar al op draait. |

**Mijn advies:** Connect, want mijn prompt had 25 van de 30 klantenreacties juist. Gekoppeld aan SAP kan hij ook zelf de klantinfo opzoeken. Buy is nog onbewezen en de prijs is onbekend.
**Wat me van mening doet veranderen:** als SAP of Reply in een demo met geanonimiseerde klantenreacties meer dan 25 van de 30 juist heeft, en de prijs bekend en betaalbaar is.
