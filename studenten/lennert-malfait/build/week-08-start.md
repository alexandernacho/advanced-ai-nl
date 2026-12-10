# Week 8 — lokaal model en Build-checkpoint 2

## Doel

Draai mijn Outlook-mailsorteerder op een model dat lokaal op mijn laptop werkt. Vergelijk de uitkomst met mijn bestaande metingen en leg vast wat lokaal draaien verandert aan kwaliteit, snelheid, privacy en kosten.

## Wat ik vooraf moet vastleggen

- **Model en versie:** `qwen3.5:4b` via Ollama 0.40.21.
- **Lokale runtime:** Ollama lokaal op `127.0.0.1`; cloudmodellen uitgeschakeld met `OLLAMA_NO_CLOUD=1`.
- **Hardware:** MacBook Pro, Apple M3 Pro, 18 GB unified memory.
- **Promptversie en testset:** classifier v3 uit `classifier-prompt-v3.md`; de 20 vooraf gelabelde casebeschrijvingen T11–T30 staan in `week-08-cases.json`. De oorspronkelijke volledige e-mailteksten zijn niet in het project bewaard; de lokale run gebruikt dus de geanonimiseerde samenvattingen. W5-03 krijgt de eerdere mail als duplicaatcontext.
- **Wijziging vóór de run (7 december 2026):** vervang de hosted `gpt-5.6-luna`-runtime door `qwen3.5:4b` op de eigen laptop. Reden: onderzoeken of de mailclassificatie lokaal kan draaien zonder de berichtinhoud naar een hosted model te sturen en zonder prijs per API-run. De classificatietaak en v3-prompt blijven gelijk; lokale decoding is temperatuur 0, denken uit en JSON-modus. De vorige hosted run gebruikte low effort; die instelling is niet exact gelijk te zetten aan Ollama's opties.
- **Verwachting vóór de run:** een klein lokaal model kan minder goed classificeren dan het hosted model; de winst is lokale verwerking en geen API-kost. Ik verwacht dus een lagere of vergelijkbare score, maar geen grote verbetering.

## Meetplan

1. Noteer model, runtime, versie, instellingen en hardware.
2. Gebruik dezelfde prompt en vooraf gelabelde testcases als de bestaande referentiemeting. Als de lokale contextlimiet dit verhindert, noteer exact welke cases ontbreken en waarom.
3. Registreer per testcase het verwachte label, het lokale antwoord en juist/fout. Verander de testset niet achteraf.
4. Noteer totale looptijd en eventuele startfouten. Startfouten tellen niet als modeluitkomsten.
5. Bereken score als `juiste antwoorden / aantal uitgevoerde cases`; rapporteer de steekproefgrootte.
6. Schat de lokale kosten transparant: eventuele software- of hardwarekosten en stroom alleen als die meetbaar of onderbouwd zijn. Verzin geen prijs per token voor een offline run.
7. Vergelijk met de bestaande referentie en verklaar verschillen zonder een kleine steekproef te veralgemenen.

## Resultaten

| Maatstaf | Lokaal | Referentie | Notitie |
| --- | --- | --- | --- |
| Model / versie | `qwen3.5:4b`, Ollama 0.40.21; ID `7f3251fa6878`, 4,5B parameters, NVFP4, download 4,0 GB | `gpt-5.6-luna` | Lokale run gebruikt de bewaarde samenvattingen van T11–T30; de originele mails zijn niet beschikbaar om tekstidentiteit te controleren |
| Cases juist | **9/20 (45%)** | **11/20 (55%)** in `week-05-measurement.md` | Verschil: 2 minder juist, oftewel 10 procentpunten lager. Kleine set; geen bewijs van algemene modelkwaliteit |
| Looptijd | 12,396 s totaal; 0,620 s gemiddeld per case; mediaan 0,345 s; eerste run 4,822 s | Niet vastgelegd | Eerste run omvat model laden; vergelijkende cloudtijd ontbreekt |
| Kosten | Geen API-kost per run; elektriciteit niet gemeten. Eenmalige modeldownload: 4,0 GB | Schatting ± €0,00080 per e-mailrun; circa €0,016 voor 20 | Cloudbedrag blijft een cursusprijs-aanname. Lokale kosten zijn niet letterlijk nul: stroom en bestaande hardware zijn niet doorgerekend |
| Privacy / gegevensstroom | Inference via `127.0.0.1`; Ollama-cloud uitgeschakeld met `OLLAMA_NO_CLOUD=1` | Hosted model | Modeldownload vereiste internet. De inference-request ging naar de lokale API; er is geen onafhankelijke netwerkcapture gemaakt |

De foutverdeling is scheef: `doen` was juist in 5/5 verwachte actiegevallen, `lezen` in 2/8 gevallen, `negeren` in 1/6 gevallen en `herhaling` in 1/1 geval. In 8 van de 11 fouten koos het model `doen` waar het vooraf vastgelegde antwoord `lezen` of `negeren` was; in de andere 3 koos het `lezen` waar `negeren` verwacht was. De JSON-vorm was 20/20 geldig. Dit is één run, dus variatie tussen runs is niet gemeten; met alleen labels kan ik geen verzonnen feiten beoordelen.

De 11/20-referentie gebruikt dezelfde case-ID's en antwoordlabels, maar de volledige oorspronkelijke teksten zijn niet bewaard. Ook zijn `low effort` en lokale `think=false` niet identieke instellingen. Daarom is dit een richtinggevende vergelijking, geen perfect gecontroleerde vergelijking van identieke tekst en decoding-instellingen.

## Checkpoint 2 — controlelijst

- [ ] Minstens één wijziging is vóór de run met reden vastgelegd.
- [x] Minstens één wijziging is vóór de run met reden vastgelegd.
- [x] Dezelfde taak is opnieuw gemeten op 20 vooraf gelabelde samenvattingen; de beperkte vergelijkbaarheid is vermeld.
- [x] Alle 11 foute labels zijn bewaard en als classificatiefout beschreven; eerdere resultaten zijn niet overschreven.
- [x] Kosten zijn berekend of als niet betrouwbaar meetbaar gemotiveerd.
- [x] Verschil met de referentie is uitgelegd, inclusief beperkingen van steekproef en vergelijkbaarheid.

## Besluit na de meting

De lokale versie verwerkt de inhoud zonder API-call, maar haalde 9/20 en classificeerde vooral te veel als `doen`. Dat is onvoldoende om automatische inboxsortering aan te raden. Gebruik lokaal hoogstens als suggestie met menselijke controle. Mijn advies verandert pas na een grotere, exact bewaarde test op dezelfde geanonimiseerde mails die laat zien dat vooral irrelevante en informatieve berichten niet onterecht als actie worden gemarkeerd.
