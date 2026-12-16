# Incident operating standard (proposed)

**Scope:** Nexora's synthetic case study. This standard documents the intended operating model, not a production SLA or a claimed approval.

| Risk priority | Criteria | Example |
|---|---|---|
| Severity 1 | Potential identity ambiguity or broken reference integrity | missing/duplicate customer identity; orphan policy or claim |
| Severity 2 | Required business field, eligibility or coverage contradiction | missing name; invalid age, status or dates |
| Severity 3 | Contact-data completeness or format issue | missing phone; invalid email |

These are potential-control-risk priorities, not measured service outages or financial impact. Synthetic defects are deliberately isolated from downstream relationships, making the expected counts reproducible. All 12 incident priorities were applied in the platform; the four Policies and Claims assignments were verified through the API and the final severity levels confirmed in the Incident Manager on 16 December 2026.

## Routing and lifecycle

1. A test failure opens an incident; the Data Steward acknowledges and investigates it. The Data Owner is accountable for prioritization, business decisions and correction approval.
2. The Steward records affected records, source evidence, root-cause evidence and proposed correction; the Custodian executes authorized technical work.
3. Validate downstream remediation and preserve the original finding. A curated workaround does not resolve an upstream source defect.
4. In a real system, correct the source, implement preventive controls, verify re-ingestion and retest before closing with the Owner's decision recorded. No independent approval, implemented source prevention or source closure is claimed in this simulation.

The register records the latest observed assignees and severity alongside the initial capture. The four Policies and Claims incidents were assigned to their respective Data Stewards, Emily Carter and Olivia Bennett. All raw findings remain open (Assigned).
