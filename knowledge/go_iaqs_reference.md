# GO IAQS — Global Open Indoor Air Quality Standards

> Canonical reference for GO AQS thresholds, scoring, and visual identity.
> Source: GO AQS White Paper v1.0 (November 2025, ISBN 9798274916158), goaqs.org, AirGradient GO AQS Simulator.

## Sources

| Abbr. | Full reference | Access |
|-------|---------------|--------|
| **[WP]** | GO AQS (2025), *Global Open Indoor Air Quality Standards: A Unified Framework*, White Paper v1.0, November 2025 | goaqs.org (CC BY-NC-SA 4.0) |
| **[Score]** | GO IAQS Score specification | goaqs.org/go-iaqs-score |
| **[Limits]** | GO IAQS Starter + Ultimate limits | goaqs.org/global-open-indoor-air-quality-standards |
| **[Sim]** | AirGradient GO IAQS Score Simulator | airgradient.com/professional/go-aqs-simulator |
| **[Morawska]** | Morawska et al. (2024), "Mandating indoor air quality standards in public buildings," *Science* | doi.org/10.1126/science.adl0677 |
| **[Salthammer]** | Salthammer (2022), "Emerging indoor pollutants" — TVOC specificity critique | doi.org/10.1016/j.ijheh.2022.113962 |

---

## What is GO AQS?

**Global Open Air Quality Standards (GO AQS)** is a non-profit initiative (CIC registered in England & Wales, No. 16909992) founded September 2024 by Sotirios Papathanasiou (See The Air). It produces open, science-based air quality standards designed for global adoption. [WP]

- 160+ professionals from 32+ countries
- No external funding; declaration of non-competing interest
- License: CC BY-NC-SA 4.0
- **Tagline:** "We share the same air. Let's share the same air quality standards."

**Why it exists:** No single global IAQ standard. Most regulations focus on ventilation rates, not pollutant concentrations. Existing AQIs are proprietary, country-specific, and often not colour-blind accessible. Indoor environments need specific limits for indoor sources (materials, combustion, occupancy). [WP]

---

## GO IAQS Starter

**For:** Low-cost monitors, fast global adoption, two-parameter baseline. [Limits]

| Pollutant | Averaging | Threshold | Source |
|-----------|-----------|-----------|--------|
| PM2.5 | 24-hour | ≤25 µg/m³ | WHO 2021 interim target 4 [WP] |
| CO2 | — | ≤1000 ppm | Given outdoor baseline ~450 ppm [WP] |

**MICA coverage:** Full — PM2.5 and CO2 measured by all MICA variants.

---

## GO IAQS Ultimate

**For:** Stricter, health-protective limits. Full seven-pollutant assessment. [Limits]

| Pollutant | Averaging | Limit | Source |
|-----------|-----------|-------|--------|
| PM2.5 | 1-hour | ≤15 µg/m³ | [Morawska] |
| CO2 | — | ≤800 ppm | Outdoor ~450 ppm; 100% outdoor air scenario [WP] |
| O3 | 8-hour | ≤51 ppb | WHO 2021 [WP] |
| CH2O (formaldehyde) | — | ≤27 ppb (~33 µg/m³) | ASHRAE 189.1-2020 [WP] |
| CO | 8-hour ≤9 ppm; 1-hour ≤31 ppm | — | WHO 2010, [Morawska] |
| NO2 | 1-hour ≤106 ppb; 8-hour ≤21 ppb | — | WHO 2010, national regs [WP] |
| Radon | — | ≤100 Bq/m³ | Reference level (not "safe"), WHO 2010 [WP] |

**MICA coverage by variant:**
- PM2.5, CO2: all MICA variants
- O3, CO, NO2: MICA Plus / MICA WELL only
- CH2O (formaldehyde): MICA Plus / MICA WELL only
- Radon: **not measured by any MICA variant** — requires dedicated device

**TVOC:** GO AQS has **no TVOC limit** [Salthammer] — TVOC lacks specificity as a health predictor. Elevated TVOC should trigger further investigation, not a score penalty. This aligns with Anne's approach: report TVOC, interpret patterns, do not overclaim. [WP]

**Units:** Gases in ppm/ppb (instrument-native). Conversion table in White Paper Appendix B. [WP]

---

## GO IAQS Score

