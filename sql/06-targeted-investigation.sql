-- Read-only SQL Server investigation; select MortgageServicingDQ first.
-- Aggregate outputs only; no loan identifiers, names, notes or account references.
SET NOCOUNT ON;
-- Q1: Is a mismatched child linked to another loan in the same known group?
WITH D AS (
 SELECT 'LoanRestructure' AS Source, LoanID, ChangeRequestReference FROM dbo.LoanRestructure
 UNION ALL SELECT 'PaymentAmountOverride',LoanID,ChangeRequestReference FROM dbo.PaymentAmountOverride
), C AS (
 SELECT ChangeRequestReference, MIN(LoanID) AS LoanID FROM dbo.ChangeRequest
 WHERE NULLIF(LTRIM(RTRIM(ChangeRequestReference)),'') IS NOT NULL
 GROUP BY ChangeRequestReference HAVING COUNT_BIG(*)=1
), L AS (
 SELECT LoanID, MAX(LinkedLoanGroupID) AS LinkedLoanGroupID FROM dbo.Loan
 WHERE LoanID IS NOT NULL GROUP BY LoanID HAVING COUNT_BIG(*)=1
)
SELECT D.Source, COUNT_BIG(*) AS MatchedReferences,
 COUNT_BIG(CASE WHEN D.LoanID=C.LoanID THEN 1 END) AS SameLoan,
 COUNT_BIG(CASE WHEN D.LoanID<>C.LoanID AND A.LinkedLoanGroupID=B.LinkedLoanGroupID THEN 1 END) AS DifferentLoanSameGroup,
 COUNT_BIG(CASE WHEN D.LoanID<>C.LoanID AND A.LinkedLoanGroupID<>B.LinkedLoanGroupID THEN 1 END) AS DifferentGroup,
 COUNT_BIG(CASE WHEN D.LoanID<>C.LoanID AND (A.LinkedLoanGroupID IS NULL OR B.LinkedLoanGroupID IS NULL) THEN 1 END) AS GroupUnknown
FROM D JOIN C ON C.ChangeRequestReference=D.ChangeRequestReference
LEFT JOIN L A ON A.LoanID=D.LoanID LEFT JOIN L B ON B.LoanID=C.LoanID GROUP BY D.Source;
-- Q2: approval exceptions by change category and available event evidence.
WITH E AS (SELECT ChangeRequestID, COUNT_BIG(CASE WHEN EventCategory='Approved' THEN 1 END) AS ApprovalEvents, COUNT_BIG(CASE WHEN EventCategory='Executed' THEN 1 END) AS ExecutionEvents FROM dbo.ChangeRequestEvent GROUP BY ChangeRequestID)
SELECT C.ChangeCategory,COUNT_BIG(*) AS ExecutedRequests,
 COUNT_BIG(CASE WHEN C.IsManagerApproved=0 THEN 1 END) AS NoManagerApprovalFlag,
 COUNT_BIG(CASE WHEN C.IsManagerApproved=0 AND COALESCE(E.ApprovalEvents,0)>0 THEN 1 END) AS NoFlagButApprovalEvent,
 COUNT_BIG(CASE WHEN COALESCE(E.ApprovalEvents,0)=0 THEN 1 END) AS NoApprovalEvent,
 COUNT_BIG(CASE WHEN COALESCE(E.ExecutionEvents,0)=0 THEN 1 END) AS NoExecutionEvent
FROM dbo.ChangeRequest C LEFT JOIN E ON C.ChangeRequestID=E.ChangeRequestID WHERE C.IsExecuted=1 GROUP BY C.ChangeCategory ORDER BY C.ChangeCategory;
-- Q3: repeated execution events and flag discrepancies; an event is not a servicing posting.
WITH E AS (SELECT ChangeRequestID,COUNT_BIG(CASE WHEN EventCategory='Executed' THEN 1 END) AS ExecutionEvents,MIN(CASE WHEN EventCategory='Executed' THEN EventDate END) AS FirstExecutionDate,MIN(CASE WHEN EventCategory='Approved' THEN EventDate END) AS FirstApprovalDate FROM dbo.ChangeRequestEvent GROUP BY ChangeRequestID)
SELECT C.IsExecuted,COUNT_BIG(*) AS Requests,SUM(COALESCE(E.ExecutionEvents,0)) AS ExecutionEvents,
 COUNT_BIG(CASE WHEN COALESCE(E.ExecutionEvents,0)=0 THEN 1 END) AS NoExecutionEvent,
 COUNT_BIG(CASE WHEN E.ExecutionEvents=1 THEN 1 END) AS OneExecutionEvent,
 COUNT_BIG(CASE WHEN E.ExecutionEvents>1 THEN 1 END) AS MultipleExecutionEvents,
 COUNT_BIG(CASE WHEN E.FirstExecutionDate<E.FirstApprovalDate THEN 1 END) AS FirstExecutionBeforeFirstApproval
FROM dbo.ChangeRequest C LEFT JOIN E ON C.ChangeRequestID=E.ChangeRequestID GROUP BY C.IsExecuted;
-- Q4: chronology by event category, using date granularity only.
SELECT E.EventCategory,COUNT_BIG(*) AS Events,COUNT_BIG(CASE WHEN E.EventDate<C.RaisedDate THEN 1 END) AS BeforeRaised FROM dbo.ChangeRequestEvent E JOIN dbo.ChangeRequest C ON C.ChangeRequestID=E.ChangeRequestID GROUP BY E.EventCategory;
-- Q5: quantify absolute arithmetic differences; not a net loss or proven accounting error.
SELECT COUNT_BIG(*) AS MismatchRows,SUM(ABS(ABS(DebitValue)-ABS(CreditValue))) AS GrossAbsoluteDifference,SUM(ABS(COALESCE(InterestCorrectionAmount,0))) AS GrossAbsoluteInterestCorrection FROM dbo.PaymentTransferCorrection WHERE ABS(DebitValue)<>ABS(CreditValue);
SELECT COUNT_BIG(*) AS MismatchRows,SUM(ABS(InstalmentAmount-PrincipalPortion-InterestPortion)) AS GrossAbsoluteDifference FROM dbo.ContractualInstalment WHERE ABS(InstalmentAmount-PrincipalPortion-InterestPortion)>0.01;
-- Q6: independent reproduction of negative-value counts; not a policy ruling.
SELECT PeriodEndDate,COUNT_BIG(*) AS NegativeOutstandingRows FROM dbo.MonthEndBalance WHERE OutstandingBalance<0 GROUP BY PeriodEndDate ORDER BY PeriodEndDate;
SELECT EOMONTH(PeriodEndDate) AS ReportingMonthEnd,COUNT_BIG(*) AS NegativeScheduledRows FROM dbo.RepaymentPerformance WHERE ScheduledRepayment<0 GROUP BY EOMONTH(PeriodEndDate) ORDER BY ReportingMonthEnd;
