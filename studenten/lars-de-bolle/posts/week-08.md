# Week 8: ik dacht ongeveer gelijk, het werd 3 op 10

## De trifecta van mijn AI

| Tool | 1. Vreemde tekst | 2. Privédata | 3. Weg naar buiten |
|---|---|---|---|
| Firecrawl | ✔ elke webpagina | ✘ | ✔ opent links |
| Browser in Claude (Chrome) | ✔ | ✔ mijn logins | ✔ klikt en verstuurt |
| Supabase | deels | ✔ klantgegevens | ✔ wijzigt data |
| Metricool | ✘ | beperkt | ✔ plant posts in |
| Canva | ✘ | beperkt | ✔ deelt |
| Mijn Build en skill | ✘ | ✔ prijslijst | ✘ |

In het gesprek waarin ik dit maakte, stonden Firecrawl, Chrome, Supabase,
Metricool en Canva tegelijk aan. Samen zijn dat alle drie de benen. Mijn
Build alleen heeft dat niet.

**Wat ik wegknip:** ik zet connectors alleen aan in het gesprek waar ik ze nodig
heb. Dan heeft één gesprek hooguit twee van de drie.

**Wat ik verlies:** tijd. Heb ik een connector in een ander gesprek nodig, dan
moet ik hem daar opnieuw aanzetten en opnieuw zeggen dat hij hem moet gebruiken.

## De trifecta van mijn capstone-plek

| | Bij Joeri |
|---|---|
| **1. Onbetrouwbare inhoud** | ✘ Alleen Joeri, met zijn eigen stem. Een foto van een klant komt er alleen in als Joeri ze erin zet. |
| **2. Privédata** | ✔ Zijn prijslijst, klantengegevens, adressen en oude offertes. Vooral de oude offertes: daaruit moet de tool leren. |
| **3. Weg naar buiten** | ✘ De tool maakt de offerte op, maar versturen blijft bij Joeri. |
| **Het been dat ik wegknip** | 3: de tool verstuurt nooit zelf, Joeri leest alles na. Kost: een kwartier nakijken per offerte, meer als er iets gegokt is en hij het moet opzoeken. |
| **Shadow AI** | Joeri maakt nu al offertes met zijn eigen ChatGPT. ChatGPT weet niet hoe hij werkt en heeft zijn prijslijst niet. |
| **Zelfzeker fout** | Verzint de tool een post, dan moet Joeri die bij het nalezen vinden, voor de offerte naar de klant gaat. |

## Mijn Build op mijn eigen laptop

Vooraf schreef ik op: ongeveer dezelfde score als de cloud, omdat de taken niet
zo groot zijn. Dat klopte niet.

| | Cloud | Lokaal |
|---|---|---|
| Model | GPT-6 Luna | `gemma4:e4b-it-q4_K_M` via Ollama |
| Geheugen van mijn laptop | n.v.t. | 32 GB |
| Score op T01–T10 | 10 van 10, drie runs | **3 van 10**, één run |
| Kost per run | € 0,00029 | € 0 |
| Tijd per input | niet gemeten | gemiddeld 14,9 s (3,9 tot 35,0 s) |
| Waar ging mijn data naartoe? | servers van OpenAI | bleef op mijn laptop |

Zelfde prompt (v3), zelfde tien inputs. Per input gaven de runs in de cloud
onderling hetzelfde oordeel, dus één woord per kolom.

| Input | v2b, week 3, 2 runs | v3, Luna, week 5, 3 runs | Lokaal |
|---|---|---|---|
| T01 | goed | goed | fout |
| T02 | fout | goed | fout |
| T03 | goed | goed | fout |
| T04 | goed | goed | fout |
| T05 | goed | goed | fout |
| T06 | goed | goed | fout |
| T07 | goed | goed | goed |
| T08 | goed | goed | fout |
| T09 | goed | goed | goed |
| T10 | goed | goed | goed |
| **Score** | 9 van 10 | 10 van 10 | 3 van 10 |

**Hoe faalde het?** Bij T04, T05 en T06 hoorde een lege lijst met een vraag. Het
lokale model maakte toch posten. Bij T04 ("Vierkante meter, kubieke meter.")
gaf het 45 m2 schilderwerk en 20 m2 plafonds: voorbeeld 1 uit mijn eigen prompt,
letterlijk overgenomen. Bij T05 gokte het vloer. Bij T06 werd "het gewone werk"
een badkamersloop.

Die verzonnen en gegokte posten vind ik de ergste. Daar had het model moeten
zeggen dat het het niet wist, zodat Joeri het zelf nakijkt. Nu staan er dingen
in de offerte die er totaal niet in horen.

**Waarom?** Mijn eerste verklaring was dat het lokale model niet aan mijn
documenten kon. Dat klopt niet: het kreeg exact dezelfde prompt. Ik had meer
moeten opzoeken voor ik mijn verwachting schreef. Dit is een heel klein model,
en het negeerde regels die letterlijk in de prompt staan.

**Zou Joeri lokaal kunnen draaien?** Nee, dat raad ik totaal niet aan. Met 3 op
10 blijft hij beter met zijn Excel werken. Het is één
run, maar het gat is veel groter dan mijn foutmarge van 1 punt.

Eerlijk erbij: Claude Code startte de run, met de wifi aan, en stelde per input
goed of fout voor met mijn sleutel. Ik keek dat na.

[Lokale run](../build/lokaal.md) · [Inputs](../build/lokaal-inputs.json) · [Script](../build/lokaal-run.py)
