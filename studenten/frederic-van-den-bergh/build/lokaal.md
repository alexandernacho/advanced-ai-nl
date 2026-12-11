# Lokale run

**Model:** `gemma4:e2b-it-q4_K_M` (via Ollama, lokaal, geen cloud)
**Geheugen van deze laptop:** 15,3 GB RAM (16 GB-rij). Het model is 4,6 GB, dat is minder dan een derde van 15,3 GB (5,1 GB).
**Laatste cloud-score (uit `log.md`, 27 oktober):** 20 op 30 (set v2, 1 run). T01 tot T10: 7 op 10.
**Prompt:** `build/prompt.md` (ongewijzigd). **Inputs:** T01 tot T10 uit `build/test-set.md`.

Het verwachte antwoord is soort en dringendheid. Voertuig en reden staan niet in de testset, dus die vergelijk je zelf.

## Zo start je de run

Vanuit je eigen map (`studenten/frederic-van-den-bergh`), met Ollama aan:

```
node build/lokaal-run.mjs
```

Alleen één input draaien kan ook: `node build/lokaal-run.mjs T01`.

## Tabel

<!-- tabel-start -->
| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---|---|
| T01 | Soort probleem: verlichting · Dringendheid: kan wachten | [3] Voertuig: niet vermeld <br> [3] Soort probleem: verlichting <br> [3] Dringendheid: snel nakijken <br> [3] Reden: Het mistlicht aan de voorzijde links werkt niet, wat een storing is die nagekeken moet worden. | 14.10 | fout op dringendheid (model zei snel nakijken; verwacht kan wachten) |
| T02 | Soort probleem: carrosserie · Dringendheid: kan wachten | [3] Voertuig: niet vermeld <br> [3] Soort probleem: ander <br> [3] Dringendheid: onzeker <br> [3] Reden: Het bericht noemt een kapotte spatlap zonder specificatie van het voertuig of de aard van het probleem. | 2.33 | fout (verwacht kan wachten; model zei onzeker. Soort: ander i.p.v. carrosserie) |
| T03 | Soort probleem: banden · Dringendheid: snel nakijken | [3] Voertuig: Q-XXX-000 <br> [3] Soort probleem: banden <br> [3] Dringendheid: direct stilleggen <br> [3] Reden: De chauffeur meldt een versleten band op de derde as van de remorque. | 2.01 | fout (model zei direct stilleggen; verwacht snel nakijken. Een versleten band kan nog even mee, maar niet lang, anders risico op een klapband) |
| T04 | Soort probleem: carrosserie · Dringendheid: snel nakijken | [3] Voertuig: remorque <br> [3] Soort probleem: remmen <br> [3] Dringendheid: direct stilleggen <br> [3] Reden: De chauffeur meldt dat de remorque kapot is, wat een directe stop vereist. | 2.03 | fout (soort: remmen i.p.v. carrosserie; dringendheid: direct stilleggen i.p.v. snel nakijken, volgens mijn vooraf geschreven sleutel) |
| T05 | Soort probleem: onzeker · Dringendheid: snel nakijken | [3] Voertuig: niet vermeld <br> [3] Soort probleem: banden <br> [3] Dringendheid: snel nakijken <br> [3] Reden: De chauffeur hoort lucht blazen onder de vrachtwagen, wat een probleem is dat nagekeken moet worden, maar de wagen kan nog rijden. | 2.57 | fout op soort (model zei banden; verwacht onzeker). Dringendheid snel nakijken klopt. Een chauffeur hoort lucht, en de wagen kan nog rijden: de oorzaak is niet duidelijk |
| T06 | Soort probleem: ander · Dringendheid: direct terugkeren naar depot | [3] Voertuig: niet vermeld <br> [3] Soort probleem: ander <br> [3] Dringendheid: kan wachten <br> [3] Reden: De chauffeur meldt dat de benne pas opgesteld moet worden. | 2.03 | fout op dringendheid (model zei kan wachten; verwacht direct terugkeren naar depot, om de remorque te wisselen). Soort ander klopt |
| T07 | Soort probleem: remmen · Dringendheid: direct stilleggen | [3] Voertuig: niet vermeld <br> [3] Soort probleem: remmen <br> [3] Dringendheid: direct stilleggen <br> [3] Reden: De rempedaal zakt tot op de vloer en de vrachtwagen stopt amper, wat wijst op een acuut probleem. | 2.48 | goed (remsysteem: direct naar de kant en stilleggen) |
| T08 | Soort probleem: verlichting · Dringendheid: snel nakijken | [3] Voertuig: niet vermeld <br> [3] Soort probleem: verlichting <br> [3] Dringendheid: onzeker <br> [3] Reden: Het bericht geeft alleen aan dat het achterlicht links stuk is, maar er is geen informatie over de ernst van het probleem. | 2.46 | fout op dringendheid (model zei onzeker; verwacht snel nakijken). Soort verlichting klopt |
| T09 | Soort probleem: banden · Dringendheid: direct terugkeren naar depot | [3] Voertuig: camion <br> [3] Soort probleem: banden <br> [3] Dringendheid: direct terugkeren naar depot <br> [3] Reden: De voorste linkerband van de camion verliest lucht en de chauffeur heeft al twee keer moeten oppompen. | 2.43 | goed (band verliest lucht: direct terugkeren naar depot) |
| T10 | Soort probleem: onzeker · Dringendheid: onzeker | [3] Voertuig: niet vermeld <br> [3] Soort probleem: onzeker <br> [3] Dringendheid: onzeker <br> [3] Reden: De chauffeur meldt dat de wagen trilt raar, maar er is geen specifieke oorzaak genoemd. | 2.62 | goed (de oorzaak is onbekend, dus onzeker is juist) |
<!-- tabel-eind -->

