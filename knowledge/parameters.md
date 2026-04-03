# InBiot MICA Sensors — Parameters and Composite Indicators

> What MICA measures, how to interpret it, and what it cannot measure.
> For threshold values, see `thresholds.md`.

## Contents

- MICA product line and sensor coverage
- MICA accuracy vs WELL PVG requirements
- Parameter interpretation guide
- 5 composite indicators (with scoring)
- What MICA does NOT measure

---

## MICA Product Line

| Parameter | Unit | MICA Mini | MICA | MICA Plus | MICA WELL | Principle |
|-----------|------|-----------|------|-----------|-----------|-----------|
| Temperature | °C | yes | yes | yes | yes | Thermistor |
| Humidity | % | yes | yes | yes | yes | Capacitive |
| CO2 | ppm (400–10k) | yes | yes | yes | yes | NDIR |
| TVOC | Index 0–500 | yes | yes | yes | yes | Metal oxide (MOx) |
| PM2.5 | µg/m³ | yes | yes | yes | yes | Laser scattering |
| PM10 | µg/m³ | — | yes | yes | yes | Laser scattering |
| PM1.0 | µg/m³ | — | — | yes | yes | Laser scattering |
| PM4.0 | µg/m³ | — | — | yes | yes | Laser scattering |
| Formaldehyde | µg/m³ | — | — | yes | yes | Electrochemical |
| O3 | ppb | — | — | yes | yes | Electrochemical |
| NO2 | ppb | — | — | yes | yes | Electrochemical |
| CO | ppm | — | — | yes | yes | Electrochemical |
| Noise | dB | — | — | optional | optional | Microphone |

Connectivity: WiFi, NB-IoT, LoRaWAN, Sigfox. BMS: Modbus RTU/TCP, BACnet IP, MQTT.
RESET-accredited. Sensor life: 10+ years.

---

## API Unit Conversions (MANDATORY)

The InBiot API returns values in units that **do not always match** the units used by IAQ standards. You MUST apply these conversions before comparing against framework thresholds.

### TVOC: API returns ppb (ethanol-calibrated) — standards use µg/m³ (Molhave)

The MICA MOx sensor (Sensirion SGP) produces a VOC Index (0–500). The InBiot API converts this to **ppb ethanol-equivalent** (`vocs`, unit: `ppb`). However, WELL v2, WHO, and ASHRAE thresholds are defined in **µg/m³ Molhave** (a different reference compound and scale).

**Conversion (source: InBiot wikinbiot/tvoc):**

```
TVOC_Molhave [µg/m³] = TVOC_ethanol [ppb] × 2.61
```

| API returns | Multiply by | Result | Used for |
|-------------|-------------|--------|----------|
| `vocs` ppb (ethanol) | × 2.61 | µg/m³ (Molhave) | WELL A01.2 (≤500), WHO (≤300), ASHRAE (≤500) |

**Example:** API returns 71 ppb → 71 × 2.61 = **185.3 µg/m³** (Molhave) → compare against WELL ≤500 µg/m³.

**CRITICAL:** Without this conversion, a raw ppb value is compared against a µg/m³ threshold (different scales). A reading of 200 ppb (ethanol) looks like it passes WELL ≤500 — but 200 × 2.61 = 522 µg/m³ (Molhave), which **fails**. Always convert first.

### Formaldehyde: API returns µg/m³ — GO IAQS uses ppb

The MICA electrochemical sensor natively measures in **µg/m³**. The API returns `formaldehyde` in `µg/m³`. WELL thresholds (≤9 µg/m³) use the same unit — no conversion needed. GO IAQS uses ppb (≤27 ppb), but the `calculate_go_iaqs_score` MCP tool handles this conversion internally.

**Conversion (if ever needed manually):**

```
HCHO [ppb] = HCHO [µg/m³] ÷ 1.228
```

**Note:** The InBiot CSV export mislabels Formaldehyde as "ppb" — the values are actually µg/m³ from the sensor. This is a known export labeling bug.

---

## MICA Accuracy vs WELL PVG

| Parameter | WELL PVG spec | MICA status |
|-----------|--------------|-------------|
| CO2 | ±50 ppm + 5% | NDIR, self-calibration — likely meets |
| TVOC | ±20 µg/m³ + 15% | MOx sensor; API returns ppb (ethanol). Convert ×2.61 to µg/m³ Molhave before PVG comparison |
| PM2.5/PM10 | ±5 µg/m³ + 20% | Laser scattering — likely meets |
| Temperature | ±0.5 °C | Confirm datasheet |
| Humidity | ±5% (10–90%) | Confirm datasheet |
| Formaldehyde | ±20 ppb (0–100) | Plus/WELL only, electrochemical |
| Radon | Alpha track | **Not measured** |

InBiot states MICA WELL complies with PVG Table 3. Verify before using in certification documentation.

---

## Parameter Interpretation

### CO2 (ppm)
- **Indicates:** Ventilation effectiveness + occupancy load
- **Patterns:** Rising through day → insufficient ventilation for occupancy. Spike then drop → brief event or window opened. High overnight → very low ventilation rate.
- **ACH from decay:** When CO2 drops after occupancy ends, ACH ≈ 1 / (hours to remove 63% of excess CO2)

### TVOC (API unit: ppb ethanol-calibrated)
- **Indicates:** Combined volatile organic compounds (relative, not speciated)
- **API unit:** ppb (ethanol-equivalent). See "API Unit Conversions" section above — multiply by 2.61 to get µg/m³ (Molhave) before comparing against WELL (≤500), WHO (≤300), or ASHRAE (≤500) thresholds.
- **Patterns:** Elevated mornings → overnight off-gassing or cleaning products. Persistent → ongoing source (new furniture, paints).
- **Limitation:** MOx sensors cross-react with humidity. Not equivalent to lab VOC speciation.

