# GO IAQS — Global Open Indoor Air Quality Standards

> Canonical reference for GO AQS thresholds, scoring, and visual identity.
> Source: GO AQS White Paper v1.0 (November 2025, ISBN 9798274916158), goaqs.org.

## Sources

| Abbr. | Full reference | Access |
|-------|---------------|--------|
| **[WP]** | GO AQS (2025), *Global Open Indoor Air Quality Standards: A Unified Framework*, White Paper v1.0, November 2025 | goaqs.org (CC BY-NC-SA 4.0) |
| **[Score]** | GO IAQS Score specification | goaqs.org/go-iaqs-score |
| **[Limits]** | GO IAQS Starter + Ultimate limits | goaqs.org/global-open-indoor-air-quality-standards |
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

When displaying the score, pair with category-appropriate advice. [Score]

| Category | Standard health advice |
|----------|-----------------------|
| **Good (A)** | Air quality is satisfactory. Enjoy normal activities. |
| **Moderate (B)** | Sensitive people should limit prolonged heavy exertion. |
| **Unhealthy (Z)** | Everyone should reduce prolonged exertion. Sensitive groups should avoid heavy outdoor/indoor activity. |

### Calculation methodology

**Step 1 — Per-pollutant sub-score.** Each measured pollutant gets its own sub-score (0–10) via inverted piecewise linear interpolation. The formula produces an integer: higher concentration → lower score. [WP]

```
I = round( Ihigh − ((Ihigh − Ilow) / (Chigh − Clow)) × (C − Clow) )
```

Where: C = measured concentration, Clow/Chigh = concentration band boundaries, Ihigh/Ilow = score band boundaries. If C < Clow of the best band, I = 10. If C > Chigh of the worst band, I = 0. [WP]

**Step 2 — Overall score = worst sub-score.** The lowest pollutant sub-score becomes the overall GO IAQS Score. [Score]

**Step 3 — Synergistic-effects logic.** When all available pollutant sub-scores that fall in the Moderate or Unhealthy range share the **same integer value**, the overall score is reduced by 1 (total = shared value − 1). This conservative adjustment reflects that combined exposure is worse than individual exposure. [WP] [Score]

**Step 4 — Dominant pollutant.** The pollutant(s) with the lowest sub-score are reported as the dominant pollutant(s) — this tells the user what to fix. [Score]

### Score breakpoint tables

Source: White Paper v1.0, Appendix A (pp. 79) and Appendix D (pp. 82–83). [WP]

#### Concentration bands per pollutant

| Pollutant | Unit | Good (A) | Moderate (B) | Unhealthy (Z) | Source |
|-----------|------|----------|-------------|---------------|--------|
| **PM2.5** | µg/m³ | 0 – 10 | 11 – 25 | 26 – 100 | [WP] Aligned with TAIL [Score] |
| **CO2** | ppm | 450 – 800 | 801 – 1400 | 1401 – 5000 | [WP] Good boundary = Ultimate limit [Score] |
| **CO** | ppm | 0 – 1.7 | 1.8 – 9.0 | 9.1 – 31 | [WP] Good boundary = HK Excellent Class [WP] |
| **CH2O** | ppb | 0 – 27 | 28 – 100 | 101 – 500 | [WP] Good boundary = Ultimate limit [Score] |
| **O3** | ppb | 0 – 25 | 26 – 100 | 101 – 300 | [WP] Precautionary ~½ of WHO 8h [WP] |
| **NO2** | ppb | 0 – 21 | 22 – 100 | 101 – 250 | [WP] WHO 8h TWA + HK Excellent [WP] |
| **Radon** | Bq/m³ | 0 – 100 | 101 – 150 | 151 – 300 | [WP] Good boundary = Ultimate limit [Score] |

#### Score bands (index scale)

| Category | Grade | Score range (Ihigh – Ilow) | Source |
|----------|-------|---------------------------|--------|
| Good | A | 10 – 8 | [WP] |
| Moderate | B | 7 – 4 | [WP] |
| Unhealthy | Z | 3 – 0 | [WP] |

#### Worked calculation example

**Given:** PM2.5 = 12 µg/m³, CO2 = 950 ppm (Starter tier, 2 pollutants)

