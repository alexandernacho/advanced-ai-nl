# GetDriven-reviewsorteerder

## De taak

De tool geeft één publieke Trustpilot-review van GetDriven precies één onderwerp, en beslist of GetDriven moet reageren.

## De labels

| Onderwerp | Betekent |
|---|---|
| `chauffeur` | Het gaat over de chauffeur als persoon, ook als die niet kwam opdagen of als de klant naar een vorige chauffeur verwijst |
| `prijs` | Het gaat over wat de rit kost |
| `app` | Het gaat over de app van GetDriven |
| `stiptheid` | De chauffeur kwam wel, maar te laat |
| `schade` | Het gaat over schade |
| `overig` | Geen enkel onderwerp past, of de tool twijfelt |

| Reactie | Betekent |
|---|---|
| `ja` | De review bevat een klacht of een vraag, ook bij 4 of 5 sterren |
| `nee` | Geen klacht en geen vraag |

## De uitweg

Twijfelt de tool over het onderwerp, dan kiest hij `overig`. Twijfelt hij over ja of nee, dan kiest hij `ja`.

## De uitvoer

Eén regel:

```
chauffeur · ja
```

Het onderwerp en de reactie zijn juist of fout. Twee mensen kunnen dat los van elkaar beslissen. Daarom is het meetbaar.

## Zo draai je het

1. Open een nieuw gesprek met je AI, zonder geheugen en zonder web search.
2. Plak de prompt uit `prompt.md`. Vul de sterren en één review in.
3. Lees het antwoord. Vergelijk met `test-set.md`.
4. Doe elke review twee keer, telkens in een nieuw gesprek.
5. Schrijf het resultaat in `log.md`.

## Versies

| Versie | Datum | Wat veranderde | Waarom |
|---|---|---|---|
| v1 | 2 december 2026 | Eerste prompt: onderwerp, ja/nee en één zin waarom (`prompt-v1.md`) | |
| v2 | 2 december 2026 | Alle zes bouwstenen: rol en doel, regels met waarom, drie voorbeelden, een uitweg, de review tussen `<review>`-tags. Uitvoer zonder zin waarom. | Audit week 3: voorbeelden en uitweg ontbraken, regels hadden geen waarom. In v1 koos de tool bij T04 en T05 een ander onderwerp dan ik. |
