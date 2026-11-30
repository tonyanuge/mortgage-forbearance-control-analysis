# TL-E12 | Transition, readiness and benefits realisation

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Proposed implementation roadmap (not executed)
1. Confirm real current-state baseline and approved policy requirements; implement interim manual reconciliation and independent checks if needed.
2. Select solution after vendor/native-platform feasibility and business case refresh. Baseline requirements and privacy/security design.
3. Build or configure selected solution; use approved sandbox and synthetic then authorised test data. Complete integration/NFR and UAT evidence.
4. Pilot a limited case cohort with shadow comparison; retain existing servicing controls, support escalation and independent decision review. No automatic posting in shadow mode.
5. Roll out only on gate approval, gradually with monitoring. Daily reconciliation, queue monitoring, service desk and rollback runbook. Do not promise dates without capacity, vendor and regulatory input.

## Cutover and rollback
Pre-cutover: freeze baseline; confirm current approved version, borrower acceptance and in-flight command states; back up config; train operators; verify roles and alert routing. Cutover: route pilot cohort only, prevent duplicate routes, reconcile case counts and servicing responses, review every failed/unknown status. Rollback trigger: any unauthorised posting, unresolved mismatch, privacy incident or severe outage; disable new execution requests and use authorised manual process; preserve events and investigate pending instructions against authoritative servicing status. Do not blindly replay or reverse postings. Reversal requires a separately approved servicing correction and borrower impact assessment.

## Operational readiness and training
| Item | Owner | Evidence required | Current |
|---|---|---|---|
| policy and authority matrix | Policy | approved version and role rules | Pending |
| privacy/security | DPO/IT | DPIA screening, access and security evidence | Pending |
| user training | ASU | training guide, completion record, accessible borrower path | Pending |
| integration/reconciliation | Servicing | sandbox tests, rollback rehearsal | Pending |
| support | IT/Ops | incident severity, on-call and queue ownership | Pending |
| business acceptance | ASU/Compliance | signed UAT and residual risks | Pending |
| funding/transition | Sponsor | approved business case and release decision | Pending |

Training scenarios: create case, handle SFS exception, record alternatives, return/approve independently, issue exact offer, capture acceptance, handle uncertain execution, reconstruct history, route appeals and review. Use role-based walkthrough and competence checks. Escalate consumer-impact incidents immediately; track incident, borrower remedy, owner and closure.

## Benefits evaluation
Use `registers/benefits.csv`. Baseline on a representative pre-change period; define eligibility and exclusions before measuring. Compare matched pilot cohort to baseline accounting for case mix, seasonality and policy changes; track median/p95 and absolute counts with denominator. Revisit at 30/60/90 days after actual release. Finance distinguishes saved capacity from cash reductions; risk tracks control incidents; ASU tracks rework and borrower outcome guardrails. No benefits yet realised. If target not met, analyse data, process bottlenecks and solution limitations; propose control change or stop expansion. Sponsor owns benefit decisions; no invented sign-off.
