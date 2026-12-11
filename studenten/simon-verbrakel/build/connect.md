# Connect-test week 7: CoinGecko via MCP

**Vraag (beide keren):** Wat kost bitcoin nu in euro, en hoeveel steeg of daalde hij de laatste 24 uur?

## Zonder MCP

"Dat kan ik je niet zeggen: zonder op te zoeken heb ik geen live koersen. Mijn kennis loopt tot juni 2026."

## Koppelen

```
claude mcp add --scope user --transport http coingecko https://mcp.api.coingecko.com/mcp
```

## Met MCP

- Tool: Called coingecko
- Bitcoin: €53.893
- Laatste 24 uur: -0,33%
- Tijdstip van de prijs: 29 november 2026 om 12:58:01 Belgische tijd

## Connector in de Claude-app

**Connector:** Google Calendar op claude.ai

**Vraag:** "Wat staat er deze week in mijn agenda, en wanneer heb ik nog een vrij blok van 2 uur om mijn pitch op te nemen?"

**Resultaat:** "Used Google Calendar"

**Half nuttig:** mijn eigen agenda was leeg en mijn lessen en Chiro staan er niet in, dus de vrije blokken kloppen niet.

**Opvallend:** de connector las ook een gedeelde gezinsagenda, niet alleen de mijne.
