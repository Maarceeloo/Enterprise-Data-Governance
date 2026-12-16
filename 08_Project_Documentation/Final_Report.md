# Final case study — Nexora Insurance Group

**Author:** Marcelo Souza Ramos | **Status:** demonstrated portfolio scope | **Evidence date:** 16 December 2026

## Objective
Show how a governance analyst translates business process risks into accountable ownership, catalog metadata, data quality controls and a measurable remediation cycle. Nexora is fictional and all records are synthetic; no organization or production system is represented.

## Approach
1. Mapped registration and customer update in detail; documented policy issuance and claim registration at a lighter level.
2. Proposed roles, RACI and maturity targets, then configured catalog domains, ownership, glossary approvals, classifications and lineage in OpenMetadata.
3. Generated 3,000 source rows and separate curated snapshots in SQL Server. Deliberately injected known defects and validated their exact counts.
4. Executed 12 raw quality checks; OpenMetadata generated the associated incidents.
5. Assigned the eight customer incidents to Daniel Brooks with risk-based severity; preserved raw and applied a transactional correction to curated.Customers.
6. Executed eight equivalent curated customer tests and compared outcomes.
7. Exported all 20 actual test definitions from OpenMetadata and independently re-executed their SQL against the database using a read-only login. All 20 violation counts matched the documented results. Assigned the remaining four incidents to their designated stewards and verified their assignment through the API and final priority levels in the Incident Manager.

## Results

| Measure | Raw baseline | Curated Customers after remediation |
|---|---:|---:|
| Customer rows | 1,000 | 1,000 |
| Rows violating at least one of eight rules | 100 | 0 |
| Customer record compliance | 90% | 100% |
| Passed eligible customer checks | 7,890 / 7,990 | 8,000 / 8,000 |
| Customer rule check pass rate | 98.7484% | 100% |
| Customer test cases passing | 0 / 8 | 8 / 8 |

The raw customer SQL measurement and OpenMetadata results agree. The curated test screen shows eight successful cases and zero failed or aborted tests. Eighty rows were modified; another 20 duplicate-group members were affected by the original uniqueness rules without requiring edits. Record compliance and check-level pass rate have different denominators. The 100% result applies to the eight customer rules in this simulation, not every possible measure or the entire database. **The 100% outcome was achieved by construction:** remediation restores the known deterministic values produced by the generator. It validates the detection, remediation and measurement workflow; it does not demonstrate matching, survivorship, source investigation or recovery of unknown real-world values. No measured downstream business impact is claimed because defect ranges were deliberately isolated.

Raw Policies: 30 affected rows out of 1,500 (98% record compliance). Raw Claims: 20 affected rows out of 500 (96%). These distinct counts follow the deterministic, disjoint defect ranges in the generator and measured rule totals. Both domains remain unremediated; curated.Policies and curated.Claims are unchanged copies, not quality-certified data. All 12 raw incidents were assigned to the designated Data Stewards with risk-based severity: Daniel Brooks (8), Emily Carter (2), and Olivia Bennett (2). Raw findings deliberately remain visible as source evidence, not falsely marked resolved.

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

## How a real implementation would differ

| Synthetic treatment | Real-world governance control |
|---|---|
| Restore a missing identifier or mandatory field from a known formula | Verify authoritative source or customer evidence; quarantine unresolved data rather than inventing it |
| Restore unique identifiers with RowID-based formulas | Investigate duplicate identity versus collision; obtain steward review and owner approval; apply controlled matching/survivorship |
| Restore email, phone, birth date or status | Standardize only where a deterministic business rule exists; obtain source evidence and route invalid values to the owner |
| Validate curated Customers while raw remains unchanged | Fix the entry/source process, deploy preventive validation, verify re-ingestion, then close the incident with approval evidence |

The approval roles and decision process are proposed for this simulated operating model. No independent owner sign-off was captured; the author performed the simulation and technical validation. See the [incident register](../07_Issue_Management/Incident_Register.csv) for observed status, verified routing and documented remediation outcomes.

## Reproduction and limitations
Use a fresh isolated SQL Server 2022 database. Execute the numbered SQL scripts in 04_Database in order, then the remediation script once. The pre-remediation validation intentionally checks equality between snapshots; it is not a post-remediation test. The remediation script requires an unchanged baseline and fails safely if rerun against corrected data. Do not replace real customer information by these synthetic formulas.

A Docker-based OpenMetadata 2.1.0 installation was operated separately. Its deployment and ingestion are not fully automated in this repository. Authentication, API token handling, deployment secrets and private URLs are not included. The prototype does not implement MDM, data contracts, a production CRM, privacy enforcement or continuous production monitoring. Maturity target scores are proposed, not achieved enterprise maturity. Incident closure at the source would require source-system correction; that is outside this demo. 
