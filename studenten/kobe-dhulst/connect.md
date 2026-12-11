# Connect, 29 november 2026

## In de Claude-app: Gmail

- Connector: Gmail (in de app staan connectors onder "Plugins").
- Vraag: mijn meest recente mail in mijn Gmail.
- De app vroeg om toestemming.
- Het antwoord was juist.

## In Claude Code: CoinGecko (MCP)

`claude mcp add --transport http coingecko https://mcp.api.coingecko.com/mcp`, in een lege map. Model: Haiku 5.5. Vraag: "Wat kost bitcoin nu in euro, en hoeveel steeg of daalde hij de laatste 24 uur?"

| | Zonder koppeling | Met CoinGecko |
|---|---|---|
| Tools | geen | `mcp__coingecko__execute` |
| Antwoord | € 84.210,50, −1,37% | € 54.873, +0,81% |
| Klopt het? | nee, verzonnen: het model deed alsof het een website opvroeg (F2) | ja: zelf nagekeken bij CoinGecko om 18:16 (€ 54.873, +0,81%) |

Zonder koppeling zat het model er € 29.000 naast, en het klonk even zeker.

# Buy: welke app kan ik kopen om mijn mails te sorteren?

Gezocht op 29 november 2026. De prijzen verschillen per bron.

| App | Wat het doet | Prijs per maand | Bron en datum |
|---|---|---|---|
| SaneBox | Sorteert automatisch in je bestaande mailbox (ook Outlook) | Snack ± $ 9,49 maandelijks, $ 4,54 bij een plan van meerdere jaren | costbench.com/software/ai-productivity/sanebox (21 nov 2026), toolradar.com/tools/sanebox/pricing (8 nov 2026) |
| Clean Email | Inbox opruimen, regels, massaal uitschrijven | $ 9,99 maandelijks (1 inbox), $ 2,50 bij jaarlijks betalen | fastlancer.org, Clean Email review (17 nov 2026) |
| Shortwave | AI-mailapp die mails bundelt en samenvat | gratis voor persoonlijke Gmail, betaald vanaf $ 30 | costbench.com (nov 2026), thisandthat.chat/blog/shortwave-pricing (30 okt 2026) |

Shortwave werkt vooral met Gmail. Mijn schoolmail zit bij Microsoft.
