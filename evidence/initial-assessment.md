# Mortgage Forbearance — executed database control assessment

**Database:** MortgageServicingDQ | **Evidence date:** 30 November 2026 | **Status:** Initial executed control assessment complete; exceptions open. This package supersedes the Not Run database results CSV in the existing-database extension, not the application UAT workbook.

## Executive assessment
- 31 relationship tests: 27 no exceptions observed, 4 flagged missing parents (255 relationship exceptions). No null child keys or ambiguous parents in these checks. No visible foreign-key enforcement was reported in the profile.
- 21 control test IDs: 14 no detected exceptions, 7 flagged. DB-19 produces two source-level rows, so the register contains 53 rows across 52 IDs. No-exception results are limited to the exact SQL predicates and populations; DB-16–18 return group counts, not full populations.
- DB-19: every one of 30,000 restructure and 5,060 override rows matches a unique change reference but has a different LoanID. Confirm whether reference semantics permit linked-loan-group changes or whether mapping/generation is wrong. The zero approval-conflict count is **not applicable evidence** here because the predicate only considers same-loan matches.
- DB-01: 91 / 16,289 executed requests have manager approval flag false (0.56%). Approval applicability and event evidence remain unconfirmed.
- Other flagged conditions: 70 inverted arrangement dates; 50 same-loan transfers; 65 unequal absolute debit/credit values; 111 instalment arithmetic differences; 60 events before request raised date. Counts may overlap; never add them as unique affected loans.
- BI reporting: 4 balance months (June–September 2026) all BLOCKED, 17 earlier months NO_DATA; all 21 repayment months BLOCKED. 100 negative outstanding values and 70 negative scheduled repayment exceptions reported by existing views. MonthlyPortfolioSummary returned no rows. September repayment source dates reach only the 25th. These are outputs of existing views, not independent validation of their definitions. SourceControlTotal captures are dated 6 November; actual row/money reconciliation was not performed.
- Execution events (16,349) exceed executed requests (16,289) by 60. The difference does not prove duplicate execution, nor is it necessarily related to the 60 chronology exceptions. DB-21 establishes only presence of any event, not an execution-specific event.

## BA disposition
Keep requirements and UAT status separate from database diagnostics. The executed checks provide evidence for data integrity, approval flags, change history, reconciliation and management reporting. No application UAT has been run. Decision version identity, policy snapshots, approval authority and single-use authorisation cannot be established from the present schema. No evidence of actual financial loss or regulatory breach is established. Severity is provisional and based on possible operational impact, not stakeholder sign-off.

## Files and next action
- `registers/database-test-results.csv`: populated run results with original requirement/UAT IDs from the existing-database pack; joins and test IDs preserved.
- `registers/defect-candidate-register.csv`: observations and recommended validation actions; no defects falsely closed.
- `registers/reporting-readiness.csv`: all monthly statuses.
- `evidence/`: original aggregate exports and checksum manifest in registers. Review confidentiality before publishing (including database name and any internal references); do not upload live customer information.
- `sql/06-targeted-investigation.sql`: one read-only follow-up script using observed schema/event labels. Run in SSMS, export all results to a single RPT. Script is static-reviewed but not SQL Server executed here. It distinguishes different loans within groups, flags versus events, chronology and gross arithmetic differences. No remediation DML.

No existing repository or database records were modified. This is a retrospective, self-directed BA assessment; confirm data provenance and whether the dataset is synthetic before public release.
