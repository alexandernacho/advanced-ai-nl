# Costs

Measured on 2026-10-20 with Claude Haiku 4.5, through Claude Code in an empty folder, no tools. Average over 20 runs (10 reviews, 2 runs). 1 dollar = 0.90 euro (assumption).

## One run

| | Tokens |
|---|---:|
| Context (Claude Code's own instructions, measured with an empty question) | 3,522 |
| Total input per run (average) | 5,050 |
| My part, input: prompt + review | 1,528 |
| My part, output: the answer | 303 (of which 230 thinking) |

## Per month

Volume: 44 reviews in September 2026 (Booking 36, Google 6, TripAdvisor 2). Counted myself on 2026-10-20.

| Model | Context | Total | My part | Cost per run | Per month (44) | 10x (440) | 1,000x (44,000) |
|---|---:|---:|---:|---:|---:|---:|---:|
| Haiku 4.5 (measured) | 3,522 | 5,353 | 1,831 | €0.0027 | €0.12 | €1.21 | €120.50 |
| Haiku 5.5 (measured, gecorrigeerd in week 5) | 3,522 | 5,353 | 1,831 | €0.00027 | €0.012 | €0.12 | €12.05 |
| Sonnet 5.5 (calculated) | | | 1,831 | €0.0055 | €0.24 | €2.41 | €241.01 |
| Opus 5.5 (calculated) | | | 1,831 | €0.0110 | €0.48 | €4.82 | €482.01 |
| GPT-6 Luna (calculated) | | | 1,831 | €0.0003 | €0.01 | €0.12 | €12.05 |

Only Haiku was measured. The other models use Haiku's token counts with their own prices; their real token counts would differ a little.

The cache: Claude Code reported $0.0098 for all 20 runs together, much less than 20 × $0.0030. From the second run on, the context is read back from the cache, which costs a tenth. A company using the API pays for "my part" only.

## By hand or with the tool

Assumption (version B): later, new reviews arrive in the tool automatically, so finding the review is no longer manual work. This link does not exist yet.

| Link | Value | Source |
|---|---|---|
| By hand | Find the review on Booking 40 s · read 9 s · topic 5 s · reply 3 s · pass on 5 s = **62 s** | Did it myself at home |
| With the tool | Run 7 s · check 7.5 s · pass on 5 s = **19.5 s** | Run time measured (6.0, 7.3, 7.7 s); check time my estimate |
| Gain per review | 62 − 19.5 = **42.5 s** | |
| Volume | 44 per month · 528 per year | Counted, September 2026 |
| Hours per year | 42.5 s × 528 = **6.23 h** | |
| Hourly cost | **€17.50** | Gross hourly wage of a receptionist, I know it, checked with my brother who works at the hotel. The real cost for the employer is higher. |
| Value | 6.23 × 17.50 = **€109.08 per year** | |
| Tool cost | 528 × €0.0027 = **€1.45 per year** | Measured |
| Tool cost (gecorrigeerd in week 5) | 528 × €0.00027 = **€0.14 per year** | Haiku 5.5 price |
| Net | **€107.63 per year** | |
| Net (gecorrigeerd in week 5) | 109.08 − 0.14 = **€108.94 per year** | |

Weakest number: the 7.5 s check. The tool is right only half the time, so checking may take longer. At 15 s the tool takes 27 s, gains 35 s per review, and the net becomes **€88.39 per year**.

Without the automatic link (version A: the 40 s stay, check 15 s), the tool takes 67 s, 5 s more than by hand: net **−€14.28 per year**.

## Correction, week 5 (2026-12-01)

Gecorrigeerd in week 5. The old lines above stay, as the course asks.

**Which Haiku?** My runs on 2026-10-20 used `--model haiku`. The model name of each run was not saved (the runs used `--no-session-persistence`). A test call at 19:55 that day reported `claude-haiku-4-5`. But the costs Claude Code reported for my real runs at 20:09 are exactly one tenth of the Haiku 4.5 price, for example T01: $0.00103555, where Haiku 4.5 would be $0.0103555. One tenth is the Haiku 5.5 price. So my runs most likely used Haiku 5.5. Not proven. From week 5 on, I run with the full model name (`claude-haiku-5-5`) and save the model of every run.

**Price used:** Claude Haiku 5.5, $0.10 per million input tokens, $0.50 per million output tokens (course table, 21 October 2026). 1 dollar = 0.90 euro (assumption).

| | Tokens | Price per million | Cost |
|---|---:|---:|---:|
| My part, input | 1,528 | $0.10 | $0.000153 |
| My part, output | 303 | $0.50 | $0.000152 |
| **Per run** | | | **$0.000304 = €0.00027** |

| Volume | Runs | Cost |
|---|---:|---:|
| Per month | 44 | €0.012 |
| Per year | 528 | €0.14 |
| 10x | 440 per month | €0.12 per month |
| 1,000x | 44,000 per month | €12.05 per month |

Before: €0.0027 per run, a quarter of a cent. Corrected: €0.00027, ten times less. The tool cost was already small next to the value; now it is almost nothing. It does not change my advice: that hangs on the time, not on the price.
