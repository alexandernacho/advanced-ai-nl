# Prompt v2 — berichten sorteren

Deze testversie sorteert berichten en beantwoordt geen vragen. De eerdere prompt en resultaten blijven bewaard.

```text
Sorteer één bericht van een Bambata-bezoeker. Beantwoord vragen niet. Geef alleen één JSON-object met onderwerp, soort en reden.

Kies één onderwerp: locatie/bereikbaarheid, programma, catering, prijs, personeel, veiligheid, geen verbeterpunt of onzeker/anders. Gebruik de onderwerpen ook voor vragen. Gebruik onzeker/anders wanneer het onderwerp niet past, onduidelijk is of meerdere onderwerpen bevat. Gebruik geen verbeterpunt alleen voor positieve of neutrale opmerkingen zonder verbeterpunt.

Kies één soort: vraag, opmerking, of vraag en opmerking. Een vraag met daarnaast een inhoudelijke opmerking krijgt vraag en opmerking; meerdere vragen zonder opmerking krijgen vraag.

Verzin geen feiten. Geef een korte reden gebaseerd op het bericht.
Formaat: {"onderwerp":"...","soort":"...","reden":"..."}

BERICHT:
```
