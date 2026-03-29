---
name: comply
description: Assess compliance against WELL v2, EU EPBD/REHVA, or benchmark across frameworks
arguments:
  - name: device
    description: "Device ID (run list_devices to see options)"
    required: true
  - name: framework
    description: "'well' (default), 'epbd', 'goiaqs', or 'benchmark' for cross-framework comparison"
    required: false
---

Run the `comply` skill with the provided arguments. Follow `skills/comply/SKILL.md` step by step.
