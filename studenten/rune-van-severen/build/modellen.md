# Modeltest, week 5

## Mijn gok (vóór de runs)
Ik gok dat model Haiku het beste zal scoren en goed genoeg zal zijn voor echte situaties. Ik heb dit zelf geschreven voor ik modellen draaide.

## Setups

Alle drie: prompt v1, n = 10, 1 run, dezelfde inputs uit `build/test-set.md`. Effort staat op medium.

| Setup | Model | Effort |
|---|---|---|
| A · standaard | claude-sonnet-5-5 | medium |
| B · omlaag | claude-haiku-5-5 | medium |
| C · omhoog | claude-opus-5-5 | medium |

## Resultaten

| Setup | Model | Effort | Score (n = 10, 1 run) | Binnen mijn foutmarge (9–9)? | Output-tokens per run | Kost per run | Per jaar |
|---|---|---|---:|---|---:|---:|---:|
| A | claude-sonnet-5-5 | medium | 10/10 | Ja, hoger dan 9–9 | 77 (gemiddeld, n = 10) | € 0,0050 ($0,0056) | € 240,62 ($267,36) |
| B | claude-haiku-5-5 | medium | 9/10 | Ja, binnen 9–9 | 202 (gemiddeld, n = 10) | € 0,00031 ($0,00034) | € 14,73 ($16,37) |
| C | claude-opus-5-5 | medium | 10/10 | Ja, hoger dan 9–9 | 136 (gemiddeld, n = 10) | € 0,0111 ($0,0123) | € 532,22 ($591,36) |

**Hoe ik de kosten reken:** kost per run = 2.400 input-tokens (jouw deel uit week 4) × inputprijs + gemiddelde output-tokens × outputprijs. Prijzen per miljoen tokens, zoals in de week 5-tabel: Sonnet 5.5 $2 in / $10 uit, Haiku 5.5 $0,10 in / $0,50 uit, Opus 5.5 $4 in / $20 uit. Koers 1 $ = 0,90 €. Per jaar = kost per run × 48.000 runs (4.000 per maand × 12, zoals in `build/kosten.md`).

**Waarom niet het bedrag van `/cost` of de CLI:** die rekenen Haiku 5.5 met een andere prijs, zoals de README waarschuwt.

## Mijn keuze

Ik kies setup B, Haiku 5.5 (medium). Reden: de gebruiker kan dan betaalbaar gebruik maken van ons product. Kost per jaar € 14,73, tegenover € 240,62 bij Sonnet.

Wat ik hiermee in ruil neem: setup B mist input 9 (bench, "rond de 100 kg") in alle runs. Bij Sonnet en Opus klopt dat wel.

**Tweede run:** dezelfde setups, dezelfde inputs. De scores kwamen overeen met de eerste run. Het aantal output-tokens komt uit die tweede run, omdat de eerste run die niet mat.

Fout in setup B: input 9, bench. Het model zegt `"niet vermeld"`, het juiste antwoord is `"rond de 100 kg"`. Setup A en C hebben dat wel goed.
