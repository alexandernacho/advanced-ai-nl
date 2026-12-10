# Pitch 1 — recording draft

**Working draft for the three-minute video. Check that the recommendation reflects your own view before recording.**

My recommendation is not to let AI sort my Outlook inbox automatically yet. I built a classifier that labels each email as `doen`, `lezen`, `negeren` or `herhaling`. In one run on 30 real, anonymised messages, it got 19 right. That is 11 errors in 30 cases, so I would not trust it to move or dismiss messages without my review.

The decision is whether I should keep building my own tool, connect an email account, or buy a product. My current choice is Build, with a human checking every result. The prompt and test set are mine, and a reusable Codex skill now makes the classification rules easier to call. But the three skill tests this week used fictional, straightforward messages. They do not show that the real classifier has improved.

Buying is possible. Fyxer has Outlook labeling from $49 per seat per month with monthly billing. Microsoft 365 Copilot Business is €21.84 per user per month in Belgium, excluding VAT, and requires an eligible Microsoft 365 plan. SaneBox is cheaper on its lowest plan, but its advertised $4.54 monthly equivalent is billed every two years and its features are not the same as my four labels.

Connecting through MCP gave Codex live CoinGecko data, but that did not connect my Outlook inbox. I do not yet know how many minutes per week this classifier would save, or how well it performs across a larger, harder sample. I would consider a supervised connection if repeated tests on a representative set reach at least 27 correct out of 30 and I can measure a worthwhile time saving. Until then, I will keep the tool manual and review every label.
