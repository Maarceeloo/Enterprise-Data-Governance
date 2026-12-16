# Database design and acceptance criteria

Database: Nexora_Insurance. SQL Server 2022. All data synthetic. Fixed assessment date: 2026-12-01. Raw tables use technical RowID primary keys, nullable business fields and no business foreign keys so intentional defects remain observable. Curated Customers retains RowID and corrects the deliberately injected defects within the simulated remediation scope. Policies and Claims remain unchanged in curated snapshots; no detailed remediation is in scope for those domains.

## Tables
- Customers (1000): RowID int, CustomerID int nullable, NationalID varchar(30), FullName varchar(100), Email varchar(150), Phone varchar(30), BirthDate date, Status varchar(20), CreatedAt date, UpdatedAt date.
- Policies (1500): RowID int, PolicyID int, CustomerID int, CoverageStart date, CoverageEnd date, Premium decimal(12,2), Status varchar(20).
- Claims (500): RowID int, ClaimID int, PolicyID int, LossDate date, ReportedAt date, ClaimAmount decimal(12,2), Status varchar(20).

The generator created deterministic valid records first, then injected disjoint defects. Customer rows 1–100 were reserved for defects; valid policy references use customer IDs 101–1000. Policy rows 1–100 were reserved from valid claim references; valid claim references use policy IDs 101–600. All valid customers are adults at assessment date. National IDs are fictional NX-prefixed strings. Emails use example.invalid. Valid policy dates and claim loss/report dates were generated consistently before defect injection. No payment or settlement modelling.

## Baseline acceptance targets (confirmed by SQL execution)
| Rule | Predicate / denominator | Injected rows | Expected failures |
|---|---|---|---:|
| DQ-C01 | CustomerID nonnull / all 1000 | 1–10 | 10 |
| DQ-C02 | Nonnull CustomerID occurs once / 990 nonnull | 11–20 copy IDs from 21–30 | 20 |
| DQ-C03 | NationalID nonblank and unique / all 1000 | 31–40 copy IDs from 41–50 | 20 |
| DQ-C04 | FullName nonblank / all 1000 | 51–60 | 10 |
| DQ-C05 | Email nonblank, one @, nonempty local and domain with dot, no whitespace / all 1000 | 61–70 | 10 |
| DQ-C06 | Phone nonblank / all 1000 | 71–80 | 10 |
| DQ-C07 | BirthDate nonnull and age 18–110 inclusive at assessment date / all 1000 | 81–90 | 10 |
| DQ-C08 | Status in Active, Inactive, Pending / all 1000 | 91–100 | 10 |
| DQ-P01 | CustomerID matches exactly one raw customer / all 1500 | 1–15 use nonexistent IDs | 15 |
| DQ-P02 | Nonnull coverage start <= end / all 1500 | 16–30 reverse dates | 15 |
| DQ-L01 | PolicyID matches exactly one raw policy / all 500 | 1–10 use nonexistent IDs | 10 |
| DQ-L02 | LossDate within valid linked coverage / 490 eligible claims | 11–20 outside coverage | 10 |

Uniqueness counts all participating duplicate rows, not only surplus rows. Null IDs are excluded from C02 and covered by C01. L02 excludes orphan or invalid coverage references; L01 detects orphan references. Email validation is a basic format check, not deliverability verification. NationalID uniqueness uses exact SQL equality, without normalization beyond the blank check. Customer check pass rate = passed eligible checks / total eligible checks = 7,890 / 7,990 = 98.7484% (100 failures). There were 100 distinct affected customer rows. After remediation, all 8,000 eligible checks passed. This was expected by construction: the correct synthetic values were known from the generator; it does not establish real-world entity resolution capability.

## Validation design and execution
- The generation script checked counts, baseline integrity, dates and references before inserting defects.
- The baseline validation checked expected counts and denominators after defect injection, and matching snapshots before remediation.
- The correction script required matching snapshots, preserved raw, restored deterministic known values and validated curated Customers within a transaction.
- OpenMetadata recorded the raw failures and eight successful curated customer tests. Policies and Claims remain unremediated copies.
- The setup is deliberately non-destructive: use a fresh isolated SQL Server instance.

See [Data Quality Results](../06_Data_Quality/Data_Quality_Results.csv) and the [Final Report](../08_Project_Documentation/Final_Report.md). The baseline SQL validation checks initial snapshot equality; run it before remediation.
