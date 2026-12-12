# Business Discovery — Nexora Insurance Group

## Case study scope
Nexora is a fictional mid-sized insurer. All interviews, processes and data are synthetic; this is an independent portfolio case study, not an actual client engagement. CRM, Policy Management and Claims Management are logical source systems simulated in SQL Server.

## Business objectives
Improve customer data reliability, establish accountability, document critical assets and demonstrate measurable quality improvement. Customers is the primary domain; Policies and Claims receive a limited assessment. MDM and data contracts are out of scope.

## Simulated stakeholder discovery
| Stakeholder | Reported issue (simulated) | Requirement |
|---|---|---|
| Head of Customer Operations | Duplicate and incomplete registrations | BR-01: identify duplicates and missing fields |
| Customer Operations Lead | Updates are inconsistent | BR-02: validate contact details and status changes |
| Head of Underwriting | Invalid customer references and policy dates | BR-03: check policy integrity |
| Claims Manager | Invalid policy references and claim dates | BR-04: check claim integrity |
| IT Manager | Unclear metadata and responsibilities | BR-05: document assets and assign roles |
| Compliance Manager | Personal data is not consistently classified | BR-06: identify sensitive customer fields |
| Executive Management | No reliable quality baseline | BR-07: measure before and after remediation |

## Acceptance criteria
- Map four processes, with detailed current and proposed customer workflows.
- Define owners, stewards and responsibilities for three domains.
- Catalogue assets and define business terms.
- Evaluate eight customer, two policy and two claim quality rules against synthetic data.
- Preserve raw records; document customer issues, approved corrections and reassessment.
- Report measured results, limitations and recommendations; do not present proposed controls as deployed production controls.

## Assumptions
Individual adult customers in a single fictional jurisdiction; national identifiers are synthetic strings, not real identifiers. Exact formats, thresholds and schema will be finalized before database creation. No production CRM or insurance platform will be deployed.
