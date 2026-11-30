# TL-E05 | Business case and options appraisal

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Decision requested
Approve discovery and control remediation, not a production TraceLogic investment. A lender should first validate its actual defect rate, manual effort, platform capabilities and regulatory obligations. The proposed control layer addresses decision-to-execution evidence, but alternatives may deliver comparable controls at lower cost.

## Strategic context and evidence
CBI reported 698,273 principal-dwelling residential mortgage accounts and €111bn outstanding at end-June 2026 ([market statistics](https://www.centralbank.ie/statistics/data-and-analysis/credit-and-banking-statistics/mortgage-arrears)); this is sector context, not a case volume or estimate of control failure. Under the current [Consumer Protection Regulations](https://www.centralbank.ie/regulation/consumer-protection/consumer-protection-code/section-48-regulations/part-3-consumer-banking--credit--arrears-and-certain-other-financial-arrangements), individual mortgage assessment, rationale and records are relevant; no provision reviewed mandates this specific software architecture. Existing README establishes a synthetic handoff-risk scenario only. No verified lender-specific failure rate, budget, salary or savings exists.

## Options (illustrative hypotheses)
| Option | Delivery concept | Benefits | Trade-off |
|---|---|---|---|
| O0 retain process | no new project, measure issues | no incremental investment | gaps remain if confirmed |
| O1 manual control uplift | checklist, approval log, dual check, reconciliation | fastest interim control | recurring effort and human error |
| O2 enhance servicing | add versioning and approval controls inside current platform | fewer interfaces; native data ownership | platform/vendor constraints unknown |
| O3 workflow platform | integrate existing BPM/case approval product | mature case routing | licensing, connector and immutable evidence fit unknown |
| O4 governance layer | proposed TraceLogic gate, approval snapshot, execution reconciliation | portable explicit controls | integration complexity, operating ownership and duplicate data |

## Financial model and assumptions
See the workbook `Assumptions`, `Options`, `Cash Flow`, `Sensitivity`. Three-year, year-end discounting at 8% (illustrative), no terminal value. Model separates one-off build/change and annual support. Base input: 6,000 cases/year, €45 loaded hourly rate, 20 minutes rework avoided per successfully affected case at 60% adoption, 600 audit requests/year with 25 minutes saved at 60% adoption. Each option has its own benefit capture multiplier; savings are capacity value, not guaranteed cash savings. No fines or hypothetical losses are monetised. All inputs are analyst assumptions, not supplier quotes. Cost estimates include delivery, integration, training and operational support at aggregate level; actual scope and quotes required. Low/high cases vary volumes and adoption; no double counting of rework and audit tasks is assumed, to be verified. ROI=(undiscounted benefits minus costs)/costs; NPV discounts net flows; no project status quo comparison monetises unverified baseline harms.

## Decision criteria
Hard gates: mandatory consumer protections, human judgement, authorised exact-version execution, secure data handling and auditable recovery. Options scored 1–5 using proposed weights for control coverage (30%), delivery feasibility (20%), total cost (20%), operational usability (15%), integration/maintainability (15%). Scores are hypotheses, not vendor due diligence; inspect workbook. Status quo fails if confirmed material control gaps; manual uplift can reduce risk while discovery tests native servicing capabilities. Model outputs are illustrative and cannot support an investment without data.

## Base-case results (illustrative, EUR)
| Option | 3-year NPV | Undiscounted ROI | Weighted score / 5 |
|---|---:|---:|---:|
| O0 retain process | 0 | n/a | 3.35 |
| O1 manual control uplift | 27,526 | 70.9% | 3.75 |
| O2 enhance servicing | 41,590 | 62.0% | 3.80 |
| O3 workflow platform | -1,410 | 5.8% | 3.25 |
| O4 governance layer | 2,131 | 10.5% | 3.05 |
O2 has the highest illustrative NPV and weighted score, contingent on feasibility. O1 requires less upfront investment. All four active options have negative NPV in the downside sensitivity; O2 ranges from approximately -€21,033 to +€125,088. These values are capacity-value estimates, not verified returns. Status quo is not automatically acceptable if a material mandatory control failure is confirmed. The model does not assign a financial value to borrower harm or compliance risks.

## Recommendation
Do not preselect TraceLogic. Prioritise O1 immediate manual safeguards and validate O2 native capabilities, then compare O3/O4 if requirements cannot be met. Confirm benefit overlap, true cashability, integration costs and independent legal/security review; rerun the model with owner-approved baselines. If material risk reduction is required regardless of financial ROI, sponsor must separately justify that decision without fictitious fines. Reject release without legal/operational gate evidence.

## Dependencies and assurance
Required: current policy catalogue, ASU subject experts, servicing API/data owner, audit samples, vendor pricing, actual time studies, privacy and security assessment. See RAID and decision register. No funding approved; this is a decision-support artifact only.
