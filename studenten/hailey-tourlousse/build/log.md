# Log

Every run, every result, every change. Never erase a mistake.

| Date | Version | What I did | Result | Mistake or notable | Next step |
|---|---|---|---|---|---|
| 2026-10-07 | v1 | v1 created from `taak.md` | | Examples still placeholders | Audit the prompt with the six building blocks |
| 2026-10-07 | v1 | Audit with the six building blocks | 1, 3, 5, 6 present | 2 weak (rules had no reason), 4 missing (examples are placeholders) | Rewrote the Brasserie Carrousel rule with "because"; add real examples later |
| 2026-10-07 | v1 | Scope narrowed to Hotel Cosmopolite only | | Restaurant Georges is a separate business; removed from task, prompt and inputs (review 6 dropped) | Collect more Cosmopolite reviews |
| 2026-10-13 | v1 | Test set to ten (T01-T10), three example reviews in the prompt, two spare | | Hotel reply removed from T06; labels still to fill in by me | Write correct answers and example labels |
| 2026-10-13 | v1 | Labelled the three prompt examples | | Multi-topic reviews: chose rule "the complaint wins, only praise = General"; example 1 changed to General | Label T01-T10 |
| 2026-10-13 | v1 | Wrote correct answers for T01-T10 | | Rules in my head not yet in the prompt: score under 5 = urgent; warning other guests = urgent | Run 1 with five inputs |
| 2026-10-20 | v1 | Run 1 and Run 2, all ten reviews, Haiku via terminal | Both labels correct: 10 of 20 (n = 10, 2 runs). Topic 13/20, reply 17/20 | T02, T03 topic Room instead of Price and value; T04 Booking and check-in; T06, T08 different answers per run; T10 24 hours | Classify mistakes |
| 2026-10-20 | v2 | Removed topic "Booking and check-in" (old prompt kept as prompt-v1.md), reran the six reviews with mistakes | On those six: v1 2 of 12, v2 5 of 12 (n = 6, 2 runs) | T04 fixed both runs. T06 right both runs, but my change was not about Cleanliness, so that is chance (F6). T02, T03, T10 unchanged | Rule for which complaint wins; rule for reply urgency |
| 2026-12-01 | bron | Live Query (2x Claude, 1x Google AI-modus) and GEO-audit of Hotel Cosmopolite | Same four hotels in all runs, Cosmopolite never first; audit 9 of 18 | Claude read Booking for Cosmopolite, never our own site. Claude knew me ("dat ken je natuurlijk al") | Use a temporary chat next time |
| 2026-12-01 | bron | prompt-bron.md (prompt.md + FAQ as source, field "faq"), B01-B05 on claude-haiku-5-5 | 5 of 5 (n = 5, 1 run) | B02 incomplete (one fact only), B03 identical to the example in the prompt | Replace the parking example so it does not give away B03 |
| 2026-12-11 | v2 | Prompt v2 op een lokaal model (llama3.2:3b via Ollama), T01-T10, 2 runs, offline | 6 van 20 runs juist (3 op 10). Topic 6/20, reply 12/20 | T01, T02 kregen "No reply needed" (klacht blijft liggen); 4 reviews wisselend (F6) | Zie `build/lokaal.md` |

## Klaar voor de memo

- Mijn eindscore: 6 van 10 inputs juist op Claude Haiku (v2), beide labels. Lokaal model: 3 van 10 (6 van 20 runs).
- Hoe groot was mijn steekproef? 10 echte reviews van Hotel Cosmopolite, 2 runs per review.
- Welk cijfer vertrouw ik het minst? De 6 op 10 zelf: 10 reviews is weinig, en ik schreef het juiste antwoord zelf op.
- Wat verandert er aan mijn advies als dat cijfer fout is? Zit de echte score ruim boven 6 op 10, dan wordt het advies ja zodra de reviews automatisch binnenkomen. Zit hij lager, dan blijft het nee.
