---
name: assess
description: Assess current air quality — single device or entire facility
arguments:
  - name: scope
    description: "Device ID or 'all' for facility-wide (run list_devices to see options)"
    required: true
  - name: focus
    description: "Optional: 'health' for sensitive-population framing, 'daily-summary' for concise end-of-day format"
    required: false
---

Run the `assess` skill with the provided arguments. Follow `skills/assess/SKILL.md` step by step.
