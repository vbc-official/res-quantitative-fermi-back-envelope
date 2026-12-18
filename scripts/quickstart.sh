#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="474"
SKILL_SLUG="res-quantitative-fermi-back-envelope"
REPO_URL="https://github.com/vbc-official/res-quantitative-fermi-back-envelope.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Target Quantity" "Exact metric to estimate (with units, geography, and time period, e.g., annual server cost, daily rides)."
  printf '  - %s: %s\n' "Known Anchor Facts" "Any verified numbers already known (population, price, latency, conversion rate)."
  printf '  - %s: %s\n' "Required Confidence" "Order-of-magnitude sanity check vs. tighter range for budget scoping."
  printf '  - %s: %s\n' "Claim to Audit (Optional)" "An external number or proposal being sanity-checked."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Explicit target definition and unit-verified decomposition formula."
  printf '%s\n' "2. [ ] Factor table with Low, High, and Geometric-Mean Base values."
  printf '%s\n' "3. [ ] Central estimate with plausible order-of-magnitude range."
  printf '%s\n' "4. [ ] Independent cross-check calculation and sanity-check verdict."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Clarify Target Units and Scope"
  printf '   - %s\n' "Lock down exact units (e.g., USD/year, requests/second, metric tons/day) and geographic/time boundaries."
  printf '   - %s\n' "Check if the question is a stock (point-in-time) or a flow (per-unit-time)."
  printf '%s\n' "2. Write the Decomposition Equation"
  printf '   - %s\n' "Express the target as a product/quotient of 3-6 simpler, observable sub-quantities."
  printf '   - %s\n' "Verify dimensional analysis: confirm that all intermediate units cancel cleanly into the target unit."
  printf '%s\n' "3. Bound Each Factor (Low / Base / High)"
  printf '   - %s\n' "Assign a plausible Low and High bound (roughly 80% confidence interval) for each factor."
  printf '   - %s\n' "Compute the geometric mean sqrt(Low x High) as the Base estimate for each factor."
  printf '%s\n' "4. Compute Estimate and Sensitivity Range"
  printf '   - %s\n' "Multiply the Base factors to get the central Fermi estimate, and compute plausible Low/High range."
  printf '   - %s\n' "Identify which 1-2 factors contribute the widest uncertainty."
  printf '%s\n' "5. Cross-Check via an Independent Path"
  printf '   - %s\n' "Estimate the same quantity from a second angle (e.g., supply-side capacity vs. demand-side consumption)."
  printf '   - %s\n' "Reconcile any >3x discrepancy or flag the audited external claim if it falls outside physical/economic bounds."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Geometric Mean Rule: For a factor bounded between Low and High, use Mid = sqrt(Low x High) (e.g., between 10 and 1,000, use 100, not 505)."
  printf '  * %s\n' "Dimensional Parity: Every equation must explicitly show units cancelling out to the target unit."
  printf '  * %s\n' "Dual-Path Sanity Check: Always cross-check a demand-side estimate against a supply-side or budget-cap constraint."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