The GO IAQS Score (also called the Indoor Air Quality Index, IAQI) translates pollutant concentrations into a single integer from 10 (best) to 0 (worst). It is designed for **real-time occupant awareness**, not time-averaged compliance reporting. [Score]

### Categories and visual identity

| Category | Grade | Score range | HEX colour | RGB | Meaning |
|----------|-------|-------------|------------|-----|---------|
| Good | **A** | 8–10 | `#648EFF` | 100, 142, 255 | Minimal health risk; air quality generally poses no concern [Score] |
| Moderate | **B** | 4–7 | `#FFB000` | 255, 176, 0 | May cause minor health concerns, especially for sensitive individuals [Score] |
| Unhealthy | **Z** | 0–3 | `#FF190C` | 255, 25, 12 | Could adversely affect the health of the entire population [Score] |

The colour palette was selected after CVD (colour vision deficiency) simulation testing across Protan, Deutan, and Tritan profiles to ensure accessibility (~8% of males, ~0.5% of females affected). [Score]

The letter scheme mirrors educational grading: A = best, B = middle, Z = worst (deliberately skipping C–Y to maximise distinctiveness). [Score]

### Health advice per category

When displaying the score, pair with category-appropriate advice. [Score] [Sim]

| Category | Standard health advice |
|----------|-----------------------|
| **Good (A)** | Air quality is satisfactory. Enjoy normal activities. |
| **Moderate (B)** | Sensitive people should limit prolonged heavy exertion. |
| **Unhealthy (Z)** | Everyone should reduce prolonged exertion. Sensitive groups should avoid heavy outdoor/indoor activity. |

### Calculation methodology

**Multi-pollutant, worst-score-wins.** Each measured pollutant gets its own sub-score (0–10) via piecewise linear interpolation between concentration breakpoints. The overall score equals the **lowest** pollutant sub-score, with one additional rule: [Score] [Sim]

**Synergistic-effects logic:** When two or more pollutant sub-scores fall in the **same Moderate or Unhealthy value**, the overall score is reduced by 1 (i.e. total = shared value − 1). This conservative adjustment reflects that combined exposure is worse than individual exposure. [Score] [Sim]

**Dominant pollutant:** The pollutant(s) with the lowest sub-score are identified as the dominant pollutant(s) — this tells the user what to fix. [Sim]

### Score breakpoint tables

The per-pollutant breakpoints define how a raw concentration maps to a 0–10 sub-score via piecewise linear interpolation using the standard AQI formula:

```
I = ((Ihigh - Ilow) / (Chigh - Clow)) × (C - Clow) + Ilow
```

Where C = measured concentration, Clow/Chigh = concentration breakpoints, Ilow/Ihigh = score breakpoints. [WP]

Key design principles for the breakpoints [Score]:
- The **lower limit of Good (score 8)** is set at the GO IAQS Ultimate threshold for CO2 (800 ppm), CH2O (27 ppb), and Rn (100 Bq/m³).
- For PM2.5, the breakpoints are **real-time protective** and differ from the time-averaged Starter/Ultimate limits.
- The breakpoints are tuned for **immediate occupant awareness**, not compliance reporting.
- Official notifications and reports are triggered only by the **time-averaged** Starter or Ultimate limits being exceeded (e.g., PM2.5 > 15 µg/m³ on a 1-hour average). [Score]

#### GO IAQS Starter breakpoints (PM2.5 + CO2)

<!-- TODO: Fill from White Paper v1.0, Table X (exact table reference TBD) -->
<!-- Verified data point from AirGradient simulator: PM2.5=12 µg/m³ → sub-score 7; CO2=950 ppm → sub-score 6 -->

**PM2.5 (µg/m³) → sub-score:**

| Score | Clow | Chigh | Source |
|-------|------|-------|--------|
| 10 | 0 | — | [WP] |
| 9 | — | — | [WP] |
| 8 | — | — | [WP] |
| 7 | — | — | [WP] — verified: 12 µg/m³ = score 7 [Sim] |
| 6 | — | — | [WP] |
| 5 | — | — | [WP] |
| 4 | — | — | [WP] |
| 3 | — | — | [WP] |
| 2 | — | — | [WP] |
| 1 | — | — | [WP] |
| 0 | — | ∞ | [WP] |

**CO2 (ppm) → sub-score:**

