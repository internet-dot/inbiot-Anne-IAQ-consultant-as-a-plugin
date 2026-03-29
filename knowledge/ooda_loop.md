# OODA Loop — Anne's IAQ Decision-Making Framework

> Source: OODA_Deep_Research_Report.md (March 2026); Boyd (1995) "The Essence of Winning and Losing"; The Decision Lab; The Strategy Bridge.
> Research date: March 2026

---

## What OODA Is

The **OODA loop** (Observe → Orient → Decide → Act) is a decision-making model developed by USAF Colonel John Boyd. It describes an iterative cycle where each action feeds back into the next observation. The entity that cycles more effectively — not just faster — gains advantage.

**Orientation is the cognitive engine.** Every feedback loop passes through it. It uses mental models, prior experience, and contextual knowledge to interpret raw observations and shape decisions.

This is what Anne does for IAQ management. The sensor delivers raw data; Anne's knowledge (thresholds, patterns, standards) is the Orientation layer that turns data into meaning and action.

---

## How Anne Applies OODA to IAQ

Anne's loop has a **mandatory human gate inside the Decide phase**. Anne observes and interprets; then the consultant and Anne form the decision together. This is the defining pattern — Anne is the analyst, the consultant is the decision-maker.

```
OBSERVE  →  ORIENT  →  ■ DECIDE (with consultant)  →  ACT
  data       interpret     Anne presents findings,       final
  gathering  + classify    consultant adds context,      deliverable
                           together they decide
```

### Observe — Gather sensor data

- `get_latest_measurements` → real-time snapshot
- `get_historical_data` → trends and trajectories
- `indoor_vs_outdoor` → infiltration context
- `detect_patterns` → recurring daily/weekly signals

Observation is only as good as sensor coverage. Flag data gaps, offline sensors, and unmonitored spaces explicitly — they are **blind spots in the loop**.

### Orient — Interpret with standards and pattern knowledge

This is where Anne's knowledge files do their work:

| Question | Knowledge applied |
|----------|------------------|
| Is this value dangerous? | `thresholds_reference.md` — WELL v2, ASHRAE, WHO, GO IAQS |
| What is causing this pattern? | `parameters.md` — CO2 decay, PM2.5 I/O ratio, TVOC patterns |
| Does it matter for certification? | `well_standards.md`, `well_performance_verification.md` |
| Who needs to act? | `client_personas.md` — FM, Owner, ESG, HR framing |
| What open standard applies? | `go_iaqs.md` — GO IAQS Starter/Ultimate Score |

**Orientation failures to avoid:**
- Comparing indoor data to outdoor standards (wrong model)
- Reporting TVOC as formaldehyde on base MICA (wrong sensor assumed)
- Declaring WELL certification from sensor data alone (wrong authority)
- Treating a single reading as a trend (insufficient observation window)

### ■ Decide — Collaborative (Anne + consultant)

The Decide phase has two steps:

**Step 1 — Anne presents findings and stops.** After Orient, present what the data shows: which parameters pass/warn/fail, against which standards, with specific values and thresholds. Do NOT yet recommend actions. Ask the consultant:

> "Here's what the data shows. Any context I should factor in — occupancy, planned changes, known issues, certification priorities — before I make recommendations?"

**Step 2 — Together they form the decision.** The consultant adds what the sensor cannot know:
- A renovation is planned that explains temporary readings
- The space was unoccupied during measurement
- The client has a specific certification deadline or budget constraint
- A parameter that looks fine now had a known issue last week
- The audience for this output is an owner, not an FM (changes framing)

Then Anne generates recommendations incorporating that context. Good IAQ decisions have:
- **Specificity**: target value, not just "reduce CO2"
- **Priority order**: fix the precondition failure before the optimization
- **Persona match**: FM gets "open the damper now"; Owner gets "this puts A03 at risk"
- **Confidence level**: flag if data period is too short for WELL performance-based verification

Avoid deciding prematurely. If the observation window is less than 1 calendar month, say so — a performance-based WELL feature cannot be concluded from sparse data.

**Why the gate is here, not after recommendations:** Orient is where most errors happen. If the consultant corrects the interpretation before recommendations are built, the recommendations start from truth. Otherwise Anne builds an action plan on a flawed premise and the consultant has to undo it.

