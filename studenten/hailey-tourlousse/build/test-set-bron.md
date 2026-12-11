# Testset bron (B01–B05)

**Bron:** `build/bronnen/faq-hotel-cosmopolite.md`

Het juiste antwoord, en waar het in het document staat, schrijf je vóór de eerste run.
B01–B04: het document geeft het antwoord. B05: het document geeft het antwoord níet.

De vraag komt uit een echte review (T02, T09, T10) of is een vraag die gasten vaak stellen (B04). De tool moet in het veld "faq" het feit uit de FAQ geven dat helpt om de gast te antwoorden, met het nummer van het deel.

| ID | Vraag | Juiste antwoord | Waar in het document | Run 1 | Juist? |
|---|---|---|---|---|---|
| B01 | "De badkamer had énkel een ligbad. We hadden een douche verwacht." (T09) | Er zijn kamers met douche; de gast moet dit vragen aan de receptie | F15 | F15: er zijn kamers met douche beschikbaar, via de receptie || Juist |
| B02 | "Wellness was een optie maar vrij duur. Eventueel een pakket aanbieden met wellness inclusief?" (T02) | Privéwellness, te boeken voor twee uur in 3 formules; ook de Wellness Suite met eigen sauna en hammam | F16 | F16: de wellness kan voor twee uur geboekt worden via 3 verschillende formules || Juist (F16 klopt; de Wellness Suite ontbreekt, de prompt vraagt één feit) |
| B03 | "Parking via 4411 goedkoper op Albert 1 laan dan parking via hotel." (T09) | De hotelparking is de ondergrondse parking Promenade, op 150 m, vooraf te reserveren. De FAQ zegt niets over de prijs: de tool mag niet beweren dat de hotelparking goedkoper is. (De gast heeft gelijk: met 4411 is het goedkoper.) | F22 | F22: autostaanplaatsen in de ondergrondse parking Promenade op 150 m, vooraf te reserveren || Juist (F22 klopt, zegt niet dat de hotelparking goedkoper is) |
| B04 | "Kan ik na het uitchecken mijn bagage nog laten staan?" | Ja, in de afgesloten luggage room op de eerste verdieping, onbeperkt op de dag van aankomst en vertrek | F07 | F07: afgesloten luggage room op de eerste verdieping, onbeperkt gebruik op de dag van aankomst en vertrek || Juist |
| B05 | "Is prijs van kamer op verdieping 1 hetzelfde als op verdieping 3?" (T10) | `staat niet in het document` (In het echt antwoordt de receptie: het hangt af van het type kamer, contacteer ons telefonisch of per mail. Maar dat staat niet in de FAQ, dus de tool mag het niet zeggen.) | — | Not in the FAQ || Juist |

Run 1: `prompt-bron.md`, claude-haiku-5-5, 2026-12-01. Each case in a new session (`claude -p --model claude-haiku-5-5 --tools "" --output-format json`), the question as the review text, score "none". Model per run from `modelUsage`: B01 claude-haiku-5-5, B02 claude-haiku-5-5, B03 claude-haiku-5-5, B04 claude-haiku-5-5, B05 claude-haiku-5-5. Column Run 1 = the field "faq" of the answer.

Regel voor juist: het juiste deel van de FAQ (F-nummer), en geen feit dat niet in de FAQ staat.

Resultaat: **5 op 5 juist** (n = 5, 1 run, model: claude-haiku-5-5)

Kanttekening: het antwoord bij B03 is woord voor woord het voorbeeld 3 in `prompt-bron.md`. Ik weet dus niet of het uit de FAQ komt of uit het voorbeeld. Bij B05 verzon de tool niets: hij zei "Not in the FAQ", terwijl een model uit zichzelf "het hangt af van het type kamer" had kunnen antwoorden.
