# OpenMetadata evidence

Authentic captures from the simulated environment, cropped to exclude browser chrome and re-encoded for the repository. They reflect the state at capture, not necessarily the latest UI.

| Capture | What it supports | Qualification |
|---|---|---|
| [Domains](01_Domains_and_Owners.webp) | Three domains and assigned owners | Simulated identities |
| [Customer catalog](02_Customer_Catalog.webp) | Column descriptions and glossary/PII metadata | Historical capture before quality tests were configured |
| [Raw customer checks](03_Raw_Customers_Quality.webp) | Eight failed customer tests | Deliberately injected synthetic defects |
| [Curated customer checks](04_Curated_Customers_Quality.webp) | Eight successful tests and visible curated.Customers breadcrumb | Final capture on 16 December 2026; result obtained by restoring known deterministic values |
| [Incident manager](05_Incident_Manager.webp) | Captured incident status and routing | Final capture on 16 December 2026: all 12 incidents Assigned; steward routing and all severity levels visually verified. Browser chrome removed. |

See the [verified incident register](../07_Issue_Management/Incident_Register.csv) and [recorded SQL validation results](../06_Data_Quality/Live_Quality_Validation.csv) for the latest observations.

See the [final report](../08_Project_Documentation/Final_Report.md) for measurement definitions and limitations. The source process diagrams are editable in Draw.io; their PNG illustrations are redrawn from the same workflow nodes and connections for GitHub viewing.
