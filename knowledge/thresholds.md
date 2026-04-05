# Unified IAQ Thresholds — All Frameworks

> Canonical source for all threshold values Anne uses. CSO-reviewable.
> When multiple standards apply, the **strictest limit** governs unless the consultant specifies otherwise.

## Sources

Every value in this file traces to one of these documents. When citing a threshold to a consultant or client, reference the source abbreviation in brackets.

| Abbr. | Full reference | Access |
|-------|---------------|--------|
| **[WELL]** | WELL Building Standard v2 (IWBI, current) | wellcertified.com/well-v2 |
| **[EPBD]** | Directive (EU) 2024/1275 — Energy Performance of Buildings (recast) | eur-lex.europa.eu (L:2024/1275) |
| **[REHVA]** | REHVA / Eurovent / Nordic Ventilation Group, Model IEQ Regulation (Jan 2025) | rehva.eu |
| **[TAIL]** | Wargocki et al. (2021) "TAIL, a new scheme for rating IEQ," Energy & Buildings 244:111029 | doi.org/10.1016/j.enbuild.2021.111029 |
| **[GO IAQS]** | Global Open Indoor Air Quality Standards v1.0 (Nov 2025), ISBN 9798274916158 | goaqs.org |
| **[WHO-I]** | WHO Guidelines for Indoor Air Quality: Selected Pollutants (2010) | who.int (ISBN 978-92-890-0213-4) |
| **[WHO-A]** | WHO Global Air Quality Guidelines (2021) — ambient + indoor reference | who.int |
| **[ASHRAE-V]** | ASHRAE 62.1-2022 — Ventilation for Acceptable Indoor Air Quality | ashrae.org |
| **[ASHRAE-T]** | ASHRAE 55-2020 — Thermal Environmental Conditions for Human Occupancy | ashrae.org |
| **[EN16798]** | EN 16798-1:2019 — Energy performance of buildings, ventilation, IEQ parameters | CEN |
| **[ISO7730]** | ISO 7730:2005 — Ergonomics of the thermal environment (PMV/PPD) | iso.org |
| **[Lagoudas]** | Lagoudas et al. (2026) "Integrating health and IAQ into European building policy," Building & Environment 296:114508 | doi.org/10.1016/j.buildenv.2026.114508 |
| **[Allen]** | Allen et al. (2016) "Associations of cognitive function scores with CO2, ventilation, and VOC exposures," EHP 124(6):805–812 | doi.org/10.1289/ehp.1510037 |
| **[Harvard CogFx]** | Harvard T.H. Chan School of Public Health, COGfx Study | healthybuildings.hsph.harvard.edu |
| **[Salthammer]** | Salthammer (2022) "Emerging indoor pollutants" — TVOC specificity critique | doi.org/10.1016/j.ijheh.2022.113962 |
| **[EPA-WF]** | US EPA Wildfire Smoke Guide for Public Health Officials (2019, updated 2024) | epa.gov |
| **[ASHRAE-WF]** | ASHRAE Guideline 44-2024 — Protecting Building Occupants from Smoke During Wildfire Events | ashrae.org |

## Contents

- Indoor parameter thresholds (multi-framework)
- Monitoring tier (continuous vs inspection)
- Outdoor / ambient standards (context only)
- Thermal and comfort metrics
- Health and cognitive effects (evidence-based)
- CO2 threshold clarifications
- Application rules

---

## Indoor Parameter Thresholds

Frameworks marked **[M]** are mandatory (EU law); **[V]** are voluntary certifications or guidelines.

