# TL-E06 | Discovery, elicitation and collaboration

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Evidence-led discovery
Desk research and repository review are the only completed elicitation substitutes. Existing current-state diagram is a hypothesis, not a lender's observed process. The BA identified the control question, six existing open issues and direct-test gaps from the workbook. Research confirms relevant regulatory duties but cannot confirm operational failure frequency.

| Technique | Planned application | Output | Status |
|---|---|---|---|
| Document analysis | Compare policies, current CBI rules, sample SFS and existing analysis | evidence matrix and rule register | desk research completed, lender policies absent |
| Semi-structured interviews | ASU operator, approver, servicing, audit, compliance | role pains, evidence handoffs, authority | not conducted |
| Process walkthrough | trace three cases: standard ARA, returned case, failed execution | validated BPMN with timestamps | not conducted |
| Data profiling | anonymised case, approval and servicing events with authorised access | defects, baseline and source mapping | synthetic exercise completed only |
| Workshop | agree material changes, escalation, reporting, NFRs | decision register and reviewed requirements | not conducted |
| Prototype walkthrough/UAT | exercise 13 original and new tests | signed expected/actual results | not conducted |

## Interview guide and validation
Ask ASU: which SFS fields are required for each scenario; when can temporary arrangements proceed; how are alternatives and rationale captured? Ask approvers: how are limits and delegations maintained, and who can review an exception? Ask servicing: how is an instruction matched to loan/version, what makes a retry safe, which system proves actual outcome? Ask compliance: applicable rules, durable media, review and appeal handoffs, retention and lawful basis. Ask audit: evidence reconstruction time, sampling method, recurring defects. Ask borrower representatives: communication clarity and accessibility, non-digital paths, independent advice. Avoid requesting real customer data for portfolio.

## Findings and unknowns
| ID | Finding | Evidence status | Validation |
|---|---|---|---|
| F-01 | Decision, approval and execution can become disconnected at handoff | scenario hypothesis | sample actual cases with approved access |
| F-02 | Existing trace workbook shows FR004/005/007 partial and FR015 unmapped to test | observed in workbook | direct tests in extension |
| F-03 | Existing open issues cover fields, authority, materiality, source, retention, targets | observed | proposed answers in open-issues register; no sign-off |
| F-04 | SFS assessment, option rationale, communication, review and appeals matter under current rules | official source | compliance confirm applicable clauses and exceptions |
| F-05 | Exact-version control and segregation of duties are proposed internal controls | design assumption | risk owner and servicing feasibility |
| F-06 | Quantified rework and savings unknown | evidence gap | time study and case sample |

Use a playback session to confirm findings against evidence; record objections, discrepancies and decisions. Invite role owners listed in stakeholder/RACI sheets. The borrower is a stakeholder, not merely a data source; retain accessible alternatives and monitor outcomes by lawful, proportionate segmentation.