### PM2.5 / PM10 (µg/m³)
- **Indicates:** Particulate burden — health and filtration effectiveness
- **Patterns:** 30-min spike → indoor source (cooking is dominant). Sustained elevation correlated with outdoor → infiltration.
- **I/O ratio:** <0.3 = good filtration; >0.8 = poor filtration or indoor source
- **Size significance:** PM1.0 (≤1 µm, enters bloodstream), PM2.5 (≤2.5 µm, deep lung, cardiovascular/cognitive), PM4.0 (≤4 µm, lower airways), PM10 (≤10 µm, upper respiratory)

### Temperature (°C)
- Comfort range: 20–24 °C winter / 23–26 °C summer
- Cold surface + high RH → condensation/mold risk

### Humidity (%)
- Optimal: 30–60%. >60% → pathogen growth risk. ≥70% on surfaces → active mold growth. <30% → irritation.

### Formaldehyde (µg/m³) — Plus/WELL only
- Off-gassing from pressed wood, adhesives, insulation
- WELL A05: ≤9 µg/m³. Base MICA TVOC is NOT a substitute.

### CO, O3, NO2 — Plus/WELL only
- CO: combustion indicator. O3: UV/electrical equipment. NO2: outdoor infiltration/combustion.

---

## 5 inBiot Composite Indicators (0–100)

InBiot calculates these from raw parameters. Higher = better.

### 1. Indoor Air Quality (IAQ Index)

Based on the **RESET AIR INDEX**. Integrates CO2, TVOC, PM2.5, PM10, HCHO, CO, NO2, O3.

| Score | Level | Meaning |
|-------|-------|---------|
| 80–100 | Excellent | Optimal for health and productivity |
| 60–79 | Good | Minor concerns, generally healthy |
| 40–59 | Acceptable | Some pollutants present, monitor |
| 20–39 | Poor | Multiple issues, action needed |
| 0–19 | Very Poor | Significant health risks, immediate intervention |

### 2. Thermohygrometric Comfort

Combines temperature and humidity to assess thermal comfort. Identifies optimal ranges for energy savings and occupant comfort.

| Score | Level | Meaning |
|-------|-------|---------|
| 80–100 | Excellent | Optimal comfort and productivity |
| 60–79 | Good | Generally comfortable |
| 40–59 | Acceptable | Minor comfort issues |
| 20–39 | Poor | Occupants likely uncomfortable |
| 0–19 | Very Poor | Significant comfort issues |

Optimal: 20–24 °C + 40–60% RH. Acceptable: 18–26 °C + 30–70% RH.

### 3. Ventilation Efficiency

Real-time indicator based on CO2 as proxy for air exchange rate.

| Score | Level | CO2 proxy |
|-------|-------|-----------|
| 80–100 | Excellent | <800 ppm |
| 60–79 | Good | 800–1000 ppm |
| 40–59 | Acceptable | 1000–1500 ppm |
| 20–39 | Poor | >1500 ppm |
| 0–19 | Very Poor | Critical ventilation failure |

### 4. Resistance to Mold Growth

Identifies vulnerable areas based on humidity and temperature conditions. Helps prevent health problems and material deterioration.

| Score | Level | Meaning |
|-------|-------|---------|
| 80–100 | Low risk | Conditions unfavorable for mold |
| 60–79 | Moderate | Monitor humidity trends |
| 40–59 | Elevated | RH approaching risk zone, check cold surfaces |
| 20–39 | High | Conditions favor mold growth |
| 0–19 | Critical | Active mold growth likely, immediate action |

Key factors: RH >60% increases risk; ≥70% on cold surfaces → active mold growth. Cold bridges and poor insulation create condensation points.

### 5. Resistance to Virus Spread

Based on the **RESET VIRAL INDEX**. Assesses environmental conditions affecting airborne virus survival and transmission. Factors: RH (40–60% optimal), temperature, ventilation (CO2 proxy).

| Score | Level | Meaning |
|-------|-------|---------|
| 80–100 | High resistance | Conditions significantly reduce transmission |
| 60–79 | Good | Favorable for reducing spread |
| 40–59 | Moderate | Some protective factors present |
| 20–39 | Low | Conditions may favor transmission |
| 0–19 | Very low | Conditions may enhance transmission |

Improve: Keep RH 40–60%, ensure adequate ventilation (low CO2), improve filtration, increase outdoor air when feasible.

---

## What MICA Does NOT Measure

| Missing parameter | Relevance | What to say |
|------------------|-----------|-------------|
| **Radon** | WELL A01 Part 4, EPBD inspection | "Requires a dedicated radon monitor. MICA cannot assess radon." |
| **Speciated VOCs** | WELL A01 Part 2 (some options) | "MICA reports TVOC — a composite index. Individual VOC species require lab testing." |
| **Formaldehyde** (base MICA/Mini) | WELL A05 Part 2 | "Requires MICA Plus or MICA WELL. Base MICA TVOC is not a substitute." |
| **Legionella** | WELL W03 (water) | "Not an air parameter. Requires water system testing." |
| **Noise** (standard) | WELL Sound concept | "Optional on MICA, not standard." |
| **Light levels** | WELL Light concept | "Not measured by MICA." |
| **Mean radiant temp (MRT)** | WELL T01/T05 | "Requires globe thermometer. MICA measures dry-bulb only." |
| **Calibration status** | All features | "WELL requires 3-year calibration. Cannot verify from readings alone." |
