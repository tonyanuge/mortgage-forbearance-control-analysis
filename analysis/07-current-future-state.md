# TL-E07 | AS-IS, gap analysis and target operating model

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Root-cause analysis (hypotheses)
Central issue: approved arrangement may differ from executed arrangement. Five-whys: disconnected evidence → multiple handoffs → lack of shared stable decision version → approval not bound to exact payload → inconsistent ownership and reconciliation. Alternative causes: servicing system may already have version enforcement; error may occur in mapping, manual input, retries or policy interpretation. Confirm rather than assume technology is the cause. Existing draw.io current/future maps retained; companion state model adds borrower acceptance and post-execution reconciliation.

| Gap | Current scenario | Proposed change | Owner | Measure |
|---|---|---|---|---|
| G-01 intake | missing or outdated evidence | mandatory fields and allowed temporary exception | ASU | first-pass completeness |
| G-02 policy | rationale distributed | source/version and evaluated alternatives | Policy | rationale completeness |
| G-03 approval | identity/authority unclear | role and independent review, approval snapshot | Approver | blocked self-approval |
| G-04 version | edits after approval | create new version; invalidate old approval | ASU/IT | stale execution count |
| G-05 borrower | offer/acceptance not modelled explicitly | durable offer, acceptance for exact version; decline/appeal handoff | ASU | linked acceptance evidence |
| G-06 execution | retry and result mismatch | idempotent instruction + verify applied terms | Servicing | mismatched successful results |
| G-07 audit | fragmented events | stable IDs, append-only event trail, retrieval | Audit | reconstruction completeness |
| G-08 ongoing | limited MI/reviews | exception queue, ARA review schedule, appeal handoff | Ops | overdue reviews and ageing |

## Target operating model
ASU owns assessment and borrower engagement; policy owner versions approved rules and delegation matrix; approver makes independent decision and records rationale; servicing owns actual posting, verifies terms and returns authoritative result; compliance owns control interpretation and monitoring; IT owns availability, security and integration; audit has read-only evidence. The governance layer never substitutes for the regulated entity's responsibility. Human escalation is required for exceptions and ambiguous evidence. No automatic refusal based solely on a rule flag.

## Decision state transitions
Draft → Evidence Ready → Assessed → Proposed → Approved → Offered → Accepted → Execution Pending → Executed (only after reconciled authoritative success). Alternate branches: incomplete→Draft, rejected/returned→Assessed or closed with reasons, policy exception→manual review, material change→new version and reassessment, declined offer→appeal/alternative path, uncertain or failed execution→Reconciliation Hold. Never mark Executed from HTTP 200 alone. Review scheduling begins after arrangement implementation; no automatic recovery action or repossession.

## Change impact
Operators: more structured data entry, fewer missing-evidence returns; approvers: explicit version/rationale and workload; servicing: idempotent adapter and reconciliation queue; compliance: control dashboard and exception review; borrowers: clear communication, preserved appeal access and non-digital route. Risks: additional steps could delay vulnerable customers; monitor cycle times and temporary ARA exception; do not make a new digital channel mandatory. Design acceptance depends on actual stakeholder validation.
