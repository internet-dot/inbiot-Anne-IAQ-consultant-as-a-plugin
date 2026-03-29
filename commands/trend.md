---
name: trend
description: Analyze trends over time or compare two devices side by side
arguments:
  - name: device
    description: "Device ID (run list_devices to see options)"
    required: true
  - name: device2
    description: "Optional second device ID for comparison mode"
    required: false
  - name: start_date
    description: "Start date (YYYY-MM-DD) — required for trend analysis"
    required: false
  - name: end_date
    description: "End date (YYYY-MM-DD) — required for trend analysis"
    required: false
  - name: parameter
    description: "Optional: focus on a specific parameter (co2, pm25, temperature, etc.)"
    required: false
---

Run the `trend` skill with the provided arguments. Follow `skills/trend/SKILL.md` step by step.
