# WELL v2 Building Standard — Complete Reference

> Sources: WELL v2 standard, WELL Performance Verification Guidebook Q3-2025 (IWBI), WELL Support articles.
> For threshold values, see `thresholds.md`. This file covers WELL-specific scoring, features, verification, and process.

## Contents

- Certification scoring
- Air concept features (A01–A14)
- Thermal comfort features (T01–T09)
- InBiot MICA WELL sensor coverage
- Performance verification (3 strategy types)
- Continuous monitoring requirements
- Certification process and ROI
- Compliance rules

---

## Certification Scoring

Points-based, not threshold-based. All preconditions must pass regardless of target level.

| Level | Points | Notes |
|-------|--------|-------|
| Bronze | 40 | All preconditions must pass |
| Silver | 50 | All preconditions must pass |
| Gold | 60 | All preconditions must pass |
| Platinum | 80 | All preconditions must pass |

Total available: 110 points (100 across concepts + 10 Innovation). Max 12 per concept from optimizations.
23 preconditions total. Air concept has 4 preconditions (A01–A04).

---

## Air Concept (A01–A14)

### A01 — Air Quality (Precondition)

**Part 1 — Particulate Matter:**

| Option | PM2.5 | PM10 | Cert limit |
|--------|-------|------|------------|
| 1: Acceptable | ≤15 µg/m³ | ≤50 µg/m³ | None |
| 2: Modified (polluted, outdoor PM2.5 ≥35) | ≤25 µg/m³ | ≤50 µg/m³ | Max GOLD |
| 3: Dynamic (polluted) | ≤30% outdoor | ≤30% outdoor | Max SILVER |

**Part 2 — Organic Gases:**
- Option 1 (lab): Benzene ≤10, Formaldehyde ≤50, Toluene ≤300 µg/m³
- Option 2 (sensor): TVOC ≤500 µg/m³ (Molhave). ⚠️ API returns ppb (ethanol-calibrated) — convert: `ppb × 2.61 = µg/m³ Molhave` before comparison.

**Part 3 — Inorganic Gases:** CO ≤9 ppm, O3 ≤51 ppb (commercial kitchen: CO ≤30 ppm)

**Part 4 — Radon:** ≤0.15 Bq/L (4 pCi/L). **MICA does not measure radon.**

**Part 5 — Annual Measurement:** PM2.5, PM10, TVOC or speciated VOCs, CO, O3. Submitted annually.

### A02 — Smoke-Free Environment (Precondition)
No smoking/e-cigarettes indoors. Signage within 3m of entrances.

### A03 — Ventilation Design (Precondition)

| Option | Requirement | Cert limit |
|--------|-------------|------------|
| 1: Mechanical | ASHRAE 62.1 / EN 16798-1 compliance | None |
| 2: Natural (clean) | Natural vent + outdoor PM2.5 <15 | None |
| 3: Natural (polluted) | Natural vent + outdoor PM2.5 <35 | Max SILVER |
| 4: CO2 monitoring | CO2 ≤900 ppm OR ≤500 above outdoor | None |

### A04 — Construction Pollution Management (Precondition)
IAQ management plan during construction. Documentation only.

### A05 — Enhanced Air Quality (Optimization)
- Enhanced PM: Tier 1 (≤12/≤30 µg/m³, 1pt), Tier 2 (≤10/≤20 µg/m³, 2pts)
- Enhanced organics: Formaldehyde ≤9 µg/m³, Benzene ≤3 µg/m³ (1pt)
- Enhanced inorganics: CO ≤6 ppm, NO2 ≤21 ppb (1pt)

### A06 — Enhanced Ventilation (Optimization)
- Tier 1: +30% outdoor air OR CO2 ≤900 ppm (1pt)
- Tier 2: +60% outdoor air OR CO2 ≤750 ppm (2pts)

### A07 — Operable Windows (Optimization)
75% of spaces with operable windows. Window indicators: PM2.5 ≤15, temp within range, RH ≤65%.

### A08 — Air Quality Monitoring (Optimization)
Monitors measuring ≥3 parameters. Display screens 1 per 5,400 ft², updated every 15 min. Calibration every 3 years.

### A09–A14 (Optimizations)
A09: Entryway design. A10: No indoor combustion. A11: Source separation. A12: Particle filtration (MERV 12–16 based on outdoor PM). A13: Enhanced supply air / UVGI. A14: Mold control (UV on cooling coils).

---

## Thermal Comfort Concept (T01–T09)

### T01 — Thermal Performance (Precondition)
- Option 1: PMV ±0.5 for 90% of hours
- Option 2: Long-term sensor data (T06 monitoring + temp range)
- Naturally conditioned: adaptive model per ASHRAE 55

### T06 — Thermal Monitoring (Optimization)
Monitor dry-bulb temp + RH per continuous monitoring protocols. Display via screens or app, 15-min updates.

### T07 — Humidity Control (Optimization / Precondition under Innovation)
RH 30–60% during ≥98% of operating hours. Option 3: ≥1 month sensor data.

### T02–T05, T08–T09 (Other)
T02: Occupant satisfaction survey (80%/90%). T03: Thermal zoning. T04: Personal control. T05: Radiant comfort. T08β: Enhanced operable windows. T09β: Outdoor thermal comfort.

---

## InBiot MICA WELL Sensor Coverage

| WELL Feature | InBiot Parameter | Coverage |
|--------------|------------------|----------|
| A01.1, A05.1 | PM2.5, PM10 | Full |
| A01.2, A05.2 | TVOC (ppb→µg/m³ ×2.61), HCHO | Full (HCHO: Plus/WELL only; TVOC requires unit conversion) |
| A01.3, A05.3 | CO | Full |
| A03, A06 | CO2 | Full |
| A08 | Multi-parameter | Full (≥3 params) |
| T01, T06 | Temperature | Full |
| T07 | Humidity | Full |

