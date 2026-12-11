---
name: classify-outlook-email
description: Classify one Outlook email as a required action, useful information, irrelevant, or a duplicate. Use when triaging a single email; returns one JSON label and does not interact with Outlook.
---

# Classify an Outlook email

Classify the email supplied by the user into exactly one label. Do not open, search, send, move, delete, or otherwise change email. Use only the message and any earlier message or personal context the user supplies. Do not infer personal relevance from missing facts.

## Labels

- `doen`: the message requires a concrete follow-up action, such as submitting, registering, replying, paying, or meeting a deadline.
- `lezen`: the message contains relevant information, but does not require an action.
- `negeren`: the message is neither relevant nor actionable for the user based on the available context. Routine digests with no new information usually fit here.
- `herhaling`: the message is a second copy of an earlier email from the same sender, with the same subject and substantially the same content, and no useful new information. Use this only when an earlier message is provided and the match is clear.

## Decision rules

1. Use `herhaling` only when the supplied earlier email establishes a duplicate; otherwise classify the current email on its own.
2. Distinguish required actions from recommendations. If an action is explicitly optional and an alternative is given, choose `lezen` when the information is relevant.
3. Use supplied personal context to decide whether a targeted message applies to the user. If applicability is unclear, do not guess; choose the best-supported label from the message, usually `negeren` when neither relevance nor an action is established.
4. Never invent a deadline, obligation, relationship, or new information.

## Output

Return exactly one JSON object, with no explanation or markdown:

`{"label":"doen"}`

The `label` value must be exactly one of `doen`, `lezen`, `negeren`, or `herhaling`.
