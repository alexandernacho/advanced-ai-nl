# Reflectie 2

## Wat kan mijn tool nu?

In de cloud, op Sonnet 5.5, haalt mijn tool 97 van 100 velden juist op T01–T10, in beide runs. Zijn fouten zijn bijna altijd "onbekend" waar wel een waarde stond. Hij is dus eerder te voorzichtig dan te zeker. Het antwoord is altijd geldige JSON.

## Wat kan hij niet?

Op mijn eigen laptop, met `gemma4:e2b` in Ollama, haalt dezelfde prompt maar 85 van 100. Het lokale model is gratis en privé, maar het verzint waarden. Bij 12 van zijn 15 fouten vulde het iets in waar "onbekend" juist was, zoals een bouwjaar dat een aankoopjaar of het jaar van een batterijwissel was. Bij T10, een opkoper zonder horloge te koop, vulde het toch een merk en een verkoper in.

## Welk cijfer bewijst dat?

97 tegen 85 van 100 velden juist op T01–T10 (Sonnet 5.5: n = 10, 2 runs; lokaal: n = 10, 1 run, prompt v5).

Wat zegt dat over mijn advies? Ik blijf bij de cloud, anders mis ik te veel deals. Een fout kan een goede deal ook slechter doen lijken. Bij T08 maakte het lokale model van 'enkel papieren' 'geen'. Zo'n deal zou ik nooit zien. Een verzonnen waarde is bij een aankoop van duizenden euro's gevaarlijker dan € 49 per jaar (gemeten met prompt v4, met v5 waarschijnlijk iets meer) voor Sonnet. En de privacy van lokaal heb ik niet echt nodig, want advertenties zijn al publiek.
