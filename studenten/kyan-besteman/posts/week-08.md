# Week 8: Lokaal gokt, de cloud twijfelt

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail (Claude-app) | ✔ iedereen kan me mailen | ✔ al mijn privémails | ✔ kan zelf iets versturen |
| CoinGecko (MCP) | ✘ alleen publieke koersen | ✘ | ✘ stuurt niets naar buiten |
| Zoeken op het web | ✔ een website kan iedereen maken | ✘ leest geen geheime gegevens | ✔ via een link kan info weglekken |
| Claude Code | ✔ leest bestanden van anderen | ✔ aan mijn eigen bestanden en sleutels | ✔ draait commando's, pusht naar GitHub |

Gmail heeft ze alle drie. Iedereen kan me mailen, het leest mijn privémails en het kan zelf iets versturen. CoinGecko scoort overal ✘. Het leest alleen publieke koersen en stuurt niets naar buiten.

Bij zoeken op het web zijn het er twee. Een website kan iedereen maken en via een link kan er info weglekken, maar geheime gegevens leest het niet. Claude Code zelf heeft er weer drie. Het leest bestanden van anderen en kan aan mijn eigen bestanden en sleutels. Het kan ook commando's draaien en naar GitHub pushen.

Gmail en Claude Code zijn dus het riskantst. Zoeken op het web valt op zich mee, maar gebruik je het samen met Gmail in één sessie, dan heb je toch alle drie.

Ik knip been 3 weg: ik verstuur zelf. Claude kan geen mails meer versturen, enkel in drafts plaatsen. Het kost voor mij niet veel tijd om de mails te lezen en goed te keuren zodat ze verzonden kunnen worden. Hierdoor ben ik ook beter beveiligd tegen prompt injection: een vreemde kan Claude via een mail niet meer laten versturen wat hij wil.

## De trifecta van mijn capstone-plek

| | Bij de NMBS-klantendienst |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Klanten kunnen via het CRM eender wat sturen |
| **2. Privédata** | ✔ In SAP zit veel klantinfo |
| **3. Weg naar buiten** | ✘ De AI kan zelf geen brieven versturen |
| **Het been dat ik wegknip** | 3: een medewerker checkt alles eerst en verstuurt het zelf. Kost weinig, want het zoekwerk valt toch weg. |
| **Shadow AI** | Collega's gebruiken nu al AI en geven daar klantgegevens aan |
| **Zelfzeker fout** | Een boete wordt onterecht geannuleerd, of net niet. De AI moet altijd tonen waar in SAP hij de info vond. |

Bij de NMBS-klantendienst zijn twee benen zeker aanwezig: klanten kunnen via het CRM eender wat sturen en in SAP zit veel klantinfo. Het derde been is er niet, want de AI kan zelf geen brieven versturen. Een medewerker checkt alles eerst en verstuurt het zelf. Zo blijft het best, en dat kost de NMBS weinig, want het zoekwerk, waar nu de meeste tijd in kruipt, valt toch weg. Shadow AI is er nu al, want collega's gebruiken AI en geven daar klantgegevens aan, die zo buiten de NMBS terechtkomen. Een AI kan ook fout zijn en toch zeker klinken, waardoor een boete onterecht geannuleerd wordt of net niet. Daarom moet hij altijd tonen waar in SAP hij die info vond.

## Mijn Build op mijn eigen laptop

| | Cloud (laatste meting) | Lokaal |
|---|---|---|
| Model | `claude-opus-5-5` | `gemma4:e2b-it-q4_K_M` |
| Geheugen van mijn laptop | niet van toepassing | 16 GB RAM, model gebruikt 5,2 GB |
| Score op T01–T10 (label juist) | 8 van 10 | 5 van 10 |
| Kost per run | € 0,0258 | € 0 |
| Tijd per input | niet gemeten | gemiddeld 6,2 s |
| Hoe faalde het? | T04: `onzeker` in plaats van `ticket te laat gekocht`. T08: verkeerd label. | Bij 4 van de 5 fouten koos het `geen geldig vervoersbewijs`. Het koos nooit `onzeker`. |
| Waar ging mijn data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

Ik verwachtte 6 op 10, het werd 5 op 10. Het lokale model gokt: bij twijfel koos het `geen geldig vervoersbewijs` in plaats van `onzeker`, ook bij T06 en T07, waar `onzeker` het juiste antwoord is.

De NMBS moet een mix gebruiken. Het lokale model zoekt de klantgegevens op in SAP en anonimiseert ze, zodat de privégegevens bij de NMBS blijven. De cloud kiest daarna het label, want die scoorde 8 op 10 tegenover 5 op 10 lokaal. Dat het lokale model goed kan opzoeken en anonimiseren, heb ik nog niet getest.
