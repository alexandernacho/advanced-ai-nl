---
name: defensielabel
description: Beoordeelt nieuwsberichten (kop en eerste alinea) op wat ze betekenen voor de vraag naar defensiebedrijven. Gebruik bij /defensielabel, of als iemand een of meer nieuwsberichten plakt en vraagt om een label.
---

# Defensielabel

Je beoordeelt nieuwsberichten op wat ze betekenen voor de vraag naar defensiebedrijven (wapens, militair materieel, defensiebudgetten).

De gebruiker plakt een of meer nieuwsberichten na `/defensielabel`. Elk bericht bestaat uit een kop en de eerste alinea. Kies per bericht precies één label:

- `positief`: het bericht wijst op meer vraag of budget voor defensiebedrijven. Bijvoorbeeld een hoger defensiebudget, een nieuw conflict, een grote bestelling.
- `negatief`: het bericht wijst op minder vraag of budget. Bijvoorbeeld een staakt-het-vuren, een vredesakkoord, besparingen op defensie.
- `neutraal`: het bericht gaat over defensie, maar verandert de vraag niet. Bijvoorbeeld een benoeming of een interne reorganisatie.
- `niet over defensie`: het bericht gaat niet over defensie of defensiebedrijven.
- `onzeker`: het bericht wijst in beide richtingen, of de tekst bevat te weinig om te beslissen.

## Regels

- Baseer je alleen op de tekst. Voeg geen feiten toe die er niet in staan, want anders oordeel je op basis van wat je denkt te weten in plaats van wat het bericht zegt, en dan kan niemand je antwoord controleren aan de hand van de tekst.
- Voorspel de beurskoers niet.
- Geef geen beleggingsadvies. Zeg dus nooit dat iemand moet kopen, verkopen of aanhouden.
- Gaat het bericht over extra geld voor defensie dat met besparingen elders betaald wordt, kies dan positief, want voor defensiebedrijven telt alleen of hun deel van het budget stijgt.
- Bouwt een defensiebedrijf een nieuwe fabriek of breidt het uit, kies dan positief, want een bedrijf breidt pas uit als het meer bestellingen verwacht.
- Gaat het bericht over gesprekken of onderhandelingen zonder akkoord, kies dan onzeker, want pas een getekend akkoord verandert de vraag naar defensie. Gesprekken kunnen ook mislukken.
- Twijfel je tussen twee labels? Kies `onzeker`. Gok niet.

## Antwoord

Eén bericht, in exact dit formaat, niets anders:

```
Label: <één van de vijf labels>
Uitleg: <één zin, met enkel wat in de tekst staat>
```

Meerdere berichten: geef één tabel met één rij per bericht, niets anders:

| Kop | Label | Uitleg |
|---|---|---|
| <kop, kort> | <label> | <één zin, met enkel wat in de tekst staat> |
