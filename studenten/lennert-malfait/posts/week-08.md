# Week 8: Local models and the lethal trifecta

## My AI and my capstone workflow

My AI project is an Outlook classifier with four labels: `doen`, `lezen`, `negeren` and `herhaling`. My capstone is my own inbox workflow; I do not have a job or internship placement, so I use the personal-workflow option from the course brief. I assess the tool’s risks and the data and permissions my workflow would expose.

The course’s lethal trifecta is **private data, untrusted content and the ability to take action**. My classifier could encounter private email, and incoming messages are untrusted. The current skill has no mailbox connection and cannot send or move mail, so the third part is absent. If I connect Outlook and allow actions, a malicious email could influence a system with private data and action permissions. My personal workflow could expose study, financial or account messages. I would require review and confirmation before any action.

## Build, Connect, Buy for my capstone

| Route | What it means for my inbox | Current choice |
|---|---|---|
| **Build** | My prompt and local classifier. | Suggestion with human review. |
| **Connect** | Give an AI app Outlook access. | Not connected; adds data and permissions. |
| **Buy** | Email product such as Fyxer or Copilot. | Not chosen; vendor processes data, subscription costs. |

For now, **Build with review** fits best. I would reconsider if a connector or product showed reliable results, clear time savings and limited, revocable permissions.

## Local Build checkpoint

I kept v3 fixed and switched inference to `qwen3.5:4b` in Ollama on my MacBook Pro M3 Pro (18 GB). Cloud models were off; requests went to localhost with temperature 0, thinking off and JSON output. The ten anonymised cases scored **8/10**: T01–T07 and T10 were correct. The model called the Web Summit promotion (T08) `doen` and Canva welcome (T09) `lezen`; both should be `negeren`. It took 8.3 seconds; all responses were valid JSON. Details: [`build/lokaal.md`](../build/lokaal.md).

## Runs compared

Each recorded cell is correct (✓) or incorrect (✗); blank cells mean the log kept only an overall score. `v2 W3` is the first full ten-case run. Scores for score-only historical runs are in the final row. `v3 T01` was a single-case rerun, not a full-set run. Local is last.

| Input | v2 W3 | v2 R1 | v2 R2 | v2 R3 | v3 R1 | v3 R2 | v3 R3 | v3 med | v3 low | v3 high | v3 T01 | Local |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| T01 | ✗ | | | | | | | | | | ✓ | ✓ |
| T02 | ✓ | | | | | | | | | | | ✓ |
| T03 | ✓ | | | | | | | | | | | ✓ |
| T04 | ✓ | | | | | | | | | | | ✓ |
| T05 | ✓ | | | | | | | | | | | ✓ |
| T06 | ✓ | | | | | | | | | | | ✓ |
| T07 | ✓ | | | | | | | | | | | ✓ |
| T08 | ✓ | | | | | | | | | | | ✗ |
| T09 | ✓ | | | | | | | | | | | ✗ |
| T10 | ✓ | | | | | | | | | | | ✓ |
| **Score** | **9/10** | **8/10** | **9/10** | **7/10** | **9/10** | **8/10** | **7/10** | **8/10** | **9/10** | **8/10** | **1/1** | **8/10** |

## Cloud versus local

The local result is one point below the first v2 cloud run and within the later 7–9/10 range. A separate Week 5 test scored local Qwen 9/20 and hosted `gpt-5.6-luna` 11/20, but used different summaries. Local inference avoids per-request API charges; I did not measure electricity. Neither result justifies automatic sorting: the local model promoted two irrelevant messages. I will keep it as a suggestion until repeated tests on identical messages show reliable results.
