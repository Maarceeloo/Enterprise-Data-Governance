# Governance Framework

Proposed operating model for the fictional Nexora Insurance Group. Roles and maturity ratings are simulated, not evidence of an actual organization.

| Domain | Data Owner | Data Steward | Technical Custodian |
|---|---|---|---|
| Customers | Sarah Mitchell — Head of Customer Operations | Daniel Brooks — Customer Operations Lead | IT Database Administrator |
| Policies | James Wilson — Head of Underwriting | Emily Carter — Policy Operations Lead | IT Database Administrator |
| Claims | Michael Reed — Claims Manager | Olivia Bennett — Claims Operations Lead | IT Database Administrator |

Owner approves definitions, thresholds and remediation priorities. Steward maintains metadata, reviews quality findings and coordinates corrections. Custodian maintains technical access and executes approved technical changes. Compliance advises on privacy; executive sponsor resolves cross-domain conflicts.

## RACI
R = Responsible; A = Accountable; C = Consulted; I = Informed. Each activity has one accountable role within its domain.

| Activity | Owner | Steward | Custodian | Compliance | Sponsor |
|---|---|---|---|---|---|
| Approve business definitions | A | R | C | C | I |
| Maintain catalog and glossary | A | R | C | C | I |
| Define quality rules | A | R | C | C | I |
| Execute quality checks | A | R | R | I | I |
| Investigate customer issues | A | R | C | C | I |
| Approve customer corrections | A | R | C | C | I |
| Apply approved technical corrections | A | C | R | I | I |
| Reassess customer quality | A | R | C | I | I |
| Approve access policy | A | C | R | C | I |
| Resolve cross-domain priorities | R | C | C | C | A |

Policies and Claims use the first four activities and access policy; detailed remediation is limited to Customers.

## Illustrative maturity assessment
Custom five-level rubric: 1 ad hoc, 2 repeatable, 3 defined, 4 measured, 5 continuously improved. Ratings are scenario assumptions, not certified assessments.

| Capability | Baseline | Target | Rationale |
|---|---:|---:|---|
| Ownership | 1 | 3 | No formal accountability; define roles and RACI |
| Process documentation | 1 | 3 | Informal workflows; map and document controls |
| Metadata | 1 | 3 | No catalog; document assets and glossary |
| Data quality | 1 | 3 | Manual checks; define and execute rules |
| Issue management | 1 | 3 | Reactive corrections; document customer issue lifecycle |

Targets represent proposed operating maturity, not achieved scores. The [final report](../08_Project_Documentation/Final_Report.md) distinguishes demonstrated portfolio artifacts from organizational adoption.

See the [incident operating standard](../07_Issue_Management/Incident_Operating_Standard.md) for designed routing, severity and closure criteria.
