# Week 8

## De trifecta van mijn AI

| Connector | 1. Onbetrouwbare inhoud | 2. Privédata | 3. Weg naar buiten |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ documenten van banken en verzekeringen, wachtwoordresets | ✔ kan mails sturen |
| Google Drive | ✔ bestanden gedeeld met mij | ✔ verzekering van mijn auto, overheidsdocumenten met mijn gegevens | ✔ kan bestanden delen |
| Google Calendar | ✔ uitnodigingen van vreemden | ✘ (ik gebruik hem niet echt) | ✔ kan uitnodigingen sturen |
| Claude Docs | ✘ | ✘ | ✔ kan docs maken en bewerken |

Het been dat ik wegknip: 3. Claude moet altijd toestemming vragen als het iets naar buiten stuurt. Wat ik verlies: een beetje tijd, maar dat is niet erg, want het klaarzetten van mails bespaart me weer tijd. Eerlijk: bij gewone tekst klik ik op ja en lees ik het snel na. Zitten er bijlagen of links in, dan bekijk ik die wel.

## De trifecta van mijn capstone-plek

Mijn plek: een PT die zijn klanten opvolgt. Klanten sturen slordige berichtjes naar een Telegram-bot (later WhatsApp), de bot zet ze in de Excel van de coach.

| | Bij de PT |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Klanten sturen berichtjes naar een Telegram-bot (later WhatsApp). Iedereen die de bot kent, kan iets sturen. |
| **2. Privédata** | ✔ Eén document per klant: oefeningen, gewichten, reps, lichaamsgewicht, en in de notities of een apart tabblad blessures en hoe de klant zich voelt. De bot ziet enkel het document van de klant die het bericht stuurt. |
| **3. Weg naar buiten** | ✔ De bot antwoordt op Telegram ("ontvangen"), stelt vragen als hij twijfelt, en schrijft in het document. |
| **Het been dat ik wegknip** | 1: alleen geregistreerde klanten komen tot bij de AI. Een vreemde krijgt "neem contact op met je coach". Een klant mag zijn eigen data opvragen, want het is een progressievolger. Kost: de PT moet elke nieuwe klant registreren, maar dat kan ook met een andere AI. |
| **Shadow AI** | Vrienden van mij maken nu al schema's met AI: oefeningen, hoe je een oefening juist uitvoert, voedingsschema's. |
| **Zelfzeker fout** | De PT kijkt de progressie van zijn klant nog altijd na, en ziet snel als er iets fout is. De klant krijgt na `/klaar` een samenvatting en kan die zelf controleren. |

## Mijn Build op mijn eigen laptop

Ik verwachtte 10 van 10, omdat alles nu duidelijk genoeg is en het model vragen stelt als het iets niet weet. Het werd 3 van 10.

| | Cloud (mijn laatste meting) | Lokaal |
|---|---|---|
| Model | Claude Haiku 5.5 | gemma4:e2b-it-q4_K_M (Ollama) |
| Geheugen van mijn laptop | n.v.t. | 16 GB |
| Score op T01–T10 | 9 van 10 | 3 van 10 |
| Kost per run | $0,0061 (week 4) | € 0 |
| Tijd per input | niet gemeten | 3 à 4 s (eerste input 25 s) |
| Hoe faalde het? | T02: lopen niet herkend | 4× cijfers in de verkeerde kolom, 2× een gevoel als oefening, 1× twee oefeningen in één rij |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

| Input | Run 3, week 4 (Haiku 5.5) | Lokaal (gemma4) |
|---|---|---|
| T01 | goed | fout: 36 bij sets in plaats van gewicht |
| T02 | fout | goed |
| T03 | goed | fout: oefening ingevuld, maar het is een gevoel |
| T04 | goed | fout: zelfde als T03 |
| T05 | goed | fout: geen 2 rijen |
| T06 | goed | goed |
| T07 | goed | fout: sets in plaats van reps, reps in plaats van gewicht |
| T08 | goed | fout: reps en sets omgewisseld |
| T09 | goed | goed |
| T10 | goed | fout: gewicht staat er niet |
| **Score** | 9 van 10 | 3 van 10 |

Zonder wifi antwoordde Ollama gewoon. Claude gaf alleen: "API Error: Can't reach the API server". Op "Wat is het nieuws van vandaag?" zei het lokale model eerlijk dat het geen nieuws kent.

Waarom het verschil? Ik denk dat het model dat niet lokaal was veel meer kon nadenken en redeneren, omdat het op grote servers draait. Let op: mijn cloud-score is gemeten met een oudere prompt, zonder legende en bronregels. Er veranderden dus twee dingen tegelijk.

Zou de PT lokaal kunnen draaien? Ik zou het niet aanraden. Maar in de cloud gaan de blessures van klanten naar de servers van Anthropic. Om eerlijk te zijn weet ik niet hoe ik dat oplos. Ik zou het zelf niet zo erg vinden als Anthropic mijn schouderblessure kent. Maar bij de PT gaat het om de data van zijn klanten, niet de mijne.