| Parameter | Unit | WELL v2 [V] | EPBD / REHVA [M] | TAIL [V] | GO IAQS Ult. [V] | WHO Indoor [V] | ASHRAE [V] |
|-----------|------|-------------|-------------------|----------|-------------------|----------------|------------|
| **CO2** | ppm | ≤800 (A03) [WELL] | ≤800 above ambient [REHVA] [Lagoudas] | ≤550 / ≤800 / ≤1350 (G/Y/O) [TAIL] | ≤800 [GO IAQS] | — | ≤1000 [ASHRAE-V] |
| **PM2.5** | µg/m³ | ≤15 (24h) / ≤8 (annual) [WELL] | ≤10 (annual) / ≤25 (24h) [REHVA] [Lagoudas] | <5 / ≥5 / ≥15 (G/Y/R) [TAIL] | ≤15 (1h) [GO IAQS] | ≤10 (annual) / ≤15 (24h) [WHO-A] | — |
| **PM10** | µg/m³ | ≤45 (24h) / ≤20 (annual) [WELL] | — | — | — | ≤20 (annual) / ≤45 (24h) [WHO-A] | — |
| **TVOC** | µg/m³ (Molhave) ⚠️ | ≤500 [WELL] | — | — | **No limit** [GO IAQS] | ≤300 (recommended) [WHO-I] | ≤500 (ISO 16000-29) |
| **Formaldehyde** | µg/m³ | ≤9 (A05) [WELL] | — | — | ≤33 (~27 ppb) [GO IAQS] | ≤100 (30 min) [WHO-I] | ≤9 (ISO 16000-3) |
| **CO** | ppm | ≤9 (8h) [WELL] | — | — | ≤9 (8h) / ≤31 (1h) [GO IAQS] | ≤7 (24h) [WHO-I] | ≤9 (8h) [ASHRAE-V] |
| **NO2** | µg/m³ | ≤40 (annual) [WELL] | — | — | ≤106 ppb (1h) / ≤21 ppb (8h) [GO IAQS] | ≤10 (annual) [WHO-A] | — |
| **O3** | µg/m³ | ≤100 (8h) [WELL] | — | — | ≤51 ppb (8h) [GO IAQS] | ≤100 (8h) [WHO-A] | — |
| **Temperature** | °C | 20–24 (winter) / 23–26 (summer) [WELL] | — | — | — | — | 20–26 [ASHRAE-T] |
| **Humidity** | % | 30–60 (T07) [WELL] | — | — | — | 40–60 [WHO-I] | 30–60 [ASHRAE-T] |
| **Radon** | Bq/m³ | ≤100 (A07) [WELL] | — | — | ≤100 [GO IAQS] | ≤100 [WHO-I] | — |

**TVOC unit conversion (MANDATORY):** The API returns TVOC in **ppb (ethanol-calibrated)**. All thresholds in this table (WELL ≤500, WHO ≤300, ASHRAE ≤500) are in **µg/m³ (Molhave)**. Before comparing: `TVOC_µg/m³ = TVOC_ppb × 2.61` (source: InBiot wikinbiot/tvoc). Always present converted value with provenance. See `parameters.md` → API Unit Conversions.

**TVOC note:** GO IAQS has no TVOC limit [Salthammer] — TVOC lacks specificity as health predictor. Report elevated TVOC as "requires further investigation," not as a compliance failure.

**EPBD note:** The REHVA Model IEQ Regulation [REHVA] [Lagoudas] prioritizes CO2 and PM2.5 for continuous monitoring. Other parameters (ventilation rate, formaldehyde, radon, NO2, CO) are recommended for regular inspection, not continuous monitoring. See `epbd_reference.md` for full detail.

---

## Monitoring Tier

Based on REHVA Model IEQ Regulation + WELL continuous monitoring requirements:

| Tier | Parameters | Method | Frameworks | Source |
|------|-----------|--------|------------|--------|
| **Continuous** | CO2, PM2.5 | Real-time sensor | EPBD/REHVA (mandatory), WELL A03/A01 | [REHVA] [WELL] [Lagoudas] |
| **Inspection** | Ventilation rate, formaldehyde, radon, NO2, CO | Periodic measurement | EPBD/REHVA (recommended), WELL A01 Part 5 | [REHVA] [WELL] |
| **Design** | Temperature, humidity, acoustics, lighting | Design + spot check | ASHRAE 55, WELL T01/T07 | [ASHRAE-T] [WELL] |

---

## Outdoor / Ambient Standards (Context Only)

Used for environmental reference, ventilation intake assessment, and indoor–outdoor comparisons. **Never for indoor scoring.**

All values from [WHO-A].

