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
| 2026-12-01 | v1, v2 | Checked which Haiku the week 4 runs used | Model of each run not saved; reported costs are exactly the Haiku 5.5 price | Week 4 written down as Haiku 4.5, most likely Haiku 5.5 | Corrected kosten.md; from now on save the model of every run |
| 2026-12-01 | v1, v2 | Error margin test, claude-haiku-5-5, 3 runs per version | v1 4, 4, 5 of 10; v2 6, 6, 6 of 10 (n = 10, 3 runs) | Claim confirmed. Gain from T04 (my change) and T02 (not my change). T03 and T08 wrong in every run | Model test |
| 2026-12-01 | v2 | Model test: Sonnet 5.5 medium, Haiku 5.5, Opus 5.5, 1 run each | 6, 6 and 5 of 10 (n = 10, 1 run) | My guess (Sonnet best) was wrong. Same mistakes on T02, T03, T08 for all three | Production: Haiku 5.5. Next: a rule for "which complaint wins" and for reply urgency |
