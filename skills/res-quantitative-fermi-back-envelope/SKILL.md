---
name: res-quantitative-fermi-back-envelope
description: >-
  Use when: Sanity-checking a suspiciously large market claim, compute cost, infrastructure budget, or operational capacity number. Produces fast, transparent order-of-magnitude Fermi estimates by decomposing unknown quantities into bounded multiplicative factors and sanity-checking claims against physical or economic limits. Produces: Explicit target definition and unit-verified decomposition formula. | Kích hoạt khi cần: Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu - Thực hiện phép ước lượng bậc độ lớn Fermi nhanh gọn và minh bạch bằng cách tách đại lượng chưa biết thành các thừa số có biên độ và đối chiếu với giới hạn vật lý, kinh tế..
---

# Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking (Ước lượng Fermi nhanh kiểm tra tính hợp lý của số liệu)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-quantitative-fermi-back-envelope`
> **VI Summary:** Thực hiện phép ước lượng bậc độ lớn Fermi nhanh gọn và minh bạch bằng cách tách đại lượng chưa biết thành các thừa số có biên độ và đối chiếu với giới hạn vật lý, kinh tế.

## 1. When to Use / Khi nào kích hoạt
- Sanity-checking a suspiciously large market claim, compute cost, infrastructure budget, or operational capacity number.
- Estimating an unknown quantity during early product scoping when exact data is unavailable.
- Preparing for quantitative product, consulting, or engineering interviews.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Order-of-Magnitude Precision: Aim for being within a factor of 2-3x (same power of 10) quickly, rather than false precision.
- Multiplicative Decomposition: Break an unknown into 3-6 independent factors where each factor is intuitive to bound.
- Error Cancellation: Use geometric means of low/high bounds so overestimates and underestimates tend to cancel out.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Quantity** | Exact metric to estimate (with units, geography, and time period, e.g., annual server cost, daily rides). |
| **Known Anchor Facts** | Any verified numbers already known (population, price, latency, conversion rate). |
| **Required Confidence** | Order-of-magnitude sanity check vs. tighter range for budget scoping. |
| **Claim to Audit (Optional)** | An external number or proposal being sanity-checked. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Geometric Mean Rule: For a factor bounded between Low and High, use Mid = sqrt(Low x High) (e.g., between 10 and 1,000, use 100, not 505).
- Dimensional Parity: Every equation must explicitly show units cancelling out to the target unit.
- Dual-Path Sanity Check: Always cross-check a demand-side estimate against a supply-side or budget-cap constraint.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Reporting fake precision (e.g., '$14,382,910') from rough back-of-the-envelope inputs.
- [!] Arithmetic errors with powers of 10 (confusing millions with billions or seconds with hours).
- [!] Forgetting units during multiplication, leading to answers off by 1,000x or 365x.

### Verification Checklist
- [ ] Explicit target definition and unit-verified decomposition formula.
- [ ] Factor table with Low, High, and Geometric-Mean Base values.
- [ ] Central estimate with plausible order-of-magnitude range.
- [ ] Independent cross-check calculation and sanity-check verdict.