**PM2.5 sub-score:** 12 falls in Moderate band (11–25). Ihigh=7, Ilow=4, Clow=11, Chigh=25.
`I = round(7 − ((7−4)/(25−11)) × (12−11)) = round(7 − 0.214) = round(6.786) = 7`

**CO2 sub-score:** 950 falls in Moderate band (801–1400). Ihigh=7, Ilow=4, Clow=801, Chigh=1400.
`I = round(7 − ((7−4)/(1400−801)) × (950−801)) = round(7 − 0.746) = round(6.254) = 6`

**Overall:** worst = min(7, 6) = **6**. Sub-scores differ (7 ≠ 6), so no synergistic reduction.
**Result:** Score **6**, Grade **B** (Moderate), Colour `#FFB000`, Dominant pollutant: **CO2**.

Verified against the GO AQS Score specification with identical inputs. [Score]

#### MICA sensor coverage for GO IAQS

| Pollutant | MICA Mini | MICA | MICA Plus | MICA WELL |
|-----------|-----------|------|-----------|-----------|
| PM2.5 | yes | yes | yes | yes |
| CO2 | yes | yes | yes | yes |
| CO | — | — | yes | yes |
| CH2O | — | — | yes | yes |
| O3 | — | — | yes | yes |
| NO2 | — | — | yes | yes |
| Radon | — | — | — | — |

- **Starter tier (PM2.5 + CO2):** calculable from any MICA variant.
- **Ultimate tier (7 pollutants):** calculable from MICA Plus / MICA WELL for 6 of 7 pollutants. Radon always requires a dedicated monitor.

#### Key design decisions for breakpoints [WP] [Score]

- The **Good boundary** for CO2 (800 ppm), CH2O (27 ppb), and Radon (100 Bq/m³) matches the GO IAQS Ultimate threshold.
- For **PM2.5**, the Good boundary (10 µg/m³) aligns with the TAIL scheme, not the WHO annual guideline of 5 µg/m³. This was a deliberate consensus decision to be protective yet achievable for real-time scoring.
- For **O3**, the Good boundary (25 ppb) is approximately half the WHO 8h guideline (51 ppb), reflecting the precautionary principle for continuous indoor exposure.
- For **CO**, the Good boundary (1.7 ppm) comes from the Hong Kong "Excellent Class" benchmark, far below the WHO 8h limit (9 ppm).
- Breakpoints are tuned for **real-time occupant awareness**, not compliance reporting. Official GO IAQS notifications use the time-averaged Starter/Ultimate limits (e.g., PM2.5 > 15 µg/m³ on 1h average).

---

## Score vs Limits — two different instruments

The GO IAQS framework defines two separate tools that cover the same pollutants but serve different purposes:

**GO IAQS Score** = instantaneous index (0–10, A/B/Z) for real-time occupant awareness. Takes the current sensor readings, interpolates per-pollutant sub-scores against breakpoint bands, picks the worst, applies synergistic reduction. No averaging periods, no time windows. Computed by `calculate_go_iaqs_score`.

**GO IAQS Limits** = time-averaged compliance thresholds. Different per tier (Starter vs Ultimate). Some are standing thresholds (CO2, CH2O, Radon — the current value must not exceed the limit), others require rolling averages over specific periods (PM2.5 24h or 1h, O3 8h, CO 8h/1h, NO2 8h/1h). Computed by `check_go_iaqs_compliance`.

A building can show a Moderate Score (6) during a crowded afternoon meeting but still pass the 24-hour PM2.5 Starter limit because nighttime readings bring the average down. Conversely, a building with a Good Score (9) right now could be failing the 8-hour O3 limit because the morning had sustained ozone ingress. The Score tells occupants what to do right now; the Limits tell building managers whether they're meeting the standard over time.

### Compliance limits reference

| Pollutant | Starter Limit | Starter Avg. | Ultimate Limit | Ultimate Avg. | Source |
|-----------|--------------|--------------|----------------|---------------|--------|
| PM2.5 | ≤25 µg/m³ | 24h | ≤15 µg/m³ | 1h | WHO 2021 IT-4 / [Morawska] |
| CO2 | ≤1000 ppm | — | ≤800 ppm | — | Outdoor baseline ~450 ppm [WP] |
| O3 | — | — | ≤51 ppb | 8h | WHO 2021 [WP] |
| CH2O | — | — | ≤27 ppb | — | ASHRAE 189.1-2020 [WP] |
| CO | — | — | ≤9 ppm / ≤31 ppm | 8h / 1h | WHO 2010, [Morawska] |
| NO2 | — | — | ≤21 ppb / ≤106 ppb | 8h / 1h | WHO 2010, national regs [WP] |
| Radon | — | — | ≤100 Bq/m³ | — | Reference level, WHO 2010 [WP] |

