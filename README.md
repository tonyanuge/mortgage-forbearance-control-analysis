# Mortgage Forbearance Control Analysis

**End-to-end Technical Business Analyst portfolio case study | Irish mortgage servicing | 30 November 2026**

This independent project investigates how mortgage-forbearance decisions can be assessed, approved, implemented and reconstructed from evidence. It combines business analysis, regulatory research, process and systems modelling, requirements management, an independent investment appraisal and executed SQL Server control testing.

**Status:** documented BA lifecycle and agreed six-script database analysis complete; material exceptions remain open. The proposed solution has not been implemented or accepted. Business UAT, stakeholder validation, remediation and realised benefits remain unverified.

## Business problem

Mortgage forbearance involves collecting borrower evidence, assessing appropriate repayment arrangements, obtaining approval and applying the agreed change in servicing systems. Handoffs can separate the decision rationale, approval evidence and implementation record.

**Central control question:** Was the arrangement applied to the mortgage the exact version that was reviewed and approved?

The original scenario models this risk rather than asserting that a particular lender operates this way. TraceLogic is the name of a proposed governance layer in this case study, not a deployed system. Detailed mortgage affordability calculations and servicing-platform internal design remain outside scope.

## My role and approach

As an independent Technical Business Analyst, I developed the portfolio analysis and proposed control model, structured requirements and acceptance criteria as Jira-compatible work items, modelled current and future processes, and executed read-only SQL Server scripts against an existing mortgage-servicing database. The supporting documentation was developed retrospectively with AI assistance; no client engagement, actual stakeholder approval or production implementation is claimed.

## Portfolio navigation

The original artifacts and supplementary lifecycle and database-analysis deliverables are organised together at the repository root. The navigation below follows the consolidated structure.

| Lifecycle area | Deliverables |
| --- | --- |
| Initiation and planning | [Original problem and scope](analysis/TL-E01-business-problem-and-scope.pdf); [Charter and BA plan](analysis/04-charter-and-ba-plan.md) |
| Strategy and business case | [Five-option appraisal and financial model](analysis/05-business-case.md); [BA master workbook](registers/mortgage-ba-master.xlsx) |
| Discovery and stakeholders | [Discovery, elicitation and stakeholder analysis](analysis/06-discovery-and-stakeholders.md); [RACI](registers/raci.csv) |
| Process and change analysis | [AS-IS](diagrams/current-state-mortgage-forbearance.png) · [TO-BE](diagrams/future-state-mortgage-forbearance.png); [Gap analysis and target operating model](analysis/07-current-future-state.md) |
| Regulatory controls | [Irish regulatory assessment](analysis/08-regulatory-assessment.md); [Control mapping](registers/regulatory-controls.csv) |
| Requirements and rules | [Original catalogue](analysis/TL-E02-requirements-rules-and-nfr-catalogue.pdf); [Extended requirements](registers/requirements.csv); [Lifecycle management](analysis/09-requirements-lifecycle.md) |
| Agile delivery | [Original prioritised stories](analysis/TL-E03-prioritised-user-stories-and-acceptance-criteria.pdf); [Jira evidence](jira/jira-mortgage-forbearance-user-stories.xlsx); [Proposed additional stories](registers/proposed-stories.csv) |
| Technical BA | [System context](diagrams/system-context.drawio), [data flow](diagrams/data-flow.drawio), [decision and exception flow](diagrams/decision-and-exception-flow.drawio); [Proposed data and integration design](analysis/10-data-and-integration.md) |
| Existing database analysis | [Actual data dictionary](registers/actual-data-dictionary.csv); [Candidate relationships](registers/candidate-relationships.csv); [SQL scripts 01–06](sql/) |
| Verification and traceability | [Original test workbook](testing/mortgage-forbearance-test-scenarios.xlsx); [Expanded UAT design](registers/uat.csv); [Traceability](registers/traceability.csv); [Executed database test register](registers/database-test-results.csv) |
| Investigation and remediation | [Final assessment](evidence/final-control-assessment.md); [Targeted results](registers/targeted-investigation-results.csv); [Defect candidates](registers/defect-candidate-register.csv); [Follow-up SQL](sql/06-targeted-investigation.sql) |
| Implementation and evaluation | [Proposed transition and benefits plan](analysis/12-transition-and-benefits.md); [Closure and BABOK coverage](analysis/13-closure-and-coverage.md) |

## Business case and options appraisal

Five alternatives were considered: retain the current process, improve manual controls, enhance the servicing system, introduce a workflow platform, or introduce the proposed TraceLogic governance layer.

Under the illustrative base-case financial assumptions, enhancing the servicing system has the highest three-year NPV (approximately €41,590) and weighted appraisal score. Manual safeguards offer a lower-upfront-cost interim option. All four active options have negative NPV in the downside sensitivity. The analysis does not preselect TraceLogic or claim that investment is approved. Costs, volumes, adoption and benefits are assumptions, not actual lender results or supplier quotes.

## Process and control design

