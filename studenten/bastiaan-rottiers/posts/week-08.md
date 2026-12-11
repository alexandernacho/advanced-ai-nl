# Week 8: mijn oude app lokaal getest

## De trifecta van mijn AI

Ik gebruik ChatGPT voor teksten, Codex voor documentanalyse en browserbesturing voor Odoo. CoinGecko testte ik in week 7.

| Tool | Onbetrouwbare inhoud? | Privédata? | Weg naar buiten? |
|---|---|---|---|
| Codex | Aangeleverde documenten | WATTZAK-dossier | Web- en shelltools |
| Skill wattzak-update / Build | Documentinhoud | Bedrijfsdocumenten | Gebruikt de mogelijkheden van Codex |
| ChatGPT met uploads | Aangeleverde teksten | Bedrijfsinformatie bij uploads | Externe acties niet bevestigd in mijn gebruik |
| Odoo-browserbesturing | Webpagina-inhoud | Odoo-gegevens | Wijzigingen en formulieren |
| CoinGecko, geteste prijsfunctie | Publieke prijzen volgens cursusvoorbeeld | Geen bij mijn test | Alleen prijzen opgehaald |

In een Codex-gesprek met documenttoegang en uitgaande tools kunnen alle drie de benen samenkomen. Mijn keuze is dat Codex alleen analyseert en rapporteert. Ik voer correcties in Teams zelf uit. Dat kost extra werk; de tijd heb ik niet gemeten. Deze werkafspraak schakelt uitgaande tools niet technisch uit. Bij mijn offline test was de netwerkverbinding wel uit.

Anton controleerde mijn tabel en wees op financiële gegevens zoals bankgegevens. Dit gebeurde later, buiten de les.

## De trifecta van mijn capstone-plek

| Onderdeel | Bij WATTZAK |
|---|---|
| Onbetrouwbare inhoud | Documenten en bijlagen van anderen |
| Privédata | Businessplan, financiële plannen, facturen, bankgegevens en persoonsgegevens |
| Weg naar buiten | Uitgaande tools en wijzigingen via Odoo; Codex is in mijn werkwijze niet aan Teams gekoppeld |
| Mijn beperking en kost | Alleen analyseren en rapporteren in Codex; zelf controleren en corrigeren vraagt extra tijd |
| Shadow AI | We gebruiken Willems Claude samen, met input van alle vier. Hij voert geen AI-wijzigingen alleen uit. Er zijn geen gezamenlijke regels over welke gegevens naar AI mogen. |
| Zelfzeker fout | Financiële fouten zouden we niet snel opmerken. Productinformatie kennen we beter. We lezen wijzigingen samen na voordat onze versie terug naar Teams gaat. |

## Mijn Build op mijn eigen laptop

**Oude versie: de gemeten vergelijking**

Mijn oude Build verwerkte Canvas-opdrachten en documentstatus. Vooraf verwachtte ik ongeveer 4/10, zoals in de cloud. De oude app en criteria waren niet volledig uitgewerkt; extra lesuitleg ontbrak soms.

Ik draaide T01–T10 zelf zonder wifi, met dezelfde bewaarde v7-prompt en historische invoer. Alleen T02 en T04 rekende ik goed: **2/10 tegenover 4/10 in de cloud**. Eerst accepteerde ik ook T08. Na hulp bij het vergelijken zag ik dat de datum en status ontbraken en rekende ik die alsnog fout. De antwoordsleutel veranderde niet.

| Vergelijking | Cloud | Lokaal |
|---|---|---|
| Model | GPT-6.1 Sol medium | gemma4:e2b-it-q4_K_M |
| RAM laptop | Niet de cloudserver | Circa 16 GB |
| Score, tien inputs | 4/10 | 2/10 |
| Kost per input | Historisch circa €0,032* | €0 API-kost** |
| Gemiddelde tijd | 11,96 s procesduur | 55,22 s API-tijd; 55,47 s kloktijd |
| Data | Servers van aanbieder | Mijn laptop, zonder wifi |

Kostennoot: cloudraming uit vijf eerdere tests, niet deze tien inputs. Lokaal zijn stroom/apparatuur niet gemeten. Tijdmetingen hebben verschillende meetgrenzen; zie [meetverslag](../build/lokaal.md).

**Resultaten naast eerdere runs**

G = goed, F = fout, — = niet getest. C en Lokaal: set v2. v6a–c/v7a–c: drie rondes op set v1. S/L/A: Sol medium, Luna low, Astra medium; vijf inputs.

| Input | v6a | v6b | v6c | v7a | v7b | v7c | S | L | A | C | Lokaal |
|---|---|---|---|---|---|---|---|---|---|---|---|
| T01 | — | — | — | — | — | — | — | — | — | F | F |
| T02 | — | — | — | — | — | — | — | — | — | F | G |
| T03 | — | — | — | — | — | — | — | — | — | F | F |
| T04 | — | — | — | — | — | — | — | — | — | F | G |
| T05 | — | — | — | — | — | — | — | — | — | F | F |
| T06 | G | G | G | G | G | G | G | G | G | F | F |
| T07 | F | F | F | F | F | G | G | F | G | G | F |
| T08 | F* | F* | F* | F* | F* | F* | F* | F* | F* | G* | F |
| T09 | G | G | G | G | G | G | G | G | G | G | F |
| T10 | F | F | G | G | G | G | G | F | G | G | F |
| **Score** | **2/5** | **2/5** | **3/5** | **3/5** | **3/5** | **4/5** | **4/5** | **2/5** | **4/5** | **4/10** | **2/10** |

*Set v1 had bij T08 een tegenstrijdige antwoordsleutel. Voor set v2 is die open gecorrigeerd. De oude scores blijven apart interpreteerbaar; [details](../build/resultaten-vergelijking.md).

De foute antwoorden misten informatie: T07/T08 de datum, T09/T10 de documentanalyse. T07–T10 waren eerder goed; T02/T04 verbeterden. T09 duurde 328,40 seconden. Mijn verwachting kwam niet uit.

Offline chatten lukte lokaal, zonder realtime nieuws. ChatGPT bleef laden; ik kon niets versturen.

**Huidige versie: mijn bredere WATTZAK-assistent**

Mijn huidige assistent analyseert nieuwe informatie en verschillen tussen WATTZAK-documenten. Volgens mijn ervaring werkt die veel beter. Deze 2/10 meet alleen de oude versie. De drie skilltests uit week 7 zijn een aparte meting.

Ik zou deze lokale batchopzet niet gebruiken: ik miste het bijsturen uit Codex. Lokaal chatten kan wel. Mijn huidige skill is niet lokaal getest; over lokaal draaien daarvan kan ik nog niet besluiten. Private bedrijfsbronnen blijven buiten Git.