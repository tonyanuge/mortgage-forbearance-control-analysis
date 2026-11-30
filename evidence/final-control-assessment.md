# Mortgage Forbearance — final executed database control assessment

**Database:** MortgageServicingDQ | **Evidence:** 30 November 2026 | **Disposition:** SQL analysis complete for the agreed six-script scope; material exceptions remain open. No application UAT, implementation or remediation sign-off.

## Decision summary
The existing database is suitable for demonstrating BA data analysis and control testing. It is not suitable for certifying the proposed approval-to-execution governance control or producing certified portfolio reporting until the exceptions and business-rule assumptions are resolved. This is a self-directed portfolio assessment, not an assurance opinion on a live lender.

- **Reference integrity:** All 30,000 restructure and 5,060 override rows match a unique change reference but reference different loans in different known linked loan groups. The linked-group explanation is ruled out by the recorded group IDs. A systemic source-mapping or dataset-generation issue is a plausible hypothesis, not a proven root cause. The prior same-loan approval-conflict check is non-informative because there are no same-loan matches.
- **Approval:** 91 of 16,289 executed requests (0.56%) have neither an approval flag nor an Approved event. All 17 reported change categories have exceptions. Approval applicability and any external approval evidence are unverified.
- **Execution chronology:** 2,442 of 16,289 executed requests (14.99%) have first execution date earlier than first approval date. Another 9 unexecuted requests have the same chronology condition. Dates have day granularity; same-day order cannot be established. These findings do not establish that the database reflects true operational chronology.
- **Execution cardinality:** 16,289 executed requests have 16,333 execution events: 16,245 have one, 44 multiple, none missing. Of 3,791 unexecuted requests, 16 have one execution event and 3,775 none. Total 16,349 execution events minus 16,289 executed flags equals 44 + 16 = 60. The 60 Executed events before raised date are a separate observation; overlap unknown. Repeated events are not evidence of duplicate financial postings.
- **Financial arithmetic:** 65 transfer rows with gross absolute debit/credit differences of 11,753.87; gross absolute interest correction on those rows is 88.70. 111 instalment rows have gross absolute component differences of 34,886.84. Currency, accounting conventions, legitimate fees, and actual losses are not established. Do not sum as net loss.
- **Reporting:** All 4 available balance months and 21 repayment months are blocked in existing BI views. Independent Q6 reproduced 100 negative outstanding and 70 negative scheduled-repayment rows. No certified monthly portfolio output. Earlier missing months and September cutoff remain documented. Negative values may have legitimate meanings; validate before remediation.
- **Other findings:** 255 missing-parent relationship exceptions, 70 inverted arrangement dates, 50 same-loan transfers; see initial assessment and defect register for details.

## Remediation and acceptance decisions (proposed, not executed)
1. Data owner: confirm provenance, reference definitions and authoritative loan keys; correct mappings only through approved source change. Retest Q1; zero unexplained cross-group links expected.
2. Operations/risk: confirm approval applicability, investigate 91 missing approvals and 2,442 pre-approval executions. Retest Q2–Q4 with documented permitted exceptions. Request timestamps and authoritative audit/posting evidence if available.
3. Finance: reconcile transfer and instalment arithmetic against agreed sign, interest, fee and rounding rules. Re-run Q5; zero unexplained discrepancies at agreed tolerance.
4. Reporting owner: establish valid treatment for negative values, reporting grain and extract cutoff. Re-run Q6 and reporting checks after correction; only certify periods meeting agreed quality gates.
5. BA: record requirement and defect dispositions, evidence of business-owner decisions, and retest outcomes. Keep application UAT Not Run; decision versions, single-use tokens, authority permissions and frozen policy snapshots remain unverified.

## Closure boundary
All six read-only scripts were executed by the user; outputs and SHA-256 manifest included. The initial register contains 31 relationship IDs and 21 control IDs (one control returns two source rows); the follow-up register adds 13 diagnostic observations, not independent UAT passes. Do not sum overlapping observations as unique loans or defects. The register contains 22 investigation/defect candidates, including the reconciled aggregate discrepancy; none are represented as remediated. No data or repository changes were made. No further SQL is necessary to finish documenting this analytical scope; remediation and business validation are outside this portfolio exercise unless explicitly pursued. Review confidentiality and data provenance before publishing even aggregate exports.

## Contents
- `initial-assessment.md`: historical initial results (before follow-up).
- `registers/database-test-results.csv`: original executed checks mapped to BA requirements.
- `registers/targeted-investigation-results.csv`: final follow-up results and mappings.
- `registers/defect-candidate-register.csv`: updated observations, actions and open dispositions.
- `registers/reporting-readiness.csv`: original reporting status.
- `evidence/`: six source RPT exports.
- `sql/06-targeted-investigation.sql`: executed follow-up query (original scripts remain in existing-database pack).
