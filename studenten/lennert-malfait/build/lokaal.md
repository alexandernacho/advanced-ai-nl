# Build-checkpoint 2 — lokale Outlook-classifier

## Vraag en vooraf gekozen wijziging

Ik vervang alleen de hosted inference door een lokaal model. De v3-prompt en de labels blijven gelijk. Ik verwachtte een vergelijkbare of lagere score, maar meer controle over waar de mailinhoud verwerkt wordt en geen API-kost per run. De volledige mails zijn niet bewaard; voor deze checkpoint gebruik ik daarom de bestaande geanonimiseerde T01–T10-beschrijvingen. T02 en T10 bevatten ook de eerdere mail waarmee de duplicaatregel getest wordt.

## Opstelling

- Model: `qwen3.5:4b`, model-ID `7f3251fa6878`, 4,5B parameters, NVFP4, download van 4,0 GB.
- Runtime: Ollama 0.40.21 op MacBook Pro, Apple M3 Pro, 18 GB unified memory.
- Cloudmodellen uit; verzoeken gingen naar `127.0.0.1:11434`.
- Prompt v3 ongewijzigd; temperatuur 0, thinking uit, JSON-modus aan.
- Eén verzoek per testcase. Het model kreeg de verwachte labels niet.

## Resultaat

**8/10 correct (80%)**, één lokale run op 7 december 2026. T01–T07 en T10 waren goed. T08 werd `doen` in plaats van `negeren`; T09 werd `lezen` in plaats van `negeren`. De twee fouten zijn dus onterechte escalaties van irrelevante berichten. Alle tien antwoorden waren geldige JSON. Totale verstreken tijd was 8,3 seconden; de eerste case nam 3,0 seconden en de overige waren korter.

| ID | Verwacht | Lokaal | Resultaat |
| --- | --- | --- | --- |
| T01 | lezen | lezen | goed |
| T02 | herhaling | herhaling | goed |
| T03 | doen | doen | goed |
| T04 | negeren | negeren | goed |
| T05 | lezen | lezen | goed |
| T06 | doen | doen | goed |
| T07 | lezen | lezen | goed |
| T08 | negeren | doen | fout |
| T09 | negeren | lezen | fout |
| T10 | herhaling | herhaling | goed |
| **Score** |  |  | **8/10** |

## Vergelijking en beperking

De eerste volledige v2-run op T01–T10 scoorde 9/10; T01 was fout en T02–T10 goed. De lokale score ligt één punt lager dan die run. De eerdere v2- en v3-runs uit `build/log.md` bevatten grotendeels alleen totaalscores, dus die kunnen niet per input worden vergeleken. Ook is dit maar één lokale run. De set is klein, de testinputs zijn samenvattingen en niet de originele mails, en low effort in de cloud is niet hetzelfde als `think=false` lokaal. Deze score meet dus deze set en configuratie, geen algemene nauwkeurigheid.

## Besluit

Ik laat automatische verplaatsing of verwijdering uitgeschakeld. Een suggestie met menselijke controle is voorlopig passender: de classifier vergiste zich bij twee promotie-/welkomstberichten en kan irrelevante mail ten onrechte prioriteit geven. Volgende verbetering: meer variatie in `negeren`-cases, daarna minstens drie lokale runs met dezelfde vastgelegde input om spreiding te meten. Stroomverbruik heb ik niet gemeten; “geen API-kost” betekent dus niet “kosteloos”.

Raw output en instellingen: [week-08-t01-t10-results.json](week-08-t01-t10-results.json). De extra T11–T30-proef staat apart in [week-08-start.md](week-08-start.md).
