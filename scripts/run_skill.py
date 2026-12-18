#!/usr/bin/env python3
"""Python runner and input validator for res-quantitative-fermi-back-envelope."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "474",
  "slug": "res-quantitative-fermi-back-envelope",
  "title": "Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking",
  "description": "Produces fast, transparent order-of-magnitude Fermi estimates by decomposing unknown quantities into bounded multiplicative factors and sanity-checking claims against physical or economic limits.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Target Quantity",
      "detail": "Exact metric to estimate (with units, geography, and time period, e.g., annual server cost, daily rides)."
    },
    {
      "field": "Known Anchor Facts",
      "detail": "Any verified numbers already known (population, price, latency, conversion rate)."
    },
    {
      "field": "Required Confidence",
      "detail": "Order-of-magnitude sanity check vs. tighter range for budget scoping."
    },
    {
      "field": "Claim to Audit (Optional)",
      "detail": "An external number or proposal being sanity-checked."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Clarify Target Units and Scope",
      "actions": [
        "Lock down exact units (e.g., USD/year, requests/second, metric tons/day) and geographic/time boundaries.",
        "Check if the question is a stock (point-in-time) or a flow (per-unit-time)."
      ]
    },
    {
      "stepTitle": "Write the Decomposition Equation",
      "actions": [
        "Express the target as a product/quotient of 3-6 simpler, observable sub-quantities.",
        "Verify dimensional analysis: confirm that all intermediate units cancel cleanly into the target unit."
      ]
    },
    {
      "stepTitle": "Bound Each Factor (Low / Base / High)",
      "actions": [
        "Assign a plausible Low and High bound (roughly 80% confidence interval) for each factor.",
        "Compute the geometric mean sqrt(Low x High) as the Base estimate for each factor."
      ]
    },
    {
      "stepTitle": "Compute Estimate and Sensitivity Range",
      "actions": [
        "Multiply the Base factors to get the central Fermi estimate, and compute plausible Low/High range.",
        "Identify which 1-2 factors contribute the widest uncertainty."
      ]
    },
    {
      "stepTitle": "Cross-Check via an Independent Path",
      "actions": [
        "Estimate the same quantity from a second angle (e.g., supply-side capacity vs. demand-side consumption).",
        "Reconcile any >3x discrepancy or flag the audited external claim if it falls outside physical/economic bounds."
      ]
    }
  ],
  "rules": [
    "Geometric Mean Rule: For a factor bounded between Low and High, use Mid = sqrt(Low x High) (e.g., between 10 and 1,000, use 100, not 505).",
    "Dimensional Parity: Every equation must explicitly show units cancelling out to the target unit.",
    "Dual-Path Sanity Check: Always cross-check a demand-side estimate against a supply-side or budget-cap constraint."
  ],
  "pitfalls": [
    "Reporting fake precision (e.g., '$14,382,910') from rough back-of-the-envelope inputs.",
    "Arithmetic errors with powers of 10 (confusing millions with billions or seconds with hours).",
    "Forgetting units during multiplication, leading to answers off by 1,000x or 365x."
  ],
  "checklist": [
    "Explicit target definition and unit-verified decomposition formula.",
    "Factor table with Low, High, and Geometric-Mean Base values.",
    "Central estimate with plausible order-of-magnitude range.",
    "Independent cross-check calculation and sanity-check verdict."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
