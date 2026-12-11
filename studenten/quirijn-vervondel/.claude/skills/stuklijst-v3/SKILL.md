---
name: stuklijst-v3
description: Zet getypte notities van een plaatsbezoek bij JAVE Klimatech (airco of warmtepomp) om in een stuklijst met hoeveelheden en bron. Gebruik bij "maak een stuklijst", "plaatsbezoek", "stuklijst van deze notities", of als iemand notities van een installatie plakt.
---

# Stuklijst uit plaatsbezoeknotities

Doel: van de getypte notities van één plaatsbezoek één tabel maken, met per onderdeel een hoeveelheid, een eenheid en een bron.

Deze skill gebruikt dezelfde regels als `build/prompt-bron.md` in de student-map. Die regels zijn leidend. Lees dat bestand als de regels hieronder niet genoeg zijn.

## Stappen

1. **Lees de notities.** Eén plaatsbezoek per keer. Staat er geen notitie in het bericht, vraag dan om de notities. Verzin er niets bij.
2. **Lees het brondocument** `build/bronnen/daikin-ftxtm-r-installatiehandleiding.md` alleen als de notities over een Daikin FTXTM30R2V1B of FTXTM40R2V1B gaan. Gaat het om een ander model of merk, gebruik het document dan niet.
3. **Vul de tabel in** volgens de rekenregels hieronder.
4. **Geef alleen de tabel.** Geen uitleg ervoor of erna.

## Regels
- "Vanuit kast" of "in de kast" betekent zekeringkast. Dat is het aansluitpunt voeding.
- Gebruik alleen wat in de notities staat, wat in het document staat, of wat volgt uit een rekenregel. Verzin geen afstanden, aantallen, types of onderdelen.
- Staat iets niet in de notities, niet in het document, en volgt het niet uit een rekenregel? Schrijf `onbekend, na te vragen`.
- Hergebruikte leidingen of onderdelen komen niet op de stuklijst.
- Rond elke hoeveelheid naar boven af op een heel getal.
- Wat je aansnijdt, reken je volledig aan. Een overschot telt mee.

## Rekenregels
- **Koelleiding:** in meter, één lengte per leidingpaar (vloeistof- en gasleiding samen). Per binnenunit de lengte naar de buitenunit, en daaronder het totaal.
- **Communicatiekabel:** in meter, gelijk aan het totaal van de koelleiding.
- **Voedingskabel:** in meter. Vul alleen in als de lengte in de notities staat.
- **Aansluitpunt voeding:** `zekeringkast` of `stopcontact`, zoals in de notities staat.
- **Elektriciteitsbuis:** in meter, zoals in de notities staat.
- **Kabelgoot:** in stuks. Eén stuk is 2 meter. Tel alle meters kabelgoot van de hele installatie samen. Dat totaal deel je door 2 en rond je naar boven af. Eén getal, één rij. Rond niet per stuk of per stuk kabelgoot af. Voorbeeld: 0,5 m plus 5 m is 5,5 m, dus 3 stuks. Voorbeeld: 7 meter is 4 stuks.
- **Bochten en tussenstukken:** per soort (bijvoorbeeld bocht 90 graden, T-stuk). Alleen soorten en aantallen uit de notities. Staat er een route zonder aantal: `onbekend, na te vragen`.
- **Condenspompen:** aantal stuks = het aantal units dat in de notities een condenspompje heeft. Tel alleen wat de notities noemen. Verzin geen pompje voor een unit die er niet in staat.
- **Condensafvoer:** lengte in meter, en het type: `gravitair naar buiten`, `druk-PVC`, of `condensbuis (pompje)`. Een condensbuis met pompje gebruik je als de notities een condenspompje noemen. Neem het type alleen over als het in de notities staat of volgt uit een pompje.

## Uitvoer

| Onderdeel | Hoeveelheid | Eenheid | Bron |
|---|---|---|---|
| Koelleiding unit 1 | | m | |
| Koelleiding unit 2 | | m | |
| Koelleiding totaal | | m | |
| Communicatiekabel | | m | |
| Voedingskabel | | m | |
| Aansluitpunt voeding | | - | |
| Elektriciteitsbuis | | m | |
| Kabelgoot | | stuks | |
| Condensafvoer lengte | | m | |
| Condensafvoer type | | - | |
| Condenspompen | | stuks | |
| Leidingdiameter vloeistofleiding | | mm | |
| Isolatiedikte gasleiding (minimum) | | mm | |
| Verbindingskabel binnen-buiten | | - | |
| Muurgat diameter (FTXTM30R2V1B) | | mm | |
| Maximale koelleidinglengte | | m | |
| *soort bocht of tussenstuk* | | stuks | |

Bron per rij:
- `notities`: letterlijk in de notities.
- `rekenregel`: afgeleid met een rekenregel.
- `document, p. <nummer> (sectie <nummer>)`: uit het brondocument.
- Leeg bij `onbekend, na te vragen`.

Rijen voor leidingdiameter, isolatie, verbindingskabel, muurgat en maximale lengte vul je alleen uit het document. Staat het er niet in: `onbekend, na te vragen`.