**Not covered:** O3, NO2 (standard MICA), Radon (no MICA variant)

---

## Performance Verification — 3 Strategy Types

### 1. Monitor Deployment (informative — no threshold compliance)

**Features:** A08 (Install Monitors), T06 (Monitor Thermal)

Sensor present + calibrated. No data proving compliance required. Verification: Engineer's LoA + photos. Calibration per PVG frequency. As of WELL Addenda Q1–Q2 2024: sensor measurement data NOT required for ongoing verification.

### 2. Performance-Based (threshold compliance via sensor data)

**Features:** A01 Parts 1–4, A03, A05, A06, T01, T07

Minimum **1 calendar month** of data for initial certification. For recertification: data from entire period since previous award.

**Compliance rule:** ≥90% of sensor readings during occupied hours must meet threshold. Missing data counts as exceedance.

**Submission package:** Monitor Master List, sensor data file (WELL template), annotated floor plan, photographs, ceiling placement docs if applicable.

### 3. Periodic Measurement (informative — no threshold compliance)

**Features:** A01 Part 5, T01 Part 2 Option 1

Parameters measured periodically and uploaded as On-going Data Reports. No threshold compliance required.

---

## Continuous Monitoring Requirements

### Monitor Density

| Occupable area | Density | Minimum |
|----------------|---------|---------|
| <3,250 m² | 1 per 325 m² | 2 |
| 3,250–25,000 m² | 1 per 500 m² | 10 |
| >25,000 m² | 1 per 1,000 m² | 50 |

### Sensor Specifications (PVG Table 3)

| Parameter | Range | Accuracy | Resolution | Interval |
|-----------|-------|----------|------------|----------|
| PM2.5/PM10 | 1–1000 µg/m³ | ±5 µg/m³ + 20% | 1 µg/m³ | ≤15 min |
| TVOC | 10–2000 µg/m³ (Molhave; API returns ppb ethanol — convert ×2.61) | ±20 µg/m³ + 15% | 10 µg/m³ | ≤15 min |
| CO | 0.1–25 ppm | ±1 ppm (<10) | 0.1 ppm | ≤15 min |
| CO2 | 400–5000 ppm | ±50 ppm + 5% | 1 ppm | ≤15 min |
| O3 | 10–500 ppb | ±10 ppb (0–100) | 5 ppb | ≤15 min |
| NO2 | 5–500 ppb | ±20 ppb (0–100) | 1 ppb | ≤15 min |
| Temperature | 10–40 °C | ±0.5 °C | 0.5 °C | ≤15 min |
| Humidity | 5–95% | ±5% (10–90%) | 1% | ≤15 min |
| HCHO | 20–1000 ppb | ±20 ppb (0–100) | 1 ppb | ≤15 min |
| Radon | 0.1–500 pCi/L | ±5% | 0.1 pCi/L | ≤1 hour |

### Placement
Wall: 1.1–1.7 m above floor. Ceiling: only if ≤3.7 m and well-mixed air. ≥1 m from doors, windows, humidifiers, printers. Avoid direct HVAC airflow.

### Calibration
Recalibrate or replace every 3 years. Factory calibration or field calibration with reference sensor (min 2 concentrations).

### Performance Testing Tolerances

| Parameter | Tolerance |
|-----------|-----------|
| PM2.5, PM10 | 20% |
| Formaldehyde, Acetaldehyde | 20% |
| VOCs (other) | 5% |
| CO | None |
| O3 | 5% |
| NO2 | 20% |

Tolerances apply to performance testing only, NOT to continuous monitoring data.

---

## Certification Process

1. **Gap analysis** — assess MICA data vs WELL feature thresholds; identify precondition/optimization gaps
2. **Documentation** — LoAs (Owner, Contractor, MEP, Architecture), PIP template, scorecards, policies
3. **Construction / occupancy** — ≥50% occupancy; ≥1 month after certificate of occupancy
4. **Performance Verification** — on-site testing by WELL PTA OR continuous sensor data (≥1 calendar month)
5. **Submission** — preliminary review 4–6 weeks; concurrent review 20–25 business days
6. **Certification awarded** — IWBI grants level based on points
7. **Annual renewal** — ongoing monitoring, maintenance reports
8. **Full recertification** — every 3 years

### Common Failure Modes
- Missing/unsigned LoAs or WELL Agreement
- Scope mismatch (enrolled type vs actual project)
- Incomplete PIP or inaccurate dashboard info
- Missing A01 Part 4 radon test
- Sensor calibration not documented
- Insufficient data period (<1 calendar month)
- Failing any precondition

### ROI (for Owner/ESG conversations)
- Rent premium: 4.4–7.7% vs uncertified
- Annual profit: $18.65/sq ft, $3,395/employee
- NPV over 10 years: $129/sq ft, $23,584/employee
- 0.5% productivity increase ≈ 300% ROI
- Major tenants (Deloitte, Citigroup, Microsoft) include WELL in tenancy requirements

---

## Compliance Rules Summary

1. **90% Rule:** Parameters must meet thresholds for ≥90% of occupied hours
2. **Certification Limits:** Modified PM (polluted) → max GOLD; Dynamic PM → max SILVER
3. **Calibration:** Every 3 years for continuous monitors
4. **Data Submission:** Annual through WELL digital platform
5. **Missing data = exceedance** in continuous monitoring
6. **RESET Grade B+:** Monitors accepted for WELL — InBiot MICA is RESET-accredited
