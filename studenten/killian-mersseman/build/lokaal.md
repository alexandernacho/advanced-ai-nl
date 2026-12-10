# Mijn Build op mijn eigen laptop

## Verwachting vóór de test

Ik verwacht dat het lokale model boven de 80% scoort op T01 tot en met T10. Dat betekent dat minstens 9 van de 10 antwoorden goed zijn.

Bij mijn vorige test gingen twee antwoorden fout door dezelfde oorzaak. Die fout is intussen rechtgezet, dus ik verwacht dat de lokale test hoger uitkomt. Ik houd rekening met een veiligheidsmarge van 20% omdat er alsnog fouten kunnen optreden.

## Testopstelling

- Geheugen van mijn Mac: 8 GB.
- Lokaal model volgens de cursus: `llama3.2`, download van ongeveer 2 GB.
- Cloudreferentie: GPT-6.1 Sol (low), v3-extractievariant van 22 oktober. Agentbeoordeling: 15/15 over vijf inputs met drie herhalingen. Ik controleerde zelf twee van die antwoorden. Voor T06 tot en met T10 is er geen vergelijkbare v3-cloudscore.
- T01 tot en met T05 gebruiken dezelfde prompt en rapporttekst als de herhaaltest. T06 is NVIDIA met de volledige kwartaalpublicatie. T07 is AMD en T08 is S&P Global, beide met geselecteerde rijen uit de kwartaalpublicatie en het SEC-rapport. Ik heb de verwachtingen voor T06 tot en met T08 bevestigd. T09 en T10 gebruiken geselecteerde financiële rijen uit de officiële Q3-stukken van Netflix en Uber. Voor Netflix gaat het om hetzelfde bedrijf en kwartaal als T04, met de Form 10-Q als andere bron. De tien inputs vertegenwoordigen dus negen unieke combinaties van bedrijf en kwartaal.
- De lokale runner vraagt een contextvenster van 49.152 tokens en schakelt automatische inkorting uit. Vooral het volledige Amazon-rapport kan te lang zijn. Als dat gebeurt, noteer ik dat als beperking van deze opstelling. Een vergelijking met geselecteerde bronpagina’s vereist dezelfde paginaselectie bij beide modellen.
- De technische proef met het volledige T01-rapport is afgebroken nadat Ollama na 233 seconden 27% van de invoer had verwerkt. De verkorte proef gebruikt de v3-instructies met PDF-pagina’s 1, 3, 26, 28 en 37 van Novo Nordisk. Ollama antwoordde in 35,80 seconden. Die proef controleert de verwerking en levert geen score op.

## Uitkomst van de offline poging

T01 (Novo Nordisk) is op 3 december 2026 geannuleerd na 1 uur en 33 minuten. Het volledige rapport inlezen duurde ongeveer 26 minuten. Tijdens het genereren meldde Ollama circa 0,05 tokens per seconde en uiteindelijk 207 gegenereerde tokens. De server registreerde HTTP 500 en een annulering. Er kwam geen volledig antwoord voor T01 en T02 tot en met T10 zijn in deze poging niet uitgevoerd. Daardoor kan ik mijn verwachting van minstens 9/10 nog niet toetsen.

## Verwachtingen voor T06 tot en met T10

Bedragen in miljoen USD. T06 tot en met T08 zijn bevestigd op basis van de bestaande kwartaaltracker. T09 en T10 zijn bevestigd op basis van de officiële stukken. Alle tien verwachtingen liggen vast vóór de lokale run.

| Input | Rapport | Vrije kasstroom | Financiële schuld op kwartaalafsluiting | Omzetgroei |
|---|---|---:|---|---:|
| T06 | NVIDIA, Q3 boekjaar 2027, 25 oktober 2026 | 43.777 | 32.371, afbakening onzeker doordat financiële leases niet apart vermeld staan | 103% |
| T07 | AMD, Q3 2026, 26 september 2026 | 554 | 7.079, operationele leases apart | 45% |
| T08 | S&P Global, Q3 2026, 30 september 2026 | 1.413 | 13.062, operationele leases apart | 7% |
| T09 | Netflix, Q3 2026, Form 10-Q, 30 september 2026 | 2.883,513 berekend | 15.132,394, afbakening financiële leases onzeker | 12% volgens de 10-Q |
| T10 | Uber, Q3 2026, 30 september 2026 | 2.535 gerapporteerd | 15.664, inclusief 0%-obligaties, afbakening financiële leases onzeker | 10% |

## Zo start je de run

Zodra Ollama draait, het model gedownload is en `build/lokaal-inputs.json` klaar is, zet je wifi uit en voer je vanuit je studentenmap uit:

```sh
node build/lokaal-run.mjs
```

