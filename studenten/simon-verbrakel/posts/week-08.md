# Week 8: Gratis en privé, maar 5 van 10

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| CoinGecko (MCP, Claude Code) | ✘ publieke prijzen | ✘ | ✘ |
| Google Calendar (Claude-app) | ✔ iedereen kan me een uitnodiging sturen | ✔ mijn agenda en de gedeelde gezinsagenda | ✔ hij kan afspraken met gasten maken, dan vertrekt er een mail |
| Skill /defensielabel | ✔ nieuwsberichten van vreemden | ✘ | ✘ hij geeft alleen een label |
| Claude Code zelf (leest webpagina's, mijn map, kan commando's draaien) | ✔ webpagina's | ✔ mijn map | ✔ hij kan commando's draaien en dingen online zetten |
| Mijn Build lokaal (llama3.2 via Ollama) | ✔ nieuwsberichten van vreemden | ✘ | ✘ alleen localhost, geen internet |

Google Calendar en Claude Code hebben elk op zich al alle drie de benen. Ik knip been 3 weg: Calendar mag alleen lezen en geen afspraken maken, en Claude Code voert pas iets uit nadat ik "ja" zeg. Dat deed ik vandaag ook bij de installatie van Ollama: Claude Code las de webpagina's van Ollama en gaf me een script van het internet, maar ik las het commando en voerde het zelf uit.

Wat ik daardoor verlies: Claude plant niet meer zelf afspraken in. Die maak ik zelf, dat kost me een paar minuten per week.

## De trifecta van mijn capstone-plek

Mijn plek: een particuliere belegger die defensienieuws volgt (zie week 7).

| | Bij de belegger |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Nieuwsberichten van websites. Iedereen kan een artikel online zetten. |
| **2. Privédata** | ✘ Zolang ik de tool niet koppel aan mijn beleggingsapp. |
| **3. Weg naar buiten** | ✔ Als een connector zelf links opent om nieuws op te halen. |
| **Het been dat ik wegknip** | 2: de tool wordt nooit gekoppeld aan de beleggingsapp. Kost: ik kijk zelf welke aandelen ik heb. |
| **Shadow AI** | Beleggers plakken nu al nieuws en hun portefeuille in hun eigen ChatGPT en vragen "moet ik kopen?". |
| **Zelfzeker fout** | Een fout label positief: de belegger koopt te vroeg en verliest geld. Alleen hij merkt het, en pas later. |

## Mijn Build op mijn eigen laptop

**Mijn verwachting vooraf:** iets lager dan in de cloud, omdat het een kleiner model is, maar zeker niet slecht.

| | Cloud (week 5, 27 oktober) | Lokaal (9 december) |
|---|---|---|
| Model | Claude Haiku 5.5 | llama3.2 (via Ollama) |
| Geheugen van mijn laptop | niet van belang | 8 GB |
| Score op T01–T10 | 10 van 10 | 5 van 10 |
| Kost per run | €0,00077 (week 4), €0,00038 (gemeten in week 5) | €0 |
| Tijd per input | niet gemeten | 1,8 tot 4,6 s |
| Hoe faalde het? | geen fouten | te snel positief (T01, T02, T03), verkeerde categorie bij T08 en T10; het formaat was wel altijd juist |
| Waar ging mijn data naartoe? | De servers van Anthropic | Bleef op mijn laptop |

Mijn resultaten per input, naast mijn vorige runs:

| Input | Week 3, run 1 (prompt v2) | Week 5, Sonnet 5.5 | Week 5, Haiku 5.5 | Week 5, Opus 5.5 | Lokaal (llama3.2) |
|---|---|---|---|---|---|
| T01 | goed | fout | goed | goed | fout |
| T02 | goed | fout | goed | goed | fout |
| T03 | goed | goed | goed | goed | fout |
| T04 | goed | goed | goed | goed | goed |
| T05 | goed | goed | goed | goed | goed |
| T06 | goed | goed | goed | goed | goed |
| T07 | goed | goed | goed | goed | goed |
| T08 | fout | goed | goed | goed | fout |
| T09 | goed | goed | goed | goed | goed |
| T10 | goed | goed | goed | goed | fout |
| **Score** | 9 van 10 | 8 van 10 | 10 van 10 | 10 van 10 | 5 van 10 |

Week 3: T01 telt als goed na de aanpassing van mijn label naar onzeker (zie build/log.md). Week 5: prompt v3, 1 run per model. Lokaal: dezelfde prompts als in week 5, niet aangepast.

Het lokale model deed het anders op T01, T02, T03, T08 en T10. Haiku had die alle vijf juist.

Drie keer zei het positief terwijl dat niet klopte. Bij T01 zag het een "geslaagde top" als positief, maar er staat geen budget in. Bij T02 werd een staakt-het-vuren "meer militaire activiteit". Bij T03 was een nieuwe CEO positief, terwijl mijn prompt zegt dat zoiets neutraal is. Het model reageert op losse woorden in plaats van mijn regels te volgen. Bij T08 en T10 koos het de verkeerde categorie: vredesgesprekken tussen Oekraïne en Rusland waren voor het model "niets met defensie".

Het formaat was wel altijd juist: elk antwoord was Label plus Reden. En het was snel: 1,8 tot 4,6 seconden per input, gratis, en mijn data bleef op mijn laptop.

Ik vroeg het model zonder internet ook "Wat is het nieuws van vandaag?". Het verzon artikels, met namen erbij, zonder te zeggen dat het dat niet kon weten. Dat is zelfzeker fout.

Klopte mijn verwachting? Half. Lager klopte, "zeker niet slecht" klopte niet: 5 van 10 is de helft.

Zou mijn belegger lokaal draaien? Nee. Haiku haalt 10 van 10 voor ongeveer €0,42 per jaar (1.100 runs). Nieuwsberichten zijn openbaar, dus privacy is hier geen reden om lokaal te draaien.
