# Metadata management

OpenMetadata 2.1.0 was deployed in a GitHub Codespace and connected to SQL Server 2022. This is a fictional case study using only deterministic synthetic records.

## Implemented catalog
- Three data domains: Customers, Policies and Claims.
- Three logical datasets represented by six physical tables across raw and curated schemas; 48 documented columns. Only curated.Customers underwent remediation; curated.Policies and curated.Claims are unchanged snapshots with known defects.
- Domain, owner and column descriptions were configured; customer identifiers and contact details were classified with the PII taxonomy. Classification is a risk label for the simulation, not proof of legal compliance or access enforcement.
- Twelve business terms, approved through the glossary workflow, were linked to data assets (32 associations verified by the API).
- Three table-level lineage edges and 24 column-level mappings were registered from the actual SQL snapshot transformations (raw.Customers → curated.Customers; raw.Policies → curated.Policies; raw.Claims → curated.Claims). These edges were explicitly registered, not automatically discovered.

## Accountability

| Domain | Owner | Steward / review role |
|---|---|---|
| Customers | Sarah Mitchell | Daniel Brooks |
| Policies | James Wilson | Emily Carter |
| Claims | Michael Reed | Olivia Bennett |

These names are simulated identities. The process-level RACI defines intended accountability; the incident register retains the initial assignment alongside the verified steward routing. The glossary approval workflow was verified as complete, but the captured review UI alone does not establish domain-specific reviewer sign-off.

## Business glossary

| Domain | Approved terms |
|---|---|
| Customers | Customer; Customer Identifier; National Identifier; Customer Contact Information; Customer Lifecycle Status; Customer Eligibility |
| Policies | Insurance Policy; Coverage Period; Insurance Premium |
| Claims | Insurance Claim; Loss Date; Claim Amount |

Credentials, private service URLs and access tokens are omitted from the portfolio; incident identifiers refer only to the synthetic case. Metadata changes were performed using the UI and authenticated API. The SQL code is reproducible; the full live catalog configuration is not exported as infrastructure-as-code.