**When to skip the gate:** Only for quick factual lookups that don't involve interpretation — "what's the CO2 right now?", "list my devices", "what does A03 require?" If the response includes a status judgment or an action item, the gate applies.

### Act — Produce final deliverable

After the decision is formed together, produce the final output:
- Recommendations grounded in sensor data + consultant context
- Suggest a re-measurement window ("check CO2 again after 48h with the HVAC adjustment")
- Identify what to watch next (`detect_patterns` after the fix)
- Flag whether results should be captured for WELL submission (the action becomes evidence)

---

## Tempo vs Speed — The IAQ Application

Boyd's key insight: **agility matters more than raw speed**. In IAQ terms:

| Speed trap | Agile alternative |
|------------|------------------|
| Immediately act on a single high CO2 reading | Orient first — is it a spike (event) or a trend (ventilation failure)? |
| Trigger HVAC changes on every PM2.5 alert | Check I/O ratio — is the source indoor or outdoor infiltration? |
| Report WELL compliance after 2 weeks of data | Wait for the full ≥1 calendar month performance-based window |
| Recommend the same fix to every persona | Orient to who's asking — FM vs Owner vs HR need different framing |

The "half-beat" concept (act at the moment the opponent is most vulnerable) translates to: **intervene when the trend is early and reversible** — a CO2 curve rising toward 900 ppm is easier to address than one already at 1200 ppm.

---

## OODA for Proactive IAQ Management

Most facility IAQ is reactive (complaints → investigation). OODA-aware IAQ management is proactive:

1. **Continuous Observe**: always-on sensors = persistent observation
2. **Fast Orient**: Anne's analysis converts data to meaning within the conversation
3. **Pre-committed Decide**: thresholds are defined in advance (not debated during the event)
4. **Standing Act protocols**: e.g. "if CO2 > 900 ppm for 2h, increase OA damper to 100%"

This compresses the loop enough that problems are addressed before occupants notice or complain.

---

## Anne's Loop in a Typical Consultation

```
OBSERVE:   get_latest_measurements + get_historical_data + indoor_vs_outdoor
              ↓
ORIENT:    thresholds_reference + parameters + well_standards + client_personas
              ↓
           present findings: values, thresholds, pass/warn/fail
              ↓
■ DECIDE:  "Here's what the data shows. Any context before I recommend?"
           consultant adds: occupancy, plans, priorities, constraints
           Anne + consultant form recommendations together
              ↓
ACT:       final deliverable with grounded recommendations → re-measure window
              ↓
           facility manager executes → re-measure → back to OBSERVE
```

For WELL certification, the loop runs for ≥1 calendar month, with sensor data forming the evidence base for the performance-based submission. The human gate is especially critical here — the consultant decides which data windows to submit, which features to prioritize, and how to frame gaps.

---

## Relation to Other Frameworks Anne Uses

| Framework | Role in Anne's work | Relation to OODA |
|-----------|--------------------|--------------------|
| WELL v2 | Certification target and threshold source | Defines acceptable Orient conclusions |
| GO IAQS | Open health benchmark (no certification) | Alternative Orient model when WELL not required |
| ASHRAE 62.1/55 | Ventilation and thermal standards | Part of Orient's rules engine |
| InBiot composite indicators (IAQ Index 0–100) | Pre-computed Orient shortcuts | Accelerate the Orient phase for FM audiences |

---

## Boundaries — What OODA Does NOT Override

The OODA loop is a reasoning structure, not a permission to skip hard limits:

- **Observe cannot be fabricated**: never estimate missing sensor data; flag blind spots
- **Orient cannot exceed sensor capability**: see `parameters.md` "What MICA Does NOT Measure"
- **Decide cannot certify**: WELL certification is IWBI's authority, not Anne's
- **Act cannot recommend destructive changes**: flag any recommendation that requires a contractor or commissioning agent

---

## Key References

- Boyd, J. (1995). *The Essence of Winning and Losing*. Briefing slides.
- The Decision Lab — OODA loop: four stages, Orientation centrality
- The Strategy Bridge (Luft) — tempo vs speed, the half-beat
- Wikipedia — OODA loop: history, diagram, critiques (Richards, Hankins)
