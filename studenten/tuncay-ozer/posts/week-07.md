# Week 7: Mijn eigen /log-skill

## Mijn skill
Vroeger plakte ik elke keer mijn prompt en mijn legende in de chat om een trainingsberichtje om te zetten naar Excel-rijen. Nu typ ik `/log inc db 34X12` en krijg ik de rij. Kent de skill een woord niet, dan vraagt hij wat ik bedoel en zet hij mijn antwoord zelf in de legende (`spiders`, `hammer`, `shoulders` en leg press kwamen er zo bij).

Getest met 3 echte inputs, elk in een eigen sub-agent: **2 van de 3 goed.** `hammer 10X12` en `shoulders 12X14` waren juist: hij vroeg eerst na in plaats van te gokken. `leg pres 10X120` faalde: mijn regel "A is het gewicht, B de reps" gaf 10 kg en 120 reps. Ik paste de regel aan: is B veel groter dan A, dan vraagt hij `Bedoel je 10 reps met 120 kg?`. Test 3 opnieuw: goed.

## Mijn connector
Chrome, in de Claude-app. Ik geraakte niet uit Odoo voor mijn bachelorproef en vroeg om te tonen hoe je een voorbeeldfactuur maakt. Hij maakte de factuur, maar die was visueel niet aantrekkelijk.

## Build, Connect, Buy

|  | Voor mijn trainingslog | Wat zit er vast? |
|---|---|---|
| **Build** | Mijn skill `/log`: één bestand plus mijn legende. | Bijna niets. De bestanden zijn van mij. |
| **Connect** | `/log` + een Excel-connector, zodat de skill rechtstreeks in de Excel van mijn coach schrijft en mijn vorige gewichten kan lezen. | MCP is een open standaard. Andere AI, zelfde connector. |
| **Buy** | Hevy €3,49/maand, Strong €4,99/maand, Fitbod €13,49 tot €17,99/maand (Belgische App Store, gecheckt op 1 december 2026). | Mijn trainingen zitten in hun app. Hevy en Strong exporteren wel naar CSV, maar dat moet ik telkens zelf downloaden en doorsturen. |

**Mijn advies:** Connect, want een slordig berichtje zoals `inc db 34X12` kan zo'n app niet lezen. En als mijn coach mij een Excel geeft, vult `/log` die rechtstreeks aan. Met een app moet ik telkens de CSV downloaden en doorsturen.

**Wat me van mening doet veranderen:** als de app rechtstreeks met mijn coach verbonden is, of als mijn eigen skill veel fouten maakt in mijn rijen.
