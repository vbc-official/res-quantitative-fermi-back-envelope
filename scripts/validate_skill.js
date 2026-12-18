#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