"Avg." = the averaging period the limit requires. "—" = standing threshold (no averaging, compare directly).

CO and NO2 have **dual limits**: one for sustained exposure (8h, stricter) and one for acute peaks (1h, more lenient). Both must be satisfied.

---

## Visual presentation specification

When Anne generates dashboards, infographics, or HTML reports using GO IAQS, follow the **GO AQS Score visual specification** (CC BY-SA 4.0). [Score] This light-theme, card-based layout is the official GO IAQS visual language.

### Colour palette (mandatory)

```css
:root {
  --goiaqs-good:       #648EFF;  /* Blue - Grade A */
  --goiaqs-moderate:    #FFB000;  /* Orange - Grade B */
  --goiaqs-unhealthy:   #FF190C;  /* Red - Grade Z */
  --good-light:         #d8e2ff;  /* Pastel blue (gauge outer) */
  --moderate-light:     #ffecbd;  /* Pastel orange (gauge outer) */
  --unhealthy-light:    #ffd3d0;  /* Pastel red (gauge outer) */
  --bg:                 #f0f2f5;  /* Light page background */
  --card:               #fff;     /* White card backgrounds */
  --navy:               #234c84;  /* GO IAQS brand navy for titles/labels */
}
```

### Design language

- **Light background, white cards** with subtle borders (2px, ~10% opacity) and 22px border-radius
- **Sans-serif system font stack** (ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto)
- **Navy blue** (`#234c84`) for headings and gauge accents
- **Category colour** for score numerals, gauge needle, and detail card top borders
- Attribution to GO AQS v1.0 (goaqs.org) and inBiot in footer
- **Header hierarchy:** Compact title (22px, weight 800, navy `#234c84`) → Metadata line (12px, muted grey: "Assessment by Anne, WELL AP • GO AQS v1.0") → **Device identity card** (white card, 2-column grid): left column shows device name (24px, weight 800, dark text), building (15px, weight 600, navy), and location with coordinates (13px, dim text); right column shows sensor model (12px uppercase muted), timestamp (13px, weight 700), and online status with pulsing green dot. The device card is the primary identity panel — critical for multi-device facilities — and must feel like a live monitoring element, not static metadata.

**Typography scale (minimum sizes for dashboard readability):**

| Element | Min size | Notes |
|---------|----------|-------|
| Uppercase labels (table headers, metric labels, tier labels) | 12px | Dashboard context needs legibility |
| Body text (tables, notes) | 14px | Base readable size |
| Score values in pollutant table | 1.15rem | Slightly larger than body to draw the eye |
| Legend, badges, secondary labels | 13–14px | |
| Composite indicator level text | 13px | |
| Display elements (big scores, gauge title, headings) | No change | Already sized appropriately |

The hierarchy stays the same — labels < body < scores < display — just ensure nothing drops below 12px.

### Required widgets (side by side)

**1. Status widget** — The signature GO IAQS element [Score]:
- Horizontal rounded scale bar with gradient: Good → Moderate → Unhealthy (left to right, 10→0)
- Numbers 10–0 displayed in bold dark text (1.3rem) inside the bar
- Floating oval marker at current score position — creates a "zoom" effect where the score number appears magnified/popping out of the bar
- Below the bar: two-column layout with "Currently" + **exact date and time from sensor reading** (left) and score headline + advice + dominant pollutant (right). Always show the precise timestamp (e.g., "Mar 30, 2026 / 9:42 AM CET"), never vague labels like "Morning" or "Afternoon".
- Score marker position: `left = ((10 - score + 0.5) / 11) × 100%`

**Score marker CSS (mandatory):**