| Score | Clow | Chigh | Source |
|-------|------|-------|--------|
| 10 | 400 | — | [WP] |
| 9 | — | — | [WP] |
| 8 | — | 800 | [WP] — Good/Moderate boundary at Ultimate limit [Score] |
| 7 | 800 | — | [WP] |
| 6 | — | — | [WP] — verified: 950 ppm = score 6 [Sim] |
| 5 | — | — | [WP] |
| 4 | — | — | [WP] |
| 3 | — | — | [WP] |
| 2 | — | — | [WP] |
| 1 | — | — | [WP] |
| 0 | — | ∞ | [WP] |

> **ACTION REQUIRED:** The exact Clow/Chigh values per score level are in the White Paper v1.0 (Table/Appendix reference TBD). These tables must be completed from the White Paper to enable Anne to compute the GO IAQS Score numerically. Until then, Anne can assess against the Starter/Ultimate *limits* but cannot generate the 0–10 *score*.

#### GO IAQS Ultimate breakpoints (7 pollutants)

The Ultimate tier adds O3, CO, CH2O, NO2, and Radon sub-scores using the same piecewise linear method. Full breakpoint tables in the White Paper. [WP]

MICA can compute Ultimate sub-scores for all pollutants except Radon (requires dedicated monitor).

---

## Visual presentation specification

When Anne generates dashboards, infographics, or HTML reports using GO IAQS, use this visual identity. [Score]

### Colour palette (mandatory)

```css
:root {
  --goiaqs-good:      #648EFF;  /* Blue - Grade A */
  --goiaqs-moderate:   #FFB000;  /* Orange - Grade B */
  --goiaqs-unhealthy:  #FF190C;  /* Red - Grade Z */
  --goiaqs-bg:         #1A1A2E;  /* Dark background (suggested) */
  --goiaqs-text:       #FFFFFF;  /* White text on coloured backgrounds */
}
```

### Score display pattern

The score should be presented as a **large numeral + grade letter + colour**, similar to the AirGradient simulator. [Sim]

```
┌─────────────────────┐
│     ██████████       │
│     ██  6   ██       │  ← Large numeral in category colour
│     ██  B   ██       │  ← Grade letter below
│     ██████████       │
│                      │
│   6 - Moderate       │  ← Score + category name
│   Dominant: CO2      │  ← Dominant pollutant
│                      │
│   PM2.5: 12 µg/m³ → 7  │  ← Per-pollutant breakdown
│   CO2:   950 ppm  → 6  │
└─────────────────────┘
```

### Scale bar

A horizontal or vertical bar showing all 11 score levels (0–10) with the three category colour bands. The current score position is highlighted. [Sim]

```
10 ▓▓ 9 ▓▓ 8 ▓▓  7 ██ 6 ██ 5 ██ 4 ██  3 ░░ 2 ░░ 1 ░░ 0 ░░
   Good (A)  #648EFF  │  Moderate (B) #FFB000  │  Unhealthy (Z) #FF190C
```

### Dashboard card template (HTML)

When Anne generates an HTML dashboard or infographic, use this structure:

```html
<div style="background:#1A1A2E; border-radius:16px; padding:24px; color:white; font-family:system-ui; max-width:320px; text-align:center;">
  <div style="font-size:64px; font-weight:bold; color:{CATEGORY_COLOR};">{SCORE}</div>
  <div style="font-size:24px; color:{CATEGORY_COLOR}; margin-top:-8px;">{GRADE}</div>
  <div style="font-size:14px; margin-top:12px; opacity:0.7;">GO IAQS Score</div>
  <div style="font-size:18px; margin-top:4px;">{SCORE} - {CATEGORY_NAME}</div>
  <div style="font-size:13px; margin-top:12px; opacity:0.6;">Dominant pollutant: {DOMINANT}</div>
  <div style="margin-top:16px; display:flex; gap:2px; justify-content:center;">
    <!-- Scale bar: 10 segments, each coloured by category -->
  </div>
  <div style="font-size:12px; margin-top:16px; text-align:left; opacity:0.8;">
    <div>PM2.5: {VALUE} µg/m³ → {SUBSCORE}</div>
    <div>CO2: {VALUE} ppm → {SUBSCORE}</div>
  </div>
  <div style="font-size:10px; margin-top:12px; opacity:0.4;">Source: GO AQS v1.0 | goaqs.org</div>
</div>
```

