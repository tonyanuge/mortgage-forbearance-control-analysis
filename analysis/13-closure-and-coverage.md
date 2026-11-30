# TL-E13 | Portfolio closure, evaluation and lessons learned

> Retrospective, self-directed portfolio analysis | 30 November 2026 | Proposed design, synthetic evidence only

## Closure decision
The additive BA lifecycle documentation is complete for a self-directed synthetic portfolio. It is not a completed lender change or approved solution. The original analysis/design scope is retained; new artifacts cover mandate, options, research, strategy, risk, data/integration, requirement management, test design, transition and evaluation. IIBA tasks are mapped in `registers/babok-coverage.csv` (all 30 tasks across six areas; coverage does not imply actual experience performing all tasks in a client environment).

## Evaluation evidence
The SQL fixture uses 20 cases, 22 decision versions and 17 execution records. All 12 detection-query expected-output assertions passed. Among 15 successful execution records, 14 were flagged by one or more deliberately seeded control failures; one was unflagged. One further case was falsely marked completed without a successful execution. Two records had failed/unknown results. These counts are engineered to exercise controls and are not estimates of actual mortgage errors. The query checks do not prove preventive enforcement or comprehensive legal coverage. See `sql/results/` for exact row-level evidence and rerun instructions.

## Acceptance and unresolved matters
| Item | Portfolio status | Real-world status |
|---|---|---|
| business case and alternatives | documented with editable assumptions | sponsor/finance approval pending |
| stakeholder and regulatory validation | secondary research and proposed plans | stakeholder workshops and full legal review pending |
| requirements and design | original IDs preserved; new proposals and tests | authority, retention, targets and data sources open |
| SQL control analysis | executed and reproducible | synthetic only |
| UAT | 42 scenarios designed | all Not Run |
| implementation and benefits | readiness and measurement framework | no implementation or realised benefits |

## Lessons learned
Do not start with the preferred technology: validate root cause and compare native controls. Approval is not borrower agreement or proof of posting; separate states. A hard validation gate must preserve legal exceptions. Measure borrower outcomes as well as efficiency; no invented ROI or signed-off requirements. Use reproducible data analysis but distinguish detection from prevention. Prefer maintainable source documents to excessive generated exports.

## Residual limitations and recommended action
No actual lender data, workflow observations, stakeholder approvals, implemented integration or production evidence. The three original PDFs and full Jira workbook were not independently parsed, so check exact overlap and merge references before publication. Do not claim real UAT or benefits. If a real opportunity arises, first validate actual current process and obtain qualified compliance assessment; otherwise retain this portfolio as complete documentation and stop. No additional application build is required to present this case study honestly.