Is Ollama gestopt? Start de lokale server in een apart terminalvenster met `/Applications/Ollama.app/Contents/Resources/ollama serve` en laat dat venster open tijdens de test.

## Verkorte vervolgtest voorbereiden

De vervolgtest gebruikt T01 met dezelfde v3-instructies en alleen PDF-pagina’s 1, 3, 26, 28 en 37. De verwachte cijfers blijven gelijk. Noteer de score afzonderlijk als resultaat voor één input. Vergelijk met een nieuwe cloudrun op dezelfde pagina’s en gebruik dezelfde beoordelingssleutel.

Voer de lokale test met wifi uitgeschakeld uit:

```sh
node build/lokaal-run.mjs --kort
```

Kopieer voor de cloudtest de identieke prompt met dit commando en plak hem daarna in een nieuwe chat:

```sh
node build/lokaal-run.mjs --toon-korte-prompt | pbcopy
```

## Verkorte vervolgtest T01

| ID | Verwacht antwoord | Lokaal antwoord | Tijd (s) | Goed? |
|---|---|---|---:|---|
| T01 | FCF: 42.524 miljoen DKK, Q2 2026 · Schuld: 140.127 miljoen DKK op 30 juni 2026, inclusief leases; afbakening Onzeker · Omzetgroei: 2% gerapporteerd; circa 2,1% berekend, apart vermeld | Ik zal de financierlijke gegevens uit het rapport voor NVO (Novo Nordisk) extraheren en in JSON-formaat presenteren.<br><br>**Controletabel**<br><br>&#124; Ticker &#124; Metric &#124; Start &#124; Eind &#124; Period_type &#124; Value &#124; Currency &#124; Method &#124; Definition &#124; Source &#124; Page &#124; Beperkingen &#124;<br>&#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124; --- &#124;<br>&#124; NVO &#124; FCF &#124; 2026-01-01 &#124; 2026-06-30 &#124; Kwartaal &#124; null &#124; DKK &#124; Berekend &#124; Definitie uit rapport &#124; NVO-2026-06-30.pdf &#124; 1 &#124; - &#124;<br>&#124; NVO &#124; Schuld &#124; 2026-01-01 &#124; 2026-06-30 &#124; Peildatum &#124; 86,523 &#124; DKK &#124; Boekwaarde &#124; Onzeker &#124; NVO-2026-06-30.pdf &#124; 28 &#124; - &#124;<br>&#124; NVO &#124; Omzetgroei &#124; 2026-01-01 &#124; 2026-06-30 &#124; Kwartaal &#124; 6.8% &#124; DKK &#124; Gerapporteerde kwartaalgroei &#124;  &#124; NVO-2026-06-30.pdf &#124; 3 &#124; - &#124;<br><br>**JSON-uitslag**<br><br>```json<br>{<br>  "records": [<br>    {<br>      "ticker": "NVO",<br>      "metric": "FCF",<br>      "start": "2026-01-01",<br>      "end": "2026-06-30",<br>      "period_type": "Kwartaal",<br>      "value": null,<br>      "currency": "DKK",<br>      "method": "Berekend",<br>      "definition": "Definitie uit rapport",<br>      "source": "NVO-2026-06-30.pdf",<br>      "page": "1",<br>      "evidence": "Oorspronkelijke bedragen, schaal en berekening",<br>      "status": "Nog te controleren"<br>    },<br>    {<br>      "ticker": "NVO",<br>      "metric": "Schuld",<br>      "start": "2026-01-01",<br>      "end": "2026-06-30",<br>      "period_type": "Peildatum",<br>      "value": 86,523,<br>      "currency": "DKK",<br>      "method": "Boekwaarde",<br>      "definition": "Onzeker",<br>      "source": "NVO-2026-06-30.pdf",<br>      "page": "28",<br>      "evidence": "Oorspronkelijke bedragen, schaal en berekening",<br>      "status": "Gecontroleerd"<br>    },<br>    {<br>      "ticker": "NVO",<br>      "metric": "Omzetgroei",<br>      "start": "2026-01-01",<br>      "end": "2026-06-30",<br>      "period_type": "Kwartaal",<br>      "value": 6.8,<br>      "currency": "DKK",<br>      "method": "Gerapporteerde kwartaalgroei",<br>      "definition": "Gerapporteerd",<br>      "source": "NVO-2026-06-30.pdf",<br>      "page": "3",<br>      "evidence": "Oorspronkelijke bedragen, schaal en berekening",<br>      "status": "Nog te controleren"<br>    }<br>  ]<br>}<br>```<br><br>Opmerking: De gegevens zijn afkomstig uit het rapport van NVO en zijn getoonderdeeld voor de financierlijke gegevens. De status van elk record is als volgt: FCF - Nog te controleren, Schuld - Gecontroleerd, Omzetgroei - Nog te controleren. | 73.39 | Niet geslaagd |
