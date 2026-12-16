"""Export only the Nexora quality test definitions; no credentials or entity data."""
import json
from pathlib import Path
from urllib.request import Request, urlopen

BASE = "http://localhost:8585/api/v1"
TOKEN = (Path.home() / ".nexora/openmetadata.token").read_text().strip()
PREFIX = "Nexora_Insurance_SQLServer.Nexora_Insurance."
OUTPUT = Path("06_Data_Quality/OpenMetadata_Test_Definitions.json")

def get(path):
    with urlopen(Request(BASE + path, headers={"Authorization": f"Bearer {TOKEN}"}), timeout=30) as response:
        return json.load(response)

data = get("/dataQuality/testCases?limit=100&fields=testCaseResult")
cases = []
for c in data["data"]:
    name = c.get("name", "")
    fqn = c.get("fullyQualifiedName", "")
    if not fqn.startswith(PREFIX) or not name.startswith(("DQ_C", "DQ_L", "DQ_P")):
        continue
    parameters = c.get("parameterValues") or []
    if not any(p.get("name") == "sqlExpression" and p.get("value") for p in parameters):
        raise SystemExit(f"Missing SQL expression: {name}; no export created.")
    # Export only relevant configuration fields, not tokens, users or results.
    cases.append({"name": name, "fullyQualifiedName": fqn,
                  "parameterValues": [{"name": p["name"], "value": p["value"]}
                                      for p in parameters
                                      if p["name"] in {"sqlExpression", "strategy", "operator", "threshold"}]})
if len(cases) != 20 or len({c["name"] for c in cases}) != 20:
    raise SystemExit(f"Expected exactly 20 distinct Nexora cases; found {len(cases)}.")
if sum(c["name"].endswith("_Curated") for c in cases) != 8:
    raise SystemExit("Expected eight curated cases.")
for c in sorted(cases, key=lambda c: c["name"]):
    print(c["name"])
OUTPUT.write_text(json.dumps(sorted(cases, key=lambda c: c["name"]), indent=2) + "\n")
print(f"20 definitions exported to {OUTPUT}; inspect the file before committing.")
