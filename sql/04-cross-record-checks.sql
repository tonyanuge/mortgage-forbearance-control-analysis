-- Mortgage Forbearance BA | Existing SQL Server database | 2026-11-30
-- Read-only. Select the correct database in SSMS before running.
-- Aggregate outputs only; no names, account numbers, notes or user IDs exported.
SET NOCOUNT ON;

-- Candidate duplicate business keys. Count groups, not rows; do not deduplicate automatically.
SELECT 'DB-16' AS TestID,'Duplicate non-null change request references' AS Control,COUNT_BIG(*) AS FlaggedGroups
FROM (SELECT ChangeRequestReference FROM dbo.ChangeRequest WHERE NULLIF(LTRIM(RTRIM(ChangeRequestReference)),'') IS NOT NULL GROUP BY ChangeRequestReference HAVING COUNT_BIG(*)>1) d;
SELECT 'DB-17' AS TestID,'Duplicate non-null loan IDs' AS Control,COUNT_BIG(*) AS FlaggedGroups
FROM (SELECT LoanID FROM dbo.Loan WHERE LoanID IS NOT NULL GROUP BY LoanID HAVING COUNT_BIG(*)>1) d;
SELECT 'DB-18' AS TestID,'Duplicate loan/month balance rows (grain unconfirmed)' AS Control,COUNT_BIG(*) AS FlaggedGroups
FROM (SELECT LoanID,PeriodEndDate FROM dbo.MonthEndBalance WHERE LoanID IS NOT NULL AND PeriodEndDate IS NOT NULL GROUP BY LoanID,PeriodEndDate HAVING COUNT_BIG(*)>1) d;
-- Unique reference matches only. Null keys, missing matches and ambiguous matches are separate buckets.
WITH C AS (SELECT ChangeRequestReference,COUNT_BIG(*) AS MatchCount,MAX(LoanID) AS LoanID,MAX(CONVERT(int,IsManagerApproved)) AS Approved,MAX(CONVERT(int,IsExecuted)) AS Executed FROM dbo.ChangeRequest WHERE NULLIF(LTRIM(RTRIM(ChangeRequestReference)),'') IS NOT NULL GROUP BY ChangeRequestReference),
D AS (SELECT 'LoanRestructure' AS Source,LoanID,ChangeRequestReference,CONVERT(int,IsApproved) AS ChildApproved FROM dbo.LoanRestructure UNION ALL SELECT 'PaymentAmountOverride',LoanID,ChangeRequestReference,CONVERT(int,IsApproved) FROM dbo.PaymentAmountOverride)
SELECT 'DB-19' AS TestID,D.Source,COUNT_BIG(*) AS Population,
 COUNT_BIG(CASE WHEN NULLIF(LTRIM(RTRIM(D.ChangeRequestReference)),'') IS NULL THEN 1 END) AS MissingReference,
 COUNT_BIG(CASE WHEN NULLIF(LTRIM(RTRIM(D.ChangeRequestReference)),'') IS NOT NULL AND C.MatchCount IS NULL THEN 1 END) AS NoMatch,
 COUNT_BIG(CASE WHEN C.MatchCount>1 THEN 1 END) AS Ambiguous,
 COUNT_BIG(CASE WHEN C.MatchCount=1 AND D.LoanID<>C.LoanID THEN 1 END) AS LoanMismatch,
 COUNT_BIG(CASE WHEN C.MatchCount=1 AND (D.LoanID IS NULL OR C.LoanID IS NULL) THEN 1 END) AS UnknownLoan,
 COUNT_BIG(CASE WHEN C.MatchCount=1 AND D.LoanID=C.LoanID AND D.ChildApproved=1 AND C.Approved=0 THEN 1 END) AS ApprovalConflict,
 COUNT_BIG(CASE WHEN C.MatchCount=1 AND D.LoanID=C.LoanID AND D.ChildApproved=1 AND C.Approved IS NULL THEN 1 END) AS UnknownParentApproval
FROM D LEFT JOIN C ON C.ChangeRequestReference=D.ChangeRequestReference GROUP BY D.Source;
-- Events before raised date; date-only timestamps cannot prove within-day sequencing.
WITH C AS (SELECT ChangeRequestID,COUNT_BIG(*) AS MatchCount,MAX(RaisedDate) AS RaisedDate FROM dbo.ChangeRequest GROUP BY ChangeRequestID)
SELECT 'DB-20' AS TestID,COUNT_BIG(*) AS EventRows,COUNT_BIG(CASE WHEN C.MatchCount=1 AND E.EventDate<C.RaisedDate THEN 1 END) AS BeforeRaised,
 COUNT_BIG(CASE WHEN C.MatchCount IS NULL OR C.MatchCount<>1 OR E.EventDate IS NULL OR C.RaisedDate IS NULL THEN 1 END) AS UnknownRows
FROM dbo.ChangeRequestEvent E LEFT JOIN C ON E.ChangeRequestID=C.ChangeRequestID;
-- Execution flags with no event history: existence check only, not a confirmed execution event.
SELECT 'DB-21' AS TestID,COUNT_BIG(*) AS ExecutedRequests,COUNT_BIG(CASE WHEN E.n IS NULL THEN 1 END) AS NoEvents
FROM dbo.ChangeRequest C LEFT JOIN (SELECT ChangeRequestID,COUNT_BIG(*) AS n FROM dbo.ChangeRequestEvent GROUP BY ChangeRequestID) E ON E.ChangeRequestID=C.ChangeRequestID WHERE C.IsExecuted=1;