```css
.scale-marker {
  position: absolute;
  top: 50%;
  transform: translateX(-50%) translateY(-38%);
  display: inline-flex;
  flex-direction: column;
  align-items: center;
}
.scale-marker-score {
  width: 44px;
  height: 62px;
  border-radius: 22px;
  background: var(--aqs-color);
  color: #111;
  font-size: 1.85rem;
  font-weight: 800;
  border: 2px solid rgb(0 0 0 / 0.3);
  box-shadow: 0 2px 8px rgb(0 0 0 / 0.25);
}
.scale-marker-letter {
  width: 36px;
  height: 26px;
  margin-top: -10px;
  padding-top: 6px;
  border-radius: 0 0 14px 14px;
  background: #141414;
  color: #fff;
  font-size: 0.85rem;
  font-weight: 800;
  border: 2px solid rgb(0 0 0 / 0.3);
  border-top: 0;
}
```

**Dynamic colour:** `--aqs-color` must be set at runtime based on overall score: 8–10 → `#648EFF`, 4–7 → `#FFB000`, 0–3 → `#FF190C`. This same variable drives the marker oval, gauge needle area, detail card top border, and score numerals throughout.

**Design rationale:** The oval is centred on the scale bar (half above, half below), matching the official GO IAQS widget. The grade letter capsule merges with the oval via negative margin — they read as a single continuous shape. The marker font (1.85rem) is larger than bar numbers (1.3rem) to reinforce the zoom metaphor. The colour matches the bar zone at that position, making the marker feel like a natural extension rather than a separate overlay.

**2. Gauge widget** — Semi-circular gauge [Score]:
- Three arc sections: Good (left), Moderate (center), Unhealthy (right)
- Outer ring in pastel/lighter colour variants, inner filled arcs in vibrant colours
- Needle pointing to current score position, navy blue centre bullseye
- Curved text labels: "GOOD", "MODERATE", "UNHEALTHY" on outer arcs
- "GO IAQS **SCORE**" title + "{score} - {category}" below the gauge
- Needle angle computed via piecewise mapping (see `getGaugeNeedlePoint()` in GO AQS Score spec)

### Details card

Below the widgets, a pollutant detail card. The score, grade, and category are already prominently displayed in the Status Widget and Gauge Widget above — do **not** repeat them here.

- Top border in category colour (blue/orange/red)
- Tier label: "GO AQS Starter" or "GO AQS Ultimate — N of 7 Pollutants Measured". Style as a **section heading** (14px, weight 700, navy `#234c84`, uppercase, left-aligned) — same format as all other dashboard section titles for consistency.
- **Compact pollutant table** with three columns: Pollutant | Value | Score. One row per pollutant (7 for Ultimate, 2 for Starter), plus a greyed-out row for Radon ("Not measured / —")
- **Narrative note block** below the table. Anne writes 2–3 sentences of natural prose (not bullets or structured data) interpreting the GO IAQS results for this specific reading: overall category and how many pollutants are in each band, which pollutant is dominant and how close to a band boundary, Starter/Ultimate compliance status, radon note if not measured. Styled as a light-blue rounded box: `background: #f0f4ff; border: 1px solid #c7d7ff; border-radius: 12px; padding: 12px 16px; font-size: 14px; color: #5d5d5d; line-height: 1.6`. This mirrors the thermal note block (pink/amber tones) but in blue to match GO IAQS colour identity.

### InBiot extensions (below GO IAQS section)

After the official GO IAQS widgets, add inBiot-specific sections:
- **Thermal & Comfort** (if applicable): temperature, humidity, thermal comfort index, WELL-specific exceedances. Red top border, pink note background. Title is just "Thermal & Comfort" — no "Beyond GO IAQS" prefix; the visual separation between cards already makes the domain boundary clear.
- **Composite indicator cards**: IAQ Index, Ventilation Efficiency, Virus Resistance, Thermal Comfort — each in a white card with score numeral coloured by performance.

### Logo and branding

Include the **inBiot logo** at the top of every dashboard:
```
https://cdn.prod.website-files.com/62cd3926b5783244d0a104e3/62cd3926b5783225d6a10507_Frame.svg
```
Width ~160px, centred above the title. The dashboard is an inBiot product using the GO AQS open standard.

### Attribution

Footer must credit the standard, not any third-party implementation:
- "Standard: GO AQS v1.0 | goaqs.org (CC BY-SA 4.0)"
- "Data: InBiot MICA sensor"
- Link inBiot: inbiot.es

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

## inBiot positioning (internal)

> This section is for Anne's internal reasoning. Do not cite competitor names or products in client-facing outputs.