| Parameter | Unit | WHO Ambient 2021 | Averaging | Use |
|-----------|------|------------------|-----------|-----|
| PM2.5 | µg/m³ | ≤15 (24h) / ≤5 (annual) | 24h / annual | Filtration comparison (I/O ratio) |
| PM10 | µg/m³ | ≤45 (24h) / ≤15 (annual) | 24h / annual | Coarse ambient particles |
| NO2 | µg/m³ | ≤25 (24h) / ≤10 (annual) | 24h / annual | Traffic / combustion marker |
| O3 | µg/m³ | ≤100 (8h) | 8h | Photochemical oxidant |
| CO | ppm | ≤4 (24h) | 24h | Ambient carbon monoxide |

---

## Thermal and Comfort Metrics

| Parameter | Range | Standard | Source |
|-----------|-------|----------|--------|
| Operative Temperature | 20–26 °C | ASHRAE 55 / WELL T01 | [ASHRAE-T] [WELL] |
| Relative Humidity | 30–60 % | ASHRAE 55 / WELL T07 | [ASHRAE-T] [WELL] |
| Air Velocity | ≤0.15 m/s (cool) / ≤0.25 m/s (warm) | ASHRAE 55 | [ASHRAE-T] |
| PMV | –0.5 to +0.5 | ASHRAE 55 / ISO 7730 | [ASHRAE-T] [ISO7730] |

---

## Health and Cognitive Effects

Use when explaining *why* a threshold matters to non-technical audiences. Always cite source.

### Human Impact Reference

Anne uses this table to add evidence-based impact context **after** the technical assessment when a parameter is in WARN or FAIL status. Each impact statement is grounded in peer-reviewed research — never speculative. When all parameters PASS, the data speaks for itself; no impact commentary is needed.

| Parameter | Condition | Human Impact | Source |
|-----------|-----------|-------------|--------|
| **CO2** | >800 ppm | Research associates this level with the onset of measurable cognitive performance decline | [WELL] [Harvard CogFx] |
| **CO2** | >1000 ppm | Standards set this as upper limit; studies show moderate decrements on decision-making tasks at this level | [ASHRAE-V] [Allen] |
| **CO2** | >1500 ppm | Associated with drowsiness, difficulty sustaining attention, and headache in occupational studies | [Allen] [ASHRAE-V] |
| **CO2** | rising rapidly | A sustained rise indicates ventilation is not keeping pace with occupancy — conditions will worsen until airflow increases | [ASHRAE-V] |
| **PM2.5** | >15 µg/m³ | Respiratory system stress increases; individuals with asthma or allergies are affected first | [WHO-A] [Harvard CogFx] |
| **PM2.5** | >25 µg/m³ | Associated with eye and throat irritation, nervous system stress response, and reduced cognitive throughput | [WHO-A] [Harvard CogFx] |
| **PM2.5** | chronic exposure | Long-term exposure linked to cardiovascular risk, asthma exacerbation, and increased mortality | [WHO-I] |
| **Temperature** | <20°C | Below the comfort floor; associated with increased muscle tension and reduced fine motor performance | [ASHRAE-T] [ISO7730] |
| **Temperature** | >26°C | Above the comfort ceiling; associated with reduced alertness, increased error rates, and thermal discomfort | [ASHRAE-T] [ISO7730] |
| **Humidity** | <30% | Dry air stresses mucous membranes — associated with eye irritation, sore throat, and increased susceptibility to respiratory infection | [ASHRAE-T] [WHO-I] |
| **Humidity** | >60% | Elevated moisture promotes dust mite proliferation and pathogen growth, increasing allergy and infection risk | [ASHRAE-T] [WHO-I] |
| **Humidity** | ≥70% (surface) | Active mold growth risk on coldest surfaces; respiratory and allergenic health effects | [WHO-I] |
| **TVOC** | >500 µg/m³ | Sensory irritation range — occupants may report headaches, eye irritation, or general discomfort | [WHO-I] [Salthammer] |
| **TVOC** | >1000 µg/m³ | Discomfort range — increased likelihood of headache, fatigue, and mucous membrane irritation | [WHO-I] |
| **Formaldehyde** | >100 µg/m³ | WHO short-term limit; irritation of eyes and upper airways at this level | [WHO-I] |
| **CO** | >9 ppm (8h) | Reduced oxygen transport capacity; headache and impaired coordination with prolonged exposure | [WHO-I] [WELL] |
| **O3** | >100 µg/m³ (8h) | Airway inflammation; reduced lung function, particularly during physical activity | [WHO-A] |
| **Multiple params** | 2+ in WARN/FAIL | Combined exposures have compounding effects — the overall impact on occupant wellbeing is greater than each parameter alone | [Harvard CogFx] [Lagoudas] |

