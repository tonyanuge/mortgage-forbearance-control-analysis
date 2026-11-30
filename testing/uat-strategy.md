# TL-E11 | Business acceptance and test strategy

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Scope and evidence
Original TC-001–013 remain unchanged; TC-014–042 are proposed additions in `registers/uat.csv`. They address direct positive evaluation, version recording, routing, MI, expiry, consumer protections, integration failures, privacy and measurable NFRs. Original workbook is the source for existing detailed steps. All 42 business UAT scenarios are **Not Run** because no implemented system or lender sandbox was provided. The separate SQL exercise runs on synthetic data only and does not change UAT status.

## Execution plan
Preconditions: approved requirements, policy and regulatory baseline, segregated sandbox, role accounts, synthetic fixtures, servicing stub/real authorised sandbox, known test calendar, monitoring, data restoration and defect triage. ASU runs business flows, approver independently reviews, servicing runs duplicate/failure/reconciliation, compliance witnesses relevant cases, security performs NFR verification; BA maintains traceability and QA validates evidence. Capture test ID, environment/version, input, expected, actual, timestamp, tester role, evidence link and defect. Use independent business acceptance, not developer success alone.

## Defects and gates
Severity 1: incorrect or unauthorised mortgage execution, borrower harm, data exposure; block release. Severity 2: failed mandatory control or regulation; block release. Severity 3: recoverable business degradation; owner-approved treatment. Severity 4: cosmetic. Exit criteria: all mandatory tests executed and passed, zero open S1/S2, no unresolved Must requirements, approved legal/security/operations readiness, reconciled actual posted terms. Proposed business acceptance owner: ASU; compliance and servicing co-review. No real approval. A defect template is supplied; SQL fixture anomalies are deliberately injected data-quality cases, not discovered defects in an existing application.

## Coverage and regression
Use equivalence partitioning and boundary tests (SFS freshness, authority expiry, working-day and calendar-day distinctions), negative access and version scenarios, duplicate and timeout tests, and reconciliation. Re-run affected tests after change. Business outcome measures require a baseline and pilot cohort. Performance, retention, role matrix and escalation thresholds remain open pending owner agreement. Track actual results only after execution; never infer UAT passes from the SQL demonstration.
