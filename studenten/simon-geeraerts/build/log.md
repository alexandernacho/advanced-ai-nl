# Logboek

## v1 — 7 oktober 2026

- Gebouwd: lokale website met een formulier voor bestelbonnummer, naam en klantvraag.
- Gegevens: drie volledig fictieve bestellingen in `orders.mjs`.
- Regel: de assistent antwoordt alleen uit de gevonden bestelling en behandelt een aankomstdatum bij de garage niet als afhaaldatum.
- Nog niet gemeten: de testset moet eerst door Simon worden aangevuld met vooraf bepaalde juiste antwoorden.

## v1.1 — 7 oktober 2026

- Toegevoegd: de assistent leest automatisch het bestand `data/bestellingen.xlsx` wanneer de garage dit wekelijks bijwerkt.
- De klant ziet geen uploadscherm. De assistent gebruikt bij de volgende vraag de nieuwste opgeslagen Excelversie.
- Nog te verbeteren voor echt gebruik: de map met het Excelbestand mag alleen toegankelijk zijn voor bevoegde medewerkers.

## v1.2 — 7 oktober 2026

- Toegevoegd: bij elke bekende aankomstdatum staat verplicht dat dit geen afhaaldatum is.
- De assistent vermeldt ook dat tijd voor ombouw, reiniging, nummerplaten en papieren niet in de aankomstdatum is meegerekend. Hij berekent geen afhaaldatum.

## v1.3 — 7 oktober 2026

- Beslist: elk bestelbonnummer bestaat uit precies vijf cijfers.
- De website en het Excelbestand controleren dit formaat.

## v1.4 — 7 oktober 2026

- De assistent vraagt eerst vriendelijk om het vijfcijferige bestelbonnummer en daarna om de naam op de bestelling.
- Bij een bekende aankomstdatum zegt hij dat dit geen leverings- of afhaaldatum is. De verkoper neemt contact op om de levering verder af te spreken.

## v1.5 — 7 oktober 2026

- Aangepast naar de gewenste klantvriendelijke formulering: de assistent vraagt om het bestelbonnummer met “uw”.
- De verkoper legt daarna met de klant een datum voor de levering vast.

## v1.6 — 7 oktober 2026

- Toegevoegd: een demomodus zonder API-sleutel, zodat Simon de klantstroom met fictieve gegevens kan testen.
- De demo vermeldt duidelijk dat het antwoord nog zonder AI wordt gemaakt.

## v1.7 — 9 oktober 2026

- Gemeten: 3 op 5 juist (n = 5, 1 run). Twee antwoorden misten de naam Ford Geeraerts; beide kregen foutcode F3 (gemist).
- Gewijzigd: elk antwoord krijgt nu de vaste aanhef “Ford Geeraerts”.
- Hertest: de twee eerdere F3-fouten zijn allebei opgelost (2 op 2).

## v1.8 — 9 oktober 2026

- Buurtest: een medestudent vond de regel over de vaste uitleg na aankomst tegenstrijdig met het voorbeeld.
- Gewijzigd: de AI noemt alleen status en verwachte aankomst; de toepassing voegt daarna de uitleg over afhaling toe.
- Hertest met de medestudent: de verdeling is nu duidelijk.

## v1.9 — 16 oktober 2026

- Gemeten: één cloudantwoord met `gpt-6-luna` kostte €0,0000514 per run volgens de gemeten input- en outputtokens.
- Doorgerekend: bij 30 klantvragen per maand is de jaarlijkse API-kost ongeveer €0,02. Mijn geschatte tijdswinst blijft het belangrijkste cijfer voor de waarde van de tool.

## v2.0 — 22 oktober 2026

- Modeltest: `gpt-6-luna`, `gpt-5.6-terra` en `gpt-6.1-sol` haalden elk 12 op 13 op dezelfde testset in één run.
- Beslist: ik kies `gpt-6-luna`, omdat het binnen dezelfde foutmarge scoorde en de laagste gemeten kost had.

## v2.1 — week 8

- Lokale vergelijking: `llama3.2` op mijn laptop haalde 1 op 10. De cloudversie haalde 10 op 10 op dezelfde vergelijking, afgeleid uit de eerdere eindrun.
- Vaststelling: het lokale model vergat verplichte uitleg, gaf een onjuiste datum, antwoordde een Franse vraag in het Nederlands en gaf gegevens prijs bij een ongeldige controle.
- Beslist: ik raad de lokale versie niet aan voor rechtstreekse klantantwoorden. De data blijven lokaal en er is geen API-kost, maar de antwoorden zijn te onbetrouwbaar.

## v2.2 — 11 december 2026

- Toegevoegd: een zichtbare melding vóór het formulier dat de klant in de productieversie met een AI-assistent van Ford Geeraerts praat.
- Reden: de klant moet weten wanneer hij of zij met een AI-chatbot communiceert.

## Klaar voor de memo

- Mijn eindscore: 12 van 13 inputs, op `gpt-6-luna`.
- Hoe groot was mijn steekproef? 13 testgevallen in één eindrun.
- Welk cijfer vertrouw ik het minst? Mijn schatting van 30 klantvragen per maand. Ik heb dit nog niet bij Ford Geeraerts gemeten.
- Wat verandert er aan mijn advies als dat cijfer fout is? Bij 15 in plaats van 30 vragen per maand halveert de tijdswinst en daalt de geschatte jaarlijkse waarde van ongeveer €2.280 naar ongeveer €1.140. De cloudoplossing blijft technisch mijn advies, maar de financiële opbrengst wordt lager.