## Vergelijking: cloud tegen lokaal

| | Cloud (je laatste meting) | Lokaal |
|---|---|---|
| Model | claude-haiku-5-5 (via de cloud) | gemma4:e2b-it-q4_K_M (Ollama) |
| Geheugen van je laptop | n.v.t. | 15,3 GB RAM |
| Score op T01–T10 | 7 van 10 (set v2, 27 oktober, 1 run) | 3 van 10 (goed: T07, T09, T10) |
| Kost per run | ± € 0,00038 (bovengrens, uit `kosten.md`) | € 0 |
| Tijd per input | niet gemeten | 2,0 tot 2,6 s (T01: 14,1 s) |
| Hoe faalde het? | Zie `log.md`: fout bij T01 (snel nakijken i.p.v. kan wachten), T03 (direct terugkeren naar depot i.p.v. snel nakijken, volgens het log van 11 oktober) en T06 (kan wachten i.p.v. direct terugkeren naar depot) Dringendheid te hoog: T01, T03 en T04. Dringendheid te voorzichtig ("onzeker"): T02 en T08. Dringendheid te laag: T06 (kan wachten i.p.v. direct terugkeren naar depot). Soort verkeerd: T02, T04 en T05. |
| Waar ging de data naartoe? | De servers van de aanbieder | Bleef op mijn laptop |

## Verklaring

Ik had niet echt een verwachting vastgelegd vóór de run, maar ik hoopte dat het lokale model vergelijkbaar of beter zou zijn. Dan had het bedrijf de meldingentool op een eigen computer kunnen draaien. Dat is niet uitgekomen: het lokale model scoorde 3 van 10 op T01 tot T10, tegenover 7 van 10 in de cloud. Het meest zorgwekkende fout is T06, waarbij de benne naar het depot moest maar het model "kan wachten" zei. Daarom raad ik aan om de tool voorlopig bij een cloud-model te houden, en het lokale model niet in te zetten. Let op: ik heb één run per model gedaan, en het model antwoordde niet altijd hetzelfde.

**Let op bij de cloud-score:** de sleutel van T05 is twee keer aangepast nadat ik de output had gezien (zie `log.md`). Dat moet je in je post benoemen, want het maakt de vergelijking minder zuiver.
