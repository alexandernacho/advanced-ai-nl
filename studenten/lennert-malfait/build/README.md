# Message-action classifier

## Purpose

This tool classifies an Outlook message into exactly one category:

- `doen`: I need to take a concrete follow-up action.
- `lezen`: useful information that I should read, but that needs no action.
- `negeren`: a message that needs neither action nor attention.
- `herhaling`: an unnecessary second copy of the same email, received twice without a meaningful difference.

The output is a suggestion, not an instruction to move or delete mail.

## Status

- v0: task and four labels defined on 2026-09-24.
- v1: first fixed classifier prompt.
- v2: added a reason to the Canvas-report rule, an explicit fallback for unclear emails, and three examples.
- v3: current prompt; also distinguishes an optional recommendation from a required action.
- Week 8: kept v3 and changed inference from hosted `gpt-5.6-luna` to local `qwen3.5:4b`.

## How to use it

Open [classifier-prompt-v3.md](classifier-prompt-v3.md) in Codex. Paste one test email into the `EMAIL` section. For a possible duplicate, paste the original email into `EARLIER EMAIL`. The response must be one JSON object containing one label.

The duplicate rule requires the same sender, subject and substantially the same content, without useful new information.

## Week 8 local runs

The required Build checkpoint used Ollama 0.40.21 and `qwen3.5:4b` on a MacBook Pro with Apple M3 Pro and 18 GB unified memory. The 4.0 GB model was local and Ollama cloud was disabled. Start the server and run:

```sh
OLLAMA_NO_CLOUD=1 /Applications/Ollama.app/Contents/Resources/ollama serve
python3 build/run_local_evaluation.py week-08-t01-t10-cases.json week-08-t01-t10-results.json
```

The script sends one case per request to `http://127.0.0.1:11434`, with temperature 0, thinking off and JSON format enabled. Expected labels are not sent to the model. The required T01–T10 run scored 8/10. Errors: T08=`doen` and T09=`lezen`; both expected `negeren`.

An additional experiment uses `week-08-cases.json` and `week-08-local-results.json`: twenty W5-01–W5-20 summaries mapped to source IDs T11–T30. That run scored 9/20. It is separate from the required T01–T10 checkpoint and from the corrected 30-case Week 5 run (19/30).

## Evidence and limits

- The T01–T10 source descriptions are anonymised; the original full emails are not retained.
- The separate W5-01–W5-20 local and hosted runs scored 9/20 and 11/20 respectively. They used anonymised summaries, so exact equivalence with the full original emails cannot be checked.
- The hosted runs used low reasoning effort; local inference used temperature 0 and thinking off. These controls are not exactly equivalent.
- One local run does not estimate run-to-run variation. Label-only output does not establish whether the model invented facts.
- Local inference has no per-request API charge, but electricity was not measured; hardware and the one-time 4.0 GB model download still have costs.

## Week 9 governance

The intended-use classification, GDPR scope and source-checked Clearview case are recorded in [week-09-governance.md](week-09-governance.md). The personal-use analysis is distinct from a hypothetical company deployment.

## Version history

| Version / experiment | Date | Change | Result |
| --- | --- | --- | --- |
| v1 | 2026-09-24 | Fixed prompt and four labels | 10/10 over five cases, two runs each |
| v2 | 2026-10-14 | Clarified Canvas notices, uncertainty and examples | 9/10 on one ten-case run |
| v3 | 2026-10-14 | Added rule for optional recommendations with alternatives | No general improvement established; later three-run range 7–9/10 |
| Week 8 Build checkpoint | 2026-12-07 | Kept v3 prompt; changed hosted model to local Qwen3.5 4B | 8/10 on T01–T10; one run |
| Week 8 extra experiment | 2026-12-07 | Same local setup, 20 new summaries | 9/20; separate from the required T01–T10 test |
