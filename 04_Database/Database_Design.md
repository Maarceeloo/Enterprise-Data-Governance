# Database design and acceptance criteria

Database: Nexora_Insurance. SQL Server 2022. All data synthetic. Fixed assessment date: 2026-12-01. Raw tables use technical RowID primary keys, nullable business fields and no business foreign keys so intentional defects remain observable. Curated Customers retains RowID and corrects only approved defects. Policies and Claims remain unchanged in curated snapshots; no detailed remediation is in scope for those domains.

## Tables
- Customers (1000): RowID int, CustomerID int nullable, NationalID varchar(30), FullName varchar(100), Email varchar(150), Phone varchar(30), BirthDate date, Status varchar(20), CreatedAt date, UpdatedAt date.
- Policies (1500): RowID int, PolicyID int, CustomerID int, CoverageStart date, CoverageEnd date, Premium decimal(12,2), Status varchar(20).
- Claims (500): RowID int, ClaimID int, PolicyID int, LossDate date, ReportedAt date, ClaimAmount decimal(12,2), Status varchar(20).

Generate deterministic valid records first, then inject disjoint defects. Reserve customer IDs 1–100 for defects; policy references use customer IDs 101–1000. Reserve policy rows 1–100 for defects; claim references use policies 101–1500. All valid customers are adults at assessment date. National IDs are fictional NX-prefixed strings. Emails use example.invalid. Valid policy dates and claim loss/report dates must be consistent. No payment or settlement modelling.

## Expected rule results (design targets, not measured)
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

Uniqueness counts all participating duplicate rows, not only surplus rows. Null customer IDs excluded from uniqueness denominator and covered by completeness. Claim coverage test excludes orphan references, which are covered by L01. Email validation is a basic format check, not deliverability verification. Customer score is passed eligible checks / total eligible checks: expected 7890/7990 = 98.7484%? Correction: 100 failures across 7990 checks (10+20+20+10+10+10+10+10=100), so 7890/7990 = 98.7484%. Customer distinct affected rows: 100. Curated target: 8000/8000 if all defects are corrected using deterministic synthetic source truth, not fabricated real-world values. Report actual measured results separately; do not claim target achievement.

## Validation gates
1. Verify table counts, technical keys, baseline valid data, dates and reference logic.
2. Verify exact expected defect counts and eligible denominators after injection.
3. Preserve raw data and record approved correction evidence; no automatic real-world duplicate merges.
4. Verify curated customer results and unchanged policy/claim snapshots.
5. Test OpenMetadata ingestion and catalog descriptions; SQL is the authoritative quality measurement fallback.
6. Do not run destructive database recreation. SQL scripts must fail safely if target database already exists, unless explicitly designed for repeatable non-destructive execution.

The SQL implementation was executed and the initial defects matched the acceptance criteria. Observed results and post-remediation measurements are recorded in [Data Quality Results](../06_Data_Quality/Data_Quality_Results.csv) and the [Final Report](../08_Project_Documentation/Final_Report.md). The baseline validation must be run before the one-time remediation script; it checks that raw and curated snapshots still match.
