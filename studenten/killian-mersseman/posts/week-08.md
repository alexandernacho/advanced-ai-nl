# Week 8: Hoe veilig is mijn kwartaaltracker?

## De trifecta van mijn AI

| Tool | Onbetrouwbare inhoud | Privédata | Weg naar buiten |
|---|---|---|---|
| Codex met webzoeker en `$kwartaalupdate` | Leest externe webpagina’s en officiële kwartaalrapporten. | De werkmap bevat alleen publieke kwartaalcijfers. | Kan externe links openen. |
| Excel-invoegtoepassing | Kan cellen uitlezen die gegevens uit externe rapporten bevatten. | Leest mijn werkmap met publieke cijfers. | In mijn test gebruikte ik de koppeling om de werkmap uit te lezen. |

Met Excel en de webzoeker in hetzelfde gesprek kan Codex externe inhoud lezen en links openen. Ik haal privédata uit die workflow door alleen publieke kwartaalcijfers in mijn tracker op te nemen. Voor mijn persoonlijke portefeuillestand open ik mijn brokerdashboard apart.

## De trifecta van mijn capstone-plek

| Risico | Bij mijn eigen beleggingsonderzoek |
|---|---|
| Onbetrouwbare inhoud | Tekst van bedrijven of andere websitebeheerders kan via kwartaalrapporten en webpagina’s bij de AI terechtkomen. |
| Privédata | De AI werkt met publieke kwartaalcijfers. Mijn persoonlijke portefeuille blijft bij mijn broker, buiten de koppeling. |
| Weg naar buiten | Codex kan externe links openen. De kwartaalupdate kan ook cijfers in mijn werkmap aanpassen. |
| Het been dat ik wegknip | Privédata. Ik kan bedrijven vergelijken, maar voor de stand van mijn eigen beleggingen gebruik ik mijn brokerdashboard. |
| Shadow AI | Buiten mijn tracker geef ik aan AI door hoeveel ik in een aandeel wil investeren. Ik vraag dan een plan om mijn aankopen te spreiden. Dat deed ik bijvoorbeeld bij NVDA naar aanleiding van de kwartaalcijfers en het nieuws rond Huang. Het geplande aankoopbedrag is persoonlijke financiële informatie die ik in die aparte chat deel. Mijn bestaande posities en portefeuilleoverzicht blijven bij mijn broker. |
| Zelfzeker fout | Een verkeerd cijfer in Historiek kan doorwerken in een grafiek en mijn oordeel over een bedrijf beïnvloeden. Voor ik een cijfer gebruik, vergelijk ik het met de bronpagina en controleer ik periode, valuta en eenheid. Daarna controleer ik het kwartaalfilter en, waar van toepassing, de omzetting naar USD. Pas dan zet ik de meting op **Gecontroleerd**. |

## Mijn Build op mijn eigen laptop

Tijdens T01 werd mijn MacBook Air met M1-chip en 8 GB geheugen zo traag dat ik hem amper nog kon gebruiken voor ander werk. De poging hield mijn laptop 1 uur en 33 minuten bezig voordat T01 werd afgebroken.

Met vijf geselecteerde PDF-pagina’s gaf hetzelfde lokale model een volledig antwoord in **73,39 seconden**. De vrije kasstroom bleef leeg, terwijl ik 42.524 miljoen DKK voor Q2 verwachtte. De schuld kwam uit op 86.523 in plaats van 140.127 miljoen DKK. In de JSON kreeg die schuld de status **Gecontroleerd**, terwijl de afbakening onzeker was. De gerapporteerde kwartaalomzetgroei kwam uit op 6,8% tegenover de verwachte 2%. Ook kon de JSON niet direct worden ingelezen, doordat de schuldwaarde als `86,523` was geschreven.

In de verkorte cloudtest kwamen de vrije kasstroom en omzetgroei overeen met de verwachte waarden. Voor de schuld vond het model eerst de verwachte 140.127 miljoen DKK. Vervolgens trok het 8.622 miljoen DKK aan leaseverplichtingen af, ook al kon het de operationele en financiële leases niet afzonderlijk identificeren. Zo kwam het op 131.505 miljoen DKK met de status **Onzeker**. Tegenover de vooraf vastgelegde sleutel kwamen twee van de drie hoofdwaarden overeen in de cloud en nul van de drie lokaal. Dit resultaat betreft alleen T01.

| Vergelijking | Cloud | Lokaal |
|---|---|---|
| Model | GPT-6.1 Sol (low), v3-extractievariant | `llama3.2` |
| Geheugen van mijn laptop | 8 GB | 8 GB |
| Score | 4/5 in de laatste Sol-modeltest. In de eerdere herhaaltest beoordeelde de agent 15/15 als geslaagd. Ik controleerde zelf twee antwoorden. | T01 verkort: 0 van 3 hoofdwaarden. De volledige reeks heeft geen score. |
| Kosten per run | € 0,20 voor één volledige AMZN-agentrun in week 4 | € 0 aan modelkosten per run |
| Tijd per input | Verkorte T01: niet gemeten | Verkorte T01: 73,39 s. Volledige T01: gestopt na 1 uur en 33 minuten. |
| Hoe faalde het? | Bij Amazon liet Sol financiële leases en financieringsverplichtingen weg uit de schuld. | Ollama genereerde bij T01 ongeveer 0,05 tokens per seconde. Er kwam geen volledig antwoord. |
| Waar ging de rapporttekst naartoe? | Servers van de aanbieder | Mijn laptop tijdens de offline run |

| Input | Cloud Sol, herhaaltest | Cloud Sol, modeltest | Lokaal |
|---|---|---|---|
| T01 | 3/3 | Goed | Volledig: geannuleerd. Verkort: 0 van 3 hoofdwaarden. |
| T02 | 3/3 | Goed | Niet uitgevoerd |
| T03 | 3/3 | Fout | Niet uitgevoerd |
| T04 | 3/3 | Goed | Niet uitgevoerd |
| T05 | 3/3 | Goed | Niet uitgevoerd |
| T06 | — | — | Niet uitgevoerd |
| T07 | — | — | Niet uitgevoerd |
| T08 | — | — | Niet uitgevoerd |
| T09 | — | — | Niet uitgevoerd |
| T10 | — | — | Niet uitgevoerd |
| **Score** | **15/15 over vijf inputs** | **4/5** | Geen score over tien inputs |

Voor mijn kwartaaltracker kies ik het cloudmodel. Ik werk er sneller mee en heb toegang tot internet. Ik blijf de cijfers zelf controleren aan de hand van het rapport.
