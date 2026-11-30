-- Mortgage Forbearance BA | Existing SQL Server database | 2026-11-30
-- Read-only. Select the correct database in SSMS before running.
-- Aggregate outputs only; no names, account numbers, notes or user IDs exported.
SET NOCOUNT ON;

-- Existing BI data quality/reporting views; no independent guarantee of their logic.
SELECT ReportingMonthEnd,BalanceSourceRows,BalanceRejectedRows,BalanceStatus,RepaymentSourceRows,RepaymentRejectedRows,RepaymentStatus FROM bi.ReportingMonthStatus ORDER BY ReportingMonthEnd;
SELECT IssueCode,COUNT_BIG(*) AS ExceptionRecords FROM bi.BalanceExceptions GROUP BY IssueCode;
SELECT IssueCode,COUNT_BIG(*) AS ExceptionRecords FROM bi.RepaymentExceptions GROUP BY IssueCode;
-- Aggregate historical management information: use BI monthly summary as already published, not as ground truth.
SELECT PeriodEndDate,LoanCount,OutstandingBalance,ArrearsBalance,LoansInArrears,ScheduledRepayment,ArrearsAsPercentOfOutstanding FROM bi.MonthlyPortfolioSummary ORDER BY PeriodEndDate;
-- Repayment coverage: source dates may be events rather than monthly snapshots.
SELECT ReportingMonthEnd,SourceRows,DistinctSourceDates,EarliestSourceDate,LatestSourceDate,SourceDateCoverageFlag FROM bi.RepaymentSourceDateCoverage ORDER BY ReportingMonthEnd;
-- Source control totals: latest captured batch timestamps and row counts; do not compare money totals without their definitions.
SELECT TableName,MAX(CapturedAt) AS LatestCapture,COUNT_BIG(*) AS Captures FROM dbo.SourceControlTotal GROUP BY TableName ORDER BY TableName;
