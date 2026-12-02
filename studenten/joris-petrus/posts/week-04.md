# Week 4 — Een goedkope tool die weinig oplevert

## Mijn tool in cijfers
Mijn tool sorteert publieke reviews van GetDriven: één onderwerp en de vraag of het bedrijf moet antwoorden. Omdat ik in week 3 bijna alles juist had, voegde ik vijf lastige reviews toe. Daarmee haalde ik 25 op 30 juist (n = 15, 2 runs). Van de 5 fouten waren er 2 van klasse F1, fout met overtuiging. Dat was twee keer dezelfde review: "niet goedkoop maar wel heel comfortabel" bij 5 sterren. De tool zag een klacht waar er geen was. Waarschijnlijk komt dat door mijn eigen regel "twijfel je over ja of nee, kies ja". Daarnaast 2 keer F6, wisselend: dezelfde review kreeg in twee runs een ander onderwerp. En 1 keer F4: het antwoord klopte, maar er stond een uitleg in het Engels voor, terwijl ik één regel vroeg.

## Wat kost één run?
Ik mat met Haiku 5.5 in Claude Code. Voor ik iets typte, stuurde de tool al 42.200 tokens mee: zijn eigen instructies, tools, skills en mijn contextbestanden. Na één review met mijn prompt toonde /cost 47.500 input-tokens en 669 output-tokens. Mijn eigen deel is dus ± 5.300 input en 669 output. Een bedrijf dat de tool via de API gebruikt, stuurt alleen dat deel. Haiku 5.5 staat niet in de prijstabel van de cursus, dus ik rekende met de prijs van Haiku 4.5 ($1 per miljoen input, $5 per miljoen output). Dat geeft $0,0086 per run, ± €0,0077 (aanname uit de cursus: 1 dollar = 0,90 euro; koers op 2 december 2026: 1 dollar = 0,92 euro, een verschil dat mijn bedragen niet verandert). De sessie zelf kostte maar $0,0042, omdat het grootste deel uit de cache kwam.
GetDriven krijgt weinig reviews: ± 250 in vijf jaar op Trustpilot, de App Store en Google Play samen, dus ± 4 per maand. Dat kost € 0,03 per maand. Bij 10× is het € 0,31, bij 1.000× € 31. Met Sonnet 5.5 is alles ongeveer het dubbele: € 62 per maand bij 1.000×. Het bedrag doet er pas toe bij duizenden reviews per maand.

## Met de hand of met de tool?
Met de hand heb ik het zelf getimed: lezen 15,3 s, onderwerp kiezen 11,7 s, beslissen over een reactie 7,4 s. Samen 34,3 s per review (gemeten, n = 1).
Met de tool: draaien 4 s (gemeten met /cost) en nakijken 10 s (geschat). Samen 14 s.
Winst per review: 34,3 − 14 = ± 20 s.
Volume: ± 4 per maand, dus ± 1 per week, ± 48 per jaar (bron: tellingen op Trustpilot en in de app stores).
Uren per jaar: 48 × 20 s = ± 16 minuten, 0,27 uur.
Uurkost: €45 (aanname: loonkost van een bediende, uit het cursusvoorbeeld).
Waarde: 0,27 × €45 = ± €12 per jaar.
Kost van de tool: 48 × €0,0077 = ± €0,37 per jaar.
Netto: ± €12 per jaar.
De tool is dus bijna gratis, maar levert ook bijna niets op. Pas bij een groot volume wordt het interessant: bij 1.000× het volume (4.000 reviews per maand) wint hij ± 270 uur per jaar, ± €12.000, voor ± €370 aan kosten.

## Mijn zwakste cijfer
Mijn zwakste cijfer is het volume. Die 4 per maand is een gemiddelde over vijf jaar, maar de reviews komen in golven, en op Trustpilot kwamen er het laatste jaar maar 2 bij. Is het echte volume de helft, dan zakt het netto naar ± €6 per jaar. Ook mijn tijd met de hand is zwak: ik mat één review, die ik al kende. Een onbekende review duurt waarschijnlijk langer. Maar zelfs als het dubbel zo lang duurt, blijft de conclusie dezelfde: bij dit volume is de vraag niet of de tool werkt, maar of er genoeg reviews zijn om hem nodig te hebben.