> **[CONFLICT]** CO2 cognition evidence is mixed. Some studies show effects at 1000 ppm; one 2024 study at 3000 ppm found none. Safe framing: "Standards use 1000 ppm as upper limit; research suggests effects at this level; we recommend staying below 800 ppm."

### CO2 and cognition (detail)

| CO2 level | Effect | Source |
|-----------|--------|--------|
| <800 ppm | WELL target; recommended for cognitive work | [WELL] A03 |
| 1000 ppm | ASHRAE 62.1 upper limit; Pettenkofer threshold | [ASHRAE-V] |
| +500 ppm increase | ~1.4–1.8% slower response time; ~2.1–2.4% lower throughput | [Harvard CogFx] |
| 1000 vs 600 ppm | Moderate decrements on 6/9 decision-making scales in some studies | [Allen] |

### PM2.5 and health (detail)

| Change | Effect | Source |
|--------|--------|--------|
| +10 µg/m³ | +0.8–0.9% slower response time; −0.8–1.7% lower throughput | [Harvard CogFx] |
| Long-term exposure | Cardiovascular, asthma, mortality risk | [WHO-I] |

### Humidity and mold

Sources: [ASHRAE-T], [WHO-I], buildingscience.com, EPA.

| RH level | Risk |
|----------|------|
| 30–60% | Comfort + pathogen control |
| >60% | Increased dust mite and pathogen growth risk |
| ≥70% on surfaces | Active mold growth risk (coldest surfaces condense first) |
| <30% | Dry air, irritation, static electricity |

### Wildfire / high outdoor PM

When outdoor PM2.5 is elevated: indoor PM2.5 is typically 55–60% of outdoor with building closed (range 30–100%). Actions: close windows/doors, recirculate HVAC, MERV 13+ filter, avoid indoor PM sources. Sources: [EPA-WF], [ASHRAE-WF].

### ACH estimation from CO2 decay

When CO2 drops after occupancy ends: ACH ≈ 1 / (hours to remove 63% of excess CO2). Limitation: decay method can underestimate true ventilation rate if HVAC is off during measurement. Source: Rochester URMC CO2 decay calculator; [ASHRAE-V] §6.2.

---

## CO2 Threshold Clarifications

| Context | CO2 threshold | Notes | Source |
|---------|--------------|-------|--------|
| WELL A03 standard (performance test) | ≤800 ppm | Operational target | [WELL] |
| WELL A03 Option 4 (continuous monitoring) | ≤900 ppm | Per WELL Addenda for sensor-based verification | [WELL] |
| WELL A06 Tier 2 (enhanced ventilation) | ≤750 ppm or ≤350 above outdoor | Enhanced target | [WELL] |
| ASHRAE 62.1 maximum | ≤1000 ppm | When WELL is not the target | [ASHRAE-V] |
| EPBD / REHVA | ≤800 ppm above ambient | EU mandatory framework | [REHVA] [Lagoudas] |
| EPBD / REHVA classrooms | ≤600 ppm above ambient | Higher ventilation requirement | [REHVA] |

---

## Application Rules

| Analysis type | Standards applied | Scoring logic |
|---------------|-------------------|---------------|
| **WELL certification** | WELL v2 + ASHRAE + WHO | Strictest limit; preconditions must all pass |
| **EPBD compliance** | REHVA + TAIL + EN 16798-1 | Mandatory EU law; CO2 + PM2.5 continuous |
| **General IAQ assessment** | All frameworks, strictest governs | Flag mandatory (EPBD) vs voluntary (WELL) |
| **Thermal comfort** | WELL T01 + ASHRAE 55 | Operative temp + RH band |
| **Outdoor context** | WHO Ambient 2021 | Informational only — never for indoor scoring |
| **Unmeasured parameters** | — | Report as "Data Unavailable / Not Scored" |
