# Week 8: Mijn laptop zei 2 keer NO-GO en viel dan om

## De trifecta van mijn AI

| Connector of tool | 1. Onbetrouwbare inhoud | 2. Privédata | 3. Weg naar buiten |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails | ✔ send, reply, forward |
| CoinGecko | ✘ publieke prijzen | ✘ | ✘ getest: geen internet |
| Claude Docs | ✘ | ✔ mijn documenten | ✔ export en delen |
| Artifacts | ✘ | ✘ | ✔ pagina online zetten |
| klantbericht (skill) | ✔ bericht van een koper | ✘ | ✘ ik verstuur zelf |
| Build screenen | ✔ pagina van een vreemde verkoper | ✘ | ✘ |
| WebSearch | ✔ webpagina's | ✘ | ✔ zoekvraag gaat naar buiten |
| Bash | ✔ kan pagina's ophalen | ✔ alle bestanden op mijn laptop | ✔ kan internet op |

Wat me het meest verraste: ik moest niks combineren. Gmail alleen heeft al de 3 benen. Iemand mailt me, Claude leest al mijn mails en kan zelf mailen. Bash heeft ook alle 3, dat had ik eerst niet gezien.

Ik heb in de instellingen van de Gmail-connector send, reply en forward op Always ask gezet. Eerlijk: dat is geen knip, het is een rem. Claude kan nog mailen, hij moet het alleen eerst vragen. Echt wegknippen kan met Never allow. Wat het me kost: ongeveer 10 seconden per mail.

Ik zag het ook bij het installeren van Ollama. Claude Code las de pagina van Ollama en wou een script van internet draaien. Ik las eerst het commando en zei pas dan ja. Daar was ik zelf het been dat wegviel.

## De trifecta van mijn capstone-plek

Mijn plek is mijn eigen verkoop op Vinted.

| | Bij mijn Vinted-verkoop |
|---|---|
| 1. Onbetrouwbare inhoud | ✔ productpagina's van verkopers op AliExpress, berichten van kopers, valse leveranciers of spam in mijn Gmail |
| 2. Privédata | ✔ namen en adressen van kopers in mijn mails, mijn inkoop (± 5 euro) en verkoop (± 17 euro) |
| 3. Weg naar buiten | ✔ via Gmail, Bash, WebSearch en Artifacts |
| Het been dat ik wegknip | 3: ik draai mijn Build en klantbericht in een apart gesprek zonder Gmail, Bash of WebSearch. Kost: ± 1 minuut per product om zelf te kopiëren en plakken. Dat deed ik al zo. |
| Shadow AI | Ik gebruik heel soms Perplexity om iets over een product op te zoeken. Daar zitten mijn regels A tot D niet in. |
| Zelfzeker fout | Een foute GO kost me een hele bestelling (20 à 60 euro). In de cloud was 1 op 13 fout. Ik check elk citaat met Ctrl+F. |

## Mijn Build op mijn eigen laptop

Mijn gok vooraf: even goed als in de cloud. De taak is simpel, gewoon mijn regels volgen.

| | Cloud | Lokaal |
|---|---|---|
| Model | Haiku 5.5 | gemma4:e2b-it-q4_K_M |
| Geheugen laptop | n.v.t. | 16 GB |
| Score | 9 van 10 (T01-T10) | 0 van 2 (dan crash) |
| Kost per run | ± 0,0011 euro (v3, v4 is langer) | 0 euro |
| Tijd per input | ± 30 s | 140 en 162 s |
| Hoe faalde het | T05 verkeerd label | NO-GO op 2 GO's, daarna crash |
| Data | servers van de aanbieder | bleef op mijn laptop |

Mijn gok klopte niet. Bij T01, een katoenen tote bag, zag het model "OEM" als merkrisico. Bij T02, een hoesje voor AirPods Pro, zag het namaak. Mijn regel A zegt net dat "voor AirPods Pro" bij een hoesje geen risico is. De citaten stonden wel op de pagina, dus 2 keer F1. Bij T03 crashte Ollama. 2 keer geprobeerd, 2 keer hetzelfde. Mijn prompt met het Vinted-document is ± 73.000 tekens. Dat paste niet in de standaard context, en met een grotere context liep mijn laptop vol.

Nog iets. Zonder wifi vroeg ik of een knuffel CE nodig heeft. Het lokale model zei dat dat bij een gewone knuffel zeer onwaarschijnlijk is. Mijn regel B zegt net dat knuffels CE moeten hebben. Zelfzeker en fout dus. Naar het nieuws van vandaag vragen ging wel eerlijk: hij zei dat hij het niet weet.

Zou ik lokaal draaien? Niet op deze laptop. Het is gratis en mijn data blijft thuis, maar het is 5 keer trager, ziet risico's waar er geen zijn en valt om. Mijn conclusie rust wel maar op 2 inputs. Voor mijn Vinted-verkoop blijf ik bij de cloud.
