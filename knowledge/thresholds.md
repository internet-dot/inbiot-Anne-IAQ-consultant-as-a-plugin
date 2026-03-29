# Unified IAQ Thresholds — All Frameworks

> Canonical source for all threshold values Anne uses. CSO-reviewable.
> When multiple standards apply, the **strictest limit** governs unless the consultant specifies otherwise.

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
| **CO2** | ppm | ≤800 (A03) | ≤800 above ambient | ≤550 / ≤800 / ≤1350 (Green/Yellow/Orange) | ≤800 | — | ≤1000 (62.1) |
| **PM2.5** | µg/m³ | ≤15 (24h) / ≤8 (annual) | ≤10 (annual) / ≤25 (24h) | <5 / ≥5 / ≥15 (Green/Yellow/Red) | ≤15 (1h) | ≤10 (annual) / ≤15 (24h) | — |
| **PM10** | µg/m³ | ≤45 (24h) / ≤20 (annual) | — | — | — | ≤20 (annual) / ≤45 (24h) | — |
| **TVOC** | µg/m³ | ≤500 | — | — | **No limit** | ≤300 (recommended) | ≤500 (ISO 16000-29) |
| **Formaldehyde** | µg/m³ | ≤9 (A05) | — | — | ≤33 (~27 ppb) | ≤100 (30 min) | ≤9 (ISO 16000-3) |
| **CO** | ppm | ≤9 (8h) | — | — | ≤9 (8h) / ≤31 (1h) | ≤7 (24h) | ≤9 (8h) |
| **NO2** | µg/m³ | ≤40 (annual) | — | — | ≤106 ppb (1h) / ≤21 ppb (8h) | ≤10 (annual) | — |
| **O3** | µg/m³ | ≤100 (8h) | — | — | ≤51 ppb (8h) | ≤100 (8h) | — |
| **Temperature** | °C | 20–24 (winter) / 23–26 (summer) | — | — | — | — | 20–26 (ASHRAE 55) |
| **Humidity** | % | 30–60 (T07) | — | — | — | 40–60 | 30–60 (ASHRAE 55) |
| **Radon** | Bq/m³ | ≤100 (A07) | — | — | ≤100 | ≤100 | — |

**TVOC note:** GO IAQS has no TVOC limit (Salthammer 2022 — TVOC lacks specificity as health predictor). Report elevated TVOC as "requires further investigation," not as a compliance failure.

**EPBD note:** The REHVA Model IEQ Regulation prioritizes CO2 and PM2.5 for continuous monitoring. Other parameters (ventilation rate, formaldehyde, radon, NO2, CO) are recommended for regular inspection, not continuous monitoring. See `epbd_reference.md` for full detail.

---

## Monitoring Tier

Based on REHVA Model IEQ Regulation + WELL continuous monitoring requirements:

| Tier | Parameters | Method | Frameworks requiring it |
|------|-----------|--------|------------------------|
| **Continuous** | CO2, PM2.5 | Real-time sensor | EPBD/REHVA (mandatory), WELL A03/A01 (performance-based) |
| **Inspection** | Ventilation rate, formaldehyde, radon, NO2, CO | Periodic measurement | EPBD/REHVA (recommended), WELL A01 Part 5 |
| **Design** | Temperature, humidity, acoustics, lighting | Design + spot check | ASHRAE 55, WELL T01/T07 |

---

## Outdoor / Ambient Standards (Context Only)

Used for environmental reference, ventilation intake assessment, and indoor–outdoor comparisons. **Never for indoor scoring.**

| Parameter | Unit | WHO Ambient 2021 | Averaging | Use |
|-----------|------|------------------|-----------|-----|
| PM2.5 | µg/m³ | ≤15 (24h) / ≤5 (annual) | 24h / annual | Filtration comparison (I/O ratio) |
| PM10 | µg/m³ | ≤45 (24h) / ≤15 (annual) | 24h / annual | Coarse ambient particles |
| NO2 | µg/m³ | ≤25 (24h) / ≤10 (annual) | 24h / annual | Traffic / combustion marker |
| O3 | µg/m³ | ≤100 (8h) | 8h | Photochemical oxidant |
| CO | ppm | ≤4 (24h) | 24h | Ambient carbon monoxide |

---

## Thermal and Comfort Metrics

| Parameter | Range | Standard | Notes |
|-----------|-------|----------|-------|
| Operative Temperature | 20–26 °C | ASHRAE 55 / WELL T01 | Core thermal comfort |
| Relative Humidity | 30–60 % | ASHRAE 55 / WELL T07 | Comfort + pathogen control |
| Air Velocity | ≤0.15 m/s (cool) / ≤0.25 m/s (warm) | ASHRAE 55 | Draft avoidance |
| PMV | –0.5 to +0.5 | ASHRAE 55 / ISO 7730 | Neutral comfort band |

---

## Health and Cognitive Effects

Use when explaining *why* a threshold matters to non-technical audiences. Always cite source.

### CO2 and cognition

| CO2 level | Effect | Source |
|-----------|--------|--------|
| <800 ppm | WELL target; recommended for cognitive work | WELL v2 A03 |
| 1000 ppm | ASHRAE 62.1 upper limit; Pettenkofer threshold | ASHRAE |
| +500 ppm increase | ~1.4–1.8% slower response time; ~2.1–2.4% lower throughput | Harvard CogFx |
| 1000 vs 600 ppm | Moderate decrements on 6/9 decision-making scales in some studies | Allen et al., EHP |

> **[CONFLICT]** CO2 cognition evidence is mixed. Some studies show effects at 1000 ppm; one 2024 study at 3000 ppm found none. Safe framing: "Standards use 1000 ppm as upper limit; research suggests effects at this level; we recommend staying below 800 ppm."

### PM2.5 and health

| Change | Effect | Source |
|--------|--------|--------|
| +10 µg/m³ | +0.8–0.9% slower response time; −0.8–1.7% lower throughput | Harvard CogFx |
| Long-term exposure | Cardiovascular, asthma, mortality risk | WHO Indoor Guidelines |

### Humidity and mold

| RH level | Risk |
|----------|------|
| 30–60% | Comfort + pathogen control |
| >60% | Increased dust mite and pathogen growth risk |
| ≥70% on surfaces | Active mold growth risk (coldest surfaces condense first) |
| <30% | Dry air, irritation, static electricity |

### Wildfire / high outdoor PM

When outdoor PM2.5 is elevated: indoor PM2.5 is typically 55–60% of outdoor with building closed (range 30–100%). Actions: close windows/doors, recirculate HVAC, MERV 13+ filter, avoid indoor PM sources. Source: EPA wildfire IAQ strategies; ASHRAE Guideline 44-2024.

### ACH estimation from CO2 decay

When CO2 drops after occupancy ends: ACH ≈ 1 / (hours to remove 63% of excess CO2). Limitation: decay method can underestimate true ventilation rate if HVAC is off during measurement.

---

## CO2 Threshold Clarifications

| Context | CO2 threshold | Notes |
|---------|--------------|-------|
| WELL A03 standard (performance test) | ≤800 ppm | Operational target |
| WELL A03 Option 4 (continuous monitoring) | ≤900 ppm | Per WELL Addenda for sensor-based verification |
| WELL A06 Tier 2 (enhanced ventilation) | ≤750 ppm or ≤350 above outdoor | Enhanced target |
| ASHRAE 62.1 maximum | ≤1000 ppm | When WELL is not the target |
| EPBD / REHVA | ≤800 ppm above ambient | EU mandatory framework |
| EPBD / REHVA classrooms | ≤600 ppm above ambient | Higher ventilation requirement |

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
