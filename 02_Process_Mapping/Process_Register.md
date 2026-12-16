# Process Mapping — AS-IS and TO-BE

All workflows are simulated. Source systems are logical; SQL Server represents their data. OpenMetadata provides cataloguing and monitoring, not transactional enforcement.

## Process register
| ID | Process | Trigger / input | Output | Responsible role | Source | Consumers |
|---|---|---|---|---|---|---|
| PR-001 | Customer Registration | Application; identity and contact details | Customer record | Customer Operations | CRM | Underwriting, Claims |
| PR-002 | Customer Data Update | Verified change request; existing customer record | Updated customer record | Customer Operations | CRM | Underwriting, Claims |
| PR-003 | Policy Issuance | Approved application; customer ID; coverage dates | Policy record | Underwriting | Policy Management | Claims |
| PR-004 | Claim Registration | Loss notification; policy ID; loss date | Claim record | Claims Operations | Claims Management | Claims adjusters |

## PR-001 — Customer Registration (detailed)

![AS-IS and proposed TO-BE — Customer Registration](diagrams/PR-001.png)

*Rendered from the editable process diagram; proposed workflow, not evidence of a production system.*
| Step | Actor | Input | Output | AS-IS risk | Proposed control |
|---|---|---|---|---|---|
| 1 | Sales | Application | Captured identity/contact data | Missing fields | Mandatory field checklist |
| 2 | Customer Operations | Captured data | Draft CRM record | Invalid formats | Format and date validation |
| 3 | Customer Operations | Draft record | Reviewed record | Duplicate identity | Search existing identifiers; route matches for review |
| 4 | Customer Operations | Reviewed record | Saved customer record | Invalid status or identifier | Approved status list and unique identifier |
| 5 | IT / Data Steward | Source records | SQL data and quality findings | Undetected defects | Scheduled quality checks and issue routing |

AS-IS: collect → enter → manually review → save → consume. TO-BE: collect → validate → check duplicates → if failed, review/correct and revalidate; if passed, save → monitor. Potential duplicates are reviewed, not automatically merged.

## PR-002 — Customer Data Update (detailed)

![AS-IS and proposed TO-BE — Customer Data Update](diagrams/PR-002.png)

*Rendered from the editable process diagram; proposed workflow, not evidence of a production system.*
| Step | Actor | Input | Output | AS-IS risk | Proposed control |
|---|---|---|---|---|---|
| 1 | Customer Operations | Change request | Identified customer | Wrong record | Verify identity and customer ID |
| 2 | Customer Operations | New contact/status details | Proposed changes | Missing or invalid values | Validate changed fields |
| 3 | Customer Operations | Proposed changes | Reviewed changes | Unauthorized status change | Approved status and authorization review |
| 4 | Customer Operations | Reviewed changes | Updated CRM record | Lost traceability | Record change reference and timestamp |
| 5 | Data Steward | Updated SQL records | Quality findings | Recurring defects | Monitor and assign remediation |

AS-IS: receive request → locate record → edit → save. TO-BE: verify identity → validate proposed changes → approve or return for correction → save and record change → monitor. Audit and authorization controls are recommendations, not a deployed CRM feature.

## PR-003 — Policy Issuance (light)

![AS-IS and proposed TO-BE — Policy Issuance](diagrams/PR-003.png)

*Rendered from the editable process diagram; proposed workflow, not evidence of a production system.*
AS-IS: receive approved application → enter policy → issue. Risks: orphan customer reference and reversed coverage dates.
TO-BE: validate customer reference and coverage dates before issuance; route exceptions to Underwriting. Proposed owner: Head of Underwriting.

## PR-004 — Claim Registration (light)

![AS-IS and proposed TO-BE — Claim Registration](diagrams/PR-004.png)

*Rendered from the editable process diagram; proposed workflow, not evidence of a production system.*
AS-IS: receive loss notification → locate policy → register claim. Risks: orphan policy reference and loss outside coverage period.
TO-BE: verify policy reference and loss date against coverage; route exceptions to Claims Operations. Proposed owner: Claims Manager. Coverage exceptions require business review; the test is a screening control, not a denial decision.

## Traceability to executed quality rules
| Rule | Process | Check | Dimension |
|---|---|---|---|
| DQ-C01 | PR-001 | Customer ID populated | Completeness |
| DQ-C02 | PR-001 | Customer ID unique | Uniqueness |
| DQ-C03 | PR-001 | National ID nonblank and unique | Completeness / uniqueness |
| DQ-C04 | PR-001 | Full name nonblank | Completeness |
| DQ-C05 | PR-001/002 | Email format valid | Validity |
| DQ-C06 | PR-001/002 | Phone populated | Completeness |
| DQ-C07 | PR-001 | Birth date valid | Validity |
| DQ-C08 | PR-001/002 | Status in approved list | Validity |
| DQ-P01 | PR-003 | Customer reference exists | Integrity |
| DQ-P02 | PR-003 | Coverage start <= end | Validity |
| DQ-L01 | PR-004 | Policy reference exists | Integrity |
| DQ-L02 | PR-004 | Loss date within coverage | Consistency |

Raw staging permits intentional violations and uses a separate RowID technical key. Curated data and remediation were separated from raw. The predicates, null handling and expected counts were validated against the synthetic dataset; see the [rule catalog](../06_Data_Quality/Rule_Catalog.md). The TO-BE process controls remain design recommendations, not deployed source-system controls.
