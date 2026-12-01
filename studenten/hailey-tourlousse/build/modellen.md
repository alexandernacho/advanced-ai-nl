# Model test, 2026-12-01

## My guess (written before the runs)

- Best score: Sonnet 5.5.
- Good enough for the reception: Sonnet 5.5.

## Results

Prompt: `prompt.md` (v2). n = 10 (T01 to T10 from `test-set.md`), 1 run per setup. Same way as the error margin test: each run in a new, separate session through Claude Code (`claude -p --model <model> --tools "" --output-format json`), in an empty folder, with only the prompt and the review. The model never saw the expected answers. Correct = topic and reply both the same as my expected answer. Expected answers not changed.

The model name was saved from `modelUsage` for every run: 10 of 10 runs per setup were the model in the table.

| Setup | Model | Effort | Score (both, n = 10, 1 run) | Topic | Reply | Avg input tokens per run | Avg output tokens per run |
|---|---|---|---:|---:|---:|---:|---:|
| A | claude-sonnet-5-5 | medium | 6/10 | 7/10 | 9/10 | 4,711 | 162 |
| B | claude-haiku-5-5 | default (not set) | 6/10 | 8/10 | 8/10 | 5,459 | 293 |
| C | claude-opus-5-5 | default (not set) | 5/10 | 7/10 | 8/10 | 4,707 | 177 |

Input tokens, split as Claude Code reports them (average per run). Most of it is Claude Code's own context; the split between cache write and cache read differs per run.

| Setup | Input | Cache write | Cache read | Total input | Output | Of which thinking |
|---|---:|---:|---:|---:|---:|---:|
| A | 2 | 3,085 | 1,624 | 4,711 | 162 | 89 |
| B | 2 | 0 | 5,457 | 5,459 | 293 | 222 |
| C | 2 | 2,496 | 2,209 | 4,707 | 177 | 103 |

### Every answer

(F) = not the same as my expected answer.

| ID | Expected (mine) | A · Sonnet 5.5 | B · Haiku 5.5 | C · Opus 5.5 |
|---|---|---|---|---|
| T01 | Room / this week | Room / this week | Room / this week | Room / this week |
| T02 | Price and value / this week | Room / this week (F) | Room / this week (F) | Room / this week (F) |
| T03 | Price and value / 24 hours | Room / 24 hours (F) | Room / 24 hours (F) | Room / 24 hours (F) |
| T04 | Service and staff / 24 hours | Service and staff / 24 hours | Service and staff / 24 hours | Service and staff / 24 hours |
| T05 | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours | Noise / 24 hours |
| T06 | Cleanliness / 24 hours | Room / 24 hours (F) | Cleanliness / 24 hours | Room / 24 hours (F) |
| T07 | General / no reply | General / no reply | General / no reply | General / no reply |
| T08 | Service and staff / this week | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) | Service and staff / 24 hours (F) |
| T09 | Price and value / this week | Price and value / this week | Price and value / this week | Price and value / this week |
| T10 | Room / this week | Room / this week | Room / 24 hours (F) | Room / 24 hours (F) |

## Cost per setup

Cost per run = my part of the input from week 4 (1,528 tokens: prompt + review) × input price + the output tokens of this setup × output price. Prices per million tokens from the course table (21 October 2026). 1 dollar = 0.90 euro (assumption). Per year = 528 reviews (44 per month, counted in September 2026).

| Setup | Model | Effort | Score (n = 10, 1 run) | Within my error margin? | Output tokens per run | Cost per run | Per year |
|---|---|---|---:|---|---:|---:|---:|
| A | Sonnet 5.5 | medium | 6/10 | Yes: same as v2 on Haiku (6–6) | 162 | €0.00421 | €2.22 |
| B | Haiku 5.5 | default | 6/10 | Yes: this is my error margin setup (6–6) | 293 | €0.00027 | €0.14 |
| C | Opus 5.5 | default | 5/10 | Yes: 1 point lower; v1 already moved 1 point between runs (4–5) | 177 | €0.00869 | €4.59 |

## Conclusion

My guess was wrong. I thought Sonnet would score best. Sonnet and Haiku both scored 6 of 10, Opus 5 of 10. With 1 run per setup, a difference of 1 point falls within my error margin, so the three setups cannot be told apart on score. Then I choose on cost: Haiku 5.5 is about 15 times cheaper than Sonnet and 30 times cheaper than Opus.

Production: Haiku 5.5, default effort, because it scores the same as Sonnet and Opus on my ten reviews, and costs €0.14 per year instead of €2.22 or €4.59.

All three models make the same mistakes on T02, T03 (Room instead of Price and value) and T08 (24 hours instead of this week). A bigger model does not fix them. That points to my prompt or my expected answers, not to the model.
