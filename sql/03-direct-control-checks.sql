-- Mortgage Forbearance BA | Existing SQL Server database | 2026-11-30
-- Read-only. Select the correct database in SSMS before running.
-- Aggregate outputs only; no names, account numbers, notes or user IDs exported.
SET NOCOUNT ON;

-- Zero flagged is not a pass if population is zero, unknowns exist, or semantics are unconfirmed.
SELECT 'DB-01' AS TestID, 'Executed request without manager approval' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (IsManagerApproved=0) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (IsManagerApproved=0) THEN NULL WHEN (IsManagerApproved IS NULL) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequest] WHERE IsExecuted=1
UNION ALL
SELECT 'DB-02' AS TestID, 'Approved request missing approver' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ApprovedByUser)),'') IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ApprovedByUser)),'') IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequest] WHERE IsManagerApproved=1
UNION ALL
SELECT 'DB-03' AS TestID, 'Missing execution/approval flags' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (IsExecuted IS NULL OR IsManagerApproved IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (IsExecuted IS NULL OR IsManagerApproved IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequest] WHERE 1=1
UNION ALL
SELECT 'DB-04' AS TestID, 'Executed request with missing script reference' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ExecutionScriptReference)),'') IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ExecutionScriptReference)),'') IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequest] WHERE IsExecuted=1
UNION ALL
SELECT 'DB-05' AS TestID, 'Executed request missing effective date' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (EffectiveFrom IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (EffectiveFrom IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequest] WHERE IsExecuted=1
UNION ALL
SELECT 'DB-06' AS TestID, 'Events missing attribution or date' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (EventDate IS NULL OR NULLIF(LTRIM(RTRIM(PerformedByUser)),'') IS NULL OR NULLIF(LTRIM(RTRIM(EventCategory)),'') IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (EventDate IS NULL OR NULLIF(LTRIM(RTRIM(PerformedByUser)),'') IS NULL OR NULLIF(LTRIM(RTRIM(EventCategory)),'') IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[ChangeRequestEvent] WHERE 1=1
UNION ALL
SELECT 'DB-07' AS TestID, 'Approved payment override missing approver' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ApprovedByUser)),'') IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (NULLIF(LTRIM(RTRIM(ApprovedByUser)),'') IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[PaymentAmountOverride] WHERE IsApproved=1
UNION ALL
SELECT 'DB-08' AS TestID, 'Approved override missing amount or effective date' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (MonthlyPaymentAmount IS NULL OR EffectiveFrom IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (MonthlyPaymentAmount IS NULL OR EffectiveFrom IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[PaymentAmountOverride] WHERE IsApproved=1
UNION ALL
SELECT 'DB-09' AS TestID, 'Inverted arrangement validity dates' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (ValidTo<ValidFrom) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (ValidTo<ValidFrom) THEN NULL WHEN (ValidFrom IS NULL) THEN 1 END) AS UnknownRows FROM dbo.[RepaymentArrangement] WHERE 1=1
UNION ALL
SELECT 'DB-10' AS TestID, 'Restructure approval flag missing' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (IsApproved IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (IsApproved IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[LoanRestructure] WHERE 1=1
UNION ALL
SELECT 'DB-11' AS TestID, 'Transfer to same loan' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (SourceLoanID=TargetLoanID) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (SourceLoanID=TargetLoanID) THEN NULL WHEN (SourceLoanID IS NULL OR TargetLoanID IS NULL) THEN 1 END) AS UnknownRows FROM dbo.[PaymentTransferCorrection] WHERE 1=1
UNION ALL
SELECT 'DB-12' AS TestID, 'Transfer debit/credit absolute values differ' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (ABS(DebitValue)<>ABS(CreditValue)) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (ABS(DebitValue)<>ABS(CreditValue)) THEN NULL WHEN (DebitValue IS NULL OR CreditValue IS NULL) THEN 1 END) AS UnknownRows FROM dbo.[PaymentTransferCorrection] WHERE 1=1
UNION ALL
SELECT 'DB-13' AS TestID, 'Repayment performance missing amounts' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (ScheduledRepayment IS NULL OR RepaymentsReceived IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (ScheduledRepayment IS NULL OR RepaymentsReceived IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[RepaymentPerformance] WHERE 1=1
UNION ALL
SELECT 'DB-14' AS TestID, 'Missing month-end financial amounts' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (OutstandingBalance IS NULL OR ArrearsBalance IS NULL) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (OutstandingBalance IS NULL OR ArrearsBalance IS NULL) THEN NULL WHEN (1=0) THEN 1 END) AS UnknownRows FROM dbo.[MonthEndBalance] WHERE 1=1
UNION ALL
SELECT 'DB-15' AS TestID, 'Instalment amount differs from components' AS Control, COUNT_BIG(*) AS Population, COUNT_BIG(CASE WHEN (ABS(InstalmentAmount-InterestPortion-PrincipalPortion)>0.01) THEN 1 END) AS Flagged, COUNT_BIG(CASE WHEN (ABS(InstalmentAmount-InterestPortion-PrincipalPortion)>0.01) THEN NULL WHEN (InstalmentAmount IS NULL OR InterestPortion IS NULL OR PrincipalPortion IS NULL) THEN 1 END) AS UnknownRows FROM dbo.[ContractualInstalment] WHERE 1=1
ORDER BY TestID;