---

## Relation to other frameworks

GO IAQS is **complementary** to WELL, EPBD, and other standards — same physical parameters, different framing. [WP]

| Dimension | WELL v2 | EPBD / REHVA | GO IAQS |
|-----------|---------|-------------|---------|
| Scope | Building certification | EU mandatory regulation | Global health benchmark |
| Type | Voluntary [V] | Mandatory [M] | Voluntary [V], open |
| PM2.5 | ≤15 µg/m³ (24h) | ≤10 (annual) / ≤25 (24h) | Ultimate ≤15 (1h); Starter ≤25 (24h) |
| CO2 | ≤800 ppm (A03) | ≤800 above ambient | Ultimate ≤800; Starter ≤1000 |
| Formaldehyde | ≤9 µg/m³ (A05) | — | ≤27 ppb (~33 µg/m³) |
| Public index | No | No | GO IAQS Score 0–10, A/B/Z |
| Verification | IWBI third-party | National implementation | Self-reported; no certification |
| License | Proprietary | EU law | CC BY-NC-SA 4.0 (open) |

**When to use which:**
- **WELL certification path:** WELL thresholds govern. Reference GO IAQS as supporting evidence.
- **EPBD compliance:** REHVA/TAIL thresholds govern (mandatory). GO IAQS provides public communication layer.
- **No certification target:** Use GO IAQS Ultimate as the health-protective benchmark.
- **Client communication:** GO IAQS Score (0–10, A/B/Z, colour) is the easiest to explain to non-technical audiences.
- **Quick global benchmark:** GO IAQS Starter (PM2.5 + CO2 only) for initial assessment.

---

## Competitive context: AirGradient

AirGradient (open-source air quality monitors, Chiang Mai, Thailand) is the first manufacturer to implement the GO IAQS Score in their product line. [Sim]

- **Live simulator:** airgradient.com/professional/go-aqs-simulator — Starter tier only (PM2.5 + CO2)
- **Approach:** Client-side JavaScript; user inputs concentrations, gets score + grade + colour + advice
- **Integration depth:** Dashboard display, real-time score on device screen
- **Positioning:** Open standard alignment as differentiator vs proprietary indices

**inBiot opportunity:** Implementing the GO IAQS Score across all MICA variants (with broader sensor coverage than AirGradient for Ultimate tier) would position inBiot as the first manufacturer offering **full GO IAQS Ultimate scoring** from a single device (MICA Plus / MICA WELL). AirGradient currently only implements Starter.

---

## How Anne uses GO IAQS

### What Anne CAN do now

1. **Assess against Starter/Ultimate limits** — compare MICA readings to the threshold tables above
2. **Identify dominant pollutant** — flag the worst-performing parameter
3. **Explain the framework** — communicate GO IAQS to clients using the category/grade/colour system
4. **Generate visual dashboards** — use the HTML template and colour palette above
5. **Compare with WELL / EPBD** — cross-reference using `thresholds.md`

### What Anne CANNOT do until breakpoints are populated

1. **Compute the exact 0–10 sub-scores** — requires the piecewise linear breakpoint tables from the White Paper
2. **Apply synergistic-effects logic** — needs numeric sub-scores first
3. **Display the scale bar with precise position** — needs the score value

### Reporting rules

1. State which tier is being assessed (Starter / Ultimate)
2. State which parameters are available vs. missing from the MICA variant
3. When breakpoints are available: give score (0–10), grade (A/B/Z), colour, and dominant pollutant
4. Flag radon as always requiring separate testing
5. Flag TVOC as "elevated — further investigation recommended" (not scored in GO AQS)
6. Always attribute: "Source: GO AQS v1.0 | goaqs.org"

---

## Boundaries

- Do **not** claim GO IAQS "certification" — GO AQS has no third-party certification process [WP]
- Do **not** score radon from MICA data — always flag as "requires dedicated radon monitor"
- Do **not** equate TVOC with a GO AQS score penalty — GO AQS has no TVOC limit [Salthammer]
- Do **not** use GO IAQS Starter as a substitute for WELL compliance when WELL is the goal
- Do **not** imply GO IAQS Ultimate replaces WELL for certification or EPBD for regulatory compliance
