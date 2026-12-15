# Testset bron (B01–B05)

**Bron:** `build/bronnen/menu-dekastart.md`

Het juiste antwoord, en waar het in het document staat, schrijf je vóór de eerste run.
B01–B04: het document geeft het antwoord. B05: het document geeft het antwoord níet.

| ID | Vraag | Juiste antwoord | Waar in het document | Run 1 | Juist? |
|---|---|---|---|---|---|
| B01 | Hoeveel kost een liter kastart saus met vlees? | `16,90` | Saus, kastart met vlees of veggie, 1 ltr | versie 2: €16,90 · sectie: saus · gerecht: De Kastart saus (kastart met vlees of veggie), maat extra large (1 ltr) | ja |
| B02 | Hoeveel kost een potje chocomousse? | `6,80` | Dessert, chocomousse | versie 1: €6,80 · sectie: dessert · gerecht: chocomousse, noemde een maat terwijl er geen is · versie 2: €6,80 · sectie: Dessert · gerecht: Chocomousse · zegt "Er is geen maat bij vermeld" | versie 1: nee · versie 2: ja |
| B03 | Hoeveel kost een pintje? | `3,50` | Drank, Jupiler | versie 2: €3,50 · sectie: drank · gerecht: Jupiler · zegt dat "pintje" niet in het document staat | ja |
| B04 | Hoeveel kost een medium tagliatelle met kaas en champignons? | `18,90` | Tagliatelle, tagliatelle met kaas en champignons, medium | versie 2: €18,90 · sectie: tagliatelle · gerecht: tagliatelle met kaas en champignons (medium) | ja |
| B05 | Hoeveel kost een Duvel? | `staat niet in het document` | — | versie 2: zegt dat Duvel niet in het document staat, en noemt daarna alle drankjes met hun prijs | nee: geeft meer dan gevraagd, de regel "alleen antwoorden uit het document" is niet gevolgd |

Resultaat: **4 op 5 juist** (n = 5, 1 run, tool.md versie 2, model: vul zelf in)
