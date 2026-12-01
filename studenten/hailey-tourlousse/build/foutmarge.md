# Error margin, 2026-12-01

Model: claude-haiku-5-5 (Claude Haiku 5.5), default effort. The model name was saved from `modelUsage` for every run: 60 of 60 runs were `claude-haiku-5-5`.

n = 10 (T01 to T10 from `test-set.md`), 3 runs per version. Same inputs for both versions.

- v1 = `prompt-v1.md`
- v2 = `prompt.md` (v1 without the topic "Booking and check-in")

Each run in a new, separate session through Claude Code: `claude -p --model claude-haiku-5-5 --tools "" --output-format json`, in an empty folder, with only the prompt and the review. The model never saw the expected answers. Correct = topic and reply both the same as my expected answer. Expected answers not changed.

## Score

Both labels correct:

| Version | Run 1 | Run 2 | Run 3 | Error margin (min–max) |
|---|---:|---:|---:|---:|
| v1 | 4/10 | 4/10 | 5/10 | 4–5 |
| v2 | 6/10 | 6/10 | 6/10 | 6–6 |

Topic alone and reply alone:

| Version | Topic run 1 | Topic run 2 | Topic run 3 | Topic min–max | Reply run 1 | Reply run 2 | Reply run 3 | Reply min–max |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| v1 | 6/10 | 6/10 | 7/10 | 6–7 | 8/10 | 8/10 | 8/10 | 8–8 |
| v2 | 8/10 | 8/10 | 6/10 | 6–8 | 8/10 | 8/10 | 8/10 | 8–8 |

My claim (week 4 post): "Daarna draaide ik de zes reviews met fouten opnieuw: van 2 op 12 naar 5 op 12 juist (n = 6, 2 runs)." In short: v2 is better than v1.

Confirmed or withdrawn: **confirmed**, because the lowest score of v2 (6) is higher than the highest score of v1 (5). The ranges do not overlap.

But: the gain comes from two reviews. T04 is my change: v1 chose "Booking and check-in" 3 of 3 times, v2 chose "Service and staff" 3 of 3 times. T02 was right 2 of 3 times with v2 and 0 of 3 with v1, but my change was not about T02. Without T02, v2 would score 5, 5 and 6, and the ranges would touch. So the improvement on T04 is proven; the full gap of 1 to 2 points is partly chance.

## Every answer

(F) = not the same as my expected answer.

| ID | Expected (mine) | v1 run 1 | v1 run 2 | v1 run 3 | v2 run 1 | v2 run 2 | v2 run 3 |
|---|---|---|---|---|---|---|---|
| T01 | Room / this week | Room / this week | Room / this week | Room / this week | Room / this week | Room / this week | Room / this week |
| T02 | Price and value / this week | Room / this week (F) | Room / this week (F) | Room / this week (F) | Room / this week (F) | Price and value / this week | Price and value / this week |
| T03 | Price and value / 24 hours | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) |
| T04 | Service and staff / 24 hours | Booking and check-in / 24 hours (F) | Booking and check-in / 24 hours (F) | Booking and check-in / 24 hours (F) | Service and staff / 24 hours | Service and staff / 24 hours | Service and staff / 24 hours |
| T05 | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours |
| T06 | Cleanliness / 24 hours | Room / 24 hours (F) | Room / 24 hours (F) | Cleanliness / 24 hours | Cleanliness / 24 hours | Room / 24 hours (F) | Room / 24 hours (F) |
| T07 | General / no reply | General / no reply | General / no reply | General / no reply | General / no reply | General / no reply | General / no reply |
| T08 | Service and staff / this week | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) | Cleanliness / 24 hours (F) |
| T09 | Price and value / this week | Price and value / this week | Price and value / this week | Price and value / this week | Price and value / 24 hours (F) | Price and value / this week | Price and value / this week |
| T10 | Room / this week | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) | Room / this week | Room / 24 hours (F) | Cleanliness / 24 hours (F) |

## Tokens

Average per run, as reported by Claude Code. Cache write + cache read is mostly Claude Code's own context; the split between the two differs per run.

| Version | Input | Cache write | Cache read | Output | Of which thinking |
|---|---:|---:|---:|---:|---:|
| v1 | 2 | 1,166 | 4,319 | 316 | 245 |
| v2 | 2 | 710 | 4,747 | 331 | 260 |

## Note

The runs in week 4 (`test-set.md`) were written down as Claude Haiku 4.5. They most likely ran on Haiku 5.5: the costs Claude Code reported were exactly the Haiku 5.5 price (see the week 5 correction in `kosten.md`). Not proven, because the model of each run was not saved then. These runs are on Haiku 5.5 for sure.

Week 4: v1 10 of 20 (n = 10, 2 runs). Now: v1 4, 4 and 5 of 10 (n = 10, 3 runs). Same prompt, same reviews: the score of v1 moves between 4 and 5 out of 10 on its own.
