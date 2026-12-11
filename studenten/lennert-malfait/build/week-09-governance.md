# Week 9 — governance and source check

## My classifier under the rules

| Question | Assessment for my personal Outlook workflow |
|---|---|
| What does it do, and for whom? | Suggests one of four labels for an email in my own inbox. It is not connected to Outlook and cannot move, delete or send messages. |
| Provider or deployer? | In a future company deployment, the company choosing and using a provider's classifier would generally be the deployer (*gebruiksverantwoordelijke*); a person using it solely in a personal, non-professional activity is excluded from the AI Act's deployer definition (Article 2(10)). |
| Prohibited (Article 5)? | No apparent prohibited purpose: it does not manipulate people, infer emotions, score people or identify them biometrically. This assumes it remains an inbox triage aid. |
| High risk (Article 6 / Annex III)? | Not on the described use. It sorts messages for my convenience and does not decide access to employment, education, credit or public services. If repurposed to rank job applicants or make consequential decisions about people, reassess the relevant Annex III category. |
| Transparency (Article 50)? | No direct interaction with other people and no generated content shown to them. If it later sends AI-generated replies or interacts with senders, reassess the transparency duties. |
| Provisional AI Act class | For a comparable business inbox-triage use: minimal risk, subject to the stated purpose and actual deployment. My personal, non-professional use is outside the AI Act deployer definition. |
| Personal data | Email addresses, names, message content and potentially sensitive details may appear in messages. |
| GDPR legal basis (Article 6) | For my strictly personal household use, the GDPR's material-scope exception in Article 2(2)(c) applies, so I do not claim a GDPR legal basis for that use. If a business processes customer or staff emails, it would need to select and document a basis; legitimate interests (Article 6(1)(f)) may be considered for sorting, but only after a necessity and balancing assessment. The business must also address any special-category information under Article 9. |
| Solely automated significant decision (Article 22)? | No. The prototype only suggests a label; I read the email and decide what to do. It does not make a decision with legal or similarly significant effects about a person. Keep meaningful review if the workflow changes. |
| Where does data go? | In the recorded hosted setup, message content is sent to the hosted model provider. In the Week 8 local setup, inference requests went to `127.0.0.1` with Ollama cloud disabled; the model download required internet. No independent network capture was made. |

This is a course-level classification of the described use, not a legal determination for a business. Changing the purpose, audience, model integration or permissions can change the assessment.

## Source check: Clearview AI and Belgian police

**What happened:** Belgium's police information oversight body (COC) investigated reported use of Clearview by the integrated police. Its final report found that federal judicial police officers had used the service, including 78 searches according to information supplied by Clearview; the COC said it could not independently verify Clearview's account. It found no specific legal basis for the police use described. This is stronger evidence than the early media allegation of 100–500 searches, but the count still rests partly on company information.

**Why accounts seemed to conflict:** A 2022 answer to a parliamentary question said authorities had no knowledge of *official* use through a foreign company. The COC's report records a 2019 trial and later searches, while also describing the initial 2020 organisational denial and the gaps in reporting to oversight. “No known official use” and the later audit findings are not equivalent claims.

**Assessment:** The audit is an official primary source; the parliamentary answer is an official government response. Both were opened and checked. The case is documented, though some search-count details came from Clearview and were not independently verified. It is a present-day governance and privacy harm, with concrete consequences for police accountability and the handling of biometric data.

Sources:

- [Belgian Police Information Control Body (COC), Clearview oversight report (2022)](https://www.controleorgaan.be/files/DIO21006_Toezichtrapport_Clearview_N_00050443.pdf)
- [Belgian Senate, written question 7-1650 and answer (2022)](https://www.senaat.be/www/?LANG=nl&LEG=7&MIval=Vragen%2FSchriftelijkeVraag&NR=1650)
- [AI Act, Regulation (EU) 2024/1689](https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng/)
- [GDPR, Regulation (EU) 2016/679](https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng/)

## Memo check

| Section | Evidence already available | Main limitation or next step |
|---|---|---|
| Value | Manual handling: 178 seconds for seven emails (25.4 seconds average). | Small sample; the AI-assisted route has not been timed, so savings are not established. |
| Does AI fit? | A bounded four-label task with a checkable answer. | Results are weak on the additional 20-summary set; keep it as a suggestion only. |
| Costs | Hosted estimate and local model setup are documented in the Week 8 notes. | Local electricity is unmeasured; update projections at 10× and 100× from the actual workflow volume. |
| Safety | The current prototype has no mailbox connection or action tools; email is private and untrusted. | Reassess permissions, data flow and injection risk before any Outlook integration. |
| Governance | This file records the provisional class, GDPR scope, Articles 2(2)(c), 6, 9 and 22 considerations. | A business rollout needs a documented lawful basis, purpose-specific assessment and provider/data-processing review. |
| Build, buy or connect | Week 8 comparison favours Build with human review for now. | Revisit only with comparable evidence on quality, time saved, cost and permissions. |
| Findability | A direct prompt workflow is documented in `build/README.md`. | No search visibility or public-facing product is intended; this section is not material to the personal inbox tool. |
