# Week 7: From a repeated prompt to an Outlook skill

## My skill

I already had a fixed prompt for classifying Outlook messages into `doen`, `lezen`, `negeren` or `herhaling`. I turned its rules into a reusable Codex skill: [classify-outlook-email](../.agents/skills/classify-outlook-email/SKILL.md). It takes one message and returns one JSON label. It does not connect to or change my mailbox.

I tested it on three fictional messages. Three separate sub-agents each handled one case: a required deadline, relevant information with no requested action, and an irrelevant promotion. All three labels were correct (3/3). A separate run with a second model also got 3/3. These are simple synthetic cases, so this is only a smoke test; the test does not cover duplicates or difficult real messages. The evidence is in the [test log](../build/week-07-skill-tests.md). My existing real-message evaluation remains 19/30 in one run, so this skill test is not evidence that the classifier's accuracy improved.

## My connector

The Spotify connector found [Instrumentale Focus Werk](https://open.spotify.com/playlist/1nY3vII28gsQDdr4wGrrws?utm_source=openai&utm_medium=chatgpt&go=1&nap_web=1&request_id=dbb56169-7f03-4536-8c63-39e56bab85f0) for working on the project. That was useful for finding a focus option without searching Spotify manually; I did not save or play it.

I also added CoinGecko as a Codex MCP server. Without tools, Codex could not know Bitcoin's live price. With MCP, it returned €54,770 and a 24-hour change of +0.972680961468911%, timestamped 29 November 2026 at 16:26:06 UTC. CoinGecko demonstrates live data access, though it does not connect to Outlook.

## Build, Connect, Buy

Prices checked on 29 November 2026; prices can change.

|  | For my Outlook classifier | What gets tied to it? |
|---|---|---|
| **Build** | Keep improving my own four-label classifier and review its output myself. It scored 19/30 on one real-email run. | The skill file and test set are mine; I need to maintain them. |
| **Connect** | MCP can connect an AI to another app. My CoinGecko test worked, but it does not classify email; I have not connected Outlook. | The server and account permissions become dependencies. |
| **Buy** | Fyxer automatically labels Outlook mail ([features](https://www.fyxer.com/ai-email-assistants/outlook)) and costs from $49 per seat/month on monthly billing ([pricing](https://www.fyxer.com/pricing)). Microsoft 365 Copilot Business can triage Outlook messages ([features](https://support.microsoft.com/en-us/outlook/triage-email-with-microsoft-365-copilot-in-outlook)) and costs €21.84 per user/month on a monthly commitment in Belgium, excluding VAT, and needs an eligible Microsoft 365 plan ([pricing](https://www.microsoft.com/nl-be/microsoft-365/copilot/pricing)). SaneBox filters lower-priority mail into folders and costs $4.54/month when billed every two years, for one account and two features ([pricing](https://www.sanebox.com/pricing)). | The vendor handles the service, while my inbox data and workflow depend on its access and product limits. |

**My provisional advice:** Build with human review; do not let it sort my inbox automatically yet. The real-message result was 19/30, which is not reliable enough for unattended sorting. I would reconsider after repeatable results on a larger, representative set and a measured time saving. Fyxer and SaneBox organize mail differently from my four labels, and Copilot costs extra on top of a qualifying Microsoft 365 plan.