The proposed future state introduces mandatory evidence validation, policy evaluation, independent approval, explicit exception handling, controlled decision versioning, execution authorisation and an attributable audit history. Regulatory obligations and proposed internal technical controls are distinguished in the regulatory matrix. No specific governance software is asserted to be legally mandated.

| Current-state model | Proposed future-state model |
| --- | --- |
| ![Current state](diagrams/current-state-mortgage-forbearance.png) | ![Future state](diagrams/future-state-mortgage-forbearance.png) |

Editable diagram sources are retained in `diagrams/`.

## Executed SQL Server analysis

Six read-only scripts were executed on 30 November 2026 against an existing mortgage-servicing database. The scope includes schema profiling, referential integrity, approval and execution controls, financial arithmetic, reporting readiness and targeted investigation.

| Evidence measure | Result |
| --- | ---: |
| Database objects profiled | 54 |
| Columns documented | 412 |
| Change requests | 20,080 |
| Change request events | 53,995 |
| Relationship checks | 31 (4 flagged) |
| Initial control check IDs | 21 (7 flagged) |
| Follow-up diagnostic observations | 13 |
| Open investigation/defect candidates | 22 |

The existing SQL Server database supersedes the earlier SQLite fixture for database analysis. The populated final evidence register records the executed database checks; proposed application UAT remains separate. The conceptual future-state data model remains a proposed design, not a description of physical source tables. No data was modified.

### Key findings

| Observation | Result | Interpretation |
| --- | ---: | --- |
| Restructure/change request loan mismatch | 30,000 | All matched references point to different known loan groups |
| Override/change request loan mismatch | 5,060 | Same systemic reference inconsistency |
| Executed requests with neither approval flag nor Approved event | 91 of 16,289 | Approval applicability and external evidence require confirmation |
| Executed requests with first execution date before first approval date | 2,442 (14.99%) | Recorded chronology discrepancy; day-level dates cannot establish same-day sequence |
| Multiple execution events on executed requests | 44 | Repeated events, not proven duplicate financial postings |
| Unexecuted requests with an execution event | 16 | Flag/event inconsistency |
| Execution events before request raised date | 60 | Separate chronology finding; overlap unknown |
| Missing-parent relationship exceptions | 255 | No visible foreign-key enforcement; relationship semantics require validation |
| Invalid arrangement date ranges | 70 | Candidate validity exceptions |
| Same-loan transfer records | 50 | Business-rule applicability requires confirmation |
| Debit/credit arithmetic differences | 65 rows; 11,753.87 gross absolute difference | Monetary units and accounting treatment not verified |
| Instalment component differences | 111 rows; 34,886.84 gross absolute difference | Not a verified loss |
| Reporting readiness | 4/4 available balance months and 21/21 repayment months blocked | No certified monthly portfolio output returned |

The 60-event aggregate difference was reconciled: 44 additional events on executed requests plus 16 events on requests marked unexecuted. This does not resolve the underlying event discrepancies. The cross-group reference mismatch suggests a systemic source-mapping or dataset-generation issue; the root cause is not proven. Counts can overlap and must not be added as unique affected loans or losses.

## Testing and requirements traceability

The original requirements, eight Jira stories and thirteen test scenarios retain their identifiers. The extended portfolio contains 60 requirements and control items and 42 proposed UAT scenarios. The database results provide separate executed analytical evidence, not application-level acceptance evidence. Zero flagged rows indicate no exception detected within the tested predicate and population, not proof of full control effectiveness.

The existing database does not establish exact approved decision-version identity, single-use execution tokens, frozen policy snapshots, approval authority permissions or formal borrower acceptance. These controls remain proposed and unverified. Business UAT remains **Not Run**.

## Recommendations and closure

- Investigate authoritative loan-reference mappings and data provenance before reconciling restructures and overrides to approvals.
- Validate approval applicability, chronology and event cardinality with business owners and authoritative servicing records.
- Confirm accounting sign, component and rounding rules before any financial correction.
- Resolve reporting-quality exceptions before certifying management information.
- Record remediation, acceptance decisions and retest results only if further work is authorised.

The documented BA lifecycle and agreed SQL investigation are complete for this portfolio exercise. No claim is made that identified defects have been remediated, that a solution was deployed, or that benefits were realised. The proposed implementation, benefits framework and closure assessment document the remaining validation gates rather than inventing outcomes.

## Tools and evidence boundaries

Jira-compatible work items, diagrams.net, Microsoft Excel, SQL Server and SQL Server Management Studio (SSMS); AI-assisted analytical documentation. The original scenario is synthetic. The existing database's provenance and publication permissions require confirmation before releasing any outputs publicly. Do not publish raw borrower details, loan identifiers, internal notes, credentials or sensitive database exports. Publish only reviewed, appropriately anonymised evidence and aggregate findings; keep raw RPT exports and ZIP archives outside the public Git repository unless expressly cleared.
The mortgage-servicing dataset is synthetic, and all customer
records are fictional. See [Data Provenance](DATA_PROVENANCE.md)
for further details.

This is a self-directed portfolio case study, not client work, a live lender audit, legal advice, or a certification of regulatory compliance.
