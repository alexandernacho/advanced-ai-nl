# Week 5: Hoe zeker zijn de cijfers van mijn tool?

## Mijn foutmarge
Ik draaide mijn oude prompt (v1) en mijn nieuwe (v2) elk drie keer, op dezelfde 15 reviews, met Haiku 5.5. V1 haalde 9, 9 en 7 van de 15 juist: een foutmarge van 7 tot 9. V2 haalde 14, 11 en 13: een foutmarge van 11 tot 14. De laagste score van v2 ligt hoger dan de hoogste van v1. Mijn claim uit week 3 en 4 is dus bevestigd. Eerlijk: v2 veranderde ook de voorbeelden en het formaat, dus ik weet niet welke wijziging het verschil maakte.

## Model en effort
Vooraf schreef ik mijn gok: Opus 5.5 scoort het best, en Haiku 5.5 is goed genoeg voor het labelen van een review. Ik testte drie setups, één run per setup:

- Sonnet 5.5, effort medium: 14 op 15
- Haiku 5.5: 12 op 15
- Opus 5.5: 12 op 15

Alle drie vallen binnen de foutmarge. Mijn gok over Opus klopt niet: het scoort niet beter dan Haiku. Mijn gok over Haiku klopt wel. Per run kost Haiku $0,00013, Sonnet $0,00211 en Opus $0,00277. Haiku is dus 16 keer goedkoper dan Sonnet en 21 keer goedkoper dan Opus. Ik kies Haiku 5.5.

## Mijn value chain, met de foutmarge erin
Met de hand kost één review 20,6 s (gemeten, n = 5). Met de tool 17,1 s: draaien 3 s en nakijken 10 s (beide geschat), plus 4,1 s om de 3 fouten op 15 te herstellen. Winst: 3,5 s per review. Bij 48 reviews per jaar (aanname) is dat ± 2,8 minuten per jaar.

Met een uurkost van €30 voor de werkgever (€20 bruto × 1,5, aanname, bron: Acerta en Securex) is dat € 1,39 per jaar. Haiku kost ± €0,006 per jaar. Netto: ± €1,39 per jaar. Met mijn foutmarge: € 0,84 (11 op 15) tot € 2,48 (14 op 15).

Mijn zwakste cijfer is de handtijd van 20,6 s. Het is het gemiddelde van vijf reviews, met een spreiding van 10 tot 35 s. De tool wint pas tijd boven 16,3 s, en twee van mijn vijf reviews lagen daaronder. Elke seconde handtijd is ± €0,32 per jaar. Het volume is de grootste hefboom: met 48 reviews per jaar blijft de waarde klein.

## Mijn dashboard
Een lezer moet eerst de foutmarge zien: Haiku 5.5 blijft binnen die marge. Dashboard: https://claude.ai/artifact/7VKo5CH73Kz8sgeZnfcojZ

## Mijn AI-ismen
- Week 4: "bij dit volume is de vraag niet of de tool werkt, maar of er genoeg reviews zijn om hem nodig te hebben." Herschreven: Bij ± 4 reviews per maand bespaart de tool ± €12 per jaar.
- Week 4: "Pas bij een groot volume wordt het interessant." Herschreven: Bij 1.000× het volume wint de tool ± 270 uur per jaar.
- Week 4: "De tool is dus bijna gratis, maar levert ook bijna niets op." Herschreven: De tool kost ± €0,37 per jaar en levert ± €12 op.
- Week 1: "Hoe snel en gemakkelijk AI je werk maakt." Herschreven: Zonder programmeerkennis had ik een werkende website.
- Week 1: "Een website maken leek me iets voor programmeurs, maar met AI lukte het zonder voorkennis." Herschreven: Ik kan zelf niet programmeren, en toch had ik een werkende site.
