# Week 7: Mijn WATTZAK-skill en hulp bij de webshop

## Mijn skill

Vroeger moest ik telkens alle bestanden opnieuw uploaden en vragen of alles klopte en of de bestanden elkaar niet tegenspraken.

Nu zet ik bestanden in mijn app. Oudere bestanden blijven beschikbaar om nieuwe documenten mee te vergelijken. Dat gaat voor mij soepeler: ik hoef minder opnieuw te beginnen. De werkomgeving bewaart mijn bestanden; mijn skill `wattzak-update` bevat de controle-instructies. Nieuwe bestanden lever ik zelf aan.

De skill controleert tegenstrijdigheden en volgt openstaande problemen op, zonder brondocumenten inhoudelijk te corrigeren. Drie afzonderlijke sub-agents testten bestaande documenten. Ik beoordeelde de inhoudelijke controles als **3/3**. Nieuwe Teams-uploads verwerken is nog niet getest. Bij één test werden omliggende controlepunten meegelezen; dat werd gemeld en ze werden niet gebruikt. Zie de [testsamenvatting](../build/week-07-skill-tests.md).

## Mijn connector

Ik gebruikte de ChatGPT-extensie in Chrome om onze WATTZAK-website en webshop in Odoo in te stellen. Ik gaf aan hoe alles eruit moest zien en werken en controleerde daarna het resultaat. Het bedrag werd niet correct opgeteld wanneer je een product in de winkelwagen plaatste. Dat heb ik zelf ingesteld. Dit was browserbesturing.

Op 1 december probeerde ik SharePoint te koppelen via ChatGPT in de browser. Dat mislukte: `AADSTS7000112`, toepassing ChatGPT uitgeschakeld. Volgens [Microsoft](https://learn.microsoft.com/en-us/troubleshoot/entra/entra-id/app-integration/error-code-aadsts7000112-application-is-disabled) moet de beheerder onderzoeken waarom. Teams en OneDrive testte ik niet afzonderlijk. Dit bewijst geen Copilot-blokkade.

Voor MCP voegde de assistent op mijn verzoek **CoinGecko** toe aan Codex, zonder schoolaccount of API-sleutel. Ik testte daarna in een nieuw gesprek. Het antwoord meldde CoinGecko MCP zonder webzoekopdracht: **€55.623**, **+3,54%** over 24 uur, gegevenstijdstip **1 december 2026, 22:05:45 CET**. Daarna stelde ik de vraag zonder MCP, webzoekopdracht of andere tools. De AI antwoordde dat hij zonder livegegevens geen betrouwbare actuele prijs kon geven. Met MCP kreeg ik dus een prijs met tijdstip; zonder tools niet. Ik deed de vergelijking achteraf, in omgekeerde volgorde van de oefening.

## Build, Connect, Buy

Voor onze WATTZAK-documentcontrole:

| | Voor WATTZAK | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn eigen skill `wattzak-update`. | Instructies in een eigen Markdown-bestand; uitvoering nu via Codex en lokale bestanden. |
| **Connect** | Rechtstreeks onze documenten in Teams/SharePoint ophalen lijkt mij het makkelijkst. | SharePoint koppelen aan ChatGPT lukte niet: de toepassing is uitgeschakeld. |
| **Buy** | Copilot kan maximaal vijf bestanden vergelijken. Belgische bedrijfsprijs: **€18,20 p.p./maand**, getoonde actieprijs **€15,60**, jaarlijks betaald, excl. btw en plus vereist basisabonnement; gecontroleerd op **1 december 2026**. Geen schoolprijs. | Toegang met mijn Artevelde-account is onbevestigd. Antwoorden kunnen volgens Microsoft naar Word; de geïntegreerde controle blijft afhankelijk van Microsoft. Niet zelf getest. |

Drie sub-agents onderzochten Copilot, ChatGPT Business en Claude Team. Prijzen, exportbeperkingen, bronnen en MCP-testdetails staan in het [onderzoeksverslag](../build/week-07-buy-onderzoek.md). Geen koopoptie is met mijn WATTZAK-testset getest.

**Mijn advies:** voorlopig mijn skill blijven gebruiken, omdat de rechtstreekse koppeling geblokkeerd is.

**Wat me van mening doet veranderen:** zodra ik toestemming krijg en de koppeling beschikbaar is, kies ik daar meteen voor.
