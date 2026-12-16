# Enterprise Data Governance & Data Quality

**Nexora Insurance Group — simulated end-to-end case study**  
Marcelo Souza Ramos | SQL Server · OpenMetadata · Docker · GitHub Codespaces

This project starts with business processes and accountability, rather than tools. It demonstrates how to identify critical data, document it, measure its quality, route incidents and verify remediation in an insurance scenario. All data and business identities are fictional. Defects were deliberately injected into a deterministic dataset.

## Project presentation

[View the six-slide project presentation](08_Project_Documentation/Presentation.md) · [Download PDF](https://raw.githubusercontent.com/Maarceeloo/Enterprise-Data-Governance/main/08_Project_Documentation/Nexora_Data_Governance_LinkedIn.pdf)

## Results

| Deliverable | Demonstrated result |
|---|---|
| Business discovery and process mapping | 3 domains, 4 processes; detailed Customers workflow |
| Catalog | 3 logical datasets, 6 physical tables (raw/curated), 48 columns |
| Business glossary | 12 approved terms, 32 asset associations |
| Lineage | 3 table relationships, 24 column mappings |
| Quality assessment | 12 raw tests, 12 incidents assigned to designated stewards |
| Customer remediation | 80 rows corrected; raw preserved |
| Customer quality | 90% → 100% of records pass all 8 rules |
| Customer check-level pass rate | 98.7484% → 100% (7,890/7,990 → 8,000/8,000) |
| Remediation verification | 8/8 curated customer tests successful; 20/20 exported SQL definitions independently re-executed and matched expected counts |

**How to interpret the result:** the 100% is achieved by construction by restoring known synthetic values, not by recovering unknown customer information or demonstrating MDM. It applies only to the eight customer rules. Policies and Claims remain unremediated; their curated tables are unchanged snapshots. Raw findings remain open to preserve traceability.

## Governance workflow

Business discovery → process mapping → ownership and RACI → catalog and glossary → data quality checks → incident management → controlled remediation → remeasurement.

## Evidence

Customer registration process — current vs. proposed controls:

![Customer registration process](02_Process_Mapping/diagrams/PR-001.png)

Raw customer checks — eight failing cases before remediation:

![Raw customer quality](evidence/03_Raw_Customers_Quality.webp)

Curated customer checks — eight successful cases after deterministic remediation:

![Curated customer quality](evidence/04_Curated_Customers_Quality.webp)

[Additional OpenMetadata evidence and capture notes](evidence/README.md).

## Repository guide

| Section | Contents |
|---|---|
| [01 — Business discovery](01_Business_Discovery/Business_Context.md) | Business context, scope and objectives |
| [02 — Process mapping](02_Process_Mapping/Process_Register.md) | AS-IS / TO-BE workflows; [editable diagram](02_Process_Mapping/Process_Mapping.drawio) |
| [03 — Governance framework](03_Governance_Framework/Governance_Framework.md) | Roles, RACI and proposed maturity targets |
| [04 — Database](04_Database/Database_Design.md) | Data design, deterministic generator and baseline validation |
| [05 — Metadata management](05_Metadata_Management/Metadata_Management.md) | Catalog, glossary, PII classification and lineage |
| [06 — Rule catalog](06_Data_Quality/Rule_Catalog.md) | Reference SQL for 12 raw and eight curated checks; eligibility and thresholds |
| [06 — Exact test definitions](06_Data_Quality/OpenMetadata_Test_Definitions.json) | Actual exported platform configurations; [SQL execution evidence](06_Data_Quality/Live_Quality_Validation.csv) |
| [06 — Quality results](06_Data_Quality/Data_Quality_Results.csv) | Raw and curated rule-level results |
| [07 — Incident register](07_Issue_Management/Incident_Register.csv) | Incident evidence, priorities and assignees |
| [07 — Incident operating standard](07_Issue_Management/Incident_Operating_Standard.md) | Proposed severity, routing and closure criteria |
| [07 — Remediation SQL](07_Issue_Management/01_Remediate_Customers.sql) | Transactional remediation with validation |
| [08 — Final report](08_Project_Documentation/Final_Report.md) | Findings, measurement definitions, preventive controls and limitations |

## Run the SQL case study
On a fresh isolated SQL Server 2022 instance, execute:
1. [Create database](04_Database/01_Create_Database.sql)
2. [Generate synthetic data](04_Database/02_Generate_Data.sql)
3. [Validate initial snapshot](04_Database/03_Validate_Database.sql)
4. [Remediate Customers](07_Issue_Management/01_Remediate_Customers.sql)

The last step intentionally requires an unchanged initial snapshot. It preserves raw records, corrects curated records, validates the eight rules and rolls back if checks fail. Do not rerun the baseline validation after remediation or use the synthetic correction formula on real data.

OpenMetadata 2.1.0 was connected to SQL Server and used to configure the catalog, glossary, lineage and quality monitoring. Metadata was configured via UI and authenticated API; Python was used for API automation, not a versioned pipeline. The live environment is not fully reproducible from this repository alone; private configuration and credentials are excluded. In the existing authenticated lab, run `python3 scripts/export_live_quality.py` from the repository root to export the exact 20 test definitions for review (requires the locally stored token).

## Scope and limitations
This is a hands-on portfolio simulation, not a production deployment or a certification of regulatory compliance. Proposed process controls and maturity targets are not claims of actual organizational adoption. See the final report for details.
