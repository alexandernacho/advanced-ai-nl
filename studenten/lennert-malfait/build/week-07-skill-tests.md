# Week 7 — Outlook skill tests

Date: 29 November 2026

The new `classify-outlook-email` skill was tested on fictional messages. Each required test was run independently by a separate sub-agent with one message and no expected answer in its instructions. The expected labels were set before comparing the outputs.

| Test | Fictional input summary | Expected | Sub-agent result | Second model result |
|---|---|---|---|---|
| 1 | Required project report due by 23:59 | `doen` | `doen` | `doen` |
| 2 | Relevant guest lecture moved; no action requested | `lezen` | `lezen` | `lezen` |
| 3 | Irrelevant shop discount roundup | `negeren` | `negeren` | `negeren` |

**Results:** 3/3 correct in the three independent sub-agent runs. A separate run on `gpt-5.6-luna` also returned 3/3. The sub-agent runs are the required skill test; the second-model run is an extra cross-model check.

**Limitations:** These are fictional, straightforward examples, not real Outlook messages. They do not test the `herhaling` label, borderline relevance, privacy, or actual Outlook integration. This result is a smoke test only and does not change the existing 19/30 result for the real-email classifier evaluation. No mailbox was accessed or modified.
