# Week 5: Het kleinste model is goed genoeg

## Mijn foutmarge
v1 en v2 van mijn prompt, elk drie keer op mijn tien testreviews, met Claude Haiku 5.5: v1 haalde 4, 4 en 5 op 10, v2 drie keer 6 (n = 10, 3 runs).

Mijn claim uit week 4, v2 is beter, is bevestigd: de laagste score van v2 ligt hoger dan de hoogste van v1. Maar de winst komt van twee reviews. T04 is mijn wijziging: v1 koos drie keer "Booking and check-in", v2 drie keer het juiste "Service and staff". T02 was met v2 twee keer juist, terwijl mijn wijziging daar niets mee te maken had. Zonder T02 raken de bereiken elkaar.

Mijn runs van week 4 draaiden waarschijnlijk op Haiku 5.5, niet op 4.5: Claude Code rekende precies een tiende van de prijs van 4.5. Een review kost dus €0,00027, geen €0,0027. Verbeterd in `kosten.md`.

## Model en effort
Ik gokte dat Sonnet het best zou scoren. Fout.

| Setup | Score (n = 10, 1 run) | Kost per run | Per jaar |
|---|---:|---:|---:|
| Sonnet 5.5, effort medium | 6/10 | €0,0042 | €2,22 |
| Haiku 5.5 | 6/10 | €0,00027 | €0,14 |
| Opus 5.5 | 5/10 | €0,0087 | €4,59 |

1 punt verschil valt binnen mijn foutmarge, dus kies ik op kost: Haiku 5.5. Alle drie maakten dezelfde fouten bij T02, T03 en T08. Een groter model helpt daar niet, de oorzaak zit in mijn prompt of mijn antwoorden.

## Mijn value chain, met de foutmarge erin

| Schakel | Waarde | Bron |
|---|---|---|
| Met de hand | Zoeken op Booking 40 s · lezen 9 s · onderwerp 5 s · antwoord 3 s · doorgeven 5 s = **62 s** | Zelf gemeten |
| Score | 6/10 (foutmarge 6–6, n = 10, 3 runs) | Gemeten |
| Met de tool | Draaien 7 s · nakijken 7,5 s · fouten herstellen 40% × 17 s · doorgeven 5 s = **26,3 s** | Draaien gemeten, nakijken geschat |
| Winst per review | 62 − 26,3 = **35,7 s** | |
| Volume | 528 per jaar | Geteld, september 2026 |
| Uren per jaar | 35,7 s × 528 = **5,24 u** | |
| Uurkost | €17,50 bruto × 1,5 = **€26,25** | Vuistregel |
| Waarde | 5,24 × 26,25 = **€137,45 per jaar** | |
| Kost van de tool | 528 × €0,00027 = **€0,14 per jaar** | Haiku 5.5 |
| Netto | **€137,31 per jaar** | |
| Bereik | Foutmarge 6–6. Bij 5 op 10 (Opus): **€130,76** | |

Ik ga ervan uit dat de reviews automatisch in de tool komen. Die koppeling is mijn zwakste cijfer. Zonder koppeling blijven de 40 s zoeken en wordt het netto **−€16,70 per jaar**. Mijn foutmarge verschuift het netto met €6,55, de koppeling met €154. Mijn advies hangt dus aan de koppeling, niet aan mijn score.

## Mijn dashboard
https://raw.githack.com/haileytrlss/advanced-ai-nl/week-05/studenten/hailey-tourlousse/build/dashboard.html

Kijk eerst naar het netto, met en zonder koppeling.

## Mijn AI-ismen

1. Week 1: "Ik gebruik AI ook om mijn persoonlijk leven te verbeteren."
   Herschreven: "Ik gebruik Claude ook buiten school, bijvoorbeeld voor een trainingsschema."
2. Week 1: "Daar gebruik ik Claude om ideeën te bedenken, mijn info te structureren en mee na te denken over de planning."
   Herschreven: "Voor een schoolproject laat ik Claude een eerste planning maken, die ik daarna zelf aanpas."
3. Week 1: "Ik kijk ernaar uit om dat te ontdekken, en ik wil er goed in worden."
   Herschreven: "Ik had nog nooit git gebruikt. Op de eerste dag maakte ik met Claude mijn eigen map en mijn eerste pull request."
4. Week 1: "om te ontdekken hoe AI onze werking kan verbeteren en efficiënter kan maken."
   Herschreven: "Ik wil testen of AI het sorteren van de 44 reviews die het hotel per maand krijgt sneller maakt."
5. Week 4: "Voor de werkgever is een uur eigenlijk duurder."
   Herschreven: "Voor de werkgever kost dat uur ongeveer €26,25: het brutoloon × 1,5."
