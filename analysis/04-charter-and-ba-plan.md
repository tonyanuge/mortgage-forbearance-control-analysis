# TL-E04 | Project charter and BA management plan

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Charter
**Purpose:** ensure that the mortgage servicing arrangement applied is the exact decision reviewed and approved, while protecting a borrower's individual assessment and communication rights. The sponsor role is the hypothetical head of mortgage servicing, not an actual client. Business owner: ASU operations; BA: independent portfolio author; control owners: compliance and risk; technology owner: servicing integration lead. No actual budget approval.

**Scope:** primary-residence Irish mortgage arrears/pre-arrears under MARP; intake, evidence validation, policy assessment, options rationale, independent approval, borrower offer/acceptance, controlled execution, result reconciliation, audit and reporting; adjacent appeal and review handoffs. Excludes real implementation, full affordability/credit decision mathematics, repossession decisions, legal advice, production data migration, vendor selection and live testing. The design supports humans; it does not automate final regulated decisions. Temporary ARAs permitted under applicable rules need a controlled exception rather than an absolute SFS block.

**Success:** every proposed control has a requirement and test; every acceptance gate has an owner; options appraisal includes status quo; data and event linkage allow reconciliation; identified residual risks are recorded. Proposed operating targets: zero unauthorised or stale executions; 100% traceability for successful executions; 95% complete case records at first submission; 20% lower median rework time without worse borrower outcomes. No baseline is verified.

## BA approach and governance
Hybrid iterative discovery/design with stage gates. Version controlled Markdown/CSV and Excel register; Jira story IDs preserved, new work suggested only. The BA records evidence origin, assumption status, decision authority and impact. Owners below are roles for a hypothetical implementation. No named people, signatures or workshop minutes are fabricated.

| Gate | Exit evidence | Decision authority |
|---|---|---|
| G0 mandate | charter, scope, risks, alternatives | hypothetical sponsor |
| G1 discovery | current map, source register, elicitation outputs, unknowns | operations and compliance |
| G2 option | scored options, model, trade-offs | sponsor and finance |
| G3 design | traceability, validated rules, interface, data mapping, control risks | operations, IT, compliance |
| G4 acceptance | completed UAT, NFR and control evidence | business owner, compliance, QA |
| G5 transition | readiness, rollback, training, reconciled cutover | change authority |
| G6 evaluation | 30/60/90-day KPIs and residual risks | business owner |

All real gates are unapproved; this pack supplies their documentation and proposed criteria. Weekly working-group review of scope, risks, open decisions and backlog; daily defect triage during UAT; immediate escalation for borrower harm or control bypass. Document decisions with evidence/alternatives/owner and approval status. No unapproved requirements may be baselined. Keep business need → requirement → design → test → benefit links current. BA measures: coverage of in-scope needs, number of unresolved Musts, defect ageing, change turnaround; target 100% requirements mapped, no critical open issues before release. Baseline to be agreed.
