# Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking (Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-quantitative-fermi-back-envelope` | **License:** MIT

- **EN:** Produces fast, transparent order-of-magnitude Fermi estimates by decomposing unknown quantities into bounded multiplicative factors and sanity-checking claims against physical or economic limits.
- **VI:** **Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu** - Thực hiện phép ước lượng bậc độ lớn Fermi nhanh gọn và minh bạch bằng cách tách đại lượng chưa biết thành các thừa số có biên độ và đối chiếu với giới hạn vật lý, kinh tế.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking** (**Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Sanity-checking a suspiciously large market claim, compute cost, infrastructure budget, or operational capacity number.
- Estimating an unknown quantity during early product scoping when exact data is unavailable.
- Preparing for quantitative product, consulting, or engineering interviews.

**Sample Prompts (EN / VI):**
- *"Use `res-quantitative-fermi-back-envelope` to execute Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking for my current project."*
- *"Áp dụng skill `res-quantitative-fermi-back-envelope` (Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Order-of-Magnitude Precision: Aim for being within a factor of 2-3x (same power of 10) quickly, rather than false precision.
- Multiplicative Decomposition: Break an unknown into 3-6 independent factors where each factor is intuitive to bound.
- Error Cancellation: Use geometric means of low/high bounds so overestimates and underestimates tend to cancel out.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Quantity** | Exact metric to estimate (with units, geography, and time period, e.g., annual server cost, daily rides). |
| **Known Anchor Facts** | Any verified numbers already known (population, price, latency, conversion rate). |
| **Required Confidence** | Order-of-magnitude sanity check vs. tighter range for budget scoping. |
| **Claim to Audit (Optional)** | An external number or proposal being sanity-checked. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Target Quantity": "<Exact metric to estimate (with units, geography,>",
  "Known Anchor Facts": "<Any verified numbers already known (population, >",
  "Required Confidence": "<Order-of-magnitude sanity check vs. tighter rang>",
  "Claim to Audit (Optional)": "<An external number or proposal being sanity-chec>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Clarify Target Units and Scope
  - Lock down exact units (e.g., USD/year, requests/second, metric tons/day) and geographic/time boundaries.
  - Check if the question is a stock (point-in-time) or a flow (per-unit-time).

### Step 2: Write the Decomposition Equation
  - Express the target as a product/quotient of 3-6 simpler, observable sub-quantities.
  - Verify dimensional analysis: confirm that all intermediate units cancel cleanly into the target unit.

### Step 3: Bound Each Factor (Low / Base / High)
  - Assign a plausible Low and High bound (roughly 80% confidence interval) for each factor.
  - Compute the geometric mean sqrt(Low x High) as the Base estimate for each factor.

### Step 4: Compute Estimate and Sensitivity Range
  - Multiply the Base factors to get the central Fermi estimate, and compute plausible Low/High range.
  - Identify which 1-2 factors contribute the widest uncertainty.

### Step 5: Cross-Check via an Independent Path
  - Estimate the same quantity from a second angle (e.g., supply-side capacity vs. demand-side consumption).
  - Reconcile any >3x discrepancy or flag the audited external claim if it falls outside physical/economic bounds.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Geometric Mean Rule: For a factor bounded between Low and High, use Mid = sqrt(Low x High) (e.g., between 10 and 1,000, use 100, not 505).
- Dimensional Parity: Every equation must explicitly show units cancelling out to the target unit.
- Dual-Path Sanity Check: Always cross-check a demand-side estimate against a supply-side or budget-cap constraint.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Reporting fake precision (e.g., '$14,382,910') from rough back-of-the-envelope inputs.
- [!] Arithmetic errors with powers of 10 (confusing millions with billions or seconds with hours).
- [!] Forgetting units during multiplication, leading to answers off by 1,000x or 365x.

### Verification Checklist
- [ ] Explicit target definition and unit-verified decomposition formula.
- [ ] Factor table with Low, High, and Geometric-Mean Base values.
- [ ] Central estimate with plausible order-of-magnitude range.
- [ ] Independent cross-check calculation and sanity-check verdict.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-quantitative-fermi-back-envelope.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-quantitative-fermi-back-envelope` (Windows) or `~/.gemini/config/plugins/res-quantitative-fermi-back-envelope` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-quantitative-fermi-back-envelope/` into `.agents/skills/res-quantitative-fermi-back-envelope` or `.claude/skills/res-quantitative-fermi-back-envelope`.

### Repository Layout / Cấu trúc tệp
```text
res-quantitative-fermi-back-envelope/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-quantitative-fermi-back-envelope/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
