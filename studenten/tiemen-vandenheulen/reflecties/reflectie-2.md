# Reflectie 2

Voor mijn festivalreview-sorteerder kies ik voorlopig duidelijk voor de cloudversie, met menselijke controle. De cloudtest behaalde 8 van de 10 correcte antwoorden (n = 10), terwijl het lokale model `llama3.2:1b` op mijn laptop 0 van de 10 behaalde. Het lokale model gaf bij geen enkele test het gevraagde JSON-formaat terug en sorteerde de reviews niet in de juiste categorieën. In plaats daarvan haalde het vaak irrelevante details uit het draaiboek aan.

De lokale versie heeft wel een voordeel: de data blijft op mijn laptop en er zijn geen kosten per aanvraag, afgezien van elektriciteit. Voor deze tool is dat voordeel echter niet groot genoeg. Een review die verkeerd wordt gelabeld, of die helemaal niet in het afgesproken formaat terugkomt, helpt een organisator niet vooruit. De lokale antwoorden waren bovendien gemiddeld ongeveer 49 seconden per review traag.

Ik raad mijn bedrijf dus aan om de cloudversie te gebruiken, maar niet volledig automatisch. De organisator moet de labels nog nakijken voordat hij er beslissingen op baseert. Dat is belangrijk bij reviews over veiligheid of bij twijfelgevallen, omdat de cloudversie ook 2 van de 10 tests niet helemaal juist sorteerde. De AI versnelt het eerste sorteerwerk, maar de eindverantwoordelijkheid blijft bij de organisator.
