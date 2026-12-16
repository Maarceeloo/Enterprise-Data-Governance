# Data quality rule catalog

Reference SQL for all 20 checks (12 raw and 8 curated). These queries were reconstructed directly from the versioned, executed SQL predicates and are equivalent reference queries; they are not a verbatim export of the live OpenMetadata configuration. The recorded statuses and failure counts are from the executed checks; the eligible denominators come from SQL baseline validation and curated post-correction assertions. The [exact OpenMetadata test definitions](OpenMetadata_Test_Definitions.json) were exported on 16 December 2026. All 20 were independently executed in SQL Server using the read-only reader account and matched the documented violation counts. See the [validation evidence](Live_Quality_Validation.csv). The platform uses both COUNT and ROWS strategies; the reference queries below normalize both to a scalar count.

Each query returns one scalar failed-row count. A result of 0 is the success threshold. The derived table is intentional: SQL Server cannot aggregate an expression containing a subquery directly. Run in Nexora_Insurance; the queries use three-part names. The assessment date is fixed at 2026-12-01. To measure eligibility, count all rows selected in the derived table irrespective of the failure flag. The C02 and L02 eligibility filters are intrinsic.

| Rule | Layer | Eligible | Failed | Status | Business process |
|---|---|---:|---:|---|---|
| DQ-C01 | raw | 1000 | 10 | Failed | PR-001 |
| DQ-C01 | curated | 1000 | 0 | Success | PR-001 |
| DQ-C02 | raw | 990 | 20 | Failed | PR-001 |
| DQ-C02 | curated | 1000 | 0 | Success | PR-001 |
| DQ-C03 | raw | 1000 | 20 | Failed | PR-001 |
| DQ-C03 | curated | 1000 | 0 | Success | PR-001 |
| DQ-C04 | raw | 1000 | 10 | Failed | PR-001 |
| DQ-C04 | curated | 1000 | 0 | Success | PR-001 |
| DQ-C05 | raw | 1000 | 10 | Failed | PR-001 / 002 |
| DQ-C05 | curated | 1000 | 0 | Success | PR-001 / 002 |
| DQ-C06 | raw | 1000 | 10 | Failed | PR-001 / 002 |
| DQ-C06 | curated | 1000 | 0 | Success | PR-001 / 002 |
| DQ-C07 | raw | 1000 | 10 | Failed | PR-001 |
| DQ-C07 | curated | 1000 | 0 | Success | PR-001 |
| DQ-C08 | raw | 1000 | 10 | Failed | PR-001 / 002 |
| DQ-C08 | curated | 1000 | 0 | Success | PR-001 / 002 |
| DQ-P01 | raw | 1500 | 15 | Failed | PR-003 |
| DQ-P02 | raw | 1500 | 15 | Failed | PR-003 |
| DQ-L01 | raw | 500 | 10 | Failed | PR-004 |
| DQ-L02 | raw | 490 | 10 | Failed | PR-004 |

## DQ_C01_CustomerID_Completeness
**Dimension:** Completeness | **Process:** PR-001 | **Threshold:** 0
A customer record requires a stable business identifier.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.CustomerID IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C01_CustomerID_Completeness_Curated
**Dimension:** Completeness | **Process:** PR-001 | **Threshold:** 0
A customer record requires a stable business identifier.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.CustomerID IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C02_CustomerID_Uniqueness
**Dimension:** Uniqueness | **Process:** PR-001 | **Threshold:** 0
Ambiguous identifiers undermine customer identity and reference integrity.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN (SELECT COUNT(*) FROM [Nexora_Insurance].[raw].[Customers] d WHERE d.CustomerID=c.CustomerID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c WHERE c.CustomerID IS NOT NULL
) AS evaluated;
```

## DQ_C02_CustomerID_Uniqueness_Curated
**Dimension:** Uniqueness | **Process:** PR-001 | **Threshold:** 0
Ambiguous identifiers undermine customer identity and reference integrity.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN (SELECT COUNT(*) FROM [Nexora_Insurance].[curated].[Customers] d WHERE d.CustomerID=c.CustomerID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c WHERE c.CustomerID IS NOT NULL
) AS evaluated;
```

