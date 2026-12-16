# Final case study — Nexora Insurance Group

**Author:** Marcelo Souza Ramos | **Status:** demonstrated portfolio scope | **Evidence date:** 16 December 2026

## Objective
Show how a governance analyst translates business process risks into accountable ownership, catalog metadata, data quality controls and a measurable remediation cycle. Nexora is fictional and all records are synthetic; no organization or production system is represented.

## Approach
1. Map registration and customer update processes in detail; document policy issuance and claim registration at a lighter level.
2. Propose roles, RACI and a maturity improvement plan, then implement catalog domains, ownership, descriptions, glossary approvals, classifications and lineage in OpenMetadata.
3. Generate 3,000 source rows in SQL Server and a separate curated snapshot. Deliberately inject deterministic data defects; validate the exact counts in SQL.
4. Execute 12 raw data quality checks in OpenMetadata and register the associated incidents.
5. Assign the eight customer incidents to Daniel Brooks with risk-based severity; preserve the raw layer and apply a transactional correction to curated.Customers.
6. Re-execute eight equivalent customer tests against curated data and compare outcomes.

## Results

| Measure | Raw baseline | Curated Customers after remediation |
|---|---:|---:|
| Customer rows | 1,000 | 1,000 |
| Rows violating at least one of eight rules | 100 | 0 |
| Customer record compliance | 90% | 100% |
| Passed eligible customer checks | 7,890 / 7,990 | 8,000 / 8,000 |
| Customer rule check pass rate | 98.7484% | 100% |
| Customer test cases passing | 0 / 8 | 8 / 8 |

The raw customer SQL measurement and OpenMetadata results agree. The curated test screen shows eight successful cases and zero failed or aborted tests. Eighty rows were modified; another 20 duplicate-group members were affected by the original uniqueness rules without requiring edits. Record compliance and check-level pass rate have different denominators. The 100% result applies to the eight customer rules in this simulation, not every possible measure or the entire database.

Raw Policies: 30 affected rows out of 1,500 (98% record compliance). Raw Claims: 20 affected rows out of 500 (96%). These distinct counts follow the deterministic, disjoint defect ranges in the generator and measured rule totals. Both domains remain unremediated. All 12 raw incidents were assigned at capture; customer incidents have severity levels. Raw findings deliberately remain visible as source evidence, not falsely marked resolved.

## Root cause and prevention

The root causes below are simulated process-control gaps, not observed real-world organizational deficiencies.

| Rule | Likely control gap | Recommended preventive control |
|---|---|---|
| C01 | Missing required identifier | Mandatory field and controlled ID generation |
| C02/C03 | Duplicate identifier accepted | Uniqueness validation and manual duplicate review |
| C04/C06 | Incomplete registration | Required-field checks |
| C05 | Invalid contact format | Basic format validation and exception workflow |
| C07 | Invalid birth date | As-of-date eligibility validation |
| C08 | Uncontrolled status | Approved status values and authorization workflow |
| P01/P02 | Invalid customer reference or coverage dates | Reference and date-range validation prior to issuance |
| L01/L02 | Invalid policy reference or loss date | Validate reference and route coverage exceptions for review |

## Reproduction and limitations
Use a fresh isolated SQL Server 2022 database. Execute the numbered SQL scripts in 04_Database in order, then the remediation script once. The pre-remediation validation intentionally checks equality between snapshots; it is not a post-remediation test. The remediation script requires an unchanged baseline and fails safely if rerun against corrected data. Do not replace real customer information by these synthetic formulas.

A Docker-based OpenMetadata 2.1.0 installation was operated separately. Its deployment and ingestion are not fully automated in this repository. Authentication, API token handling, deployment secrets and private URLs are not included. The prototype does not implement MDM, data contracts, a production CRM, privacy enforcement or continuous production monitoring. Maturity target scores are proposed, not achieved enterprise maturity. Incident closure at the source would require source-system correction; that is outside this demo. 
