-- Mortgage Forbearance BA | Existing SQL Server database | 2026-11-30
-- Read-only. Select the correct database in SSMS before running.
-- Aggregate outputs only; no names, account numbers, notes or user IDs exported.
SET NOCOUNT ON;

SELECT DB_NAME() AS DatabaseName, SYSDATETIME() AS ProfiledAt;
-- Distinguish tables/views; INFORMATION_SCHEMA.COLUMNS alone cannot establish object type.
SELECT s.name AS SchemaName,o.name AS ObjectName,o.type_desc AS ObjectType
FROM sys.objects o JOIN sys.schemas s ON o.schema_id=s.schema_id
WHERE s.name IN ('dbo','bi') AND o.type IN ('U','V') ORDER BY s.name,o.name;
-- Keys/unique indexes visible to the executing principal.
SELECT s.name AS SchemaName,t.name AS TableName,i.name AS IndexName,i.is_primary_key,i.is_unique,i.has_filter,
       ic.key_ordinal,c.name AS ColumnName
FROM sys.tables t JOIN sys.schemas s ON s.schema_id=t.schema_id
JOIN sys.indexes i ON i.object_id=t.object_id
JOIN sys.index_columns ic ON ic.object_id=i.object_id AND ic.index_id=i.index_id
JOIN sys.columns c ON c.object_id=ic.object_id AND c.column_id=ic.column_id
WHERE (i.is_primary_key=1 OR i.is_unique=1) AND ic.key_ordinal>0
ORDER BY s.name,t.name,i.name,ic.key_ordinal;
-- Check foreign-key visibility, including disabled/untrusted constraints.
SELECT OBJECT_SCHEMA_NAME(parent_object_id) AS ChildSchema,OBJECT_NAME(parent_object_id) AS ChildTable,
       name AS FKName,is_disabled,is_not_trusted FROM sys.foreign_keys;
-- Category values: establish the business meaning before defining event sequences.

SELECT 'dbo.ChangeRequest.ChangeCategory' AS Attribute, CONVERT(nvarchar(250),[ChangeCategory]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[ChangeRequest] GROUP BY [ChangeCategory] ORDER BY Records DESC;

SELECT 'dbo.ChangeRequest.IsManagerApproved' AS Attribute, CONVERT(nvarchar(250),[IsManagerApproved]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[ChangeRequest] GROUP BY [IsManagerApproved] ORDER BY Records DESC;

SELECT 'dbo.ChangeRequest.IsExecuted' AS Attribute, CONVERT(nvarchar(250),[IsExecuted]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[ChangeRequest] GROUP BY [IsExecuted] ORDER BY Records DESC;

SELECT 'dbo.ChangeRequestEvent.EventCategory' AS Attribute, CONVERT(nvarchar(250),[EventCategory]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[ChangeRequestEvent] GROUP BY [EventCategory] ORDER BY Records DESC;

SELECT 'dbo.LoanRestructure.RestructureType' AS Attribute, CONVERT(nvarchar(250),[RestructureType]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[LoanRestructure] GROUP BY [RestructureType] ORDER BY Records DESC;

SELECT 'dbo.LoanRestructure.RestructureStatus' AS Attribute, CONVERT(nvarchar(250),[RestructureStatus]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[LoanRestructure] GROUP BY [RestructureStatus] ORDER BY Records DESC;

SELECT 'dbo.RepaymentArrangement.ArrangementType' AS Attribute, CONVERT(nvarchar(250),[ArrangementType]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[RepaymentArrangement] GROUP BY [ArrangementType] ORDER BY Records DESC;

SELECT 'dbo.RepaymentArrangement.ArrangementStatus' AS Attribute, CONVERT(nvarchar(250),[ArrangementStatus]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[RepaymentArrangement] GROUP BY [ArrangementStatus] ORDER BY Records DESC;

SELECT 'dbo.LoanTransactionType.LoanTransactionTypeCode' AS Attribute, CONVERT(nvarchar(250),[LoanTransactionTypeCode]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[LoanTransactionType] GROUP BY [LoanTransactionTypeCode] ORDER BY Records DESC;

SELECT 'dbo.LoanTransactionType.LoanTransactionTypeName' AS Attribute, CONVERT(nvarchar(250),[LoanTransactionTypeName]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[LoanTransactionType] GROUP BY [LoanTransactionTypeName] ORDER BY Records DESC;

SELECT 'dbo.LoanStatus.LifecycleState' AS Attribute, CONVERT(nvarchar(250),[LifecycleState]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[LoanStatus] GROUP BY [LifecycleState] ORDER BY Records DESC;

SELECT 'dbo.DataQualityCheckResult.Outcome' AS Attribute, CONVERT(nvarchar(250),[Outcome]) AS Category, COUNT_BIG(*) AS Records FROM dbo.[DataQualityCheckResult] GROUP BY [Outcome] ORDER BY Records DESC;

-- Date ranges and coverage; do not assume events are ordered within a calendar day.
SELECT 'dbo.ChangeRequest' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([RaisedDate]) AS DatedRecords, MIN([RaisedDate]) AS FirstDate, MAX([RaisedDate]) AS LastDate FROM dbo.[ChangeRequest];
SELECT 'dbo.ChangeRequestEvent' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([EventDate]) AS DatedRecords, MIN([EventDate]) AS FirstDate, MAX([EventDate]) AS LastDate FROM dbo.[ChangeRequestEvent];
SELECT 'dbo.RepaymentArrangement' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([ValidFrom]) AS DatedRecords, MIN([ValidFrom]) AS FirstDate, MAX([ValidFrom]) AS LastDate FROM dbo.[RepaymentArrangement];
SELECT 'dbo.LoanRestructure' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([EffectiveFrom]) AS DatedRecords, MIN([EffectiveFrom]) AS FirstDate, MAX([EffectiveFrom]) AS LastDate FROM dbo.[LoanRestructure];
SELECT 'dbo.RepaymentPerformance' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([PeriodEndDate]) AS DatedRecords, MIN([PeriodEndDate]) AS FirstDate, MAX([PeriodEndDate]) AS LastDate FROM dbo.[RepaymentPerformance];
SELECT 'dbo.LoanBalanceHistory' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([SnapshotDate]) AS DatedRecords, MIN([SnapshotDate]) AS FirstDate, MAX([SnapshotDate]) AS LastDate FROM dbo.[LoanBalanceHistory];
SELECT 'dbo.MonthEndBalance' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([PeriodEndDate]) AS DatedRecords, MIN([PeriodEndDate]) AS FirstDate, MAX([PeriodEndDate]) AS LastDate FROM dbo.[MonthEndBalance];
SELECT 'dbo.SourceControlTotal' AS ObjectName, COUNT_BIG(*) AS Records, COUNT_BIG([CapturedAt]) AS DatedRecords, MIN([CapturedAt]) AS FirstDate, MAX([CapturedAt]) AS LastDate FROM dbo.[SourceControlTotal];