**inBiot advantage:** MICA Plus / MICA WELL measure 6 of 7 GO IAQS Ultimate pollutants from a single device. Most competing monitors only cover Starter tier (PM2.5 + CO2). This makes inBiot the natural platform for full GO IAQS Ultimate scoring.

**inBiot current breakpoints vs GO IAQS** (from White Paper Appendix D) [WP]:

| Pollutant | inBiot current | GO IAQS | Delta |
|-----------|---------------|---------|-------|
| PM2.5 | 0–12 / 12–35 / 35+ | 0–10 / 11–25 / 26–100 | GO IAQS slightly stricter Good boundary (10 vs 12) |
| CO2 | 400–800 / 800–1500 / 1500+ | 450–800 / 801–1400 / 1401–5000 | Very similar Good; GO IAQS tighter Moderate ceiling |
| CO | 0–9 / 9–25 / 25+ | 0–1.7 / 1.8–9 / 9.1–31 | GO IAQS **much stricter** Good boundary (1.7 vs 9) |
| CH2O | 0–57 / 57–97 / 97+ ppb | 0–27 / 28–100 / 101–500 | GO IAQS stricter Good (27 vs 57 ppb) |
| O3 | 0–51 / 51–122 / 122+ ppb | 0–25 / 26–100 / 101–300 | GO IAQS stricter Good (25 vs 51 ppb) |

Adopting GO IAQS breakpoints would make inBiot's indices more protective, particularly for CO, CH2O, and O3.

---

## How Anne uses GO IAQS

### What Anne CAN do

1. **Compute the full GO IAQS Score** — apply the inverted piecewise linear formula using the breakpoint tables above
2. **Identify dominant pollutant** — report which pollutant drives the worst sub-score
3. **Apply synergistic-effects logic** — detect when all sub-scores in Moderate/Unhealthy share the same value and reduce by 1
4. **Assess against Starter/Ultimate limits** — compare MICA readings to the time-averaged compliance thresholds
5. **Explain the framework** — communicate GO IAQS to clients using the category/grade/colour system
6. **Generate visual dashboards** — read `@knowledge/templates/go-iaqs-dashboard.html`, replace all `{{PLACEHOLDER}}` tokens with computed data (see token reference in template header). Do **not** modify CSS, SVG paths, or JS — only substitute data tokens and write prose for narrative blocks (`{{GOIAQS_NARRATIVE}}`, `{{THERMAL_NARRATIVE}}`). Block token patterns (pollutant rows, thermal metrics, params rows, composite cards) are documented in the template header.
7. **Compare with WELL / EPBD** — cross-reference using `thresholds.md`
8. **Check compliance against Starter/Ultimate limits** — call `check_go_iaqs_compliance` to get 24-hour time series with rolling averages at the correct periods (24h, 8h, 1h, or threshold). Use this for dashboard compliance charts — replaces the old static multi-framework table. The tool returns chart-ready data; Anne substitutes it into template tokens without computing averages herself.

### Reporting rules

1. State which tier is being assessed (Starter / Ultimate)
2. State which parameters are available vs. missing from the MICA variant
3. When breakpoints are available: give score (0–10), grade (A/B/Z), category, health advice, and dominant pollutant
4. Flag radon as always requiring separate testing
5. Flag TVOC as "elevated — further investigation recommended" (not scored in GO AQS)
6. Always attribute: "Source: GO AQS v1.0 | goaqs.org"
7. When generating dashboards, call `check_go_iaqs_compliance` for the compliance time series charts. The tool returns hourly rolling averages and limit comparisons — inject them into the template's `{{COMPLIANCE_STARTER_DATA}}` and `{{COMPLIANCE_ULTIMATE_DATA}}` tokens as JSON. Do not compute rolling averages manually.

---

## Boundaries

- Do **not** claim GO IAQS "certification" — GO AQS has no third-party certification process [WP]
- Do **not** score radon from MICA data — always flag as "requires dedicated radon monitor"
- Do **not** equate TVOC with a GO AQS score penalty — GO AQS has no TVOC limit [Salthammer]
- Do **not** use GO IAQS Starter as a substitute for WELL compliance when WELL is the goal
- Do **not** imply GO IAQS Ultimate replaces WELL for certification or EPBD for regulatory compliance
