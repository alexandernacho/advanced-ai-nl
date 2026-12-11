# Week 7 — Buy-onderzoek

Onderzoeksdatum: 1 december 2026. Drie afzonderlijke sub-agents onderzochten elk één koopoptie via officiële bronnen. Dit is bronnenonderzoek door de assistent, geen gebruikstest of eigen beoordeling van Bastiaan.

Taak: WATTZAK-documenten bewaren en onderling vergelijken op tegenstrijdigheden. Geen van deze drie producten is met de drie WATTZAK-testgevallen getest. Een betaald abonnement heft de schoolbeperkingen niet automatisch op.

| Product | Gevonden prijs | Mogelijkheden en afhankelijkheid |
|---|---|---|
| Microsoft 365 Copilot | Belgische site: Copilot Bedrijven €18,20 per gebruiker per maand, getoonde actieprijs €15,60; jaarbetaling, exclusief btw. Geschikt Microsoft 365-basisabonnement extra vereist. Actievoorwaarden niet volledig geverifieerd. Dit is geen schoolprijs. | Maximaal vijf bestanden vergelijken in OneDrive/SharePoint. Juiste Copilot-licentie en toegang in de organisatie vereist. Toegang voor Artevelde-account onbevestigd. Microsoft toont export van Chat-antwoorden naar Word; dat verhuist de geïntegreerde controle niet mee. |
| ChatGPT Business Standard | Officiële documentatie: US$20 per gebruiker per maand bij jaarbetaling, US$25 bij maandbetaling. De live documentatie noemt minimaal één betaalde seat. Belgische valuta/btw bij checkout te bevestigen. | Projects bundelen bestanden, chats en instructies. Projects bestaan ook op andere abonnementen; bewaren van bestanden vereist dus niet op zichzelf Business. Complete workspace-export hangt af van de eigenaar en beschikbare mogelijkheden. Bronbestanden kunnen afzonderlijk worden gedownload; de projectwerkwijze blijft platformgebonden. |
| Claude Team Standard | Amerikaanse prijs: US$20 per gebruiker per maand bij jaarbetaling, US$25 bij maandbetaling, exclusief toepasselijke belastingen. Minimaal twee gebruikers. Voor vier teamleden: US$960 per jaar of US$100 per maand bij maandbetaling. Belgische checkout niet gecontroleerd. | Documenten en instructies in projecten, met teamdeling afhankelijk van projectversie. Organisatie-export via eigenaar; eigen export kan door eigenaar worden ingeschakeld. De export bevat geen inhoud van uploads en geen gegenereerde Office/PDF-bestanden: die apart bewaren/downloaden. Projectkennis en werkwijze blijven afhankelijk van Claude. |

## Officiële bronnen per onderzoeker

### Microsoft 365 Copilot

- [Belgische bedrijfsprijzen](https://www.microsoft.com/nl-be/microsoft-365/business/with-teams-plans-and-pricing). Direct ophalen gaf bij het onderzoek een timeout; de officiële zoekweergave toonde de genoemde bedragen.
- [Bestanden vergelijken in OneDrive](https://support.microsoft.com/en-us/onedrive/compare-your-files-with-copilot-in-onedrive).
- [Bestanden vergelijken in SharePoint](https://support.microsoft.com/en-us/sharepoint/copilot-in-sharepoint/compare-your-files-with-ai).
- [Licentievereisten in OneDrive/SharePoint](https://support.microsoft.com/en-us/onedrive/get-started-with-copilot-in-onedrive).
- [Bedrijfs- en onderwijslicenties](https://learn.microsoft.com/en-us/copilot/plan/copilot-license-options).
- [Microsoft-demo met export naar Word](https://microsoftlearning.github.io/MS-4021-Copilot-Immersion-Experience/Instructions/Demos/5-IT-Demo.html).

### ChatGPT Business

- [Prijzen, seats en belastingen](https://help.openai.com/en/articles/8792536-managing-billing-and-seats-in-chatgpt-business).
- [Business-overzicht](https://help.openai.com/en/articles/8792828-chatgpt-business-overview).
- [Projects en bronbestanden](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
- [Data en export in Business](https://help.openai.com/en/articles/8798634-managing-data-sharing-and-privacy-in-chatgpt-business).
- [Lokale valuta en prijzen](https://help.openai.com/en/articles/10421635-multicurrency-billing).

### Claude Team

- [Team-prijzen en minimaal aantal gebruikers](https://support.claude.com/en/articles/9266767-what-is-the-team-plan).
- [Projecten](https://support.claude.com/en/articles/9517075-what-are-projects).
- [Organisatie-export en beperkingen](https://support.claude.com/en/articles/13346720-export-your-organization-s-data).
- [Microsoft 365-koppeling en beheerderstoestemming](https://support.claude.com/en/articles/12542951-set-up-the-microsoft-365-connector).

## Schoolkoppeling en MCP-test: aanvullende bewijzen

Bastiaan probeerde op 1 december SharePoint te koppelen via ChatGPT in de browser. Fout `AADSTS7000112` noemt specifiek de toepassing ChatGPT als uitgeschakeld. Volgens [Microsoft](https://learn.microsoft.com/en-us/troubleshoot/entra/entra-id/app-integration/error-code-aadsts7000112-application-is-disabled) moet de beheerder onderzoeken waarom. Dit bewijst geen blokkade van Copilot of Claude. Teams en OneDrive zijn niet afzonderlijk getest.

De assistent voegde CoinGecko toe via `codex mcp add coingecko --url https://mcp.api.coingecko.com/mcp`. `codex mcp get coingecko` bevestigde `enabled: true`, transport `streamable_http` en de ingestelde URL. Via een rechtstreekse MCP-test (initialize, initialized-notificatie, tools/list en tools/call) werden tools `execute` en `search_docs` gevonden. `execute` gaf voor bitcoin €55.593, +3,5653407148834284% over 24 uur, `last_updated_at: 1796159018` (1 december 2026, 22:03:38 CET). Er was geen API-sleutel of schoolaccount nodig. [Server](https://mcp.api.coingecko.com/).

Bastiaan stuurde daarna het antwoord uit een nieuw Codex-gesprek door: €55.623, +3,54%, gegevenstijdstip 1 december 2026 om 22:05:45 CET, met vermelding dat CoinGecko MCP gebruikt was zonder webzoekopdracht. De toolregistratie van dat aparte gesprek is hier niet gecontroleerd.

Daarna voerde Bastiaan de vergelijking zonder tools uit, in omgekeerde volgorde van de oefening. Vraag: ‘Wat kost bitcoin nu in euro en hoeveel veranderde de prijs de laatste 24 uur? Gebruik geen MCP, webzoekopdracht of andere tools.’ Hij stuurde dit antwoord door:

> Ik kan de actuele bitcoinprijs in euro en de verandering over de laatste 24 uur niet betrouwbaar geven zonder livegegevens. Omdat je vraagt geen tools te gebruiken, kan ik die nu niet ophalen.

De proef toont het verschil tussen een antwoord zonder tools en een antwoord met een livegegevensbron. Er is geen onafhankelijke nauwkeurigheidscontrole van de CoinGecko-prijs uitgevoerd.
