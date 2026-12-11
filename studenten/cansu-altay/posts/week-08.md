# Week 8 — Wat deel ik met AI en wat blijft op mijn Mac?

## De trifecta van mijn AI

Vorige week gebruikte ik Canva in ChatGPT om een Instagram-ontwerp voor mijn trainingslogboek te maken. Ik gaf een korte beschrijving en kreeg een ontwerp dat ik zelf kon openen en aanpassen. Voor deze oefening heb ik naast Canva ook mijn trainingslogboek bekeken. Ik vul mijn trainingen momenteel alleen zelf in.

| Tool | Onbetrouwbare inhoud? | Privédata? | Weg naar buiten? |
|---|---|---|---|
| Canva | Mogelijk, bijvoorbeeld tekst in een ontwerp dat iemand met mij deelt. | Mogelijk als de koppeling toegang heeft tot privéontwerpen. | ChatGPT kan mijn beschrijving naar Canva sturen om een ontwerp te maken. |
| Mijn trainingslogboek | Ik typ mijn trainingen zelf. | Mijn oefeningen, gewichten, sets en herhalingen vormen samen mijn trainingsgeschiedenis. | De app stuurt mijn invoer naar de server om die op te slaan. |

De drie mogelijkheden kunnen samenkomen als ChatGPT in hetzelfde gesprek tekst uit een gedeeld ontwerp leest, toegang heeft tot mijn echte trainingsgegevens en die gegevens kan opnemen in een ontwerp dat iemand anders kan zien. Of dat kan, hangt af van de rechten van de koppeling en wie het ontwerp kan openen. Bij mijn trainingslogboek is de server bedoeld voor opslag. Een risico zou ontstaan als een andere gebruiker mijn gegevens kan opvragen. Voor mijn Instagram-post kies ik een apart gesprek met een algemene beschrijving en fictieve trainingscijfers. Zo kan ik tonen hoe mijn logboek werkt zonder mijn trainingsgeschiedenis te gebruiken. Ik kan dan geen echte resultaten automatisch in het ontwerp laten verwerken. Het aparte gesprek op zich verandert de toegangsrechten van Canva niet, dus ik controleer vooraf of de AI toegang heeft tot privéontwerpen of andere gegevens die ik voor deze post niet nodig heb.

## De trifecta van mijn capstone-plek

Voor mijn eigen trainingen gebruik ik dezelfde opdracht waar ik al weken aan werk. Ik wil een korte notitie kunnen invoeren en later bij dezelfde oefening meteen zien welk gewicht, hoeveel sets en hoeveel herhalingen ik de vorige keer deed.

| Onderdeel | Mijn trainingsnotities |
|---|---|
| Onbetrouwbare inhoud | Ik typ mijn notities zelf. Dat verandert als ik ooit trainingsschema’s of notities van anderen importeer. |
| Privédata | De AI heeft voor het omzetten alleen mijn huidige notitie nodig. Mijn trainingsgeschiedenis staat in het logboek. |
| Weg naar buiten | Het antwoord kan naar het logboek om op te slaan. Met lokaal Ollama blijft de verwerking van mijn notitie op mijn Mac. |
| Het been dat ik beperk | Ik beperk de toegang tot privédata. De AI krijgt alleen mijn huidige notitie, die nog steeds persoonlijke gegevens bevat. Het logboek zoekt mijn vorige training op. De AI kan daardoor geen analyse maken van mijn volledige trainingsgeschiedenis. |
| Shadow AI | Ik heb buiten deze tests al eens een echte trainingsnotitie in ChatGPT geplakt om die te ordenen. |
| Zelfzeker fout | Als ik een verkeerd gewicht opsla, zie ik dat bij mijn volgende training terug. Ik kan het antwoord met mijn notitie vergelijken voordat ik het opsla. |

## Mijn Build op mijn eigen laptop

| | Cloud | Lokaal |
|---|---|---|
| Model | GPT-5.6 Luna high | llama3.2 op mijn Mac met 8 GB RAM |
| Score op tien notities | 10/10 | 6/10 |
| Modelkosten voor tien notities | Circa $0,0033, geschat | € 0 aan modelkosten. Mijn Mac verbruikt wel stroom. |
| Tijd per notitie | — | Gemiddeld 7,87 seconden |
| Waar ging mijn invoer naartoe? | Servers van de aanbieder | Ollama op mijn Mac |

Ollama stopte bij mijn eerste poging op mijn Mac. Nadat het script was ingesteld om de gewone processor te gebruiken, lukte de proef met T01. Daarna draaide ik alle tien notities op dezelfde Mac.

| Test | Cloud | Lokaal |
|---|---|---|
| T01 | Goed | Goed |
| T02 | Goed | Goed |
| T03 | Goed | Fout |
| T04 | Goed | Goed |
| T05 | Goed | Goed |
| T06 | Goed | Fout |
| T07 | Goed | Goed |
| T08 | Goed | Fout |
| T09 | Goed | Fout |
| T10 | Goed | Goed |
| **Score** | **10/10** | **6/10** |

Ik verwachtte dat het lokale model lager zou scoren en soms een typfout zou missen. Het liet `kickbaks` (T03) en `strght` (T06) staan, maar herkende `faceplls` (T09) en `lat puldwon` (T10) wel. Bij de dumbbell pullover (T08) zette het drie sets bij elk gewicht, terwijl ik drie sets in totaal deed. Bij facepulls (T09) maakte het niet duidelijk dat alleen de laatste set tot failure ging.

De scores gelden voor deze tien notities. T07 stond bovendien als voorbeeld in de prompt. Voor mijn eigen gebruik zou ik lokaal kunnen werken als ik mijn notities op mijn laptop wil houden. De score van 6 op 10 maakt voor mij duidelijk dat ik de gegevens nog wil controleren voordat ik ze opsla, vooral bij wisselende gewichten en sets tot failure.

[Cloudresultaten per test](../build/modellen.md) · [Lokale meetgegevens](../build/lokaal.md)
