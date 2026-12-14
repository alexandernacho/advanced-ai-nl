# Testset

Het juiste antwoord vul ik in vóór de eerste run. Namen en herkenbare gegevens zijn vervangen.

| ID | Input | Juiste antwoord | Waarom | Run 1 | Run 2 |
|---|---|---|---|---|---|
| T01 | Bambata Openair: De straten lagen open, dus het was moeilijker bereikbaar. De locatie was niet zo goed aangeduid. Het eten was wel heel lekker. | locatie/bereikbaarheid | De reactie gaat over aanduiding en bereikbaarheid van de locatie. | {"label":"locatie/bereikbaarheid","reden":"De reactie noemt openliggende straten en gebrekkige aanduiding als verbeterpunten voor de bereikbaarheid en locatie."} | {"label":"locatie/bereikbaarheid","reden":"De reactie gaat over de route, werken en aanduiding van de locatie."} |
| T02 | Muziek was top! | geen verbeterpunt | Geen negatieve reactie of verbeterpunt. | {"label":"geen verbeterpunt","reden":"De reactie is uitsluitend positief over de muziek."} | {"label":"geen verbeterpunt","reden":"De bezoeker noemt geen verbeterpunt."} |
| T03 | Ik vond het te duur. | prijs | Omdat het over de prijs gaat. | {"label":"prijs","reden":"De bezoeker vindt de kostprijs te hoog."} | {"label":"prijs","reden":"De bezoeker vindt het evenement te duur."} |
| T04 | Leuk dat er twee stages waren, maar de muziek op de eerste stage stond iets te hard. | programma | Het gaat hier over de line-up en keuze van muziek. | {"label":"programma","reden":"De reactie noemt de muziek op een stage als verbeterpunt."} | {"label":"programma","reden":"Het verbeterpunt gaat over de muziek op een stage."} |
| T05 | Ik voelde mij veilig, maar had de indruk dat er wel wat drugs aanwezig waren. | veiligheid | Het gaat hier over hoe veilig mensen zich voelen op het festival. | {"label":"veiligheid","reden":"De reactie noemt de aanwezigheid van drugs als veiligheidszorg."} | {"label":"veiligheid","reden":"De aanwezigheid van drugs wordt als veiligheidsprobleem genoemd."} |
| T06 | Music was dope, enjoyed it! | geen verbeterpunt | De reactie is enkel positief. | {"label":"geen verbeterpunt","reden":"De reactie is uitsluitend positief over de muziek."} | {"label":"geen verbeterpunt","reden":"De reactie is alleen positief en bevat geen verbeterpunt."} |
| T07 | Onduidelijk aangeduid. | onzeker/anders | Deze reactie zegt niet wat er onduidelijk is. | {"label":"onzeker/anders","reden":"Het is onduidelijk wat precies niet goed aangeduid was."} | {"label":"onzeker/anders","reden":"De reactie vermeldt niet wat onduidelijk aangeduid was."} |
| T08 | Duur! | prijs | Omdat het gaat over de prijs. | {"label":"prijs","reden":"De reactie gaat over een te hoge prijs."} | {"label":"prijs","reden":"De reactie noemt de prijs als verbeterpunt."} |
| T09 | Leuk minifestival, enigste fuif in de regio die nog voldoet aan de standaarden van een goeie fuif. Wel was het onduidelijk aangeduid en moeilijker bereikbaar door de werken. | locatie/bereikbaarheid | De reactie gaat over aanduiding en bereikbaarheid door werken. | {"label":"locatie/bereikbaarheid","reden":"De reactie noemt onduidelijke aanduiding en moeilijkere bereikbaarheid door werken."} | {"label":"locatie/bereikbaarheid","reden":"De reactie gaat over de aanduiding en bereikbaarheid door werken."} |
| T10 | Te zware muziek waardoor er misschien klanten weg gegaan zijn, maar ik kom zeker trug. | programma | Het gaat over de muziek en line-up. | {"label":"programma","reden":"De reactie noemt de muziek als mogelijk verbeterpunt."} | {"label":"programma","reden":"De zware muziek wordt als verbeterpunt genoemd."} |

Resultaat: **run 1: 10 op 10 juist; run 2: 10 op 10 juist**.

## Nieuwe testvragen: onderwerp en soort

Deze verwachte labels zijn vooraf gekozen.

| ID | Input | Verwacht onderwerp | Verwachte soort | Resultaat |
|---|---|---|---|---|
| V01 | Krijgen we korting als we met een grote groep komen? | prijs | vraag | prijs + vraag; JSON in codeblok |
| V02 | Is er overnachting beschikbaar? | onzeker/anders | vraag | overnachting + vraag; onderwerp staat niet in de toegestane lijst |
| V03 | Is het een risicofuif en kan ik mij veilig voelen? | veiligheid | vraag | veiligheid + vraag; JSON in codeblok |

Lokale test met `gemma4:e2b-it-q4_K_M` en `prompt-v2.md`: **2 op 3 combinaties kloppen**. Bij V02 verzon het model een onderwerplabel. Bij V01 en V03 plaatste het model JSON in een codeblok, ondanks de instructie om alleen een JSON-object terug te geven. De soort `vraag en opmerking` is nog niet getest. Dit is een kleine test en staat los van de eerdere scores.
