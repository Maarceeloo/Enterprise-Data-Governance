USE Nexora_Insurance;
SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    IF (SELECT COUNT(*) FROM curated.Customers) <> 1000
        THROW 51001, 'Unexpected customer count', 1;

    IF (SELECT COUNT(*) FROM raw.Customers) <> 1000
        THROW 51002, 'Unexpected raw customer count', 1;

    IF EXISTS (
        SELECT * FROM raw.Customers
        EXCEPT
        SELECT * FROM curated.Customers
    ) OR EXISTS (
        SELECT * FROM curated.Customers
        EXCEPT
        SELECT * FROM raw.Customers
    )
        THROW 51003, 'Curated baseline differs from raw', 1;

    -- C01 and C02: Customer identifiers
    UPDATE curated.Customers
    SET CustomerID = RowID
    WHERE RowID BETWEEN 1 AND 20;

    -- C03: National identifiers
    UPDATE curated.Customers
    SET NationalID = CONCAT(
        'NX-', RIGHT(CONCAT('000000', RowID), 6)
    )
    WHERE RowID BETWEEN 31 AND 40;

    -- C04: Customer names
    UPDATE curated.Customers
    SET FullName = CONCAT('Synthetic Customer ', RowID)
    WHERE RowID BETWEEN 51 AND 60;

    -- C05: Email addresses
    UPDATE curated.Customers
    SET Email = CONCAT(
        'customer', RowID, '@example.invalid'
    )
    WHERE RowID BETWEEN 61 AND 70;

    -- C06: Phone numbers
    UPDATE curated.Customers
    SET Phone = CONCAT(
        'TEST-', RIGHT(CONCAT('000000', RowID), 6)
    )
    WHERE RowID BETWEEN 71 AND 80;

    -- C07: Birth dates
    UPDATE curated.Customers
    SET BirthDate = DATEADD(
        day, -(7300 + RowID * 10),
        CONVERT(date, '20261201')
    )
    WHERE RowID BETWEEN 81 AND 90;

    -- C08: Customer status
    UPDATE curated.Customers
    SET Status = 'Active'
    WHERE RowID BETWEEN 91 AND 100;

    -- Post-remediation validation
    IF EXISTS (
        SELECT 1 FROM curated.Customers c
        WHERE CustomerID IS NULL
        OR NationalID IS NULL
        OR LTRIM(RTRIM(NationalID)) = ''
        OR FullName IS NULL
        OR LTRIM(RTRIM(FullName)) = ''
        OR Email IS NULL
        OR Email NOT LIKE '_%@_%._%'
        OR LEN(Email) - LEN(REPLACE(Email,'@','')) <> 1
        OR CHARINDEX(' ', Email) > 0
        OR CHARINDEX(CHAR(9), Email) > 0
        OR CHARINDEX(CHAR(10), Email) > 0
        OR CHARINDEX(CHAR(13), Email) > 0
        OR Phone IS NULL
        OR LTRIM(RTRIM(Phone)) = ''
        OR BirthDate IS NULL
        OR BirthDate > DATEADD(year,-18,CONVERT(date,'20261201'))
        OR BirthDate <= DATEADD(year,-111,CONVERT(date,'20261201'))
        OR Status IS NULL
        OR Status NOT IN ('Active','Inactive','Pending')
    )
        THROW 51004, 'Customer validation failed', 1;

    IF EXISTS (
        SELECT CustomerID FROM curated.Customers
        GROUP BY CustomerID HAVING COUNT(*) > 1
    )
        THROW 51005, 'Duplicate CustomerID remains', 1;

    IF EXISTS (
        SELECT NationalID FROM curated.Customers
        GROUP BY NationalID HAVING COUNT(*) > 1
    )
        THROW 51006, 'Duplicate NationalID remains', 1;

    DECLARE @ChangedRows int;

    SELECT @ChangedRows = COUNT(*)
    FROM (
        SELECT * FROM curated.Customers
        EXCEPT
        SELECT * FROM raw.Customers
    ) AS Changes;

    IF @ChangedRows <> 80
        THROW 51007, 'Unexpected number of changed rows', 1;

    COMMIT TRANSACTION;

    SELECT
        'REMEDIATION SUCCESSFUL' AS Result,
        @ChangedRows AS CorrectedRecords,
        COUNT(*) AS TotalCustomers
    FROM curated.Customers;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;