## DQ_C03_NationalID_Integrity
**Dimension:** Completeness / uniqueness | **Process:** PR-001 | **Threshold:** 0
A missing or duplicate national identifier is an identity-control exception.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.NationalID),'') IS NULL OR (SELECT COUNT(*) FROM [Nexora_Insurance].[raw].[Customers] d WHERE d.NationalID=c.NationalID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C03_NationalID_Integrity_Curated
**Dimension:** Completeness / uniqueness | **Process:** PR-001 | **Threshold:** 0
A missing or duplicate national identifier is an identity-control exception.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.NationalID),'') IS NULL OR (SELECT COUNT(*) FROM [Nexora_Insurance].[curated].[Customers] d WHERE d.NationalID=c.NationalID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C04_FullName_Completeness
**Dimension:** Completeness | **Process:** PR-001 | **Threshold:** 0
A nonblank name supports customer registration.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.FullName),'') IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C04_FullName_Completeness_Curated
**Dimension:** Completeness | **Process:** PR-001 | **Threshold:** 0
A nonblank name supports customer registration.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.FullName),'') IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C05_Email_Validity
**Dimension:** Validity | **Process:** PR-001 / 002 | **Threshold:** 0
A basic email format check reduces invalid contact records.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.Email IS NULL OR c.Email NOT LIKE '_%@_%._%' OR LEN(c.Email)-LEN(REPLACE(c.Email,'@',''))<>1 OR c.Email LIKE '% %' OR c.Email LIKE '%'+CHAR(9)+'%' OR c.Email LIKE '%'+CHAR(10)+'%' OR c.Email LIKE '%'+CHAR(13)+'%' THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C05_Email_Validity_Curated
**Dimension:** Validity | **Process:** PR-001 / 002 | **Threshold:** 0
A basic email format check reduces invalid contact records.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.Email IS NULL OR c.Email NOT LIKE '_%@_%._%' OR LEN(c.Email)-LEN(REPLACE(c.Email,'@',''))<>1 OR c.Email LIKE '% %' OR c.Email LIKE '%'+CHAR(9)+'%' OR c.Email LIKE '%'+CHAR(10)+'%' OR c.Email LIKE '%'+CHAR(13)+'%' THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C06_Phone_Completeness
**Dimension:** Completeness | **Process:** PR-001 / 002 | **Threshold:** 0
A nonblank phone supports customer contact.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.Phone),'') IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C06_Phone_Completeness_Curated
**Dimension:** Completeness | **Process:** PR-001 / 002 | **Threshold:** 0
A nonblank phone supports customer contact.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN NULLIF(TRIM(c.Phone),'') IS NULL THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C07_Age_Validity
**Dimension:** Validity | **Process:** PR-001 | **Threshold:** 0
The fictional eligibility rule evaluates age against the fixed assessment date.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.BirthDate IS NULL OR c.BirthDate>DATEADD(year,-18,CONVERT(date, '20261201')) OR c.BirthDate<=DATEADD(year,-111,CONVERT(date, '20261201')) THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C07_Age_Validity_Curated
**Dimension:** Validity | **Process:** PR-001 | **Threshold:** 0
The fictional eligibility rule evaluates age against the fixed assessment date.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.BirthDate IS NULL OR c.BirthDate>DATEADD(year,-18,CONVERT(date, '20261201')) OR c.BirthDate<=DATEADD(year,-111,CONVERT(date, '20261201')) THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_C08_Status_Validity
**Dimension:** Validity | **Process:** PR-001 / 002 | **Threshold:** 0
Lifecycle status must use an approved value.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.Status IS NULL OR c.Status NOT IN ('Active','Inactive','Pending') THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Customers] c
) AS evaluated;
```

## DQ_C08_Status_Validity_Curated
**Dimension:** Validity | **Process:** PR-001 / 002 | **Threshold:** 0
Lifecycle status must use an approved value.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.Status IS NULL OR c.Status NOT IN ('Active','Inactive','Pending') THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[curated].[Customers] c
) AS evaluated;
```

## DQ_P01_Customer_Referential_Integrity
**Dimension:** Integrity | **Process:** PR-003 | **Threshold:** 0
An issued policy must reference exactly one customer.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN (SELECT COUNT(*) FROM [Nexora_Insurance].[raw].[Customers] c WHERE c.CustomerID=p.CustomerID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Policies] p
) AS evaluated;
```

## DQ_P02_Coverage_Consistency
**Dimension:** Validity | **Process:** PR-003 | **Threshold:** 0
Coverage start and end dates must be present and ordered.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN p.CoverageStart IS NULL OR p.CoverageEnd IS NULL OR p.CoverageStart>p.CoverageEnd THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Policies] p
) AS evaluated;
```

## DQ_L01_Policy_Referential_Integrity
**Dimension:** Integrity | **Process:** PR-004 | **Threshold:** 0
A claim must reference exactly one policy.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN (SELECT COUNT(*) FROM [Nexora_Insurance].[raw].[Policies] p WHERE p.PolicyID=c.PolicyID)<>1 THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Claims] c
) AS evaluated;
```

## DQ_L02_LossDate_Consistency
**Dimension:** Consistency | **Process:** PR-004 | **Threshold:** 0
Loss date should fall inside valid linked coverage; exceptions require review.

```sql
SELECT COALESCE(SUM(Failed), 0) AS FailedRows
FROM (
    SELECT CASE WHEN c.LossDate IS NULL OR c.LossDate NOT BETWEEN p.CoverageStart AND p.CoverageEnd THEN 1 ELSE 0 END AS Failed
    FROM [Nexora_Insurance].[raw].[Claims] c JOIN [Nexora_Insurance].[raw].[Policies] p ON c.PolicyID=p.PolicyID WHERE p.CoverageStart<=p.CoverageEnd AND (SELECT COUNT(*) FROM [Nexora_Insurance].[raw].[Policies] d WHERE d.PolicyID=c.PolicyID)=1
) AS evaluated;
```
