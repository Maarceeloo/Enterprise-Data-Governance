USE Nexora_Insurance;
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;
IF EXISTS(SELECT 1 FROM raw.Customers) OR EXISTS(SELECT 1 FROM raw.Policies) OR EXISTS(SELECT 1 FROM raw.Claims) OR EXISTS(SELECT 1 FROM curated.Customers) OR EXISTS(SELECT 1 FROM curated.Policies) OR EXISTS(SELECT 1 FROM curated.Claims)
 THROW 51001,'Tables must be empty. No data overwritten.',1;
;WITH n AS (SELECT 1 AS i UNION ALL SELECT i+1 FROM n WHERE i<1500)
SELECT i INTO #Numbers FROM n OPTION(MAXRECURSION 0);
INSERT raw.Customers
SELECT i,i,CONCAT('NX-',RIGHT(CONCAT('000000',i),6)),CONCAT('Synthetic Customer ',i),CONCAT('customer',i,'@example.invalid'),CONCAT('TEST-',RIGHT(CONCAT('000000',i),6)),DATEADD(day,-(7300+i*10),CONVERT(date,'20261201')),'Active','20240101','20260101'
FROM #Numbers WHERE i<=1000;
INSERT raw.Policies
SELECT i,i,101+(i-1)%900,'20260101','20261231',100+(i%100)*10,'Active' FROM #Numbers;
INSERT raw.Claims
SELECT i,i,101+(i-1)%1400,DATEADD(day,i%300,CONVERT(date,'20260101')),DATEADD(day,i%300+2,CONVERT(date,'20260101')),200+(i%100)*15,'Reported' FROM #Numbers WHERE i<=500;
IF (SELECT COUNT(*) FROM raw.Customers)<>1000 OR (SELECT COUNT(*) FROM raw.Policies)<>1500 OR (SELECT COUNT(*) FROM raw.Claims)<>500 THROW 51002,'Baseline counts incorrect',1;
IF EXISTS(SELECT 1 FROM raw.Policies p LEFT JOIN raw.Customers c ON p.CustomerID=c.CustomerID WHERE c.RowID IS NULL OR p.CoverageStart>p.CoverageEnd OR p.Premium<=0) OR EXISTS(SELECT 1 FROM raw.Claims c LEFT JOIN raw.Policies p ON c.PolicyID=p.PolicyID WHERE p.RowID IS NULL OR c.LossDate NOT BETWEEN p.CoverageStart AND p.CoverageEnd OR c.ReportedAt<c.LossDate OR c.ClaimAmount<=0) THROW 51003,'Baseline business integrity failed',1;
UPDATE raw.Customers SET CustomerID=NULL WHERE RowID BETWEEN 1 AND 10;
UPDATE raw.Customers SET CustomerID=RowID+10 WHERE RowID BETWEEN 11 AND 20;
UPDATE raw.Customers SET NationalID=CONCAT('NX-',RIGHT(CONCAT('000000',RowID+10),6)) WHERE RowID BETWEEN 31 AND 40;
UPDATE raw.Customers SET FullName='' WHERE RowID BETWEEN 51 AND 60;
UPDATE raw.Customers SET Email='invalid-email' WHERE RowID BETWEEN 61 AND 70;
UPDATE raw.Customers SET Phone=NULL WHERE RowID BETWEEN 71 AND 80;
UPDATE raw.Customers SET BirthDate='20270101' WHERE RowID BETWEEN 81 AND 90;
UPDATE raw.Customers SET Status='Unknown' WHERE RowID BETWEEN 91 AND 100;
UPDATE raw.Policies SET CustomerID=900000+RowID WHERE RowID BETWEEN 1 AND 15;
UPDATE raw.Policies SET CoverageStart='20261231',CoverageEnd='20260101' WHERE RowID BETWEEN 16 AND 30;
UPDATE raw.Claims SET PolicyID=900000+RowID WHERE RowID BETWEEN 1 AND 10;
UPDATE raw.Claims SET LossDate='20251201',ReportedAt='20260101' WHERE RowID BETWEEN 11 AND 20;
INSERT curated.Customers SELECT * FROM raw.Customers;
INSERT curated.Policies SELECT * FROM raw.Policies;
INSERT curated.Claims SELECT * FROM raw.Claims;
DROP TABLE #Numbers;
COMMIT;
SELECT 'Synthetic raw and unchanged curated snapshots created' AS Result;
